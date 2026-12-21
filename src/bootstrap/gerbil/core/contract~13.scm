(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g160097_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g160111_|
    (##structure
     gx#syntax-quote::t
     ':-
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g160155_|
    (##structure
     gx#syntax-quote::t
     '@method
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g160167_|
    (##structure
     gx#syntax-quote::t
     ':-
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g160169_|
    (##structure
     gx#syntax-quote::t
     ':=
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g160170_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g160171_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g160173_|
    (##structure
     gx#syntax-quote::t
     ':=
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g160174_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g160188_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#with-method-result|
      (lambda (_%stx127805%_)
        (let* ((_%$%g127808127826%_
                (lambda (_%$%g127809127822%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g127809127822%_)))
               (_%$%g127807127928%_
                (lambda (_%$%g127809127830%_)
                  (if (gx#stx-pair? _%$%g127809127830%_)
                      (let ((_%$%e127812127833%_
                             (gx#syntax-e _%$%g127809127830%_)))
                        (let ((_%$%hd127813127837%_
                               (##car _%$%e127812127833%_))
                              (_%$%tl127814127840%_
                               (##cdr _%$%e127812127833%_)))
                          (if (gx#stx-pair? _%$%tl127814127840%_)
                              (let ((_%$%e127815127843%_
                                     (gx#syntax-e _%$%tl127814127840%_)))
                                (let ((_%$%hd127816127847%_
                                       (##car _%$%e127815127843%_))
                                      (_%$%tl127817127850%_
                                       (##cdr _%$%e127815127843%_)))
                                  (if (gx#stx-pair? _%$%tl127817127850%_)
                                      (let ((_%$%e127818127853%_
                                             (gx#syntax-e
                                              _%$%tl127817127850%_)))
                                        (let ((_%$%hd127819127857%_
                                               (##car _%$%e127818127853%_))
                                              (_%$%tl127820127860%_
                                               (##cdr _%$%e127818127853%_)))
                                          (if (gx#stx-null?
                                               _%$%tl127820127860%_)
                                              (let* ((_%type127882%_
                                                      (gx#runtime-binding-type
                                                       (gx#resolve-identifier
                                                        _%$%hd127816127847%_)))
                                                     (_%signature127885%_
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (class-instance?
                                                             gerbil/core/contract~TypeInfo#quantified-type-info::t
                                                             _%type127882%_))
                                                          (let ((__obj157847
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%type127882%_))
                    (if (##structure-direct-instance-of?
                         __obj157847
                         'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                        (##unchecked-structure-ref __obj157847 '2 '#f '#f)
                        (unchecked-slot-ref __obj157847 'signature)))
                  _%type127882%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%result127888%_
                                                      (##structure-ref
                                                       (car (let ((__obj157848
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%signature127885%_))
                      (if (##structure-direct-instance-of?
                           __obj157848
                           'gerbil/core/contract~TypeInfo#lambda-type-info::t)
                          (##unchecked-structure-ref __obj157848 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#lambda-type-info::t
                           __obj157848
                           'arms))))
               '2
               gerbil/core/contract~TypeInfo#procedure-arm-info::t
               '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%g127893127901%_
                                                      (lambda (_%$%g127894127897%_)
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g127894127897%_)))
                                                     (_%$%g127892127924%_
                                                      (lambda (_%$%g127894127905%_)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'return-contract)
                                                              (cons _%$%hd127819127857%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%g127894127905%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%g127892127924%_
                                                 _%result127888%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g127808127826%_
                                                 _%$%g127809127830%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g127808127826%_
                                         _%$%g127809127830%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g127808127826%_ _%$%g127809127830%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g127808127826%_ _%$%g127809127830%_))))))
          (declare (not safe))
          (_%$%g127807127928%_ _%stx127805%_))))
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#defmethod/c|
      (lambda (_%stx127932%_)
        (letrec ((_%interface-declaration?127935%_
                  (lambda (_%body131899%_)
                    (let* ((_%__stx155901155903%_ _%body131899%_)
                           (_%$%g131905131928%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx155901155903%_))))
                      (let ((_%__kont155904155905%_
                             (lambda (_%$%g131907132026%_) '#t))
                            (_%__kont155906155907%_
                             (lambda (_%$%g131915131977%_ _%$%g131916131979%_)
                               (let ()
                                 (declare (not safe))
                                 (_%interface-declaration?127935%_
                                  _%$%g131915131977%_))))
                            (_%__kont155908155909%_ (lambda () '#f))
                            (_%__kont155910155911%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"illegal method definition attributes"
                                _%stx127932%_
                                _%body131899%_))))
                        (let* ((_%$%g131903131950%_
                                (lambda ()
                                  (if (gx#stx-null? _%__stx155901155903%_)
                                      (_%__kont155908155909%_)
                                      (_%__kont155910155911%_))))
                               (_%__match155942155943%_
                                (lambda (_%$%e131917131957%_
                                         _%$%hd131918131961%_
                                         _%$%tl131919131964%_
                                         _%$%e131920131967%_
                                         _%$%hd131921131971%_
                                         _%$%tl131922131974%_)
                                  (let ((_%$%g131915131977%_
                                         _%$%tl131922131974%_)
                                        (_%$%g131916131979%_
                                         _%$%hd131918131961%_))
                                    (if (gx#stx-keyword? _%$%g131916131979%_)
                                        (_%__kont155906155907%_
                                         _%$%g131915131977%_
                                         _%$%g131916131979%_)
                                        (_%__kont155910155911%_)))))
                               (_%__match155936155937%_
                                (lambda (_%$%e131917131957%_
                                         _%$%hd131918131961%_
                                         _%$%tl131919131964%_)
                                  (if (gx#stx-pair? _%$%tl131919131964%_)
                                      (let ((_%$%e131920131967%_
                                             (gx#syntax-e
                                              _%$%tl131919131964%_)))
                                        (let ((_%$%tl131922131974%_
                                               (##cdr _%$%e131920131967%_))
                                              (_%$%hd131921131971%_
                                               (##car _%$%e131920131967%_)))
                                          (_%__match155942155943%_
                                           _%$%e131917131957%_
                                           _%$%hd131918131961%_
                                           _%$%tl131919131964%_
                                           _%$%e131920131967%_
                                           _%$%hd131921131971%_
                                           _%$%tl131922131974%_)))
                                      (_%__kont155910155911%_)))))
                          (if (gx#stx-pair? _%__stx155901155903%_)
                              (let ((_%$%e131908132002%_
                                     (gx#syntax-e _%__stx155901155903%_)))
                                (let ((_%$%tl131910132009%_
                                       (##cdr _%$%e131908132002%_))
                                      (_%$%hd131909132006%_
                                       (##car _%$%e131908132002%_)))
                                  (if (gx#stx-datum? _%$%hd131909132006%_)
                                      (let ((_%$%e131911132012%_
                                             (gx#stx-e _%$%hd131909132006%_)))
                                        (if (equal? _%$%e131911132012%_
                                                    'interface:)
                                            (if (gx#stx-pair?
                                                 _%$%tl131910132009%_)
                                                (let ((_%$%e131912132016%_
                                                       (gx#syntax-e
                                                        _%$%tl131910132009%_)))
                                                  (let ((_%$%tl131914132023%_
                                                         (##cdr _%$%e131912132016%_))
                                                        (_%$%hd131913132020%_
                                                         (##car _%$%e131912132016%_)))
                                                    (_%__kont155904155905%_
                                                     _%$%tl131914132023%_)))
                                                (_%__kont155910155911%_))
                                            (_%__match155936155937%_
                                             _%$%e131908132002%_
                                             _%$%hd131909132006%_
                                             _%$%tl131910132009%_)))
                                      (_%__match155936155937%_
                                       _%$%e131908132002%_
                                       _%$%hd131909132006%_
                                       _%$%tl131910132009%_))))
                              (let ()
                                (declare (not safe))
                                (_%$%g131903131950%_))))))))
                 (_%interface-declaration127937%_
                  (lambda (_%body131757%_)
                    (let _%loop131760%_ ((_%rest131763%_ _%body131757%_)
                                         (_%pre131765%_ '()))
                      (let* ((_%__stx155947155949%_ _%rest131763%_)
                             (_%$%g131768131793%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx155947155949%_))))
                        (let ((_%__kont155950155951%_
                               (lambda (_%$%g131770131871%_
                                        _%$%g131771131873%_)
                                 (if (gx#identifier? _%$%g131771131873%_)
                                     '#!void
                                     (gx#raise-syntax-error
                                      '#f
                                      '"bad interface specification"
                                      _%stx127932%_
                                      _%$%g131771131873%_))
                                 (if (let ()
                                       (declare (not safe))
                                       (_%interface-declaration?127935%_
                                        _%$%g131770131871%_))
                                     (gx#raise-syntax-error
                                      '#f
                                      '"duplicate interface declaration"
                                      _%stx127932%_)
                                     '#!void)
                                 (let* ((_%meta131887%_
                                         (gx#syntax-local-value
                                          _%$%g131771131873%_
                                          false))
                                        (_%id131890%_
                                         (if (##structure-instance-of?
                                              _%meta131887%_
                                              'gerbil/core/contract~TypeInfo#template-info::t)
                                             (##unchecked-structure-ref
                                              _%meta131887%_
                                              '8
                                              '#f
                                              '#f)
                                             _%$%g131771131873%_)))
                                   (if (let ()
                                         (declare (not safe))
                                         (gerbil/core/contract~TypeInfo#syntax-local-interface-info?__0
                                          _%id131890%_))
                                       '#!void
                                       (gx#raise-syntax-error
                                        '#f
                                        '"not defined as an interface"
                                        _%stx127932%_
                                        _%$%g131771131873%_))
                                   (cons _%id131890%_
                                         (append (reverse! _%pre131765%_)
                                                 (gx#syntax->list
                                                  _%$%g131770131871%_))))))
                              (_%__kont155952155953%_
                               (lambda (_%$%g131779131820%_
                                        _%$%g131780131822%_
                                        _%$%g131781131823%_)
                                 (let ((__tmp160067
                                        (cons _%$%g131780131822%_
                                              (cons _%$%g131781131823%_
                                                    _%pre131765%_))))
                                   (declare (not safe))
                                   (_%loop131760%_
                                    _%$%g131779131820%_
                                    __tmp160067)))))
                          (let* ((_%__match155984155985%_
                                  (lambda (_%$%e131782131800%_
                                           _%$%hd131783131804%_
                                           _%$%tl131784131807%_
                                           _%$%e131785131810%_
                                           _%$%hd131786131814%_
                                           _%$%tl131787131817%_)
                                    (let ((_%$%g131779131820%_
                                           _%$%tl131787131817%_)
                                          (_%$%g131780131822%_
                                           _%$%hd131786131814%_)
                                          (_%$%g131781131823%_
                                           _%$%hd131783131804%_))
                                      (if (gx#stx-keyword? _%$%g131781131823%_)
                                          (_%__kont155952155953%_
                                           _%$%g131779131820%_
                                           _%$%g131780131822%_
                                           _%$%g131781131823%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g131768131793%_))))))
                                 (_%__match155978155979%_
                                  (lambda (_%$%e131782131800%_
                                           _%$%hd131783131804%_
                                           _%$%tl131784131807%_)
                                    (if (gx#stx-pair? _%$%tl131784131807%_)
                                        (let ((_%$%e131785131810%_
                                               (gx#syntax-e
                                                _%$%tl131784131807%_)))
                                          (let ((_%$%tl131787131817%_
                                                 (##cdr _%$%e131785131810%_))
                                                (_%$%hd131786131814%_
                                                 (##car _%$%e131785131810%_)))
                                            (_%__match155984155985%_
                                             _%$%e131782131800%_
                                             _%$%hd131783131804%_
                                             _%$%tl131784131807%_
                                             _%$%e131785131810%_
                                             _%$%hd131786131814%_
                                             _%$%tl131787131817%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g131768131793%_))))))
                            (if (gx#stx-pair? _%__stx155947155949%_)
                                (let ((_%$%e131772131847%_
                                       (gx#syntax-e _%__stx155947155949%_)))
                                  (let ((_%$%tl131774131854%_
                                         (##cdr _%$%e131772131847%_))
                                        (_%$%hd131773131851%_
                                         (##car _%$%e131772131847%_)))
                                    (if (gx#stx-datum? _%$%hd131773131851%_)
                                        (let ((_%$%e131775131857%_
                                               (gx#stx-e
                                                _%$%hd131773131851%_)))
                                          (if (equal? _%$%e131775131857%_
                                                      'interface:)
                                              (if (gx#stx-pair?
                                                   _%$%tl131774131854%_)
                                                  (let ((_%$%e131776131861%_
                                                         (gx#syntax-e
                                                          _%$%tl131774131854%_)))
                                                    (let ((_%$%tl131778131868%_
                                                           (##cdr _%$%e131776131861%_))
                                                          (_%$%hd131777131865%_
                                                           (##car _%$%e131776131861%_)))
                                                      (_%__kont155950155951%_
                                                       _%$%tl131778131868%_
                                                       _%$%hd131777131865%_)))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g131768131793%_)))
                                              (_%__match155978155979%_
                                               _%$%e131772131847%_
                                               _%$%hd131773131851%_
                                               _%$%tl131774131854%_)))
                                        (_%__match155978155979%_
                                         _%$%e131772131847%_
                                         _%$%hd131773131851%_
                                         _%$%tl131774131854%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g131768131793%_)))))))))
                 (_%generate-interface-method127938%_
                  (lambda (_%method-id131536%_
                           _%type-id131538%_
                           _%impl131539%_
                           _%rest131540%_)
                    (let* ((_%$%g131542131570%_
                            (lambda (_%$%g131543131566%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g131543131566%_)))
                           (_%$%g131541131753%_
                            (lambda (_%$%g131543131574%_)
                              (if (gx#stx-pair? _%$%g131543131574%_)
                                  (let ((_%$%e131547131577%_
                                         (gx#syntax-e _%$%g131543131574%_)))
                                    (let ((_%$%hd131548131581%_
                                           (##car _%$%e131547131577%_))
                                          (_%$%tl131549131584%_
                                           (##cdr _%$%e131547131577%_)))
                                      (if (gx#stx-pair? _%$%hd131548131581%_)
                                          (let ((_%$%e131550131587%_
                                                 (gx#syntax-e
                                                  _%$%hd131548131581%_)))
                                            (let ((_%$%hd131551131591%_
                                                   (##car _%$%e131550131587%_))
                                                  (_%$%tl131552131594%_
                                                   (##cdr _%$%e131550131587%_)))
                                              (if (gx#stx-pair/null?
                                                   _%$%tl131552131594%_)
                                                  (let ((_g160068_
                                                         (gx#syntax-split-splice
                                                          _%$%tl131552131594%_
                                                          '0)))
                                                    (begin
                                                      (let ((_g160069_
                                                             (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _g160068_)
                         (##values-length _g160068_)
                         1)))
                (if (not (##fx= _g160069_ 2))
                    (error "Context expects 2 values" _g160069_)))
              (let ((_%$%target131553131597%_ (##values-ref _g160068_ 0))
                    (_%$%tl131555131600%_ (##values-ref _g160068_ 1)))
                (if (gx#stx-null? _%$%tl131555131600%_)
                    (letrec ((_%$%loop131556131603%_
                              (lambda (_%$%hd131554131607%_
                                       _%$%rest131560131610%_)
                                (if (gx#stx-pair? _%$%hd131554131607%_)
                                    (let ((_%$%e131557131612%_
                                           (gx#syntax-e _%$%hd131554131607%_)))
                                      (let ((_%$%lp-hd131558131616%_
                                             (##car _%$%e131557131612%_))
                                            (_%$%lp-tl131559131619%_
                                             (##cdr _%$%e131557131612%_)))
                                        (let ((__tmp160070
                                               (cons _%$%lp-hd131558131616%_
                                                     _%$%rest131560131610%_)))
                                          (declare (not safe))
                                          (_%$%loop131556131603%_
                                           _%$%lp-tl131559131619%_
                                           __tmp160070))))
                                    (let ((_%$%rest131561131622%_
                                           (reverse _%$%rest131560131610%_)))
                                      (if (gx#stx-pair? _%$%tl131549131584%_)
                                          (let ((_%$%e131562131625%_
                                                 (gx#syntax-e
                                                  _%$%tl131549131584%_)))
                                            (let ((_%$%hd131563131629%_
                                                   (##car _%$%e131562131625%_))
                                                  (_%$%tl131564131632%_
                                                   (##cdr _%$%e131562131625%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl131564131632%_)
                                                  (let* ((_%info131661%_
                                                          (gx#syntax-local-value
                                                           _%$%hd131551131591%_))
                                                         (_%method-name131664%_
                                                          (gx#stx-e
                                                           _%method-id131536%_))
                                                         (_%template?131667%_
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (class-instance?
                                                             gerbil/core/contract~TypeInfo#template-interface-info::t
                                                             _%info131661%_)))
                                                         (_%method-sig131670%_
                                                          (if _%template?131667%_
                                                              (agetq _%method-name131664%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (let ((__obj157849 _%info131661%_))
                               (if (##structure-direct-instance-of?
                                    __obj157849
                                    'gerbil/core/contract~TypeInfo#template-interface-info::t)
                                   (##unchecked-structure-ref
                                    __obj157849
                                    '19
                                    '#f
                                    '#f)
                                   (class-slot-ref
                                    gerbil/core/contract~TypeInfo#template-interface-info::t
                                    __obj157849
                                    'method-signatures))))
                      (let ()
                        (declare (not safe))
                        (gerbil/core/contract~TypeInfo#interface-info-method-signature
                         _%info131661%_
                         _%method-name131664%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if _%method-sig131670%_
                                                        '#!void
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"unknown interface method"
                                                         _%stx127932%_
                                                         _%$%hd131551131591%_
                                                         _%method-id131536%_))
                                                    (let* ((_%$%g131675131690%_
                                                            (lambda (_%$%g131676131686%_)
                                                              (gx#raise-syntax-error
                                                               '#f
                                                               '"Bad syntax; invalid match target"
                                                               _%$%g131676131686%_)))
                                                           (_%$%g131674131749%_
                                                            (lambda (_%$%g131676131694%_)
                                                              (if (gx#stx-pair?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g131676131694%_)
                          (let ((_%$%e131679131697%_
                                 (gx#syntax-e _%$%g131676131694%_)))
                            (let ((_%$%hd131680131701%_
                                   (##car _%$%e131679131697%_))
                                  (_%$%tl131681131704%_
                                   (##cdr _%$%e131679131697%_)))
                              (if (gx#stx-pair? _%$%tl131681131704%_)
                                  (let ((_%$%e131682131707%_
                                         (gx#syntax-e _%$%tl131681131704%_)))
                                    (let ((_%$%hd131683131711%_
                                           (##car _%$%e131682131707%_))
                                          (_%$%tl131684131714%_
                                           (##cdr _%$%e131682131707%_)))
                                      (if (gx#stx-null? _%$%tl131684131714%_)
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'defmethod)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '@method~)
                                                            (cons _%$%hd131680131701%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd131563131629%_ '())))
              (cons _%$%hd131683131711%_
                    (foldr (lambda (_%$%g131740131743%_ _%$%g131741131746%_)
                             (cons _%$%g131740131743%_ _%$%g131741131746%_))
                           '()
                           _%$%rest131561131622%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g131675131690%_
                                             _%$%g131676131694%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g131675131690%_
                                     _%$%g131676131694%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g131675131690%_ _%$%g131676131694%_)))))
                   (__tmp160071
                    (list (let ()
                            (declare (not safe))
                            (_%generate-interface-method-name127939%_
                             _%info131661%_
                             _%method-id131536%_))
                          (let ()
                            (declare (not safe))
                            (_%generate-interface-method-implementation127940%_
                             _%type-id131538%_
                             _%method-id131536%_
                             _%impl131539%_
                             _%method-sig131670%_
                             _%info131661%_
                             _%template?131667%_)))))
              (declare (not safe))
              (_%$%g131674131749%_ __tmp160071)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g131542131570%_
                                                     _%$%g131543131574%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g131542131570%_
                                             _%$%g131543131574%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop131556131603%_ _%$%target131553131597%_ '())))
                    (let ()
                      (declare (not safe))
                      (_%$%g131542131570%_ _%$%g131543131574%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g131542131570%_
                                                     _%$%g131543131574%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g131542131570%_
                                             _%$%g131543131574%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g131542131570%_
                                     _%$%g131543131574%_)))))
                           (__tmp160072
                            (list (let ()
                                    (declare (not safe))
                                    (_%interface-declaration127937%_
                                     _%rest131540%_))
                                  _%type-id131538%_)))
                      (declare (not safe))
                      (_%$%g131541131753%_ __tmp160072))))
                 (_%generate-interface-method-name127939%_
                  (lambda (_%info131532%_ _%method-id131534%_)
                    (gx#stx-identifier
                     _%method-id131534%_
                     (let ((__obj157850 _%info131532%_))
                       (if (##structure-direct-instance-of?
                            __obj157850
                            'gerbil/core/contract~TypeInfo#interface-info::t)
                           (##unchecked-structure-ref __obj157850 '5 '#f '#f)
                           (class-slot-ref
                            gerbil/core/contract~TypeInfo#interface-info::t
                            __obj157850
                            'namespace)))
                     '"::"
                     _%method-id131534%_)))
                 (_%generate-interface-method-implementation127940%_
                  (lambda (_%type-id130948%_
                           _%method-id130950%_
                           _%impl130951%_
                           _%method-sig130952%_
                           _%info130953%_
                           _%template?130954%_)
                    (let* ((_%__stx155987155989%_ _%impl130951%_)
                           (_%$%g130957130986%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx155987155989%_))))
                      (let ((_%__kont155990155991%_
                             (lambda (_%$%g130959131223%_
                                      _%$%g130960131225%_
                                      _%$%g130961131226%_
                                      _%$%g130962131227%_)
                               (let* ((_%$%g131252131264%_
                                       (lambda (_%$%g131253131260%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g131253131260%_)))
                                      (_%$%g131251131524%_
                                       (lambda (_%$%g131253131268%_)
                                         (if (gx#stx-pair? _%$%g131253131268%_)
                                             (let ((_%$%e131256131271%_
                                                    (gx#syntax-e
                                                     _%$%g131253131268%_)))
                                               (let ((_%$%hd131257131275%_
                                                      (##car _%$%e131256131271%_))
                                                     (_%$%tl131258131278%_
                                                      (##cdr _%$%e131256131271%_)))
                                                 (let* ((_%$%g131297131305%_
                                                         (lambda (_%$%g131298131301%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g131298131301%_)))
                                                        (_%$%g131296131520%_
                                                         (lambda (_%$%g131298131309%_)
                                                           (let* ((_%$%g131325131333%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g131326131329%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g131326131329%_)))
                          (_%$%g131324131516%_
                           (lambda (_%$%g131326131337%_)
                             (let* ((_%$%g131353131361%_
                                     (lambda (_%$%g131354131357%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g131354131357%_)))
                                    (_%$%g131352131512%_
                                     (lambda (_%$%g131354131365%_)
                                       (let* ((_%$%g131381131398%_
                                               (lambda (_%$%g131382131394%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g131382131394%_)))
                                              (_%$%g131380131500%_
                                               (lambda (_%$%g131382131402%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g131382131402%_)
                                                     (let ((_g160073_
                                                            (gx#syntax-split-splice
                                                             _%$%g131382131402%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g160074_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g160073_)
                            (##values-length _g160073_)
                            1)))
                   (if (not (##fx= _g160074_ 2))
                       (error "Context expects 2 values" _g160074_)))
                 (let ((_%$%target131384131405%_ (##values-ref _g160073_ 0))
                       (_%$%tl131386131408%_ (##values-ref _g160073_ 1)))
                   (if (gx#stx-null? _%$%tl131386131408%_)
                       (letrec ((_%$%loop131387131411%_
                                 (lambda (_%$%hd131385131415%_
                                          _%$%body131391131418%_)
                                   (if (gx#stx-pair? _%$%hd131385131415%_)
                                       (let ((_%$%e131388131420%_
                                              (gx#syntax-e
                                               _%$%hd131385131415%_)))
                                         (let ((_%$%lp-hd131389131424%_
                                                (##car _%$%e131388131420%_))
                                               (_%$%lp-tl131390131427%_
                                                (##cdr _%$%e131388131420%_)))
                                           (let ((__tmp160075
                                                  (cons _%$%lp-hd131389131424%_
                                                        _%$%body131391131418%_)))
                                             (declare (not safe))
                                             (_%$%loop131387131411%_
                                              _%$%lp-tl131390131427%_
                                              __tmp160075))))
                                       (let* ((_%$%body131392131430%_
                                               (reverse _%$%body131391131418%_))
                                              (_%$%g131450131458%_
                                               (lambda (_%$%g131451131454%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g131451131454%_)))
                                              (_%$%g131449131480%_
                                               (lambda (_%$%g131451131462%_)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'lambda/c)
                                                       (cons _%$%tl131258131278%_
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'begin-annotation)
                                 (cons (cons (gx#datum->syntax '#f '@return)
                                             (cons _%$%g131354131365%_ '()))
                                       (cons _%$%g131451131462%_ '())))
                           '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (__tmp160076
                                               (if (let ()
                                                     (declare (not safe))
                                                     (|gerbil/core/contract~TypeCast[1]#result-predicate|
                                                      _%$%g131326131337%_))
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'with-method-result)
                                                         (cons _%$%g131298131309%_
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'with-entry-preconditions)
                                   (cons _%$%g131298131309%_
                                         (cons _%$%tl131258131278%_
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'let)
                                                           (cons '()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (foldr (lambda (_%$%g131483131486%_
                                         _%$%g131484131489%_)
                                  (cons _%$%g131483131486%_
                                        _%$%g131484131489%_))
                                '()
                                _%$%body131392131430%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()))))
                             '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'with-entry-preconditions)
                                                         (cons _%$%g131298131309%_
                                                               (cons _%$%tl131258131278%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons (cons (gx#datum->syntax '#f 'let)
                                         (cons '()
                                               (foldr (lambda (_%$%g131491131494%_
                                                               _%$%g131492131497%_)
                                                        (cons _%$%g131491131494%_
                                                              _%$%g131492131497%_))
                                                      '()
                                                      _%$%body131392131430%_)))
                                   '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (declare (not safe))
                                         (_%$%g131449131480%_ __tmp160076))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop131387131411%_
                            _%$%target131384131405%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g131381131398%_ _%$%g131382131402%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g131381131398%_
                                                        _%$%g131382131402%_)))))
                                              (__tmp160077
                                               (let ((__tmp160078
                                                      (foldr (lambda (_%$%g131503131506%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g131504131509%_)
                       (cons _%$%g131503131506%_ _%$%g131504131509%_))
                     '()
                     _%$%g130959131223%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%method-body127944%_
                                                  _%$%hd131257131275%_
                                                  __tmp160078
                                                  '#t))))
                                         (declare (not safe))
                                         (_%$%g131380131500%_ __tmp160077))))
                                    (__tmp160079
                                     (let ()
                                       (declare (not safe))
                                       (|gerbil/core/contract~TypeCast[1]#resolve-return-type->type-descriptor|
                                        _%stx127932%_
                                        _%$%g131326131337%_))))
                               (declare (not safe))
                               (_%$%g131352131512%_ __tmp160079))))
                          (__tmp160080
                           (gx#syntax-local-introduce
                            (cadr _%method-sig130952%_))))
                     (declare (not safe))
                     (_%$%g131324131516%_ __tmp160080))))
                (__tmp160081
                 (list-ref
                  (let ((__obj157851 _%info130953%_))
                    (if (##structure-direct-instance-of?
                         __obj157851
                         'gerbil/core/contract~TypeInfo#interface-info::t)
                        (##unchecked-structure-ref __obj157851 '14 '#f '#f)
                        (class-slot-ref
                         gerbil/core/contract~TypeInfo#interface-info::t
                         __obj157851
                         'implementation-methods)))
                  (fx- (let ((__tmp160082 (gx#stx-e _%method-id130950%_)))
                         (declare (not safe))
                         (gerbil/core/contract~TypeInfo#interface-info-method-offset
                          _%info130953%_
                          __tmp160082))
                       '2))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g131296131520%_
                                                    __tmp160081))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g131252131264%_
                                                _%$%g131253131268%_)))))
                                      (__tmp160083
                                       (let ((__tmp160084
                                              (car _%method-sig130952%_)))
                                         (declare (not safe))
                                         (_%generate-interface-lambda-head127941%_
                                          _%$%g130961131226%_
                                          _%$%g130960131225%_
                                          _%type-id130948%_
                                          _%method-id130950%_
                                          __tmp160084))))
                                 (declare (not safe))
                                 (_%$%g131251131524%_ __tmp160083))))
                            (_%__kont155994155995%_
                             (lambda ()
                               (let* ((_%index130997%_
                                       (fx- (let ((__tmp160085
                                                   (gx#stx-e
                                                    _%method-id130950%_)))
                                              (declare (not safe))
                                              (gerbil/core/contract~TypeInfo#interface-info-method-offset
                                               _%info130953%_
                                               __tmp160085))
                                            '2))
                                      (_%$%g131000131032%_
                                       (lambda (_%$%g131001131028%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g131001131028%_)))
                                      (_%$%g130999131150%_
                                       (lambda (_%$%g131001131036%_)
                                         (if (gx#stx-pair? _%$%g131001131036%_)
                                             (let ((_%$%e131006131039%_
                                                    (gx#syntax-e
                                                     _%$%g131001131036%_)))
                                               (let ((_%$%hd131007131043%_
                                                      (##car _%$%e131006131039%_))
                                                     (_%$%tl131008131046%_
                                                      (##cdr _%$%e131006131039%_)))
                                                 (if (gx#stx-pair?
                                                      _%$%tl131008131046%_)
                                                     (let ((_%$%e131009131049%_
                                                            (gx#syntax-e
                                                             _%$%tl131008131046%_)))
                                                       (let ((_%$%hd131010131053%_
                                                              (##car _%$%e131009131049%_))
                                                             (_%$%tl131011131056%_
                                                              (##cdr _%$%e131009131049%_)))
                                                         (if (gx#stx-pair/null?
                                                              _%$%hd131010131053%_)
                                                             (let ((_g160086_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-split-splice _%$%hd131010131053%_ '0)))
                       (begin
                         (let ((_g160087_
                                (if (##values? _g160086_)
                                    (##values-length _g160086_)
                                    1)))
                           (if (not (##fx= _g160087_ 2))
                               (error "Context expects 2 values" _g160087_)))
                         (let ((_%$%target131012131059%_
                                (##values-ref _g160086_ 0))
                               (_%$%tl131014131062%_
                                (##values-ref _g160086_ 1)))
                           (if (gx#stx-null? _%$%tl131014131062%_)
                               (letrec ((_%$%loop131015131065%_
                                         (lambda (_%$%hd131013131069%_
                                                  _%$%signature131019131072%_)
                                           (if (gx#stx-pair?
                                                _%$%hd131013131069%_)
                                               (let ((_%$%e131016131074%_
                                                      (gx#syntax-e
                                                       _%$%hd131013131069%_)))
                                                 (let ((_%$%lp-hd131017131078%_
                                                        (##car _%$%e131016131074%_))
                                                       (_%$%lp-tl131018131081%_
                                                        (##cdr _%$%e131016131074%_)))
                                                   (let ((__tmp160088
                                                          (cons _%$%lp-hd131017131078%_
                                                                _%$%signature131019131072%_)))
                                                     (declare (not safe))
                                                     (_%$%loop131015131065%_
                                                      _%$%lp-tl131018131081%_
                                                      __tmp160088))))
                                               (let ((_%$%signature131020131084%_
                                                      (reverse _%$%signature131019131072%_)))
                                                 (if (gx#stx-pair?
                                                      _%$%tl131011131056%_)
                                                     (let ((_%$%e131021131087%_
                                                            (gx#syntax-e
                                                             _%$%tl131011131056%_)))
                                                       (let ((_%$%hd131022131091%_
                                                              (##car _%$%e131021131087%_))
                                                             (_%$%tl131023131094%_
                                                              (##cdr _%$%e131021131087%_)))
                                                         (if (gx#stx-pair?
                                                              _%$%tl131023131094%_)
                                                             (let ((_%$%e131024131097%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%tl131023131094%_)))
                       (let ((_%$%hd131025131101%_ (##car _%$%e131024131097%_))
                             (_%$%tl131026131104%_
                              (##cdr _%$%e131024131097%_)))
                         (if (gx#stx-null? _%$%tl131026131104%_)
                             (cons (gx#datum->syntax '#f 'begin-annotation)
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                '@interface-implementation)
                                               (cons _%$%hd131007131043%_
                                                     (cons _%$%hd131022131091%_
                                                           (foldr (lambda (_%$%g131141131144%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%$%g131142131147%_)
                            (cons _%$%g131141131144%_ _%$%g131142131147%_))
                          '()
                          _%$%signature131020131084%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (cons _%$%hd131025131101%_ '())))
                             (let ()
                               (declare (not safe))
                               (_%$%g131000131032%_ _%$%g131001131036%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g131000131032%_ _%$%g131001131036%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g131000131032%_
                                                        _%$%g131001131036%_))))))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop131015131065%_
                                    _%$%target131012131059%_
                                    '())))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g131000131032%_ _%$%g131001131036%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%g131000131032%_ _%$%g131001131036%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g131000131032%_
                                                        _%$%g131001131036%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g131000131032%_
                                                _%$%g131001131036%_)))))
                                      (__tmp160089
                                       (list (gx#core-quote-syntax
                                              (list-ref
                                               (let ((__obj157852
                                                      _%info130953%_))
                                                 (if (##structure-direct-instance-of?
                                                      __obj157852
                                                      'gerbil/core/contract~TypeInfo#interface-info::t)
                                                     (##unchecked-structure-ref
                                                      __obj157852
                                                      '14
                                                      '#f
                                                      '#f)
                                                     (class-slot-ref
                                                      gerbil/core/contract~TypeInfo#interface-info::t
                                                      __obj157852
                                                      'implementation-methods)))
                                               _%index130997%_))
                                             (if (or _%template?130954%_
                                                     (pair? (cddr _%method-sig130952%_)))
                                                 (cons (let ((__obj157853
                                                              (##structure
                                                               gerbil/core/contract~TypeInfo#lambda-type-info::t
                                                               '#f)))
                                                         (##unchecked-structure-set!
                                                          __obj157853
                                                          (cons (let ((__tmp160091
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (cons (gx#genident 'self)
                                     (car _%method-sig130952%_)))
                              (__tmp160090 (cadr _%method-sig130952%_)))
                          (declare (not safe))
                          (|gerbil/core/contract~Interface[1]#procedure-arm__0|
                           __tmp160091
                           __tmp160090))
                        '())
                  '1
                  '#f
                  '#f)
                 __obj157853)
               '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())
                                             (let ()
                                               (declare (not safe))
                                               (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                                _%stx127932%_
                                                _%type-id130948%_))
                                             _%impl130951%_)))
                                 (declare (not safe))
                                 (_%$%g130999131150%_ __tmp160089)))))
                        (let ((_%__match156022156023%_
                               (lambda (_%$%e130963131165%_
                                        _%$%hd130964131169%_
                                        _%$%tl130965131172%_
                                        _%$%e130966131175%_
                                        _%$%hd130967131179%_
                                        _%$%tl130968131182%_
                                        _%$%e130969131185%_
                                        _%$%hd130970131189%_
                                        _%$%tl130971131192%_
                                        _%__splice155992155993%_
                                        _%$%target130972131195%_
                                        _%$%tl130974131198%_)
                                 (letrec ((_%$%loop130975131201%_
                                           (lambda (_%$%hd130973131205%_
                                                    _%$%body130979131208%_)
                                             (if (gx#stx-pair?
                                                  _%$%hd130973131205%_)
                                                 (let ((_%$%e130976131210%_
                                                        (gx#syntax-e
                                                         _%$%hd130973131205%_)))
                                                   (let ((_%$%lp-tl130978131217%_
                                                          (##cdr _%$%e130976131210%_))
                                                         (_%$%lp-hd130977131214%_
                                                          (##car _%$%e130976131210%_)))
                                                     (let ((__tmp160092
                                                            (cons _%$%lp-hd130977131214%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%body130979131208%_)))
               (declare (not safe))
               (_%$%loop130975131201%_ _%$%lp-tl130978131217%_ __tmp160092))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%body130980131220%_
                                                        (reverse _%$%body130979131208%_)))
                                                   (let ((_%$%g130959131223%_
                                                          _%$%body130980131220%_)
                                                         (_%$%g130960131225%_
                                                          _%$%tl130971131192%_)
                                                         (_%$%g130961131226%_
                                                          _%$%hd130970131189%_)
                                                         (_%$%g130962131227%_
                                                          _%$%hd130964131169%_))
                                                     (if (and (gx#identifier?
                                                               _%$%g130962131227%_)
                                                              (or (gx#free-identifier=?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g130962131227%_
                           (gx#datum->syntax '#f 'lambda/c))
                          (gx#free-identifier=?
                           _%$%g130962131227%_
                           (gx#datum->syntax '#f 'lambda)))
                      (let ()
                        (declare (not safe))
                        (_%method-receiver?127942%_ _%$%g130961131226%_)))
                 (_%__kont155990155991%_
                  _%$%g130959131223%_
                  _%$%g130960131225%_
                  _%$%g130961131226%_
                  _%$%g130962131227%_)
                 (_%__kont155994155995%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop130975131201%_
                                      _%$%target130972131195%_
                                      '()))))))
                          (if (gx#stx-pair? _%__stx155987155989%_)
                              (let ((_%$%e130963131165%_
                                     (gx#syntax-e _%__stx155987155989%_)))
                                (let ((_%$%tl130965131172%_
                                       (##cdr _%$%e130963131165%_))
                                      (_%$%hd130964131169%_
                                       (##car _%$%e130963131165%_)))
                                  (if (gx#stx-pair? _%$%tl130965131172%_)
                                      (let ((_%$%e130966131175%_
                                             (gx#syntax-e
                                              _%$%tl130965131172%_)))
                                        (let ((_%$%tl130968131182%_
                                               (##cdr _%$%e130966131175%_))
                                              (_%$%hd130967131179%_
                                               (##car _%$%e130966131175%_)))
                                          (if (gx#stx-pair?
                                               _%$%hd130967131179%_)
                                              (let ((_%$%e130969131185%_
                                                     (gx#syntax-e
                                                      _%$%hd130967131179%_)))
                                                (let ((_%$%tl130971131192%_
                                                       (##cdr _%$%e130969131185%_))
                                                      (_%$%hd130970131189%_
                                                       (##car _%$%e130969131185%_)))
                                                  (if (gx#stx-pair/null?
                                                       _%$%tl130968131182%_)
                                                      (let ((_%__splice155992155993%_
                                                             (gx#syntax-split-splice->vector
                                                              _%$%tl130968131182%_
                                                              '0)))
                                                        (let ((_%$%tl130974131198%_
                                                               (##vector-ref
                                                                _%__splice155992155993%_
                                                                '1))
                                                              (_%$%target130972131195%_
                                                               (##vector-ref
                                                                _%__splice155992155993%_
                                                                '0)))
                                                          (if (gx#stx-null?
                                                               _%$%tl130974131198%_)
                                                              (_%__match156022156023%_
                                                               _%$%e130963131165%_
                                                               _%$%hd130964131169%_
                                                               _%$%tl130965131172%_
                                                               _%$%e130966131175%_
                                                               _%$%hd130967131179%_
                                                               _%$%tl130968131182%_
                                                               _%$%e130969131185%_
                                                               _%$%hd130970131189%_
                                                               _%$%tl130971131192%_
                                                               _%__splice155992155993%_
                                                               _%$%target130972131195%_
                                                               _%$%tl130974131198%_)
                                                              (_%__kont155994155995%_))))
                                                      (_%__kont155994155995%_))))
                                              (_%__kont155994155995%_))))
                                      (_%__kont155994155995%_))))
                              (_%__kont155994155995%_)))))))
                 (_%generate-interface-lambda-head127941%_
                  (lambda (_%self130928%_
                           _%args130930%_
                           _%type-id130931%_
                           _%method-id130932%_
                           _%sig130933%_)
                    (let* ((_%receiver130935%_
                            (let ()
                              (declare (not safe))
                              (_%lambda-receiver127945%_ _%self130928%_)))
                           (_g160093_
                            (let ()
                              (declare (not safe))
                              (_%lambda-signature-explode127946%_
                               _%sig130933%_))))
                      (begin
                        (let ((_g160094_
                               (if (##values? _g160093_)
                                   (##values-length _g160093_)
                                   1)))
                          (if (not (##fx= _g160094_ 3))
                              (error "Context expects 3 values" _g160094_)))
                        (let ((_%positionals130938%_
                               (##values-ref _g160093_ 0))
                              (_%keywords130940%_ (##values-ref _g160093_ 1))
                              (_%tail130941%_ (##values-ref _g160093_ 2)))
                          (let ((_%head130943%_
                                 (let ()
                                   (declare (not safe))
                                   (_%lambda-head127951%_
                                    _%self130928%_
                                    _%args130930%_
                                    _%positionals130938%_
                                    _%keywords130940%_
                                    _%tail130941%_
                                    _%type-id130931%_))))
                            (cons _%receiver130935%_ _%head130943%_)))))))
                 (_%method-receiver?127942%_
                  (lambda (_%self130824%_)
                    (let* ((_%__stx156025156027%_ _%self130824%_)
                           (_%$%g130828130847%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx156025156027%_))))
                      (let ((_%__kont156028156029%_
                             (lambda (_%$%g130830130895%_
                                      _%$%g130831130897%_
                                      _%$%g130832130898%_)
                               (if (gx#identifier? _%$%g130832130898%_)
                                   (if (gx#identifier? _%$%g130831130897%_)
                                       (let ((_%$e130916%_
                                              (gx#free-identifier=?
                                               _%$%g130831130897%_
                                               (gx#datum->syntax '#f ':))))
                                         (if _%$e130916%_
                                             _%$e130916%_
                                             (let ((_%$e130920%_
                                                    (gx#free-identifier=?
                                                     _%$%g130831130897%_
                                                     (gx#datum->syntax
                                                      '#f
                                                      ':-))))
                                               (if _%$e130920%_
                                                   _%$e130920%_
                                                   (gx#free-identifier=?
                                                    _%$%g130831130897%_
                                                    (gx#datum->syntax
                                                     '#f
                                                     '::-))))))
                                       '#f)
                                   '#f)))
                            (_%__kont156030156031%_
                             (lambda () (gx#identifier? _%self130824%_))))
                        (if (gx#stx-pair? _%__stx156025156027%_)
                            (let ((_%$%e130833130865%_
                                   (gx#syntax-e _%__stx156025156027%_)))
                              (let ((_%$%tl130835130872%_
                                     (##cdr _%$%e130833130865%_))
                                    (_%$%hd130834130869%_
                                     (##car _%$%e130833130865%_)))
                                (if (gx#stx-pair? _%$%tl130835130872%_)
                                    (let ((_%$%e130836130875%_
                                           (gx#syntax-e _%$%tl130835130872%_)))
                                      (let ((_%$%tl130838130882%_
                                             (##cdr _%$%e130836130875%_))
                                            (_%$%hd130837130879%_
                                             (##car _%$%e130836130875%_)))
                                        (if (gx#stx-pair? _%$%tl130838130882%_)
                                            (let ((_%$%e130839130885%_
                                                   (gx#syntax-e
                                                    _%$%tl130838130882%_)))
                                              (let ((_%$%tl130841130892%_
                                                     (##cdr _%$%e130839130885%_))
                                                    (_%$%hd130840130889%_
                                                     (##car _%$%e130839130885%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl130841130892%_)
                                                    (_%__kont156028156029%_
                                                     _%$%hd130840130889%_
                                                     _%$%hd130837130879%_
                                                     _%$%hd130834130869%_)
                                                    (_%__kont156030156031%_))))
                                            (_%__kont156030156031%_))))
                                    (_%__kont156030156031%_))))
                            (_%__kont156030156031%_))))))
                 (_%method-receiver127943%_
                  (lambda (_%self130736%_ _%type-id130738%_)
                    (if (gx#identifier? _%self130736%_)
                        (cons _%self130736%_
                              (cons '::- (cons _%type-id130738%_ '())))
                        (let* ((_%$%g130740130759%_
                                (lambda (_%$%g130741130755%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g130741130755%_)))
                               (_%$%g130739130820%_
                                (lambda (_%$%g130741130763%_)
                                  (if (gx#stx-pair? _%$%g130741130763%_)
                                      (let ((_%$%e130745130766%_
                                             (gx#syntax-e
                                              _%$%g130741130763%_)))
                                        (let ((_%$%hd130746130770%_
                                               (##car _%$%e130745130766%_))
                                              (_%$%tl130747130773%_
                                               (##cdr _%$%e130745130766%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl130747130773%_)
                                              (let ((_%$%e130748130776%_
                                                     (gx#syntax-e
                                                      _%$%tl130747130773%_)))
                                                (let ((_%$%hd130749130780%_
                                                       (##car _%$%e130748130776%_))
                                                      (_%$%tl130750130783%_
                                                       (##cdr _%$%e130748130776%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl130750130783%_)
                                                      (let ((_%$%e130751130786%_
                                                             (gx#syntax-e
                                                              _%$%tl130750130783%_)))
                                                        (let ((_%$%hd130752130790%_
                                                               (##car _%$%e130751130786%_))
                                                              (_%$%tl130753130793%_
                                                               (##cdr _%$%e130751130786%_)))
                                                          (if (gx#stx-null?
                                                               _%$%tl130753130793%_)
                                                              (if (eq? (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 (declare (not safe))
                                 (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                  _%stx127932%_
                                  _%$%hd130752130790%_))
                               (let ()
                                 (declare (not safe))
                                 (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                  _%stx127932%_
                                  _%type-id130738%_)))
                          (if (or (gx#free-identifier=?
                                   _%$%hd130749130780%_
                                   (gx#datum->syntax '#f ':))
                                  (gx#free-identifier=?
                                   _%$%hd130749130780%_
                                   (gx#datum->syntax '#f '::-)))
                              (cons _%$%hd130746130770%_
                                    (cons '::- (cons _%type-id130738%_ '())))
                              (cons _%$%hd130746130770%_
                                    (cons ':- (cons _%type-id130738%_ '()))))
                          (gx#raise-syntax-error
                           '#f
                           '"unexpected self type"
                           _%stx127932%_
                           _%self130736%_
                           _%type-id130738%_))
                      (let ()
                        (declare (not safe))
                        (_%$%g130740130759%_ _%$%g130741130763%_)))))
              (let ()
                (declare (not safe))
                (_%$%g130740130759%_ _%$%g130741130763%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g130740130759%_
                                                 _%$%g130741130763%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g130740130759%_
                                         _%$%g130741130763%_))))))
                          (declare (not safe))
                          (_%$%g130739130820%_ _%self130736%_)))))
                 (_%method-body127944%_
                  (lambda (_%receiver130521%_
                           _%body130523%_
                           _%interface?130524%_)
                    (let* ((_%$%g130526130534%_
                            (lambda (_%$%g130527130530%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g130527130530%_)))
                           (_%$%g130525130732%_
                            (lambda (_%$%g130527130538%_)
                              (let* ((_%__stx156055156057%_ _%body130523%_)
                                     (_%$%g130554130588%_
                                      (lambda ()
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%__stx156055156057%_))))
                                (let ((_%__kont156058156059%_
                                       (lambda (_%$%g130556130701%_
                                                _%$%g130557130703%_)
                                         (if _%interface?130524%_
                                             (gx#raise-syntax-error
                                              '#f
                                              '"unexpected return type"
                                              _%stx127932%_
                                              _%$%g130557130703%_)
                                             (cons (gx#datum->syntax '#f '=>)
                                                   (cons _%$%g130557130703%_
                                                         (cons (gx#stx-wrap-source
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'with-receiver)
                              (cons _%$%g130527130538%_
                                    (foldr (lambda (_%$%g130719130722%_
                                                    _%$%g130720130725%_)
                                             (cons _%$%g130719130722%_
                                                   _%$%g130720130725%_))
                                           '()
                                           _%$%g130556130701%_)))
                        (gx#stx-source _%stx127932%_))
                       '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (_%__kont156062156063%_
                                       (lambda (_%$%g130573130623%_)
                                         (cons (gx#stx-wrap-source
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'with-receiver)
                                                      (cons _%$%g130527130538%_
                                                            (foldr (lambda (_%$%g130637130640%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    _%$%g130638130643%_)
                             (cons _%$%g130637130640%_ _%$%g130638130643%_))
                           '()
                           _%$%g130573130623%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (gx#stx-source _%stx127932%_))
                                               '()))))
                                  (let* ((_%__match156098156099%_
                                          (lambda (_%__splice156064156065%_
                                                   _%$%target130574130595%_
                                                   _%$%tl130576130598%_)
                                            (letrec ((_%$%loop130577130601%_
                                                      (lambda (_%$%hd130575130605%_
                                                               _%$%body130581130608%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd130575130605%_)
                                                            (let ((_%$%e130578130610%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd130575130605%_)))
                      (let ((_%$%lp-tl130580130617%_
                             (##cdr _%$%e130578130610%_))
                            (_%$%lp-hd130579130614%_
                             (##car _%$%e130578130610%_)))
                        (let ((__tmp160095
                               (cons _%$%lp-hd130579130614%_
                                     _%$%body130581130608%_)))
                          (declare (not safe))
                          (_%$%loop130577130601%_
                           _%$%lp-tl130580130617%_
                           __tmp160095))))
                    (let ((_%$%body130582130620%_
                           (reverse _%$%body130581130608%_)))
                      (declare (not safe))
                      (_%__kont156062156063%_ _%$%body130582130620%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop130577130601%_
                                                 _%$%target130574130595%_
                                                 '())))))
                                         (_%$%g130553130646%_
                                          (lambda ()
                                            (if (gx#stx-pair/null?
                                                 _%__stx156055156057%_)
                                                (let ((_%__splice156064156065%_
                                                       (gx#syntax-split-splice->vector
                                                        _%__stx156055156057%_
                                                        '0)))
                                                  (let ((_%$%tl130576130598%_
                                                         (##vector-ref
                                                          _%__splice156064156065%_
                                                          '1))
                                                        (_%$%target130574130595%_
                                                         (##vector-ref
                                                          _%__splice156064156065%_
                                                          '0)))
                                                    (if (gx#stx-null?
                                                         _%$%tl130576130598%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%__match156098156099%_
                                                           _%__splice156064156065%_
                                                           _%$%target130574130595%_
                                                           _%$%tl130576130598%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g130554130588%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g130554130588%_)))))
                                         (_%__match156090156091%_
                                          (lambda (_%$%e130558130653%_
                                                   _%$%hd130559130657%_
                                                   _%$%tl130560130660%_
                                                   _%$%e130561130663%_
                                                   _%$%hd130562130667%_
                                                   _%$%tl130563130670%_
                                                   _%__splice156060156061%_
                                                   _%$%target130564130673%_
                                                   _%$%tl130566130676%_)
                                            (letrec ((_%$%loop130567130679%_
                                                      (lambda (_%$%hd130565130683%_
                                                               _%$%body130571130686%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd130565130683%_)
                                                            (let ((_%$%e130568130688%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd130565130683%_)))
                      (let ((_%$%lp-tl130570130695%_
                             (##cdr _%$%e130568130688%_))
                            (_%$%lp-hd130569130692%_
                             (##car _%$%e130568130688%_)))
                        (let ((__tmp160096
                               (cons _%$%lp-hd130569130692%_
                                     _%$%body130571130686%_)))
                          (declare (not safe))
                          (_%$%loop130567130679%_
                           _%$%lp-tl130570130695%_
                           __tmp160096))))
                    (let ((_%$%body130572130698%_
                           (reverse _%$%body130571130686%_)))
                      (declare (not safe))
                      (_%__kont156058156059%_
                       _%$%body130572130698%_
                       _%$%hd130562130667%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop130567130679%_
                                                 _%$%target130564130673%_
                                                 '()))))))
                                    (if (gx#stx-pair? _%__stx156055156057%_)
                                        (let ((_%$%e130558130653%_
                                               (gx#syntax-e
                                                _%__stx156055156057%_)))
                                          (let ((_%$%tl130560130660%_
                                                 (##cdr _%$%e130558130653%_))
                                                (_%$%hd130559130657%_
                                                 (##car _%$%e130558130653%_)))
                                            (if (gx#identifier?
                                                 _%$%hd130559130657%_)
                                                (if (gx#free-identifier=?
                                                     |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g160097_|
                                                     _%$%hd130559130657%_)
                                                    (if (gx#stx-pair?
                                                         _%$%tl130560130660%_)
                                                        (let ((_%$%e130561130663%_
                                                               (gx#syntax-e
                                                                _%$%tl130560130660%_)))
                                                          (let ((_%$%tl130563130670%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%e130561130663%_))
                        (_%$%hd130562130667%_ (##car _%$%e130561130663%_)))
                    (if (gx#stx-pair/null? _%$%tl130563130670%_)
                        (let ((_%__splice156060156061%_
                               (gx#syntax-split-splice->vector
                                _%$%tl130563130670%_
                                '0)))
                          (let ((_%$%tl130566130676%_
                                 (##vector-ref _%__splice156060156061%_ '1))
                                (_%$%target130564130673%_
                                 (##vector-ref _%__splice156060156061%_ '0)))
                            (if (gx#stx-null? _%$%tl130566130676%_)
                                (let ()
                                  (declare (not safe))
                                  (_%__match156090156091%_
                                   _%$%e130558130653%_
                                   _%$%hd130559130657%_
                                   _%$%tl130560130660%_
                                   _%$%e130561130663%_
                                   _%$%hd130562130667%_
                                   _%$%tl130563130670%_
                                   _%__splice156060156061%_
                                   _%$%target130564130673%_
                                   _%$%tl130566130676%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g130553130646%_)))))
                        (let () (declare (not safe)) (_%$%g130553130646%_)))))
                (let () (declare (not safe)) (_%$%g130553130646%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g130553130646%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g130553130646%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g130553130646%_)))))))))
                      (declare (not safe))
                      (_%$%g130525130732%_ _%receiver130521%_))))
                 (_%lambda-receiver127945%_
                  (lambda (_%self130518%_)
                    (if (gx#identifier? _%self130518%_)
                        _%self130518%_
                        (gx#stx-car _%self130518%_))))
                 (_%lambda-signature-explode127946%_
                  (lambda (_%sig130411%_)
                    (let _%loop130414%_ ((_%rest130417%_ _%sig130411%_)
                                         (_%args130419%_ '())
                                         (_%kws130420%_ '()))
                      (let* ((_%$%rest130421130436%_ _%rest130417%_)
                             (_%$%E130425130442%_
                              (lambda ()
                                (error '"No clause matching"
                                       _%$%rest130421130436%_
                                       '([(? keyword? key) hd . rest])
                                       '([hd . rest])
                                       '(tail))
                                (void))))
                        (let ((_%$%K130430130493%_
                               (lambda (_%rest130488%_
                                        _%hd130490%_
                                        _%key130491%_)
                                 (let ((__tmp160098
                                        (cons (let ()
                                                (declare (not safe))
                                                (_%argument-type127947%_
                                                 _%hd130490%_))
                                              (cons _%key130491%_
                                                    _%kws130420%_))))
                                   (declare (not safe))
                                   (_%loop130414%_
                                    _%rest130488%_
                                    _%args130419%_
                                    __tmp160098))))
                              (_%$%K130427130468%_
                               (lambda (_%rest130464%_ _%hd130466%_)
                                 (let ((__tmp160099
                                        (cons (let ()
                                                (declare (not safe))
                                                (_%argument-type127947%_
                                                 _%hd130466%_))
                                              _%args130419%_)))
                                   (declare (not safe))
                                   (_%loop130414%_
                                    _%rest130464%_
                                    __tmp160099
                                    _%kws130420%_))))
                              (_%$%K130426130451%_
                               (lambda (_%tail130448%_)
                                 (values (reverse! _%args130419%_)
                                         (reverse! _%kws130420%_)
                                         (gx#stx-e _%tail130448%_)))))
                          (if (pair? _%$%rest130421130436%_)
                              (let ((_%$%tl130432130500%_
                                     (##cdr _%$%rest130421130436%_))
                                    (_%$%hd130431130497%_
                                     (##car _%$%rest130421130436%_)))
                                (if (keyword? _%$%hd130431130497%_)
                                    (if (pair? _%$%tl130432130500%_)
                                        (let ((_%$%tl130434130509%_
                                               (##cdr _%$%tl130432130500%_))
                                              (_%$%hd130433130506%_
                                               (##car _%$%tl130432130500%_)))
                                          (let ((_%key130503%_
                                                 _%$%hd130431130497%_)
                                                (_%hd130512%_
                                                 _%$%hd130433130506%_)
                                                (_%rest130515%_
                                                 _%$%tl130434130509%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K130430130493%_
                                               _%rest130515%_
                                               _%hd130512%_
                                               _%key130503%_))))
                                        (let ((_%hd130478%_
                                               _%$%hd130431130497%_)
                                              (_%rest130481%_
                                               _%$%tl130432130500%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K130427130468%_
                                             _%rest130481%_
                                             _%hd130478%_))))
                                    (let ((_%hd130478%_ _%$%hd130431130497%_)
                                          (_%rest130481%_
                                           _%$%tl130432130500%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K130427130468%_
                                         _%rest130481%_
                                         _%hd130478%_)))))
                              (let ((_%tail130455%_ _%$%rest130421130436%_))
                                (declare (not safe))
                                (_%$%K130426130451%_ _%tail130455%_))))))))
                 (_%argument-type127947%_
                  (lambda (_%arg130307%_)
                    (let* ((_%$%arg130309130325%_ _%arg130307%_)
                           (_%$%else130313130337%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"BUG: unexpected argument in signature"
                               _%stx127932%_
                               _%arg130307%_))))
                      (let ((_%$%K130323130407%_ (lambda () '(:- :t)))
                            (_%$%K130318130379%_
                             (lambda (_%default130375%_ _%id130377%_)
                               '(:- :t)))
                            (_%$%K130315130353%_
                             (lambda (_%contract130343%_ _%id130345%_)
                               (if (let ()
                                     (declare (not safe))
                                     (|gerbil/core/contract~Interface[1]#signature-contract?|
                                      _%contract130343%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%extract-type127948%_
                                      _%contract130343%_))
                                   (if (and (pair? _%contract130343%_)
                                            (let ((__tmp160100
                                                   (##cdr _%contract130343%_)))
                                              (declare (not safe))
                                              (|gerbil/core/contract~Interface[1]#signature-contract?|
                                               __tmp160100)))
                                       (let ((__tmp160101
                                              (##cdr _%contract130343%_)))
                                         (declare (not safe))
                                         (_%extract-type127948%_ __tmp160101))
                                       (gx#raise-syntax-error
                                        '#f
                                        '"BUG: unexpected argument contract in signature"
                                        _%stx127932%_
                                        _%arg130307%_))))))
                        (let ((_%$%try-match130311130401%_
                               (lambda ()
                                 (if (pair? _%$%arg130309130325%_)
                                     (let ((_%$%tl130320130386%_
                                            (##cdr _%$%arg130309130325%_))
                                           (_%$%hd130319130383%_
                                            (##car _%$%arg130309130325%_)))
                                       (if (pair? _%$%tl130320130386%_)
                                           (let ((_%$%tl130322130395%_
                                                  (##cdr _%$%tl130320130386%_))
                                                 (_%$%hd130321130392%_
                                                  (##car _%$%tl130320130386%_)))
                                             (if (null? _%$%tl130322130395%_)
                                                 (let ((_%id130389%_
                                                        _%$%hd130319130383%_)
                                                       (_%default130398%_
                                                        _%$%hd130321130392%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%K130318130379%_
                                                      _%default130398%_
                                                      _%id130389%_)))
                                                 (let ((_%id130363%_
                                                        _%$%hd130319130383%_)
                                                       (_%contract130366%_
                                                        _%$%tl130320130386%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%K130315130353%_
                                                      _%contract130366%_
                                                      _%id130363%_)))))
                                           (let ((_%id130363%_
                                                  _%$%hd130319130383%_)
                                                 (_%contract130366%_
                                                  _%$%tl130320130386%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%K130315130353%_
                                                _%contract130366%_
                                                _%id130363%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else130313130337%_))))))
                          (if (gx#identifier? _%$%arg130309130325%_)
                              (let ()
                                (declare (not safe))
                                (_%$%K130323130407%_))
                              (let ()
                                (declare (not safe))
                                (_%$%try-match130311130401%_))))))))
                 (_%extract-type127948%_
                  (lambda (_%contract130186%_)
                    (let* ((_%$%contract130188130199%_ _%contract130186%_)
                           (_%$%E130191130205%_
                            (lambda ()
                              (error '"No clause matching"
                                     _%$%contract130188130199%_
                                     '([sigil detail . rest])
                                     '([]))
                              (void))))
                      (let ((_%$%K130193130282%_
                             (lambda (_%rest130221%_
                                      _%detail130223%_
                                      _%sigil130224%_)
                               (if (or (gx#free-identifier=?
                                        _%sigil130224%_
                                        (gx#datum->syntax '#f ':))
                                       (gx#free-identifier=?
                                        _%sigil130224%_
                                        (gx#datum->syntax '#f '::-)))
                                   (cons '::-
                                         (cons (gx#syntax-local-introduce
                                                _%detail130223%_)
                                               '()))
                                   (if (gx#free-identifier=?
                                        _%sigil130224%_
                                        (gx#datum->syntax '#f ':-))
                                       (cons ':-
                                             (cons (gx#syntax-local-introduce
                                                    _%detail130223%_)
                                                   '()))
                                       (if (gx#free-identifier=?
                                            _%sigil130224%_
                                            (gx#datum->syntax '#f ':^))
                                           (cons ':^
                                                 (cons (gx#syntax-local-introduce
                                                        _%detail130223%_)
                                                       '()))
                                           (if (gx#free-identifier=?
                                                _%sigil130224%_
                                                (gx#datum->syntax '#f ':?))
                                               (let* ((_%$%g130238130246%_
                                                       (lambda (_%$%g130239130242%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g130239130242%_)))
                                                      (_%$%g130237130270%_
                                                       (lambda (_%$%g130239130250%_)
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                '::-)
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'Maybe)
                                   (cons _%$%g130239130250%_ '()))
                             '()))))
              (__tmp160102 (gx#syntax-local-introduce _%detail130223%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g130237130270%_
                                                  __tmp160102))
                                               (if (or (gx#free-identifier=?
                                                        _%sigil130224%_
                                                        (gx#datum->syntax
                                                         '#f
                                                         ':~))
                                                       (gx#free-identifier=?
                                                        _%sigil130224%_
                                                        (gx#datum->syntax
                                                         '#f
                                                         ':=)))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%extract-type127948%_
                                                      _%rest130221%_))
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"BUG: unexpected contract sigil in signature"
                                                    _%stx127932%_
                                                    _%sigil130224%_))))))))
                            (_%$%K130192130213%_ (lambda () '(:- :t))))
                        (let ((_%$%try-match130190130217%_
                               (lambda ()
                                 (if (null? _%$%contract130188130199%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%$%K130192130213%_))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E130191130205%_))))))
                          (if (pair? _%$%contract130188130199%_)
                              (let ((_%$%tl130195130289%_
                                     (##cdr _%$%contract130188130199%_))
                                    (_%$%hd130194130286%_
                                     (##car _%$%contract130188130199%_)))
                                (if (pair? _%$%tl130195130289%_)
                                    (let ((_%$%tl130197130298%_
                                           (##cdr _%$%tl130195130289%_))
                                          (_%$%hd130196130295%_
                                           (##car _%$%tl130195130289%_)))
                                      (let ((_%sigil130292%_
                                             _%$%hd130194130286%_)
                                            (_%detail130301%_
                                             _%$%hd130196130295%_)
                                            (_%rest130304%_
                                             _%$%tl130197130298%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K130193130282%_
                                           _%rest130304%_
                                           _%detail130301%_
                                           _%sigil130292%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E130191130205%_))))
                              (let ()
                                (declare (not safe))
                                (_%$%try-match130190130217%_))))))))
                 (_%lambda-argument?127949%_
                  (lambda (_%arg130077%_)
                    (let ((_%$e130080%_ (gx#identifier? _%arg130077%_)))
                      (if _%$e130080%_
                          _%$e130080%_
                          (let* ((_%__stx156149156151%_ _%arg130077%_)
                                 (_%$%g130085130106%_
                                  (lambda ()
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%__stx156149156151%_))))
                            (let ((_%__kont156152156153%_
                                   (lambda (_%$%g130087130162%_
                                            _%$%g130088130164%_)
                                     (gx#identifier? _%$%g130088130164%_)))
                                  (_%__kont156156156157%_ (lambda () '#f)))
                              (let ((_%__match156172156173%_
                                     (lambda (_%$%e130089130124%_
                                              _%$%hd130090130128%_
                                              _%$%tl130091130131%_
                                              _%__splice156154156155%_
                                              _%$%target130092130134%_
                                              _%$%tl130094130137%_)
                                       (letrec ((_%$%loop130095130140%_
                                                 (lambda (_%$%hd130093130144%_
                                                          _%$%contract130099130147%_)
                                                   (if (gx#stx-pair?
                                                        _%$%hd130093130144%_)
                                                       (let ((_%$%e130096130149%_
                                                              (gx#syntax-e
                                                               _%$%hd130093130144%_)))
                                                         (let ((_%$%lp-tl130098130156%_
                                                                (##cdr _%$%e130096130149%_))
                                                               (_%$%lp-hd130097130153%_
                                                                (##car _%$%e130096130149%_)))
                                                           (let ((__tmp160103
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%lp-hd130097130153%_
                                _%$%contract130099130147%_)))
                     (declare (not safe))
                     (_%$%loop130095130140%_
                      _%$%lp-tl130098130156%_
                      __tmp160103))))
               (let ((_%$%contract130100130159%_
                      (reverse _%$%contract130099130147%_)))
                 (_%__kont156152156153%_
                  _%$%contract130100130159%_
                  _%$%hd130090130128%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (let ()
                                           (declare (not safe))
                                           (_%$%loop130095130140%_
                                            _%$%target130092130134%_
                                            '()))))))
                                (if (gx#stx-pair? _%__stx156149156151%_)
                                    (let ((_%$%e130089130124%_
                                           (gx#syntax-e
                                            _%__stx156149156151%_)))
                                      (let ((_%$%tl130091130131%_
                                             (##cdr _%$%e130089130124%_))
                                            (_%$%hd130090130128%_
                                             (##car _%$%e130089130124%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl130091130131%_)
                                            (let ((_%__splice156154156155%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl130091130131%_
                                                    '0)))
                                              (let ((_%$%tl130094130137%_
                                                     (##vector-ref
                                                      _%__splice156154156155%_
                                                      '1))
                                                    (_%$%target130092130134%_
                                                     (##vector-ref
                                                      _%__splice156154156155%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl130094130137%_)
                                                    (_%__match156172156173%_
                                                     _%$%e130089130124%_
                                                     _%$%hd130090130128%_
                                                     _%$%tl130091130131%_
                                                     _%__splice156154156155%_
                                                     _%$%target130092130134%_
                                                     _%$%tl130094130137%_)
                                                    (_%__kont156156156157%_))))
                                            (_%__kont156156156157%_))))
                                    (_%__kont156156156157%_)))))))))
                 (_%lambda-argument-contract127950%_
                  (lambda (_%arg129776%_ _%sig-contract129778%_)
                    (letrec ((_%verify-type129780%_
                              (lambda (_%type130073%_ _%sig-type130075%_)
                                (if (let ((__tmp160105
                                           (let ()
                                             (declare (not safe))
                                             (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                              _%stx127932%_
                                              _%type130073%_)))
                                          (__tmp160104
                                           (let ()
                                             (declare (not safe))
                                             (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                              _%stx127932%_
                                              _%sig-type130075%_))))
                                      (declare (not safe))
                                      (gerbil/core/contract~TypeInfo#same-type?
                                       __tmp160105
                                       __tmp160104))
                                    '#!void
                                    (gx#raise-syntax-error
                                     '#f
                                     '"invalid interface method implementation; unexpected argument type"
                                     _%stx127932%_
                                     _%arg129776%_
                                     _%type130073%_
                                     _%sig-type130075%_)))))
                      (if (gx#identifier? _%arg129776%_)
                          (cons _%arg129776%_ _%sig-contract129778%_)
                          (let* ((_%$%g129783129804%_
                                  (lambda (_%$%g129784129800%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g129784129800%_)))
                                 (_%$%g129782130069%_
                                  (lambda (_%$%g129784129808%_)
                                    (if (gx#stx-pair? _%$%g129784129808%_)
                                        (let ((_%$%e129787129811%_
                                               (gx#syntax-e
                                                _%$%g129784129808%_)))
                                          (let ((_%$%hd129788129815%_
                                                 (##car _%$%e129787129811%_))
                                                (_%$%tl129789129818%_
                                                 (##cdr _%$%e129787129811%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%tl129789129818%_)
                                                (let ((_g160106_
                                                       (gx#syntax-split-splice
                                                        _%$%tl129789129818%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g160107_
                                                           (if (##values?
                                                                _g160106_)
                                                               (##values-length
                                                                _g160106_)
                                                               1)))
                                                      (if (not (##fx= _g160107_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g160107_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target129790129821%_
                                                           (##values-ref
                                                            _g160106_
                                                            0))
                                                          (_%$%tl129792129824%_
                                                           (##values-ref
                                                            _g160106_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl129792129824%_)
                                                          (letrec ((_%$%loop129793129827%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd129791129831%_
                                     _%$%contract129797129834%_)
                              (if (gx#stx-pair? _%$%hd129791129831%_)
                                  (let ((_%$%e129794129836%_
                                         (gx#syntax-e _%$%hd129791129831%_)))
                                    (let ((_%$%lp-hd129795129840%_
                                           (##car _%$%e129794129836%_))
                                          (_%$%lp-tl129796129843%_
                                           (##cdr _%$%e129794129836%_)))
                                      (let ((__tmp160108
                                             (cons _%$%lp-hd129795129840%_
                                                   _%$%contract129797129834%_)))
                                        (declare (not safe))
                                        (_%$%loop129793129827%_
                                         _%$%lp-tl129796129843%_
                                         __tmp160108))))
                                  (let ((_%$%contract129798129846%_
                                         (reverse _%$%contract129797129834%_)))
                                    (let _%loop129868%_ ((_%rest129871%_
                                                          (foldr (lambda (_%$%g130060130063%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  _%$%g130061130066%_)
                           (cons _%$%g130060130063%_ _%$%g130061130066%_))
                         '()
                         _%$%contract129798129846%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let* ((_%__stx156175156177%_
                                              _%rest129871%_)
                                             (_%$%g129877129908%_
                                              (lambda ()
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%__stx156175156177%_))))
                                        (let ((_%__kont156178156179%_
                                               (lambda (_%$%g129879130044%_)
                                                 (let ((__tmp160109
                                                        (cadr _%sig-contract129778%_)))
                                                   (declare (not safe))
                                                   (_%verify-type129780%_
                                                    _%$%g129879130044%_
                                                    __tmp160109))
                                                 (cons _%$%hd129788129815%_
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':-)
                                                             (cons _%$%g129879130044%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont156180156181%_
                                               (lambda (_%$%g129886129994%_
                                                        _%$%g129887129996%_)
                                                 (let ((__tmp160110
                                                        (cadr _%sig-contract129778%_)))
                                                   (declare (not safe))
                                                   (_%verify-type129780%_
                                                    _%$%g129886129994%_
                                                    __tmp160110))
                                                 (cons _%$%hd129788129815%_
                                                       _%sig-contract129778%_)))
                                              (_%__kont156182156183%_
                                               (lambda (_%$%g129894129946%_
                                                        _%$%g129895129948%_
                                                        _%$%g129896129949%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%loop129868%_
                                                    _%$%g129894129946%_))))
                                              (_%__kont156184156185%_
                                               (lambda ()
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  _%stx127932%_
                                                  '"invalid interface method implementation; unexpected argument contract"
                                                  _%stx127932%_
                                                  _%arg129776%_))))
                                          (let* ((_%__match156214156215%_
                                                  (lambda (_%$%e129888129974%_
                                                           _%$%hd129889129978%_
                                                           _%$%tl129890129981%_
                                                           _%$%e129891129984%_
                                                           _%$%hd129892129988%_
                                                           _%$%tl129893129991%_)
                                                    (let ((_%$%g129886129994%_
                                                           _%$%hd129892129988%_)
                                                          (_%$%g129887129996%_
                                                           _%$%hd129889129978%_))
                                                      (if (or (gx#free-identifier=?
                                                               _%$%g129887129996%_
                                                               (gx#datum->syntax
                                                                '#f
                                                                ':))
                                                              (gx#free-identifier=?
                                                               _%$%g129887129996%_
                                                               (gx#datum->syntax
                                                                '#f
                                                                '::-))
                                                              (gx#free-identifier=?
                                                               _%$%g129887129996%_
                                                               (gx#datum->syntax
                                                                '#f
                                                                ':?)))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__kont156180156181%_
                                                             _%$%g129886129994%_
                                                             _%$%g129887129996%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__kont156182156183%_
                                                             _%$%tl129893129991%_
                                                             _%$%hd129892129988%_
                                                             _%$%hd129889129978%_))))))
                                                 (_%__match156208156209%_
                                                  (lambda (_%$%e129888129974%_
                                                           _%$%hd129889129978%_
                                                           _%$%tl129890129981%_)
                                                    (if (gx#stx-pair?
                                                         _%$%tl129890129981%_)
                                                        (let ((_%$%e129891129984%_
                                                               (gx#syntax-e
                                                                _%$%tl129890129981%_)))
                                                          (let ((_%$%tl129893129991%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%e129891129984%_))
                        (_%$%hd129892129988%_ (##car _%$%e129891129984%_)))
                    (let ()
                      (declare (not safe))
                      (_%__match156214156215%_
                       _%$%e129888129974%_
                       _%$%hd129889129978%_
                       _%$%tl129890129981%_
                       _%$%e129891129984%_
                       _%$%hd129892129988%_
                       _%$%tl129893129991%_))))
                (let () (declare (not safe)) (_%__kont156184156185%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (if (gx#stx-pair?
                                                 _%__stx156175156177%_)
                                                (let ((_%$%e129880130024%_
                                                       (gx#syntax-e
                                                        _%__stx156175156177%_)))
                                                  (let ((_%$%tl129882130031%_
                                                         (##cdr _%$%e129880130024%_))
                                                        (_%$%hd129881130028%_
                                                         (##car _%$%e129880130024%_)))
                                                    (if (gx#identifier?
                                                         _%$%hd129881130028%_)
                                                        (if (gx#free-identifier=?
                                                             |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g160111_|
                                                             _%$%hd129881130028%_)
                                                            (if (gx#stx-pair?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl129882130031%_)
                        (let ((_%$%e129883130034%_
                               (gx#syntax-e _%$%tl129882130031%_)))
                          (let ((_%$%tl129885130041%_
                                 (##cdr _%$%e129883130034%_))
                                (_%$%hd129884130038%_
                                 (##car _%$%e129883130034%_)))
                            (let ()
                              (declare (not safe))
                              (_%__kont156178156179%_ _%$%hd129884130038%_))))
                        (let () (declare (not safe)) (_%__kont156184156185%_)))
                    (let ()
                      (declare (not safe))
                      (_%__match156208156209%_
                       _%$%e129880130024%_
                       _%$%hd129881130028%_
                       _%$%tl129882130031%_)))
                (let ()
                  (declare (not safe))
                  (_%__match156208156209%_
                   _%$%e129880130024%_
                   _%$%hd129881130028%_
                   _%$%tl129882130031%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%__kont156184156185%_))))))))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop129793129827%_ _%$%target129790129821%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g129783129804%_ _%$%g129784129808%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g129783129804%_
                                                   _%$%g129784129808%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g129783129804%_
                                           _%$%g129784129808%_))))))
                            (declare (not safe))
                            (_%$%g129782130069%_ _%arg129776%_))))))
                 (_%lambda-head127951%_
                  (lambda (_%self129455%_
                           _%args129457%_
                           _%positionals129458%_
                           _%keywords129459%_
                           _%tail129460%_
                           _%type-id129461%_)
                    (letrec ((_%syntax-error!129463%_
                              (lambda (_%what129772%_ _%detail129774%_)
                                (gx#raise-syntax-error
                                 '#f
                                 (string-append
                                  '"invalid interface method implementation; "
                                  _%what129772%_)
                                 _%stx127932%_
                                 _%args129457%_
                                 _%detail129774%_)))
                             (_%finish129465%_
                              (lambda (_%pos129712%_
                                       _%kws129714%_
                                       _%tail129715%_)
                                (let _%loop129717%_ ((_%rest129720%_
                                                      _%keywords129459%_))
                                  (let* ((_%$%rest129722129732%_
                                          _%rest129720%_)
                                         (_%$%else129724129744%_
                                          (lambda ()
                                            (cons (let ()
                                                    (declare (not safe))
                                                    (_%method-receiver127943%_
                                                     _%self129455%_
                                                     _%type-id129461%_))
                                                  (append (reverse!
                                                           _%pos129712%_)
                                                          (##append
                                                           (reverse!
                                                            _%kws129714%_)
                                                           _%tail129715%_)))))
                                         (_%$%K129726129752%_
                                          (lambda (_%rest129748%_
                                                   _%key129750%_)
                                            (if (memq _%key129750%_
                                                      _%kws129714%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%loop129717%_
                                                   _%rest129748%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%syntax-error!129463%_
                                                   '"missing keyword argument"
                                                   _%key129750%_))))))
                                    (if (pair? _%$%rest129722129732%_)
                                        (let ((_%$%hd129727129756%_
                                               (##car _%$%rest129722129732%_))
                                              (_%$%tl129728129759%_
                                               (##cdr _%$%rest129722129732%_)))
                                          (let ((_%key129762%_
                                                 _%$%hd129727129756%_))
                                            (if (pair? _%$%tl129728129759%_)
                                                (let* ((_%$%tl129730129765%_
                                                        (##cdr _%$%tl129728129759%_))
                                                       (_%rest129769%_
                                                        _%$%tl129730129765%_))
                                                  (declare (not safe))
                                                  (_%$%K129726129752%_
                                                   _%rest129769%_
                                                   _%key129762%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else129724129744%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else129724129744%_))))))))
                      (let _%loop129467%_ ((_%rest-args129470%_ _%args129457%_)
                                           (_%rest-pos129472%_
                                            _%positionals129458%_)
                                           (_%pos129473%_ '())
                                           (_%kws129474%_ '()))
                        (let* ((_%__stx156229156231%_ _%rest-args129470%_)
                               (_%$%g129482129505%_
                                (lambda ()
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%__stx156229156231%_))))
                          (let ((_%__kont156232156233%_
                                 (lambda (_%$%g129484129652%_
                                          _%$%g129485129654%_)
                                   (let* ((_%$%rest-pos129664129672%_
                                           _%rest-pos129472%_)
                                          (_%$%else129666129684%_
                                           (lambda ()
                                             (let ()
                                               (declare (not safe))
                                               (_%syntax-error!129463%_
                                                '"unexpected positional argument"
                                                _%$%g129485129654%_))))
                                          (_%$%K129668129692%_
                                           (lambda (_%rest-pos129688%_
                                                    _%contract129690%_)
                                             (let ((__tmp160112
                                                    (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%lambda-argument-contract127950%_
                                                             _%$%g129485129654%_
                                                             _%contract129690%_))
                                                          _%pos129473%_)))
                                               (declare (not safe))
                                               (_%loop129467%_
                                                _%$%g129484129652%_
                                                _%rest-pos129688%_
                                                __tmp160112
                                                _%kws129474%_)))))
                                     (if (pair? _%$%rest-pos129664129672%_)
                                         (let ((_%$%hd129669129696%_
                                                (##car _%$%rest-pos129664129672%_))
                                               (_%$%tl129670129699%_
                                                (##cdr _%$%rest-pos129664129672%_)))
                                           (let* ((_%contract129702%_
                                                   _%$%hd129669129696%_)
                                                  (_%rest-pos129705%_
                                                   _%$%tl129670129699%_))
                                             (declare (not safe))
                                             (_%$%K129668129692%_
                                              _%rest-pos129705%_
                                              _%contract129702%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%else129666129684%_))))))
                                (_%__kont156234156235%_
                                 (lambda (_%$%g129489129604%_
                                          _%$%g129490129606%_
                                          _%$%g129491129607%_)
                                   (let ((_%key129621%_
                                          (gx#stx-e _%$%g129491129607%_)))
                                     (if (memq _%key129621%_ _%kws129474%_)
                                         (let ()
                                           (declare (not safe))
                                           (_%syntax-error!129463%_
                                            '"duplicate keyword argument"
                                            _%key129621%_))
                                         (let ((_%$e129626%_
                                                (pgetq _%key129621%_
                                                       _%keywords129459%_)))
                                           (if _%$e129626%_
                                               (let ((__tmp160113
                                                      (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%lambda-argument-contract127950%_
                                                               _%$%g129490129606%_
                                                               _%$e129626%_))
                                                            (cons _%key129621%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%kws129474%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%loop129467%_
                                                  _%$%g129489129604%_
                                                  _%rest-pos129472%_
                                                  _%pos129473%_
                                                  __tmp160113))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%syntax-error!129463%_
                                                  '"unexpected keyword argument"
                                                  _%key129621%_))))))))
                                (_%__kont156236156237%_
                                 (lambda (_%$%g129498129568%_)
                                   (let ()
                                     (declare (not safe))
                                     (_%syntax-error!129463%_
                                      '"missing positional arguments"
                                      _%$%g129498129568%_))))
                                (_%__kont156238156239%_
                                 (lambda (_%$%g129499129545%_)
                                   (if (symbol? _%tail129460%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%finish129465%_
                                          _%pos129473%_
                                          _%kws129474%_
                                          _%$%g129499129545%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%syntax-error!129463%_
                                          '"unexpected tail argument"
                                          _%$%g129499129545%_)))))
                                (_%__kont156240156241%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (_%syntax-error!129463%_
                                      '"missing positional arguments"
                                      _%rest-pos129472%_))))
                                (_%__kont156242156243%_
                                 (lambda ()
                                   (if (null? _%tail129460%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%finish129465%_
                                          _%pos129473%_
                                          _%kws129474%_
                                          '()))
                                       (let ()
                                         (declare (not safe))
                                         (_%syntax-error!129463%_
                                          '"missing tail argument"
                                          _%tail129460%_)))))
                                (_%__kont156244156245%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (_%syntax-error!129463%_
                                      '"unexpected formal in lambda"
                                      _%rest-args129470%_)))))
                            (let* ((_%$%g129479129538%_
                                    (lambda ()
                                      (if (gx#stx-null? _%__stx156229156231%_)
                                          (if (pair? _%rest-pos129472%_)
                                              (_%__kont156240156241%_)
                                              (_%__kont156242156243%_))
                                          (_%__kont156244156245%_))))
                                   (_%$%g129478129561%_
                                    (lambda ()
                                      (let ((_%$%g129499129545%_
                                             _%__stx156229156231%_))
                                        (if (gx#identifier?
                                             _%$%g129499129545%_)
                                            (_%__kont156238156239%_
                                             _%$%g129499129545%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g129479129538%_))))))
                                   (_%$%g129477129577%_
                                    (lambda ()
                                      (let ((_%$%g129498129568%_
                                             _%__stx156229156231%_))
                                        (if (and (gx#identifier?
                                                  _%$%g129498129568%_)
                                                 (pair? _%rest-pos129472%_))
                                            (_%__kont156236156237%_
                                             _%$%g129498129568%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g129478129561%_))))))
                                   (_%__match156264156265%_
                                    (lambda (_%$%e129492129584%_
                                             _%$%hd129493129588%_
                                             _%$%tl129494129591%_
                                             _%$%e129495129594%_
                                             _%$%hd129496129598%_
                                             _%$%tl129497129601%_)
                                      (let ((_%$%g129489129604%_
                                             _%$%tl129497129601%_)
                                            (_%$%g129490129606%_
                                             _%$%hd129496129598%_)
                                            (_%$%g129491129607%_
                                             _%$%hd129493129588%_))
                                        (if (and (gx#stx-keyword?
                                                  _%$%g129491129607%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%lambda-argument?127949%_
                                                    _%$%g129490129606%_)))
                                            (_%__kont156234156235%_
                                             _%$%g129489129604%_
                                             _%$%g129490129606%_
                                             _%$%g129491129607%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g129477129577%_))))))
                                   (_%__match156258156259%_
                                    (lambda (_%$%e129492129584%_
                                             _%$%hd129493129588%_
                                             _%$%tl129494129591%_)
                                      (if (gx#stx-pair? _%$%tl129494129591%_)
                                          (let ((_%$%e129495129594%_
                                                 (gx#syntax-e
                                                  _%$%tl129494129591%_)))
                                            (let ((_%$%tl129497129601%_
                                                   (##cdr _%$%e129495129594%_))
                                                  (_%$%hd129496129598%_
                                                   (##car _%$%e129495129594%_)))
                                              (_%__match156264156265%_
                                               _%$%e129492129584%_
                                               _%$%hd129493129588%_
                                               _%$%tl129494129591%_
                                               _%$%e129495129594%_
                                               _%$%hd129496129598%_
                                               _%$%tl129497129601%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g129477129577%_)))))
                                   (_%__match156252156253%_
                                    (lambda (_%$%e129486129642%_
                                             _%$%hd129487129646%_
                                             _%$%tl129488129649%_)
                                      (let ((_%$%g129484129652%_
                                             _%$%tl129488129649%_)
                                            (_%$%g129485129654%_
                                             _%$%hd129487129646%_))
                                        (if (let ()
                                              (declare (not safe))
                                              (_%lambda-argument?127949%_
                                               _%$%g129485129654%_))
                                            (_%__kont156232156233%_
                                             _%$%g129484129652%_
                                             _%$%g129485129654%_)
                                            (_%__match156258156259%_
                                             _%$%e129486129642%_
                                             _%$%hd129487129646%_
                                             _%$%tl129488129649%_))))))
                              (if (gx#stx-pair? _%__stx156229156231%_)
                                  (let ((_%$%e129486129642%_
                                         (gx#syntax-e _%__stx156229156231%_)))
                                    (let ((_%$%tl129488129649%_
                                           (##cdr _%$%e129486129642%_))
                                          (_%$%hd129487129646%_
                                           (##car _%$%e129486129642%_)))
                                      (_%__match156252156253%_
                                       _%$%e129486129642%_
                                       _%$%hd129487129646%_
                                       _%$%tl129488129649%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g129477129577%_))))))))))
                 (_%generate-class-method127952%_
                  (lambda (_%method-id128151%_
                           _%type-id128153%_
                           _%impl128154%_
                           _%rest128155%_)
                    (let* ((_%__stx156273156275%_ _%impl128154%_)
                           (_%$%g128159128223%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx156273156275%_))))
                      (let ((_%__kont156276156277%_
                             (lambda (_%$%g128161129091%_
                                      _%$%g128162129093%_
                                      _%$%g128163129094%_
                                      _%$%g128164129095%_)
                               (let* ((_%$%g129120129128%_
                                       (lambda (_%$%g129121129124%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g129121129124%_)))
                                      (_%$%g129119129447%_
                                       (lambda (_%$%g129121129132%_)
                                         (let* ((_%$%g129147129155%_
                                                 (lambda (_%$%g129148129151%_)
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g129148129151%_)))
                                                (_%$%g129146129443%_
                                                 (lambda (_%$%g129148129159%_)
                                                   (let* ((_%$%g129175129192%_
                                                           (lambda (_%$%g129176129188%_)
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g129176129188%_)))
                                                          (_%$%g129174129431%_
                                                           (lambda (_%$%g129176129196%_)
                                                             (if (gx#stx-pair/null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g129176129196%_)
                         (let ((_g160114_
                                (gx#syntax-split-splice
                                 _%$%g129176129196%_
                                 '0)))
                           (begin
                             (let ((_g160115_
                                    (if (##values? _g160114_)
                                        (##values-length _g160114_)
                                        1)))
                               (if (not (##fx= _g160115_ 2))
                                   (error "Context expects 2 values"
                                          _g160115_)))
                             (let ((_%$%target129178129199%_
                                    (##values-ref _g160114_ 0))
                                   (_%$%tl129180129202%_
                                    (##values-ref _g160114_ 1)))
                               (if (gx#stx-null? _%$%tl129180129202%_)
                                   (letrec ((_%$%loop129181129205%_
                                             (lambda (_%$%hd129179129209%_
                                                      _%$%body129185129212%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd129179129209%_)
                                                   (let ((_%$%e129182129214%_
                                                          (gx#syntax-e
                                                           _%$%hd129179129209%_)))
                                                     (let ((_%$%lp-hd129183129218%_
                                                            (##car _%$%e129182129214%_))
                                                           (_%$%lp-tl129184129221%_
                                                            (##cdr _%$%e129182129214%_)))
                                                       (let ((__tmp160116
                                                              (cons _%$%lp-hd129183129218%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%body129185129212%_)))
                 (declare (not safe))
                 (_%$%loop129181129205%_
                  _%$%lp-tl129184129221%_
                  __tmp160116))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let* ((_%$%body129186129224%_
                                                           (reverse _%$%body129185129212%_))
                                                          (_%$%g129244129252%_
                                                           (lambda (_%$%g129245129248%_)
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g129245129248%_)))
                                                          (_%$%g129243129419%_
                                                           (lambda (_%$%g129245129256%_)
                                                             (let* ((_%$%g129272129289%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (lambda (_%$%g129273129285%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g129273129285%_)))
                            (_%$%g129271129415%_
                             (lambda (_%$%g129273129293%_)
                               (if (gx#stx-pair/null? _%$%g129273129293%_)
                                   (let ((_g160117_
                                          (gx#syntax-split-splice
                                           _%$%g129273129293%_
                                           '0)))
                                     (begin
                                       (let ((_g160118_
                                              (if (##values? _g160117_)
                                                  (##values-length _g160117_)
                                                  1)))
                                         (if (not (##fx= _g160118_ 2))
                                             (error "Context expects 2 values"
                                                    _g160118_)))
                                       (let ((_%$%target129275129296%_
                                              (##values-ref _g160117_ 0))
                                             (_%$%tl129277129299%_
                                              (##values-ref _g160117_ 1)))
                                         (if (gx#stx-null?
                                              _%$%tl129277129299%_)
                                             (letrec ((_%$%loop129278129302%_
                                                       (lambda (_%$%hd129276129306%_
                                                                _%$%rest129282129309%_)
                                                         (if (gx#stx-pair?
                                                              _%$%hd129276129306%_)
                                                             (let ((_%$%e129279129311%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%hd129276129306%_)))
                       (let ((_%$%lp-hd129280129315%_
                              (##car _%$%e129279129311%_))
                             (_%$%lp-tl129281129318%_
                              (##cdr _%$%e129279129311%_)))
                         (let ((__tmp160119
                                (cons _%$%lp-hd129280129315%_
                                      _%$%rest129282129309%_)))
                           (declare (not safe))
                           (_%$%loop129278129302%_
                            _%$%lp-tl129281129318%_
                            __tmp160119))))
                     (let* ((_%$%rest129283129321%_
                             (reverse _%$%rest129282129309%_))
                            (_%$%g129341129349%_
                             (lambda (_%$%g129342129345%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g129342129345%_)))
                            (_%$%g129340129411%_
                             (lambda (_%$%g129342129353%_)
                               (let* ((_%$%g129369129377%_
                                       (lambda (_%$%g129370129373%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g129370129373%_)))
                                      (_%$%g129368129407%_
                                       (lambda (_%$%g129370129381%_)
                                         (cons (gx#datum->syntax
                                                '#f
                                                'defmethod)
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            '@method~)
                                                           (cons _%$%g129342129353%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g129370129381%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%$%g129245129256%_
                                                           (foldr (lambda (_%$%g129398129401%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%$%g129399129404%_)
                            (cons _%$%g129398129401%_ _%$%g129399129404%_))
                          '()
                          _%$%rest129283129321%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (declare (not safe))
                                 (_%$%g129368129407%_ _%type-id128153%_)))))
                       (declare (not safe))
                       (_%$%g129340129411%_ _%method-id128151%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop129278129302%_
                                                  _%$%target129275129296%_
                                                  '())))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g129272129289%_
                                                _%$%g129273129293%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g129272129289%_
                                      _%$%g129273129293%_))))))
                       (declare (not safe))
                       (_%$%g129271129415%_ _%rest128155%_))))
                  (__tmp160120
                   (gx#stx-wrap-source
                    (cons (gx#datum->syntax '#f 'lambda/c)
                          (cons (cons _%$%g129148129159%_ _%$%g128162129093%_)
                                (foldr (lambda (_%$%g129422129425%_
                                                _%$%g129423129428%_)
                                         (cons _%$%g129422129425%_
                                               _%$%g129423129428%_))
                                       '()
                                       _%$%body129186129224%_)))
                    (gx#stx-source _%stx127932%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g129243129419%_
                                                      __tmp160120))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop129181129205%_
                                        _%$%target129178129199%_
                                        '())))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g129175129192%_
                                      _%$%g129176129196%_))))))
                         (let ()
                           (declare (not safe))
                           (_%$%g129175129192%_ _%$%g129176129196%_)))))
                  (__tmp160121
                   (let ((__tmp160122
                          (foldr (lambda (_%$%g129434129437%_
                                          _%$%g129435129440%_)
                                   (cons _%$%g129434129437%_
                                         _%$%g129435129440%_))
                                 '()
                                 _%$%g128161129091%_)))
                     (declare (not safe))
                     (_%method-body127944%_
                      _%$%g129121129132%_
                      __tmp160122
                      '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g129174129431%_
                                                      __tmp160121))))
                                                (__tmp160123
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%method-receiver127943%_
                                                    _%$%g128163129094%_
                                                    _%type-id128153%_))))
                                           (declare (not safe))
                                           (_%$%g129146129443%_ __tmp160123))))
                                      (__tmp160124
                                       (let ()
                                         (declare (not safe))
                                         (_%lambda-receiver127945%_
                                          _%$%g128163129094%_))))
                                 (declare (not safe))
                                 (_%$%g129119129447%_ __tmp160124))))
                            (_%__kont156280156281%_
                             (lambda (_%$%g128183128484%_
                                      _%$%g128184128486%_
                                      _%$%g128185128487%_
                                      _%$%g128186128488%_)
                               (let* ((_%$%g128517128534%_
                                       (lambda (_%$%g128518128530%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g128518128530%_)))
                                      (_%$%g128516129014%_
                                       (lambda (_%$%g128518128538%_)
                                         (if (gx#stx-pair/null?
                                              _%$%g128518128538%_)
                                             (let ((_g160125_
                                                    (gx#syntax-split-splice
                                                     _%$%g128518128538%_
                                                     '0)))
                                               (begin
                                                 (let ((_g160126_
                                                        (if (##values?
                                                             _g160125_)
                                                            (##values-length
                                                             _g160125_)
                                                            1)))
                                                   (if (not (##fx= _g160126_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           2))
               (error "Context expects 2 values" _g160126_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%target128520128541%_
                                                        (##values-ref
                                                         _g160125_
                                                         0))
                                                       (_%$%tl128522128544%_
                                                        (##values-ref
                                                         _g160125_
                                                         1)))
                                                   (if (gx#stx-null?
                                                        _%$%tl128522128544%_)
                                                       (letrec ((_%$%loop128523128547%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda (_%$%hd128521128551%_
                                  _%$%receiver128527128554%_)
                           (if (gx#stx-pair? _%$%hd128521128551%_)
                               (let ((_%$%e128524128556%_
                                      (gx#syntax-e _%$%hd128521128551%_)))
                                 (let ((_%$%lp-hd128525128560%_
                                        (##car _%$%e128524128556%_))
                                       (_%$%lp-tl128526128563%_
                                        (##cdr _%$%e128524128556%_)))
                                   (let ((__tmp160127
                                          (cons _%$%lp-hd128525128560%_
                                                _%$%receiver128527128554%_)))
                                     (declare (not safe))
                                     (_%$%loop128523128547%_
                                      _%$%lp-tl128526128563%_
                                      __tmp160127))))
                               (let* ((_%$%receiver128528128566%_
                                       (reverse _%$%receiver128527128554%_))
                                      (_%$%g128585128611%_
                                       (lambda (_%$%g128586128607%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g128586128607%_)))
                                      (_%$%g128584128978%_
                                       (lambda (_%$%g128586128615%_)
                                         (if (gx#stx-pair/null?
                                              _%$%g128586128615%_)
                                             (let ((_g160128_
                                                    (gx#syntax-split-splice
                                                     _%$%g128586128615%_
                                                     '0)))
                                               (begin
                                                 (let ((_g160129_
                                                        (if (##values?
                                                             _g160128_)
                                                            (##values-length
                                                             _g160128_)
                                                            1)))
                                                   (if (not (##fx= _g160129_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           2))
               (error "Context expects 2 values" _g160129_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%target128588128618%_
                                                        (##values-ref
                                                         _g160128_
                                                         0))
                                                       (_%$%tl128590128621%_
                                                        (##values-ref
                                                         _g160128_
                                                         1)))
                                                   (if (gx#stx-null?
                                                        _%$%tl128590128621%_)
                                                       (letrec ((_%$%loop128591128624%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda (_%$%hd128589128628%_ _%$%body128595128631%_)
                           (if (gx#stx-pair? _%$%hd128589128628%_)
                               (let ((_%$%e128592128633%_
                                      (gx#syntax-e _%$%hd128589128628%_)))
                                 (let ((_%$%lp-hd128593128637%_
                                        (##car _%$%e128592128633%_))
                                       (_%$%lp-tl128594128640%_
                                        (##cdr _%$%e128592128633%_)))
                                   (if (gx#stx-pair/null?
                                        _%$%lp-hd128593128637%_)
                                       (let ((_g160130_
                                              (gx#syntax-split-splice
                                               _%$%lp-hd128593128637%_
                                               '0)))
                                         (begin
                                           (let ((_g160131_
                                                  (if (##values? _g160130_)
                                                      (##values-length
                                                       _g160130_)
                                                      1)))
                                             (if (not (##fx= _g160131_ 2))
                                                 (error "Context expects 2 values"
                                                        _g160131_)))
                                           (let ((_%$%target128597128643%_
                                                  (##values-ref _g160130_ 0))
                                                 (_%$%tl128599128646%_
                                                  (##values-ref _g160130_ 1)))
                                             (if (gx#stx-null?
                                                  _%$%tl128599128646%_)
                                                 (letrec ((_%$%loop128600128649%_
                                                           (lambda (_%$%hd128598128653%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%body128604128656%_)
                     (if (gx#stx-pair? _%$%hd128598128653%_)
                         (let ((_%$%e128601128658%_
                                (gx#syntax-e _%$%hd128598128653%_)))
                           (let ((_%$%lp-hd128602128662%_
                                  (##car _%$%e128601128658%_))
                                 (_%$%lp-tl128603128665%_
                                  (##cdr _%$%e128601128658%_)))
                             (let ((__tmp160132
                                    (cons _%$%lp-hd128602128662%_
                                          _%$%body128604128656%_)))
                               (declare (not safe))
                               (_%$%loop128600128649%_
                                _%$%lp-tl128603128665%_
                                __tmp160132))))
                         (let* ((_%$%body128605128668%_
                                 (reverse _%$%body128604128656%_))
                                (__tmp160133
                                 (cons _%$%body128605128668%_
                                       _%$%body128595128631%_)))
                           (declare (not safe))
                           (_%$%loop128591128624%_
                            _%$%lp-tl128594128640%_
                            __tmp160133))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%loop128600128649%_
                                                      _%$%target128597128643%_
                                                      '())))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g128585128611%_
                                                    _%$%g128586128615%_))))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g128585128611%_
                                          _%$%g128586128615%_)))))
                               (let* ((_%$%body128596128671%_
                                       (reverse _%$%body128595128631%_))
                                      (_%$%g128691128708%_
                                       (lambda (_%$%g128692128704%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g128692128704%_)))
                                      (_%$%g128690128961%_
                                       (lambda (_%$%g128692128712%_)
                                         (if (gx#stx-pair/null?
                                              _%$%g128692128712%_)
                                             (let ((_g160134_
                                                    (gx#syntax-split-splice
                                                     _%$%g128692128712%_
                                                     '0)))
                                               (begin
                                                 (let ((_g160135_
                                                        (if (##values?
                                                             _g160134_)
                                                            (##values-length
                                                             _g160134_)
                                                            1)))
                                                   (if (not (##fx= _g160135_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           2))
               (error "Context expects 2 values" _g160135_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%target128694128715%_
                                                        (##values-ref
                                                         _g160134_
                                                         0))
                                                       (_%$%tl128696128718%_
                                                        (##values-ref
                                                         _g160134_
                                                         1)))
                                                   (if (gx#stx-null?
                                                        _%$%tl128696128718%_)
                                                       (letrec ((_%$%loop128697128721%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda (_%$%hd128695128725%_ _%$%self128701128728%_)
                           (if (gx#stx-pair? _%$%hd128695128725%_)
                               (let ((_%$%e128698128730%_
                                      (gx#syntax-e _%$%hd128695128725%_)))
                                 (let ((_%$%lp-hd128699128734%_
                                        (##car _%$%e128698128730%_))
                                       (_%$%lp-tl128700128737%_
                                        (##cdr _%$%e128698128730%_)))
                                   (let ((__tmp160136
                                          (cons _%$%lp-hd128699128734%_
                                                _%$%self128701128728%_)))
                                     (declare (not safe))
                                     (_%$%loop128697128721%_
                                      _%$%lp-tl128700128737%_
                                      __tmp160136))))
                               (let* ((_%$%self128702128740%_
                                       (reverse _%$%self128701128728%_))
                                      (_%$%g128760128768%_
                                       (lambda (_%$%g128761128764%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g128761128764%_)))
                                      (_%$%g128759128935%_
                                       (lambda (_%$%g128761128772%_)
                                         (let* ((_%$%g128788128805%_
                                                 (lambda (_%$%g128789128801%_)
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g128789128801%_)))
                                                (_%$%g128787128931%_
                                                 (lambda (_%$%g128789128809%_)
                                                   (if (gx#stx-pair/null?
                                                        _%$%g128789128809%_)
                                                       (let ((_g160137_
                                                              (gx#syntax-split-splice
                                                               _%$%g128789128809%_
                                                               '0)))
                                                         (begin
                                                           (let ((_g160138_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (if (##values? _g160137_)
                              (##values-length _g160137_)
                              1)))
                     (if (not (##fx= _g160138_ 2))
                         (error "Context expects 2 values" _g160138_)))
                   (let ((_%$%target128791128812%_ (##values-ref _g160137_ 0))
                         (_%$%tl128793128815%_ (##values-ref _g160137_ 1)))
                     (if (gx#stx-null? _%$%tl128793128815%_)
                         (letrec ((_%$%loop128794128818%_
                                   (lambda (_%$%hd128792128822%_
                                            _%$%rest128798128825%_)
                                     (if (gx#stx-pair? _%$%hd128792128822%_)
                                         (let ((_%$%e128795128827%_
                                                (gx#syntax-e
                                                 _%$%hd128792128822%_)))
                                           (let ((_%$%lp-hd128796128831%_
                                                  (##car _%$%e128795128827%_))
                                                 (_%$%lp-tl128797128834%_
                                                  (##cdr _%$%e128795128827%_)))
                                             (let ((__tmp160139
                                                    (cons _%$%lp-hd128796128831%_
                                                          _%$%rest128798128825%_)))
                                               (declare (not safe))
                                               (_%$%loop128794128818%_
                                                _%$%lp-tl128797128834%_
                                                __tmp160139))))
                                         (let* ((_%$%rest128799128837%_
                                                 (reverse _%$%rest128798128825%_))
                                                (_%$%g128857128865%_
                                                 (lambda (_%$%g128858128861%_)
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g128858128861%_)))
                                                (_%$%g128856128927%_
                                                 (lambda (_%$%g128858128869%_)
                                                   (let* ((_%$%g128885128893%_
                                                           (lambda (_%$%g128886128889%_)
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g128886128889%_)))
                                                          (_%$%g128884128923%_
                                                           (lambda (_%$%g128886128897%_)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'defmethod)
                           (cons (cons (gx#datum->syntax '#f '@method~)
                                       (cons _%$%g128858128869%_
                                             (cons _%$%g128886128897%_ '())))
                                 (cons _%$%g128761128772%_
                                       (foldr (lambda (_%$%g128914128917%_
                                                       _%$%g128915128920%_)
                                                (cons _%$%g128914128917%_
                                                      _%$%g128915128920%_))
                                              '()
                                              _%$%rest128799128837%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g128884128923%_
                                                      _%type-id128153%_)))))
                                           (declare (not safe))
                                           (_%$%g128856128927%_
                                            _%method-id128151%_))))))
                           (let ()
                             (declare (not safe))
                             (_%$%loop128794128818%_
                              _%$%target128791128812%_
                              '())))
                         (let ()
                           (declare (not safe))
                           (_%$%g128788128805%_ _%$%g128789128809%_))))))
               (let ()
                 (declare (not safe))
                 (_%$%g128788128805%_ _%$%g128789128809%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (declare (not safe))
                                           (_%$%g128787128931%_
                                            _%rest128155%_))))
                                      (__tmp160140
                                       (gx#stx-wrap-source
                                        (cons (gx#datum->syntax
                                               '#f
                                               'case-lambda/c)
                                              (begin
                                                (gx#syntax-check-splice-targets
                                                 _%$%body128596128671%_
                                                 _%$%g128184128486%_
                                                 _%$%self128702128740%_)
                                                (foldr (lambda (_%$%g128938128945%_
                                                                _%$%g128939128948%_
                                                                _%$%g128940128950%_
                                                                _%$%g128941128952%_)
                                                         (cons (cons (cons _%$%g128940128950%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%$%g128939128948%_)
                             (foldr (lambda (_%$%g128942128955%_
                                             _%$%g128943128958%_)
                                      (cons _%$%g128942128955%_
                                            _%$%g128943128958%_))
                                    '()
                                    _%$%g128938128945%_))
                       _%$%g128941128952%_))
               '()
               _%$%body128596128671%_
               _%$%g128184128486%_
               _%$%self128702128740%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (gx#stx-source _%stx127932%_))))
                                 (declare (not safe))
                                 (_%$%g128759128935%_ __tmp160140))))))
                 (let ()
                   (declare (not safe))
                   (_%$%loop128697128721%_ _%$%target128694128715%_ '())))
               (let ()
                 (declare (not safe))
                 (_%$%g128691128708%_ _%$%g128692128712%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g128691128708%_
                                                _%$%g128692128712%_)))))
                                      (__tmp160141
                                       (gx#stx-map
                                        (lambda (_%$%g128964128966%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%method-receiver127943%_
                                             _%$%g128964128966%_
                                             _%type-id128153%_)))
                                        (foldr (lambda (_%$%g128969128972%_
                                                        _%$%g128970128975%_)
                                                 (cons _%$%g128969128972%_
                                                       _%$%g128970128975%_))
                                               '()
                                               _%$%g128185128487%_))))
                                 (declare (not safe))
                                 (_%$%g128690128961%_ __tmp160141))))))
                 (let ()
                   (declare (not safe))
                   (_%$%loop128591128624%_ _%$%target128588128618%_ '())))
               (let ()
                 (declare (not safe))
                 (_%$%g128585128611%_ _%$%g128586128615%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g128585128611%_
                                                _%$%g128586128615%_)))))
                                      (__tmp160142
                                       (gx#stx-map
                                        (lambda (_%$%g128981128984%_
                                                 _%$%g128982128987%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%method-body127944%_
                                             _%$%g128981128984%_
                                             _%$%g128982128987%_
                                             '#f)))
                                        (foldr (lambda (_%$%g128989128992%_
                                                        _%$%g128990128995%_)
                                                 (cons _%$%g128989128992%_
                                                       _%$%g128990128995%_))
                                               '()
                                               _%$%receiver128528128566%_)
                                        (foldr (lambda (_%$%g128997129002%_
                                                        _%$%g128998129005%_)
                                                 (cons (foldr (lambda (_%$%g128999129008%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g129000129011%_)
                        (cons _%$%g128999129008%_ _%$%g129000129011%_))
                      '()
                      _%$%g128997129002%_)
               _%$%g128998129005%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '()
                                               _%$%g128183128484%_))))
                                 (declare (not safe))
                                 (_%$%g128584128978%_ __tmp160142))))))
                 (let ()
                   (declare (not safe))
                   (_%$%loop128523128547%_ _%$%target128520128541%_ '())))
               (let ()
                 (declare (not safe))
                 (_%$%g128517128534%_ _%$%g128518128538%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g128517128534%_
                                                _%$%g128518128538%_)))))
                                      (__tmp160143
                                       (gx#stx-map
                                        _%lambda-receiver127945%_
                                        (foldr (lambda (_%$%g129017129020%_
                                                        _%$%g129018129023%_)
                                                 (cons _%$%g129017129020%_
                                                       _%$%g129018129023%_))
                                               '()
                                               _%$%g128185128487%_))))
                                 (declare (not safe))
                                 (_%$%g128516129014%_ __tmp160143))))
                            (_%__kont156284156285%_
                             (lambda ()
                               (let* ((_%$%g128234128266%_
                                       (lambda (_%$%g128235128262%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g128235128262%_)))
                                      (_%$%g128233128383%_
                                       (lambda (_%$%g128235128270%_)
                                         (if (gx#stx-pair? _%$%g128235128270%_)
                                             (let ((_%$%e128240128273%_
                                                    (gx#syntax-e
                                                     _%$%g128235128270%_)))
                                               (let ((_%$%hd128241128277%_
                                                      (##car _%$%e128240128273%_))
                                                     (_%$%tl128242128280%_
                                                      (##cdr _%$%e128240128273%_)))
                                                 (if (gx#stx-pair?
                                                      _%$%tl128242128280%_)
                                                     (let ((_%$%e128243128283%_
                                                            (gx#syntax-e
                                                             _%$%tl128242128280%_)))
                                                       (let ((_%$%hd128244128287%_
                                                              (##car _%$%e128243128283%_))
                                                             (_%$%tl128245128290%_
                                                              (##cdr _%$%e128243128283%_)))
                                                         (if (gx#stx-pair?
                                                              _%$%tl128245128290%_)
                                                             (let ((_%$%e128246128293%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%tl128245128290%_)))
                       (let ((_%$%hd128247128297%_ (##car _%$%e128246128293%_))
                             (_%$%tl128248128300%_
                              (##cdr _%$%e128246128293%_)))
                         (if (gx#stx-pair? _%$%tl128248128300%_)
                             (let ((_%$%e128249128303%_
                                    (gx#syntax-e _%$%tl128248128300%_)))
                               (let ((_%$%hd128250128307%_
                                      (##car _%$%e128249128303%_))
                                     (_%$%tl128251128310%_
                                      (##cdr _%$%e128249128303%_)))
                                 (if (gx#stx-pair/null? _%$%hd128250128307%_)
                                     (let ((_g160144_
                                            (gx#syntax-split-splice
                                             _%$%hd128250128307%_
                                             '0)))
                                       (begin
                                         (let ((_g160145_
                                                (if (##values? _g160144_)
                                                    (##values-length _g160144_)
                                                    1)))
                                           (if (not (##fx= _g160145_ 2))
                                               (error "Context expects 2 values"
                                                      _g160145_)))
                                         (let ((_%$%target128252128313%_
                                                (##values-ref _g160144_ 0))
                                               (_%$%tl128254128316%_
                                                (##values-ref _g160144_ 1)))
                                           (if (gx#stx-null?
                                                _%$%tl128254128316%_)
                                               (letrec ((_%$%loop128255128319%_
                                                         (lambda (_%$%hd128253128323%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%rest128259128326%_)
                   (if (gx#stx-pair? _%$%hd128253128323%_)
                       (let ((_%$%e128256128328%_
                              (gx#syntax-e _%$%hd128253128323%_)))
                         (let ((_%$%lp-hd128257128332%_
                                (##car _%$%e128256128328%_))
                               (_%$%lp-tl128258128335%_
                                (##cdr _%$%e128256128328%_)))
                           (let ((__tmp160146
                                  (cons _%$%lp-hd128257128332%_
                                        _%$%rest128259128326%_)))
                             (declare (not safe))
                             (_%$%loop128255128319%_
                              _%$%lp-tl128258128335%_
                              __tmp160146))))
                       (let ((_%$%rest128260128338%_
                              (reverse _%$%rest128259128326%_)))
                         (if (gx#stx-null? _%$%tl128251128310%_)
                             (cons (gx#datum->syntax '#f 'defmethod)
                                   (cons (cons (gx#datum->syntax '#f '@method~)
                                               (cons _%$%hd128241128277%_
                                                     (cons _%$%hd128244128287%_
                                                           '())))
                                         (cons _%$%hd128247128297%_
                                               (foldr (lambda (_%$%g128374128377%_
                                                               _%$%g128375128380%_)
                                                        (cons _%$%g128374128377%_
                                                              _%$%g128375128380%_))
                                                      '()
                                                      _%$%rest128260128338%_))))
                             (let ()
                               (declare (not safe))
                               (_%$%g128234128266%_ _%$%g128235128270%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop128255128319%_
                                                    _%$%target128252128313%_
                                                    '())))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g128234128266%_
                                                  _%$%g128235128270%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g128234128266%_
                                        _%$%g128235128270%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g128234128266%_ _%$%g128235128270%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g128234128266%_ _%$%g128235128270%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g128234128266%_
                                                        _%$%g128235128270%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g128234128266%_
                                                _%$%g128235128270%_)))))
                                      (__tmp160147
                                       (list _%method-id128151%_
                                             _%type-id128153%_
                                             _%impl128154%_
                                             _%rest128155%_)))
                                 (declare (not safe))
                                 (_%$%g128233128383%_ __tmp160147)))))
                        (let* ((_%$%g128158128387%_
                                (lambda () (_%__kont156284156285%_)))
                               (_%__match156326156327%_
                                (lambda (_%$%e128187128394%_
                                         _%$%hd128188128398%_
                                         _%$%tl128189128401%_
                                         _%__splice156282156283%_
                                         _%$%target128190128404%_
                                         _%$%tl128192128407%_)
                                  (letrec ((_%$%loop128193128410%_
                                            (lambda (_%$%hd128191128414%_
                                                     _%$%body128197128417%_
                                                     _%$%args128198128418%_
                                                     _%$%self128199128419%_)
                                              (if (gx#stx-pair?
                                                   _%$%hd128191128414%_)
                                                  (let ((_%$%e128194128421%_
                                                         (gx#syntax-e
                                                          _%$%hd128191128414%_)))
                                                    (let ((_%$%lp-tl128196128428%_
                                                           (##cdr _%$%e128194128421%_))
                                                          (_%$%lp-hd128195128425%_
                                                           (##car _%$%e128194128421%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%lp-hd128195128425%_)
                                                          (let ((_%$%e128203128431%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%lp-hd128195128425%_)))
                    (let ((_%$%tl128205128438%_ (##cdr _%$%e128203128431%_))
                          (_%$%hd128204128435%_ (##car _%$%e128203128431%_)))
                      (if (gx#stx-pair? _%$%hd128204128435%_)
                          (let ((_%$%e128206128441%_
                                 (gx#syntax-e _%$%hd128204128435%_)))
                            (let ((_%$%tl128208128448%_
                                   (##cdr _%$%e128206128441%_))
                                  (_%$%hd128207128445%_
                                   (##car _%$%e128206128441%_)))
                              (if (gx#stx-pair/null? _%$%tl128205128438%_)
                                  (let ((_g160148_
                                         (gx#syntax-split-splice
                                          _%$%tl128205128438%_
                                          '0)))
                                    (begin
                                      (let ((_g160149_
                                             (if (##values? _g160148_)
                                                 (##values-length _g160148_)
                                                 1)))
                                        (if (not (##fx= _g160149_ 2))
                                            (error "Context expects 2 values"
                                                   _g160149_)))
                                      (let ((_%$%target128209128451%_
                                             (##values-ref _g160148_ 0))
                                            (_%$%tl128211128454%_
                                             (##values-ref _g160148_ 1)))
                                        (if (gx#stx-null? _%$%tl128211128454%_)
                                            (letrec ((_%$%loop128212128457%_
                                                      (lambda (_%$%hd128210128461%_
                                                               _%$%body128216128464%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd128210128461%_)
                                                            (let ((_%$%e128213128466%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd128210128461%_)))
                      (let ((_%$%lp-hd128214128470%_
                             (##car _%$%e128213128466%_))
                            (_%$%lp-tl128215128473%_
                             (##cdr _%$%e128213128466%_)))
                        (let ((__tmp160150
                               (cons _%$%lp-hd128214128470%_
                                     _%$%body128216128464%_)))
                          (declare (not safe))
                          (_%$%loop128212128457%_
                           _%$%lp-tl128215128473%_
                           __tmp160150))))
                    (let ((_%$%body128217128476%_
                           (reverse _%$%body128216128464%_)))
                      (let ((__tmp160153
                             (cons _%$%body128217128476%_
                                   _%$%body128197128417%_))
                            (__tmp160152
                             (cons _%$%tl128208128448%_
                                   _%$%args128198128418%_))
                            (__tmp160151
                             (cons _%$%hd128207128445%_
                                   _%$%self128199128419%_)))
                        (declare (not safe))
                        (_%$%loop128193128410%_
                         _%$%lp-tl128196128428%_
                         __tmp160153
                         __tmp160152
                         __tmp160151)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop128212128457%_
                                                 _%$%target128209128451%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g128158128387%_))))))
                                  (_%__kont156284156285%_))))
                          (_%__kont156284156285%_))))
                  (_%__kont156284156285%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%self128202128482%_
                                                         (reverse _%$%self128199128419%_))
                                                        (_%$%args128201128481%_
                                                         (reverse _%$%args128198128418%_))
                                                        (_%$%body128200128479%_
                                                         (reverse _%$%body128197128417%_)))
                                                    (let ((_%$%g128183128484%_
                                                           _%$%body128200128479%_)
                                                          (_%$%g128184128486%_
                                                           _%$%args128201128481%_)
                                                          (_%$%g128185128487%_
                                                           _%$%self128202128482%_)
                                                          (_%$%g128186128488%_
                                                           _%$%hd128188128398%_))
                                                      (if (and (gx#identifier?
                                                                _%$%g128186128488%_)
                                                               (or (gx#free-identifier=?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g128186128488%_
                            (gx#datum->syntax '#f 'case-lambda/c))
                           (gx#free-identifier=?
                            _%$%g128186128488%_
                            (gx#datum->syntax '#f 'case-lambda)))
                       (gx#stx-map
                        _%method-receiver?127942%_
                        (foldr (lambda (_%$%g128508128511%_
                                        _%$%g128509128514%_)
                                 (cons _%$%g128508128511%_
                                       _%$%g128509128514%_))
                               '()
                               _%$%g128185128487%_)))
                  (_%__kont156280156281%_
                   _%$%g128183128484%_
                   _%$%g128184128486%_
                   _%$%g128185128487%_
                   _%$%g128186128488%_)
                  (_%__kont156284156285%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%loop128193128410%_
                                       _%$%target128190128404%_
                                       '()
                                       '()
                                       '())))))
                               (_%__match156318156319%_
                                (lambda (_%$%e128187128394%_
                                         _%$%hd128188128398%_
                                         _%$%tl128189128401%_)
                                  (if (gx#stx-pair/null? _%$%tl128189128401%_)
                                      (let ((_%__splice156282156283%_
                                             (gx#syntax-split-splice->vector
                                              _%$%tl128189128401%_
                                              '0)))
                                        (let ((_%$%tl128192128407%_
                                               (##vector-ref
                                                _%__splice156282156283%_
                                                '1))
                                              (_%$%target128190128404%_
                                               (##vector-ref
                                                _%__splice156282156283%_
                                                '0)))
                                          (if (gx#stx-null?
                                               _%$%tl128192128407%_)
                                              (_%__match156326156327%_
                                               _%$%e128187128394%_
                                               _%$%hd128188128398%_
                                               _%$%tl128189128401%_
                                               _%__splice156282156283%_
                                               _%$%target128190128404%_
                                               _%$%tl128192128407%_)
                                              (_%__kont156284156285%_))))
                                      (_%__kont156284156285%_))))
                               (_%__match156312156313%_
                                (lambda (_%$%e128165129033%_
                                         _%$%hd128166129037%_
                                         _%$%tl128167129040%_
                                         _%$%e128168129043%_
                                         _%$%hd128169129047%_
                                         _%$%tl128170129050%_
                                         _%$%e128171129053%_
                                         _%$%hd128172129057%_
                                         _%$%tl128173129060%_
                                         _%__splice156278156279%_
                                         _%$%target128174129063%_
                                         _%$%tl128176129066%_)
                                  (letrec ((_%$%loop128177129069%_
                                            (lambda (_%$%hd128175129073%_
                                                     _%$%body128181129076%_)
                                              (if (gx#stx-pair?
                                                   _%$%hd128175129073%_)
                                                  (let ((_%$%e128178129078%_
                                                         (gx#syntax-e
                                                          _%$%hd128175129073%_)))
                                                    (let ((_%$%lp-tl128180129085%_
                                                           (##cdr _%$%e128178129078%_))
                                                          (_%$%lp-hd128179129082%_
                                                           (##car _%$%e128178129078%_)))
                                                      (let ((__tmp160154
                                                             (cons _%$%lp-hd128179129082%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body128181129076%_)))
                (declare (not safe))
                (_%$%loop128177129069%_ _%$%lp-tl128180129085%_ __tmp160154))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%body128182129088%_
                                                         (reverse _%$%body128181129076%_)))
                                                    (let ((_%$%g128161129091%_
                                                           _%$%body128182129088%_)
                                                          (_%$%g128162129093%_
                                                           _%$%tl128173129060%_)
                                                          (_%$%g128163129094%_
                                                           _%$%hd128172129057%_)
                                                          (_%$%g128164129095%_
                                                           _%$%hd128166129037%_))
                                                      (if (and (gx#identifier?
                                                                _%$%g128164129095%_)
                                                               (or (gx#free-identifier=?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g128164129095%_
                            (gx#datum->syntax '#f 'lambda/c))
                           (gx#free-identifier=?
                            _%$%g128164129095%_
                            (gx#datum->syntax '#f 'lambda)))
                       (let ()
                         (declare (not safe))
                         (_%method-receiver?127942%_ _%$%g128163129094%_)))
                  (_%__kont156276156277%_
                   _%$%g128161129091%_
                   _%$%g128162129093%_
                   _%$%g128163129094%_
                   _%$%g128164129095%_)
                  (_%__match156318156319%_
                   _%$%e128165129033%_
                   _%$%hd128166129037%_
                   _%$%tl128167129040%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%loop128177129069%_
                                       _%$%target128174129063%_
                                       '()))))))
                          (if (gx#stx-pair? _%__stx156273156275%_)
                              (let ((_%$%e128165129033%_
                                     (gx#syntax-e _%__stx156273156275%_)))
                                (let ((_%$%tl128167129040%_
                                       (##cdr _%$%e128165129033%_))
                                      (_%$%hd128166129037%_
                                       (##car _%$%e128165129033%_)))
                                  (if (gx#stx-pair? _%$%tl128167129040%_)
                                      (let ((_%$%e128168129043%_
                                             (gx#syntax-e
                                              _%$%tl128167129040%_)))
                                        (let ((_%$%tl128170129050%_
                                               (##cdr _%$%e128168129043%_))
                                              (_%$%hd128169129047%_
                                               (##car _%$%e128168129043%_)))
                                          (if (gx#stx-pair?
                                               _%$%hd128169129047%_)
                                              (let ((_%$%e128171129053%_
                                                     (gx#syntax-e
                                                      _%$%hd128169129047%_)))
                                                (let ((_%$%tl128173129060%_
                                                       (##cdr _%$%e128171129053%_))
                                                      (_%$%hd128172129057%_
                                                       (##car _%$%e128171129053%_)))
                                                  (if (gx#stx-pair/null?
                                                       _%$%tl128170129050%_)
                                                      (let ((_%__splice156278156279%_
                                                             (gx#syntax-split-splice->vector
                                                              _%$%tl128170129050%_
                                                              '0)))
                                                        (let ((_%$%tl128176129066%_
                                                               (##vector-ref
                                                                _%__splice156278156279%_
                                                                '1))
                                                              (_%$%target128174129063%_
                                                               (##vector-ref
                                                                _%__splice156278156279%_
                                                                '0)))
                                                          (if (gx#stx-null?
                                                               _%$%tl128176129066%_)
                                                              (_%__match156312156313%_
                                                               _%$%e128165129033%_
                                                               _%$%hd128166129037%_
                                                               _%$%tl128167129040%_
                                                               _%$%e128168129043%_
                                                               _%$%hd128169129047%_
                                                               _%$%tl128170129050%_
                                                               _%$%e128171129053%_
                                                               _%$%hd128172129057%_
                                                               _%$%tl128173129060%_
                                                               _%__splice156278156279%_
                                                               _%$%target128174129063%_
                                                               _%$%tl128176129066%_)
                                                              (_%__match156318156319%_
                                                               _%$%e128165129033%_
                                                               _%$%hd128166129037%_
                                                               _%$%tl128167129040%_))))
                                                      (_%__match156318156319%_
                                                       _%$%e128165129033%_
                                                       _%$%hd128166129037%_
                                                       _%$%tl128167129040%_))))
                                              (_%__match156318156319%_
                                               _%$%e128165129033%_
                                               _%$%hd128166129037%_
                                               _%$%tl128167129040%_))))
                                      (_%__match156318156319%_
                                       _%$%e128165129033%_
                                       _%$%hd128166129037%_
                                       _%$%tl128167129040%_))))
                              (_%__kont156284156285%_))))))))
          (let* ((_%$%g127954127992%_
                  (lambda (_%$%g127955127988%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g127955127988%_)))
                 (_%$%g127953128147%_
                  (lambda (_%$%g127955127996%_)
                    (if (gx#stx-pair? _%$%g127955127996%_)
                        (let ((_%$%e127960127999%_
                               (gx#syntax-e _%$%g127955127996%_)))
                          (let ((_%$%hd127961128003%_
                                 (##car _%$%e127960127999%_))
                                (_%$%tl127962128006%_
                                 (##cdr _%$%e127960127999%_)))
                            (if (gx#stx-pair? _%$%tl127962128006%_)
                                (let ((_%$%e127963128009%_
                                       (gx#syntax-e _%$%tl127962128006%_)))
                                  (let ((_%$%hd127964128013%_
                                         (##car _%$%e127963128009%_))
                                        (_%$%tl127965128016%_
                                         (##cdr _%$%e127963128009%_)))
                                    (if (gx#stx-pair? _%$%hd127964128013%_)
                                        (let ((_%$%e127966128019%_
                                               (gx#syntax-e
                                                _%$%hd127964128013%_)))
                                          (let ((_%$%hd127967128023%_
                                                 (##car _%$%e127966128019%_))
                                                (_%$%tl127968128026%_
                                                 (##cdr _%$%e127966128019%_)))
                                            (if (gx#identifier?
                                                 _%$%hd127967128023%_)
                                                (if (gx#free-identifier=?
                                                     |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g160155_|
                                                     _%$%hd127967128023%_)
                                                    (if (gx#stx-pair?
                                                         _%$%tl127968128026%_)
                                                        (let ((_%$%e127969128029%_
                                                               (gx#syntax-e
                                                                _%$%tl127968128026%_)))
                                                          (let ((_%$%hd127970128033%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e127969128029%_))
                        (_%$%tl127971128036%_ (##cdr _%$%e127969128029%_)))
                    (if (gx#stx-pair? _%$%tl127971128036%_)
                        (let ((_%$%e127972128039%_
                               (gx#syntax-e _%$%tl127971128036%_)))
                          (let ((_%$%hd127973128043%_
                                 (##car _%$%e127972128039%_))
                                (_%$%tl127974128046%_
                                 (##cdr _%$%e127972128039%_)))
                            (if (gx#stx-null? _%$%tl127974128046%_)
                                (if (gx#stx-pair? _%$%tl127965128016%_)
                                    (let ((_%$%e127975128049%_
                                           (gx#syntax-e _%$%tl127965128016%_)))
                                      (let ((_%$%hd127976128053%_
                                             (##car _%$%e127975128049%_))
                                            (_%$%tl127977128056%_
                                             (##cdr _%$%e127975128049%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl127977128056%_)
                                            (let ((_g160156_
                                                   (gx#syntax-split-splice
                                                    _%$%tl127977128056%_
                                                    '0)))
                                              (begin
                                                (let ((_g160157_
                                                       (if (##values?
                                                            _g160156_)
                                                           (##values-length
                                                            _g160156_)
                                                           1)))
                                                  (if (not (##fx= _g160157_ 2))
                                                      (error "Context expects 2 values"
                                                             _g160157_)))
                                                (let ((_%$%target127978128059%_
                                                       (##values-ref
                                                        _g160156_
                                                        0))
                                                      (_%$%tl127980128062%_
                                                       (##values-ref
                                                        _g160156_
                                                        1)))
                                                  (if (gx#stx-null?
                                                       _%$%tl127980128062%_)
                                                      (letrec ((_%$%loop127981128065%_
                                                                (lambda (_%$%hd127979128069%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%rest127985128072%_)
                          (if (gx#stx-pair? _%$%hd127979128069%_)
                              (let ((_%$%e127982128074%_
                                     (gx#syntax-e _%$%hd127979128069%_)))
                                (let ((_%$%lp-hd127983128078%_
                                       (##car _%$%e127982128074%_))
                                      (_%$%lp-tl127984128081%_
                                       (##cdr _%$%e127982128074%_)))
                                  (let ((__tmp160158
                                         (cons _%$%lp-hd127983128078%_
                                               _%$%rest127985128072%_)))
                                    (declare (not safe))
                                    (_%$%loop127981128065%_
                                     _%$%lp-tl127984128081%_
                                     __tmp160158))))
                              (let ((_%$%rest127986128084%_
                                     (reverse _%$%rest127985128072%_)))
                                (if (and (gx#identifier? _%$%hd127970128033%_)
                                         (gx#identifier? _%$%hd127973128043%_))
                                    (let ((_%klass128120%_
                                           (gx#syntax-local-value
                                            _%$%hd127973128043%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (class-instance?
                                             gerbil/core/mop~MOP-2#runtime-type-info::t
                                             _%klass128120%_))
                                          (if (let ((__tmp160159
                                                     (foldr (lambda (_%$%g128122128125%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g128123128128%_)
                      (cons _%$%g128122128125%_ _%$%g128123128128%_))
                    '()
                    _%$%rest127986128084%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%interface-declaration?127935%_
                                                 __tmp160159))
                                              (let ((__tmp160160
                                                     (foldr (lambda (_%$%g128130128133%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g128131128136%_)
                      (cons _%$%g128130128133%_ _%$%g128131128136%_))
                    '()
                    _%$%rest127986128084%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%generate-interface-method127938%_
                                                 _%$%hd127970128033%_
                                                 _%$%hd127973128043%_
                                                 _%$%hd127976128053%_
                                                 __tmp160160))
                                              (let ((__tmp160161
                                                     (foldr (lambda (_%$%g128138128141%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g128139128144%_)
                      (cons _%$%g128138128141%_ _%$%g128139128144%_))
                    '()
                    _%$%rest127986128084%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%generate-class-method127952%_
                                                 _%$%hd127970128033%_
                                                 _%$%hd127973128043%_
                                                 _%$%hd127976128053%_
                                                 __tmp160161)))
                                          (gx#raise-syntax-error
                                           '#f
                                           '"not a valid class type"
                                           _%stx127932%_
                                           _%$%hd127973128043%_
                                           _%klass128120%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g127954127992%_
                                       _%$%g127955127996%_))))))))
                (let ()
                  (declare (not safe))
                  (_%$%loop127981128065%_ _%$%target127978128059%_ '())))
              (let ()
                (declare (not safe))
                (_%$%g127954127992%_ _%$%g127955127996%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g127954127992%_
                                               _%$%g127955127996%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g127954127992%_
                                       _%$%g127955127996%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g127954127992%_ _%$%g127955127996%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g127954127992%_ _%$%g127955127996%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g127954127992%_ _%$%g127955127996%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g127954127992%_
                                                       _%$%g127955127996%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g127954127992%_
                                                   _%$%g127955127996%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g127954127992%_
                                           _%$%g127955127996%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g127954127992%_ _%$%g127955127996%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g127954127992%_ _%$%g127955127996%_))))))
            (declare (not safe))
            (_%$%g127953128147%_ _%stx127932%_)))))
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#with-receiver|
      (lambda (_%stx132065%_)
        (let* ((_%__stx156337156339%_ _%stx132065%_)
               (_%$%g132069132109%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx156337156339%_))))
          (let ((_%__kont156340156341%_
                 (lambda (_%$%g132071132245%_ _%$%g132072132247%_)
                   (let* ((_%$%g132262132270%_
                           (lambda (_%$%g132263132266%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g132263132266%_)))
                          (_%$%g132261132289%_
                           (lambda (_%$%g132263132274%_)
                             (cons (gx#datum->syntax '#f 'begin-annotation)
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                '@receiver)
                                               (cons _%$%g132263132274%_ '()))
                                         (cons _%$%g132071132245%_ '())))))
                          (__tmp160162
                           (gx#core-quote-syntax _%$%g132072132247%_)))
                     (declare (not safe))
                     (_%$%g132261132289%_ __tmp160162))))
                (_%__kont156342156343%_
                 (lambda (_%$%g132082132174%_
                          _%$%g132083132176%_
                          _%$%g132084132177%_
                          _%$%g132085132178%_)
                   (cons _%$%g132085132178%_
                         (cons _%$%g132084132177%_
                               (cons (cons (gx#datum->syntax '#f 'let)
                                           (cons '()
                                                 (cons _%$%g132083132176%_
                                                       (foldr (lambda (_%$%g132199132202%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g132200132205%_)
                        (cons _%$%g132199132202%_ _%$%g132200132205%_))
                      '()
                      _%$%g132082132174%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
            (let* ((_%__match156392156393%_
                    (lambda (_%$%e132086132116%_
                             _%$%hd132087132120%_
                             _%$%tl132088132123%_
                             _%$%e132089132126%_
                             _%$%hd132090132130%_
                             _%$%tl132091132133%_
                             _%$%e132092132136%_
                             _%$%hd132093132140%_
                             _%$%tl132094132143%_
                             _%__splice156344156345%_
                             _%$%target132095132146%_
                             _%$%tl132097132149%_)
                      (letrec ((_%$%loop132098132152%_
                                (lambda (_%$%hd132096132156%_
                                         _%$%rest132102132159%_)
                                  (if (gx#stx-pair? _%$%hd132096132156%_)
                                      (let ((_%$%e132099132161%_
                                             (gx#syntax-e
                                              _%$%hd132096132156%_)))
                                        (let ((_%$%lp-tl132101132168%_
                                               (##cdr _%$%e132099132161%_))
                                              (_%$%lp-hd132100132165%_
                                               (##car _%$%e132099132161%_)))
                                          (let ((__tmp160163
                                                 (cons _%$%lp-hd132100132165%_
                                                       _%$%rest132102132159%_)))
                                            (declare (not safe))
                                            (_%$%loop132098132152%_
                                             _%$%lp-tl132101132168%_
                                             __tmp160163))))
                                      (let ((_%$%rest132103132171%_
                                             (reverse _%$%rest132102132159%_)))
                                        (_%__kont156342156343%_
                                         _%$%rest132103132171%_
                                         _%$%hd132093132140%_
                                         _%$%hd132090132130%_
                                         _%$%hd132087132120%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop132098132152%_
                           _%$%target132095132146%_
                           '())))))
                   (_%__match156384156385%_
                    (lambda (_%$%e132086132116%_
                             _%$%hd132087132120%_
                             _%$%tl132088132123%_
                             _%$%e132089132126%_
                             _%$%hd132090132130%_
                             _%$%tl132091132133%_
                             _%$%e132092132136%_
                             _%$%hd132093132140%_
                             _%$%tl132094132143%_)
                      (if (gx#stx-pair/null? _%$%tl132094132143%_)
                          (let ((_%__splice156344156345%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl132094132143%_
                                  '0)))
                            (let ((_%$%tl132097132149%_
                                   (##vector-ref _%__splice156344156345%_ '1))
                                  (_%$%target132095132146%_
                                   (##vector-ref _%__splice156344156345%_ '0)))
                              (if (gx#stx-null? _%$%tl132097132149%_)
                                  (_%__match156392156393%_
                                   _%$%e132086132116%_
                                   _%$%hd132087132120%_
                                   _%$%tl132088132123%_
                                   _%$%e132089132126%_
                                   _%$%hd132090132130%_
                                   _%$%tl132091132133%_
                                   _%$%e132092132136%_
                                   _%$%hd132093132140%_
                                   _%$%tl132094132143%_
                                   _%__splice156344156345%_
                                   _%$%target132095132146%_
                                   _%$%tl132097132149%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g132069132109%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g132069132109%_))))))
              (if (gx#stx-pair? _%__stx156337156339%_)
                  (let ((_%$%e132073132215%_
                         (gx#syntax-e _%__stx156337156339%_)))
                    (let ((_%$%tl132075132222%_ (##cdr _%$%e132073132215%_))
                          (_%$%hd132074132219%_ (##car _%$%e132073132215%_)))
                      (if (gx#stx-pair? _%$%tl132075132222%_)
                          (let ((_%$%e132076132225%_
                                 (gx#syntax-e _%$%tl132075132222%_)))
                            (let ((_%$%tl132078132232%_
                                   (##cdr _%$%e132076132225%_))
                                  (_%$%hd132077132229%_
                                   (##car _%$%e132076132225%_)))
                              (if (gx#stx-pair? _%$%tl132078132232%_)
                                  (let ((_%$%e132079132235%_
                                         (gx#syntax-e _%$%tl132078132232%_)))
                                    (let ((_%$%tl132081132242%_
                                           (##cdr _%$%e132079132235%_))
                                          (_%$%hd132080132239%_
                                           (##car _%$%e132079132235%_)))
                                      (if (gx#stx-null? _%$%tl132081132242%_)
                                          (_%__kont156340156341%_
                                           _%$%hd132080132239%_
                                           _%$%hd132077132229%_)
                                          (_%__match156384156385%_
                                           _%$%e132073132215%_
                                           _%$%hd132074132219%_
                                           _%$%tl132075132222%_
                                           _%$%e132076132225%_
                                           _%$%hd132077132229%_
                                           _%$%tl132078132232%_
                                           _%$%e132079132235%_
                                           _%$%hd132080132239%_
                                           _%$%tl132081132242%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g132069132109%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g132069132109%_)))))
                  (let () (declare (not safe)) (_%$%g132069132109%_))))))))
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#declare-class/c|
      (lambda (_%stx132298%_)
        (letrec* ((_%mode132301%_ (gx#stx-car (gx#stx-cdr _%stx132298%_)))
                  (_%generate132303%_
                   (lambda (_%hd138707%_ _%slots138709%_ _%body138710%_)
                     (let* ((_%__stx156395156397%_ _%hd138707%_)
                            (_%$%g138714138736%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx156395156397%_))))
                       (let ((_%__kont156398156399%_
                              (lambda (_%$%g138716138810%_ _%$%g138717138812%_)
                                (let ((__tmp160164
                                       (foldr (lambda (_%$%g138834138837%_
                                                       _%$%g138835138840%_)
                                                (cons _%$%g138834138837%_
                                                      _%$%g138835138840%_))
                                              '()
                                              _%$%g138716138810%_)))
                                  (declare (not safe))
                                  (_%generate-defclass132319%_
                                   _%$%g138717138812%_
                                   __tmp160164
                                   _%slots138709%_
                                   _%body138710%_))))
                             (_%__kont156402156403%_
                              (lambda (_%$%g138730138754%_)
                                (let ()
                                  (declare (not safe))
                                  (_%generate-defclass132319%_
                                   _%$%g138730138754%_
                                   '()
                                   _%slots138709%_
                                   _%body138710%_))))
                             (_%__kont156404156405%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"bad class head"
                                 _%stx132298%_
                                 _%hd138707%_))))
                         (let* ((_%$%g138712138765%_
                                 (lambda ()
                                   (let ((_%$%g138730138754%_
                                          _%__stx156395156397%_))
                                     (if (gx#identifier? _%$%g138730138754%_)
                                         (_%__kont156402156403%_
                                          _%$%g138730138754%_)
                                         (_%__kont156404156405%_)))))
                                (_%__match156420156421%_
                                 (lambda (_%$%e138718138772%_
                                          _%$%hd138719138776%_
                                          _%$%tl138720138779%_
                                          _%__splice156400156401%_
                                          _%$%target138721138782%_
                                          _%$%tl138723138785%_)
                                   (letrec ((_%$%loop138724138788%_
                                             (lambda (_%$%hd138722138792%_
                                                      _%$%super138728138795%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd138722138792%_)
                                                   (let ((_%$%e138725138797%_
                                                          (gx#syntax-e
                                                           _%$%hd138722138792%_)))
                                                     (let ((_%$%lp-tl138727138804%_
                                                            (##cdr _%$%e138725138797%_))
                                                           (_%$%lp-hd138726138801%_
                                                            (##car _%$%e138725138797%_)))
                                                       (let ((__tmp160165
                                                              (cons _%$%lp-hd138726138801%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%super138728138795%_)))
                 (declare (not safe))
                 (_%$%loop138724138788%_
                  _%$%lp-tl138727138804%_
                  __tmp160165))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%super138729138807%_
                                                          (reverse _%$%super138728138795%_)))
                                                     (let ((_%$%g138716138810%_
                                                            _%$%super138729138807%_)
                                                           (_%$%g138717138812%_
                                                            _%$%hd138719138776%_))
                                                       (if (and (gx#identifier?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g138717138812%_)
                        (andmap gerbil/core/mop~MOP-2#syntax-local-class-type-info?
                                (foldr (lambda (_%$%g138826138829%_
                                                _%$%g138827138832%_)
                                         (cons _%$%g138826138829%_
                                               _%$%g138827138832%_))
                                       '()
                                       _%$%g138716138810%_)))
                   (_%__kont156398156399%_
                    _%$%g138716138810%_
                    _%$%g138717138812%_)
                   (let () (declare (not safe)) (_%$%g138712138765%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop138724138788%_
                                        _%$%target138721138782%_
                                        '()))))))
                           (if (gx#stx-pair? _%__stx156395156397%_)
                               (let ((_%$%e138718138772%_
                                      (gx#syntax-e _%__stx156395156397%_)))
                                 (let ((_%$%tl138720138779%_
                                        (##cdr _%$%e138718138772%_))
                                       (_%$%hd138719138776%_
                                        (##car _%$%e138718138772%_)))
                                   (if (gx#stx-pair/null? _%$%tl138720138779%_)
                                       (let ((_%__splice156400156401%_
                                              (gx#syntax-split-splice->vector
                                               _%$%tl138720138779%_
                                               '0)))
                                         (let ((_%$%tl138723138785%_
                                                (##vector-ref
                                                 _%__splice156400156401%_
                                                 '1))
                                               (_%$%target138721138782%_
                                                (##vector-ref
                                                 _%__splice156400156401%_
                                                 '0)))
                                           (if (gx#stx-null?
                                                _%$%tl138723138785%_)
                                               (_%__match156420156421%_
                                                _%$%e138718138772%_
                                                _%$%hd138719138776%_
                                                _%$%tl138720138779%_
                                                _%__splice156400156401%_
                                                _%$%target138721138782%_
                                                _%$%tl138723138785%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g138712138765%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g138712138765%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g138712138765%_))))))))
                  (_%check-typedef-body!132304%_
                   (lambda (_%body138698%_)
                     (letrec ((_%body-opt?138701%_
                               (lambda (_%key138704%_)
                                 (memq (gx#stx-e _%key138704%_)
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
                       (if (gx#stx-plist? _%body138698%_ _%body-opt?138701%_)
                           '#!void
                           (gx#raise-syntax-error
                            '#f
                            '"invalid defclass body"
                            _%stx132298%_
                            _%body138698%_)))))
                  (_%slot-name132305%_
                   (lambda (_%slot-spec138695%_)
                     (gx#stx-e
                      (if (gx#identifier? _%slot-spec138695%_)
                          _%slot-spec138695%_
                          (gx#stx-car _%slot-spec138695%_)))))
                  (_%slot-contract132306%_
                   (lambda (_%slot-spec138576%_)
                     (let* ((_%__stx156423156425%_ _%slot-spec138576%_)
                            (_%$%g138581138602%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx156423156425%_))))
                       (let ((_%__kont156426156427%_
                              (lambda (_%$%g138583138682%_) '#f))
                             (_%__kont156428156429%_
                              (lambda (_%$%g138584138660%_ _%$%g138585138662%_)
                                '#f))
                             (_%__kont156430156431%_
                              (lambda (_%$%g138592138619%_ _%$%g138593138621%_)
                                _%$%g138592138619%_)))
                         (let* ((_%$%g138579138675%_
                                 (lambda ()
                                   (if (gx#stx-pair? _%__stx156423156425%_)
                                       (let ((_%$%e138586138640%_
                                              (gx#syntax-e
                                               _%__stx156423156425%_)))
                                         (let ((_%$%tl138588138647%_
                                                (##cdr _%$%e138586138640%_))
                                               (_%$%hd138587138644%_
                                                (##car _%$%e138586138640%_)))
                                           (if (gx#stx-pair?
                                                _%$%tl138588138647%_)
                                               (let ((_%$%e138589138650%_
                                                      (gx#syntax-e
                                                       _%$%tl138588138647%_)))
                                                 (let ((_%$%tl138591138657%_
                                                        (##cdr _%$%e138589138650%_))
                                                       (_%$%hd138590138654%_
                                                        (##car _%$%e138589138650%_)))
                                                   (if (gx#stx-null?
                                                        _%$%tl138591138657%_)
                                                       (_%__kont156428156429%_
                                                        _%$%hd138590138654%_
                                                        _%$%hd138587138644%_)
                                                       (_%__kont156430156431%_
                                                        _%$%tl138588138647%_
                                                        _%$%hd138587138644%_))))
                                               (_%__kont156430156431%_
                                                _%$%tl138588138647%_
                                                _%$%hd138587138644%_))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g138581138602%_)))))
                                (_%$%g138583138682%_ _%__stx156423156425%_))
                           (if (gx#identifier? _%$%g138583138682%_)
                               (_%__kont156426156427%_ _%$%g138583138682%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g138579138675%_))))))))
                  (_%contract-normalize132307%_
                   (lambda (_%contract138404%_)
                     (let* ((_%__stx156455156457%_ _%contract138404%_)
                            (_%$%g138409138439%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx156455156457%_))))
                       (let ((_%__kont156458156459%_
                              (lambda (_%$%g138411138547%_)
                                (let ((__tmp160166
                                       (foldr (lambda (_%$%g138563138566%_
                                                       _%$%g138564138569%_)
                                                (cons _%$%g138563138566%_
                                                      _%$%g138564138569%_))
                                              '()
                                              _%$%g138411138547%_)))
                                  (declare (not safe))
                                  (_%contract-normalize132307%_ __tmp160166))))
                             (_%__kont156462156463%_
                              (lambda (_%$%g138427138477%_) '#f))
                             (_%__kont156464156465%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (|gerbil/core/contract~TypeCast[1]#normalized-formal-contract|
                                   _%contract138404%_)))))
                         (let* ((_%$%g138407138492%_
                                 (lambda ()
                                   (if (gx#stx-pair? _%__stx156455156457%_)
                                       (let ((_%$%e138428138457%_
                                              (gx#syntax-e
                                               _%__stx156455156457%_)))
                                         (let ((_%$%tl138430138464%_
                                                (##cdr _%$%e138428138457%_))
                                               (_%$%hd138429138461%_
                                                (##car _%$%e138428138457%_)))
                                           (if (gx#identifier?
                                                _%$%hd138429138461%_)
                                               (if (gx#free-identifier=?
                                                    |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g160167_|
                                                    _%$%hd138429138461%_)
                                                   (if (gx#stx-pair?
                                                        _%$%tl138430138464%_)
                                                       (let ((_%$%e138431138467%_
                                                              (gx#syntax-e
                                                               _%$%tl138430138464%_)))
                                                         (let ((_%$%tl138433138474%_
                                                                (##cdr _%$%e138431138467%_))
                                                               (_%$%hd138432138471%_
                                                                (##car _%$%e138431138467%_)))
                                                           (if (gx#stx-null?
                                                                _%$%tl138433138474%_)
                                                               (_%__kont156462156463%_
                                                                _%$%hd138432138471%_)
                                                               (_%__kont156464156465%_))))
                                                       (_%__kont156464156465%_))
                                                   (_%__kont156464156465%_))
                                               (_%__kont156464156465%_))))
                                       (_%__kont156464156465%_))))
                                (_%__match156492156493%_
                                 (lambda (_%__splice156460156461%_
                                          _%$%target138412138499%_
                                          _%$%tl138414138502%_
                                          _%$%e138421138505%_
                                          _%$%hd138422138509%_
                                          _%$%tl138423138512%_
                                          _%$%e138424138515%_
                                          _%$%hd138425138519%_
                                          _%$%tl138426138522%_)
                                   (letrec ((_%$%loop138415138525%_
                                             (lambda (_%$%hd138413138529%_
                                                      _%$%pre138419138532%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd138413138529%_)
                                                   (let ((_%$%e138416138534%_
                                                          (gx#syntax-e
                                                           _%$%hd138413138529%_)))
                                                     (let ((_%$%lp-tl138418138541%_
                                                            (##cdr _%$%e138416138534%_))
                                                           (_%$%lp-hd138417138538%_
                                                            (##car _%$%e138416138534%_)))
                                                       (let ((__tmp160168
                                                              (cons _%$%lp-hd138417138538%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%pre138419138532%_)))
                 (declare (not safe))
                 (_%$%loop138415138525%_
                  _%$%lp-tl138418138541%_
                  __tmp160168))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%pre138420138544%_
                                                          (reverse _%$%pre138419138532%_)))
                                                     (_%__kont156458156459%_
                                                      _%$%pre138420138544%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop138415138525%_
                                        _%$%target138412138499%_
                                        '()))))))
                           (if (gx#stx-pair/null? _%__stx156455156457%_)
                               (if (fx>= (gx#stx-length _%__stx156455156457%_)
                                         '2)
                                   (let ((_%__splice156460156461%_
                                          (gx#syntax-split-splice->vector
                                           _%__stx156455156457%_
                                           '2)))
                                     (let ((_%$%tl138414138502%_
                                            (##vector-ref
                                             _%__splice156460156461%_
                                             '1))
                                           (_%$%target138412138499%_
                                            (##vector-ref
                                             _%__splice156460156461%_
                                             '0)))
                                       (if (gx#stx-pair? _%$%tl138414138502%_)
                                           (let ((_%$%e138421138505%_
                                                  (gx#syntax-e
                                                   _%$%tl138414138502%_)))
                                             (let ((_%$%tl138423138512%_
                                                    (##cdr _%$%e138421138505%_))
                                                   (_%$%hd138422138509%_
                                                    (##car _%$%e138421138505%_)))
                                               (if (gx#identifier?
                                                    _%$%hd138422138509%_)
                                                   (if (gx#free-identifier=?
                                                        |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g160169_|
                                                        _%$%hd138422138509%_)
                                                       (if (gx#stx-pair?
                                                            _%$%tl138423138512%_)
                                                           (let ((_%$%e138424138515%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%tl138423138512%_)))
                     (let ((_%$%tl138426138522%_ (##cdr _%$%e138424138515%_))
                           (_%$%hd138425138519%_ (##car _%$%e138424138515%_)))
                       (if (gx#stx-null? _%$%tl138426138522%_)
                           (_%__match156492156493%_
                            _%__splice156460156461%_
                            _%$%target138412138499%_
                            _%$%tl138414138502%_
                            _%$%e138421138505%_
                            _%$%hd138422138509%_
                            _%$%tl138423138512%_
                            _%$%e138424138515%_
                            _%$%hd138425138519%_
                            _%$%tl138426138522%_)
                           (let ()
                             (declare (not safe))
                             (_%$%g138407138492%_)))))
                   (let () (declare (not safe)) (_%$%g138407138492%_)))
               (let () (declare (not safe)) (_%$%g138407138492%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g138407138492%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g138407138492%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g138407138492%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g138407138492%_))))))))
                  (_%slot-contract-type132308%_
                   (lambda (_%slot-spec138394%_)
                     (let ((_%$%contract138396138398%_
                            (let ()
                              (declare (not safe))
                              (_%slot-contract132306%_ _%slot-spec138394%_))))
                       (if _%$%contract138396138398%_
                           (let ((_%contract138401%_
                                  _%$%contract138396138398%_))
                             (declare (not safe))
                             (_%contract-type132309%_ _%contract138401%_))
                           '#f))))
                  (_%contract-type132309%_
                   (lambda (_%contract138202%_)
                     (let* ((_%__stx156513156515%_
                             (let ()
                               (declare (not safe))
                               (|gerbil/core/contract~TypeCast[1]#normalized-formal-contract|
                                _%contract138202%_)))
                            (_%$%g138207138239%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx156513156515%_))))
                       (let ((_%__kont156516156517%_
                              (lambda (_%$%g138209138361%_
                                       _%$%g138210138363%_
                                       _%$%g138211138364%_)
                                _%$%g138210138363%_))
                             (_%__kont156518156519%_
                              (lambda (_%$%g138218138297%_
                                       _%$%g138219138299%_
                                       _%$%g138220138300%_
                                       _%$%g138221138301%_)
                                _%$%g138219138299%_))
                             (_%__kont156520156521%_ (lambda () '#f)))
                         (let* ((_%__match156562156563%_
                                 (lambda (_%$%e138222138257%_
                                          _%$%hd138223138261%_
                                          _%$%tl138224138264%_
                                          _%$%e138225138267%_
                                          _%$%hd138226138271%_
                                          _%$%tl138227138274%_
                                          _%$%e138228138277%_
                                          _%$%hd138229138281%_
                                          _%$%tl138230138284%_
                                          _%$%e138231138287%_
                                          _%$%hd138232138291%_
                                          _%$%tl138233138294%_)
                                   (let ((_%$%g138218138297%_
                                          _%$%tl138233138294%_)
                                         (_%$%g138219138299%_
                                          _%$%hd138232138291%_)
                                         (_%$%g138220138300%_
                                          _%$%hd138229138281%_)
                                         (_%$%g138221138301%_
                                          _%$%hd138226138271%_))
                                     (if (and (gx#identifier?
                                               _%$%g138220138300%_)
                                              (or (gx#free-identifier=?
                                                   _%$%g138220138300%_
                                                   (gx#datum->syntax '#f ':))
                                                  (gx#free-identifier=?
                                                   _%$%g138220138300%_
                                                   (gx#datum->syntax '#f ':?))
                                                  (gx#free-identifier=?
                                                   _%$%g138220138300%_
                                                   (gx#datum->syntax '#f ':-))
                                                  (gx#free-identifier=?
                                                   _%$%g138220138300%_
                                                   (gx#datum->syntax
                                                    '#f
                                                    '::-))))
                                         (_%__kont156518156519%_
                                          _%$%g138218138297%_
                                          _%$%g138219138299%_
                                          _%$%g138220138300%_
                                          _%$%g138221138301%_)
                                         (_%__kont156520156521%_)))))
                                (_%__match156540156541%_
                                 (lambda (_%$%e138222138257%_
                                          _%$%hd138223138261%_
                                          _%$%tl138224138264%_)
                                   (if (gx#identifier? _%$%hd138223138261%_)
                                       (if (gx#free-identifier=?
                                            |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g160170_|
                                            _%$%hd138223138261%_)
                                           (if (gx#stx-pair?
                                                _%$%tl138224138264%_)
                                               (let ((_%$%e138225138267%_
                                                      (gx#syntax-e
                                                       _%$%tl138224138264%_)))
                                                 (let ((_%$%tl138227138274%_
                                                        (##cdr _%$%e138225138267%_))
                                                       (_%$%hd138226138271%_
                                                        (##car _%$%e138225138267%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%tl138227138274%_)
                                                       (let ((_%$%e138228138277%_
                                                              (gx#syntax-e
                                                               _%$%tl138227138274%_)))
                                                         (let ((_%$%tl138230138284%_
                                                                (##cdr _%$%e138228138277%_))
                                                               (_%$%hd138229138281%_
                                                                (##car _%$%e138228138277%_)))
                                                           (if (gx#stx-pair?
                                                                _%$%tl138230138284%_)
                                                               (let ((_%$%e138231138287%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%tl138230138284%_)))
                         (let ((_%$%tl138233138294%_
                                (##cdr _%$%e138231138287%_))
                               (_%$%hd138232138291%_
                                (##car _%$%e138231138287%_)))
                           (_%__match156562156563%_
                            _%$%e138222138257%_
                            _%$%hd138223138261%_
                            _%$%tl138224138264%_
                            _%$%e138225138267%_
                            _%$%hd138226138271%_
                            _%$%tl138227138274%_
                            _%$%e138228138277%_
                            _%$%hd138229138281%_
                            _%$%tl138230138284%_
                            _%$%e138231138287%_
                            _%$%hd138232138291%_
                            _%$%tl138233138294%_)))
                       (_%__kont156520156521%_))))
               (_%__kont156520156521%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont156520156521%_))
                                           (_%__kont156520156521%_))
                                       (_%__kont156520156521%_))))
                                (_%__match156534156535%_
                                 (lambda (_%$%e138212138341%_
                                          _%$%hd138213138345%_
                                          _%$%tl138214138348%_
                                          _%$%e138215138351%_
                                          _%$%hd138216138355%_
                                          _%$%tl138217138358%_)
                                   (let ((_%$%g138209138361%_
                                          _%$%tl138217138358%_)
                                         (_%$%g138210138363%_
                                          _%$%hd138216138355%_)
                                         (_%$%g138211138364%_
                                          _%$%hd138213138345%_))
                                     (if (and (gx#identifier?
                                               _%$%g138211138364%_)
                                              (or (gx#free-identifier=?
                                                   _%$%g138211138364%_
                                                   (gx#datum->syntax '#f ':))
                                                  (gx#free-identifier=?
                                                   _%$%g138211138364%_
                                                   (gx#datum->syntax '#f ':?))
                                                  (gx#free-identifier=?
                                                   _%$%g138211138364%_
                                                   (gx#datum->syntax '#f ':-))
                                                  (gx#free-identifier=?
                                                   _%$%g138211138364%_
                                                   (gx#datum->syntax
                                                    '#f
                                                    '::-))))
                                         (_%__kont156516156517%_
                                          _%$%g138209138361%_
                                          _%$%g138210138363%_
                                          _%$%g138211138364%_)
                                         (_%__match156540156541%_
                                          _%$%e138212138341%_
                                          _%$%hd138213138345%_
                                          _%$%tl138214138348%_))))))
                           (if (gx#stx-pair? _%__stx156513156515%_)
                               (let ((_%$%e138212138341%_
                                      (gx#syntax-e _%__stx156513156515%_)))
                                 (let ((_%$%tl138214138348%_
                                        (##cdr _%$%e138212138341%_))
                                       (_%$%hd138213138345%_
                                        (##car _%$%e138212138341%_)))
                                   (if (gx#stx-pair? _%$%tl138214138348%_)
                                       (let ((_%$%e138215138351%_
                                              (gx#syntax-e
                                               _%$%tl138214138348%_)))
                                         (let ((_%$%tl138217138358%_
                                                (##cdr _%$%e138215138351%_))
                                               (_%$%hd138216138355%_
                                                (##car _%$%e138215138351%_)))
                                           (_%__match156534156535%_
                                            _%$%e138212138341%_
                                            _%$%hd138213138345%_
                                            _%$%tl138214138348%_
                                            _%$%e138215138351%_
                                            _%$%hd138216138355%_
                                            _%$%tl138217138358%_)))
                                       (_%__match156540156541%_
                                        _%$%e138212138341%_
                                        _%$%hd138213138345%_
                                        _%$%tl138214138348%_))))
                               (_%__kont156520156521%_)))))))
                  (_%contract-predicate132310%_
                   (lambda (_%contract138124%_)
                     (let* ((_%__stx156565156567%_ _%contract138124%_)
                            (_%$%g138128138143%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx156565156567%_))))
                       (let ((_%__kont156568156569%_
                              (lambda (_%$%g138130138181%_ _%$%g138131138183%_)
                                _%$%g138131138183%_))
                             (_%__kont156570156571%_ (lambda () '#f)))
                         (if (gx#stx-pair? _%__stx156565156567%_)
                             (let ((_%$%e138132138161%_
                                    (gx#syntax-e _%__stx156565156567%_)))
                               (let ((_%$%tl138134138168%_
                                      (##cdr _%$%e138132138161%_))
                                     (_%$%hd138133138165%_
                                      (##car _%$%e138132138161%_)))
                                 (if (gx#identifier? _%$%hd138133138165%_)
                                     (if (gx#free-identifier=?
                                          |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g160171_|
                                          _%$%hd138133138165%_)
                                         (if (gx#stx-pair?
                                              _%$%tl138134138168%_)
                                             (let ((_%$%e138135138171%_
                                                    (gx#syntax-e
                                                     _%$%tl138134138168%_)))
                                               (let ((_%$%tl138137138178%_
                                                      (##cdr _%$%e138135138171%_))
                                                     (_%$%hd138136138175%_
                                                      (##car _%$%e138135138171%_)))
                                                 (_%__kont156568156569%_
                                                  _%$%tl138137138178%_
                                                  _%$%hd138136138175%_)))
                                             (_%__kont156570156571%_))
                                         (_%__kont156570156571%_))
                                     (_%__kont156570156571%_))))
                             (_%__kont156570156571%_))))))
                  (_%slot-default132311%_
                   (lambda (_%slot-spec137954%_)
                     (let* ((_%__stx156591156593%_ _%slot-spec137954%_)
                            (_%$%g137959137991%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx156591156593%_))))
                       (let ((_%__kont156594156595%_
                              (lambda (_%$%g137961138105%_ _%$%g137962138107%_)
                                _%$%g137961138105%_))
                             (_%__kont156596156597%_
                              (lambda (_%$%g137969138057%_ _%$%g137970138059%_)
                                _%$%g137969138057%_))
                             (_%__kont156600156601%_ (lambda () '#f)))
                         (let* ((_%__match156642156643%_
                                 (lambda (_%__splice156598156599%_
                                          _%$%target137971138009%_
                                          _%$%tl137973138012%_
                                          _%$%e137980138015%_
                                          _%$%hd137981138019%_
                                          _%$%tl137982138022%_
                                          _%$%e137983138025%_
                                          _%$%hd137984138029%_
                                          _%$%tl137985138032%_)
                                   (letrec ((_%$%loop137974138035%_
                                             (lambda (_%$%hd137972138039%_
                                                      _%$%id137978138042%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd137972138039%_)
                                                   (let ((_%$%e137975138044%_
                                                          (gx#syntax-e
                                                           _%$%hd137972138039%_)))
                                                     (let ((_%$%lp-tl137977138051%_
                                                            (##cdr _%$%e137975138044%_))
                                                           (_%$%lp-hd137976138048%_
                                                            (##car _%$%e137975138044%_)))
                                                       (let ((__tmp160172
                                                              (cons _%$%lp-hd137976138048%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%id137978138042%_)))
                 (declare (not safe))
                 (_%$%loop137974138035%_
                  _%$%lp-tl137977138051%_
                  __tmp160172))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%id137979138054%_
                                                          (reverse _%$%id137978138042%_)))
                                                     (_%__kont156596156597%_
                                                      _%$%hd137984138029%_
                                                      _%$%id137979138054%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop137974138035%_
                                        _%$%target137971138009%_
                                        '())))))
                                (_%$%g137957138078%_
                                 (lambda ()
                                   (if (gx#stx-pair/null?
                                        _%__stx156591156593%_)
                                       (if (fx>= (gx#stx-length
                                                  _%__stx156591156593%_)
                                                 '2)
                                           (let ((_%__splice156598156599%_
                                                  (gx#syntax-split-splice->vector
                                                   _%__stx156591156593%_
                                                   '2)))
                                             (let ((_%$%tl137973138012%_
                                                    (##vector-ref
                                                     _%__splice156598156599%_
                                                     '1))
                                                   (_%$%target137971138009%_
                                                    (##vector-ref
                                                     _%__splice156598156599%_
                                                     '0)))
                                               (if (gx#stx-pair?
                                                    _%$%tl137973138012%_)
                                                   (let ((_%$%e137980138015%_
                                                          (gx#syntax-e
                                                           _%$%tl137973138012%_)))
                                                     (let ((_%$%tl137982138022%_
                                                            (##cdr _%$%e137980138015%_))
                                                           (_%$%hd137981138019%_
                                                            (##car _%$%e137980138015%_)))
                                                       (if (gx#identifier?
                                                            _%$%hd137981138019%_)
                                                           (if (gx#free-identifier=?
                                                                |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g160173_|
                                                                _%$%hd137981138019%_)
                                                               (if (gx#stx-pair?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%tl137982138022%_)
                           (let ((_%$%e137983138025%_
                                  (gx#syntax-e _%$%tl137982138022%_)))
                             (let ((_%$%tl137985138032%_
                                    (##cdr _%$%e137983138025%_))
                                   (_%$%hd137984138029%_
                                    (##car _%$%e137983138025%_)))
                               (if (gx#stx-null? _%$%tl137985138032%_)
                                   (_%__match156642156643%_
                                    _%__splice156598156599%_
                                    _%$%target137971138009%_
                                    _%$%tl137973138012%_
                                    _%$%e137980138015%_
                                    _%$%hd137981138019%_
                                    _%$%tl137982138022%_
                                    _%$%e137983138025%_
                                    _%$%hd137984138029%_
                                    _%$%tl137985138032%_)
                                   (_%__kont156600156601%_))))
                           (_%__kont156600156601%_))
                       (_%__kont156600156601%_))
                   (_%__kont156600156601%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont156600156601%_))))
                                           (_%__kont156600156601%_))
                                       (_%__kont156600156601%_)))))
                           (if (gx#stx-pair? _%__stx156591156593%_)
                               (let ((_%$%e137963138085%_
                                      (gx#syntax-e _%__stx156591156593%_)))
                                 (let ((_%$%tl137965138092%_
                                        (##cdr _%$%e137963138085%_))
                                       (_%$%hd137964138089%_
                                        (##car _%$%e137963138085%_)))
                                   (if (gx#stx-pair? _%$%tl137965138092%_)
                                       (let ((_%$%e137966138095%_
                                              (gx#syntax-e
                                               _%$%tl137965138092%_)))
                                         (let ((_%$%tl137968138102%_
                                                (##cdr _%$%e137966138095%_))
                                               (_%$%hd137967138099%_
                                                (##car _%$%e137966138095%_)))
                                           (if (gx#stx-null?
                                                _%$%tl137968138102%_)
                                               (_%__kont156594156595%_
                                                _%$%hd137967138099%_
                                                _%$%hd137964138089%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g137957138078%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g137957138078%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g137957138078%_))))))))
                  (_%check-slot-declarations!132312%_
                   (lambda (_%slot137718%_
                            _%a137720%_
                            _%ac137721%_
                            _%b137722%_
                            _%bc137723%_)
                     (letrec ((_%sigil137725%_
                               (lambda (_%contract137761%_)
                                 (if _%contract137761%_
                                     (let* ((_%__stx156645156647%_
                                             _%contract137761%_)
                                            (_%$%g137766137801%_
                                             (lambda ()
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%__stx156645156647%_))))
                                       (let ((_%__kont156648156649%_
                                              (lambda (_%$%g137768137931%_
                                                       _%$%g137769137933%_)
                                                _%$%g137768137931%_))
                                             (_%__kont156650156651%_
                                              (lambda (_%$%g137782137871%_)
                                                '#f))
                                             (_%__kont156652156653%_
                                              (lambda (_%$%g137789137828%_)
                                                _%$%g137789137828%_)))
                                         (let* ((_%__match156708156709%_
                                                 (lambda (_%$%e137790137808%_
                                                          _%$%hd137791137812%_
                                                          _%$%tl137792137815%_)
                                                   (if (gx#stx-pair?
                                                        _%$%tl137792137815%_)
                                                       (let ((_%$%e137793137818%_
                                                              (gx#syntax-e
                                                               _%$%tl137792137815%_)))
                                                         (let ((_%$%tl137795137825%_
                                                                (##cdr _%$%e137793137818%_))
                                                               (_%$%hd137794137822%_
                                                                (##car _%$%e137793137818%_)))
                                                           (if (gx#stx-null?
                                                                _%$%tl137795137825%_)
                                                               (_%__kont156652156653%_
                                                                _%$%hd137791137812%_)
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (_%$%g137766137801%_)))))
               (let () (declare (not safe)) (_%$%g137766137801%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match156700156701%_
                                                 (lambda (_%$%e137783137851%_
                                                          _%$%hd137784137855%_
                                                          _%$%tl137785137858%_
                                                          _%$%e137786137861%_
                                                          _%$%hd137787137865%_
                                                          _%$%tl137788137868%_)
                                                   (if (gx#stx-null?
                                                        _%$%tl137788137868%_)
                                                       (_%__kont156650156651%_
                                                        _%$%hd137787137865%_)
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%$%g137766137801%_))))))
                                           (if (gx#stx-pair?
                                                _%__stx156645156647%_)
                                               (let ((_%$%e137770137891%_
                                                      (gx#syntax-e
                                                       _%__stx156645156647%_)))
                                                 (let ((_%$%tl137772137898%_
                                                        (##cdr _%$%e137770137891%_))
                                                       (_%$%hd137771137895%_
                                                        (##car _%$%e137770137891%_)))
                                                   (if (gx#identifier?
                                                        _%$%hd137771137895%_)
                                                       (if (gx#free-identifier=?
                                                            |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g160174_|
                                                            _%$%hd137771137895%_)
                                                           (if (gx#stx-pair?
                                                                _%$%tl137772137898%_)
                                                               (let ((_%$%e137773137901%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%tl137772137898%_)))
                         (let ((_%$%tl137775137908%_
                                (##cdr _%$%e137773137901%_))
                               (_%$%hd137774137905%_
                                (##car _%$%e137773137901%_)))
                           (if (gx#stx-pair? _%$%tl137775137908%_)
                               (let ((_%$%e137776137911%_
                                      (gx#syntax-e _%$%tl137775137908%_)))
                                 (let ((_%$%tl137778137918%_
                                        (##cdr _%$%e137776137911%_))
                                       (_%$%hd137777137915%_
                                        (##car _%$%e137776137911%_)))
                                   (if (gx#stx-pair? _%$%tl137778137918%_)
                                       (let ((_%$%e137779137921%_
                                              (gx#syntax-e
                                               _%$%tl137778137918%_)))
                                         (let ((_%$%tl137781137928%_
                                                (##cdr _%$%e137779137921%_))
                                               (_%$%hd137780137925%_
                                                (##car _%$%e137779137921%_)))
                                           (if (gx#stx-null?
                                                _%$%tl137781137928%_)
                                               (_%__kont156648156649%_
                                                _%$%hd137777137915%_
                                                _%$%hd137774137905%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g137766137801%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g137766137801%_)))))
                               (_%__match156700156701%_
                                _%$%e137770137891%_
                                _%$%hd137771137895%_
                                _%$%tl137772137898%_
                                _%$%e137773137901%_
                                _%$%hd137774137905%_
                                _%$%tl137775137908%_))))
                       (let () (declare (not safe)) (_%$%g137766137801%_)))
                   (_%__match156708156709%_
                    _%$%e137770137891%_
                    _%$%hd137771137895%_
                    _%$%tl137772137898%_))
               (_%__match156708156709%_
                _%$%e137770137891%_
                _%$%hd137771137895%_
                _%$%tl137772137898%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g137766137801%_))))))
                                     '#f)))
                              (_%same-id?137727%_
                               (lambda (_%a137757%_ _%b137759%_)
                                 (if _%a137757%_
                                     (if (gx#identifier? _%a137757%_)
                                         (if (gx#identifier? _%b137759%_)
                                             (gx#free-identifier=?
                                              _%a137757%_
                                              _%b137759%_)
                                             '#f)
                                         '#f)
                                     (not _%b137759%_)))))
                       (let ((_%a-mode137729%_
                              (let ()
                                (declare (not safe))
                                (_%sigil137725%_ _%ac137721%_)))
                             (_%b-mode137731%_
                              (let ()
                                (declare (not safe))
                                (_%sigil137725%_ _%bc137723%_))))
                         (if (and (let ()
                                    (declare (not safe))
                                    (_%same-id?137727%_
                                     _%a-mode137729%_
                                     _%b-mode137731%_))
                                  (let ((__tmp160176
                                         (and _%ac137721%_
                                              (let ()
                                                (declare (not safe))
                                                (_%contract-predicate132310%_
                                                 _%ac137721%_))))
                                        (__tmp160175
                                         (and _%bc137723%_
                                              (let ()
                                                (declare (not safe))
                                                (_%contract-predicate132310%_
                                                 _%bc137723%_)))))
                                    (declare (not safe))
                                    (_%same-id?137727%_
                                     __tmp160176
                                     __tmp160175))
                                  (let ((__tmp160178
                                         (or _%a137720%_
                                             (gx#datum->syntax '#f ':t)))
                                        (__tmp160177
                                         (or _%b137722%_
                                             (gx#datum->syntax '#f ':t))))
                                    (declare (not safe))
                                    (|gerbil/core/contract~Interface[1]#contract-type-subtype?|
                                     __tmp160178
                                     __tmp160177))
                                  (let ((__tmp160180
                                         (or _%b137722%_
                                             (gx#datum->syntax '#f ':t)))
                                        (__tmp160179
                                         (or _%a137720%_
                                             (gx#datum->syntax '#f ':t))))
                                    (declare (not safe))
                                    (|gerbil/core/contract~Interface[1]#contract-type-subtype?|
                                     __tmp160180
                                     __tmp160179)))
                             '#!void
                             (gx#raise-syntax-error
                              '#f
                              '"Writable slot must keep its inherited type and contract"
                              _%stx132298%_
                              _%slot137718%_
                              (let ((_%$e137749%_ _%ac137721%_))
                                (if _%$e137749%_ _%$e137749%_ _%a137720%_))
                              (let ((_%$e137753%_ _%bc137723%_))
                                (if _%$e137753%_
                                    _%$e137753%_
                                    _%b137722%_))))))))
                  (_%collect-slots132313%_
                   (lambda (_%id137548%_ _%slots137550%_ _%super137551%_)
                     (letrec* ((_%types137553%_ (make-hash-table-eq))
                               (_%contracts137555%_ (make-hash-table-eq))
                               (_%inherited137556%_ '())
                               (_%guards137557%_ '())
                               (_%record!137558%_
                                (lambda (_%slot137709%_
                                         _%type137711%_
                                         _%contract137712%_)
                                  (if (hash-key?
                                       _%types137553%_
                                       _%slot137709%_)
                                      (let ((__tmp160182
                                             (hash-get
                                              _%types137553%_
                                              _%slot137709%_))
                                            (__tmp160181
                                             (hash-get
                                              _%contracts137555%_
                                              _%slot137709%_)))
                                        (declare (not safe))
                                        (_%check-slot-declarations!132312%_
                                         _%slot137709%_
                                         __tmp160182
                                         __tmp160181
                                         _%type137711%_
                                         _%contract137712%_))
                                      (let ()
                                        (hash-put!
                                         _%types137553%_
                                         _%slot137709%_
                                         _%type137711%_)
                                        (if _%contract137712%_
                                            (hash-put!
                                             _%contracts137555%_
                                             _%slot137709%_
                                             _%contract137712%_)
                                            '#!void)))))
                               (_%visit137559%_
                                (lambda (_%super137696%_)
                                  (let ((_%klass137699%_
                                         (let ()
                                           (declare (not safe))
                                           (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                            _%stx132298%_
                                            _%super137696%_))))
                                    (for-each
                                     (lambda (_%slot137702%_)
                                       (if (hash-key?
                                            _%types137553%_
                                            _%slot137702%_)
                                           '#!void
                                           (set! _%inherited137556%_
                                                 (cons _%slot137702%_
                                                       _%inherited137556%_)))
                                       (let ((__tmp160184
                                              (let ()
                                                (declare (not safe))
                                                (|gerbil/core/contract~Using[1]#!class-slot-type|
                                                 _%klass137699%_
                                                 _%slot137702%_)))
                                             (__tmp160183
                                              (let ()
                                                (declare (not safe))
                                                (|gerbil/core/contract~Using[1]#!class-slot-contract|
                                                 _%klass137699%_
                                                 _%slot137702%_))))
                                         (declare (not safe))
                                         (_%record!137558%_
                                          _%slot137702%_
                                          __tmp160184
                                          __tmp160183)))
                                     (let ((_%$e137705%_
                                            (let ((__obj157854
                                                   _%klass137699%_))
                                              (if (##structure-direct-instance-of?
                                                   __obj157854
                                                   'gerbil/core#class-type-info::t)
                                                  (##unchecked-structure-ref
                                                   __obj157854
                                                   '9
                                                   '#f
                                                   '#f)
                                                  (class-slot-ref
                                                   gerbil/core/mop~MOP-2#class-type-info::t
                                                   __obj157854
                                                   'ordered-slots)))))
                                       (if _%$e137705%_
                                           _%$e137705%_
                                           (let ((__tmp160186
                                                  (let ((__obj157855
                                                         _%klass137699%_))
                                                    (if (##structure-direct-instance-of?
                                                         __obj157855
                                                         'gerbil/core#class-type-info::t)
                                                        (##unchecked-structure-ref
                                                         __obj157855
                                                         '7
                                                         '#f
                                                         '#f)
                                                        (class-slot-ref
                                                         gerbil/core/mop~MOP-2#class-type-info::t
                                                         __obj157855
                                                         'slots))))
                                                 (__tmp160185
                                                  (let ((__obj157856
                                                         _%klass137699%_))
                                                    (if (##structure-direct-instance-of?
                                                         __obj157856
                                                         'gerbil/core#class-type-info::t)
                                                        (##unchecked-structure-ref
                                                         __obj157856
                                                         '6
                                                         '#f
                                                         '#f)
                                                        (class-slot-ref
                                                         gerbil/core/mop~MOP-2#class-type-info::t
                                                         __obj157856
                                                         'super)))))
                                             (declare (not safe))
                                             (_%order-slots132317%_
                                              __tmp160186
                                              __tmp160185))))))))
                               (_%name-predicate137560%_
                                (lambda (_%slot137584%_ _%contract137586%_)
                                  (let* ((_%__stx156719156721%_
                                          _%contract137586%_)
                                         (_%$%g137589137604%_
                                          (lambda ()
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%__stx156719156721%_))))
                                    (let ((_%__kont156722156723%_
                                           (lambda (_%$%g137591137642%_
                                                    _%$%g137592137644%_)
                                             (let* ((_%$%g137661137669%_
                                                     (lambda (_%$%g137662137665%_)
                                                       (gx#raise-syntax-error
                                                        '#f
                                                        '"Bad syntax; invalid match target"
                                                        _%$%g137662137665%_)))
                                                    (_%$%g137660137688%_
                                                     (lambda (_%$%g137662137673%_)
                                                       (let ()
                                                         (set! _%guards137557%_
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'defrule)
                                   (cons (cons _%$%g137662137673%_
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'value)
                                                     '()))
                                         (cons (cons _%$%g137592137644%_
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'value)
                                                           '()))
                                               '())))
                             _%guards137557%_))
                 (cons (gx#datum->syntax '#f ':~)
                       (cons _%$%g137662137673%_ _%$%g137591137642%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (__tmp160187
                                                     (gx#stx-identifier
                                                      (gx#datum->syntax
                                                       '#f
                                                       'defclass/c)
                                                      '"@slot-"
                                                      _%id137548%_
                                                      '"-"
                                                      _%slot137584%_)))
                                               (declare (not safe))
                                               (_%$%g137660137688%_
                                                __tmp160187))))
                                          (_%__kont156724156725%_
                                           (lambda () _%contract137586%_)))
                                      (let ((_%__match156742156743%_
                                             (lambda (_%$%e137593137622%_
                                                      _%$%hd137594137626%_
                                                      _%$%tl137595137629%_
                                                      _%$%e137596137632%_
                                                      _%$%hd137597137636%_
                                                      _%$%tl137598137639%_)
                                               (let ((_%$%g137591137642%_
                                                      _%$%tl137598137639%_)
                                                     (_%$%g137592137644%_
                                                      _%$%hd137597137636%_))
                                                 (if (gx#identifier?
                                                      _%$%g137592137644%_)
                                                     (_%__kont156724156725%_)
                                                     (_%__kont156722156723%_
                                                      _%$%g137591137642%_
                                                      _%$%g137592137644%_))))))
                                        (if (gx#stx-pair?
                                             _%__stx156719156721%_)
                                            (let ((_%$%e137593137622%_
                                                   (gx#syntax-e
                                                    _%__stx156719156721%_)))
                                              (let ((_%$%tl137595137629%_
                                                     (##cdr _%$%e137593137622%_))
                                                    (_%$%hd137594137626%_
                                                     (##car _%$%e137593137622%_)))
                                                (if (gx#identifier?
                                                     _%$%hd137594137626%_)
                                                    (if (gx#free-identifier=?
                                                         |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g160188_|
                                                         _%$%hd137594137626%_)
                                                        (if (gx#stx-pair?
                                                             _%$%tl137595137629%_)
                                                            (let ((_%$%e137596137632%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl137595137629%_)))
                      (let ((_%$%tl137598137639%_ (##cdr _%$%e137596137632%_))
                            (_%$%hd137597137636%_ (##car _%$%e137596137632%_)))
                        (_%__match156742156743%_
                         _%$%e137593137622%_
                         _%$%hd137594137626%_
                         _%$%tl137595137629%_
                         _%$%e137596137632%_
                         _%$%hd137597137636%_
                         _%$%tl137598137639%_)))
                    (_%__kont156724156725%_))
                (_%__kont156724156725%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont156724156725%_))))
                                            (_%__kont156724156725%_))))))))
                       (for-each _%visit137559%_ _%super137551%_)
                       (for-each
                        (lambda (_%spec137562%_)
                          (let* ((_%slot137565%_
                                  (let ()
                                    (declare (not safe))
                                    (_%slot-name132305%_ _%spec137562%_)))
                                 (_%type137568%_
                                  (let ()
                                    (declare (not safe))
                                    (_%slot-contract-type132308%_
                                     _%spec137562%_)))
                                 (_%contract137571%_
                                  (if (let ()
                                        (declare (not safe))
                                        (_%slot-contract132306%_
                                         _%spec137562%_))
                                      (let ((__tmp160189
                                             (let ()
                                               (declare (not safe))
                                               (_%slot-contract132306%_
                                                _%spec137562%_))))
                                        (declare (not safe))
                                        (_%contract-normalize132307%_
                                         __tmp160189))
                                      '#f)))
                            (if (or _%type137568%_
                                    _%contract137571%_
                                    (not (hash-key?
                                          _%types137553%_
                                          _%slot137565%_)))
                                (let ((__tmp160190
                                       (if _%contract137571%_
                                           (let ()
                                             (declare (not safe))
                                             (_%name-predicate137560%_
                                              _%slot137565%_
                                              _%contract137571%_))
                                           '#f)))
                                  (declare (not safe))
                                  (_%record!137558%_
                                   _%slot137565%_
                                   _%type137568%_
                                   __tmp160190))
                                '#!void)))
                        _%slots137550%_)
                       (values (reverse! _%inherited137556%_)
                               _%types137553%_
                               _%contracts137555%_
                               (reverse! _%guards137557%_)))))
                  (_%get-slot-table132314%_
                   (lambda (_%slots137491%_
                            _%mixin-slots137493%_
                            _%super137494%_
                            _%contract-e137495%_
                            _%getf137496%_
                            _%mixf137497%_)
                     (letrec* ((_%tab137499%_ (make-hash-table-eq)))
                       (for-each
                        (lambda (_%slot137502%_)
                          (for-each
                           (lambda (_%super-type137505%_)
                             (let* ((_%klass137508%_
                                     (gx#syntax-local-value
                                      _%super-type137505%_))
                                    (_%$e137511%_
                                     (hash-get _%tab137499%_ _%slot137502%_)))
                               (if _%$e137511%_
                                   (let ((_%$e137518%_
                                          (_%getf137496%_
                                           _%klass137508%_
                                           _%slot137502%_)))
                                     (if _%$e137518%_
                                         (hash-put!
                                          _%tab137499%_
                                          _%slot137502%_
                                          (_%mixf137497%_
                                           _%slot137502%_
                                           _%$e137511%_
                                           _%$e137518%_))
                                         '#!void))
                                   (let ((_%$e137525%_
                                          (_%getf137496%_
                                           _%klass137508%_
                                           _%slot137502%_)))
                                     (if _%$e137525%_
                                         (hash-put!
                                          _%tab137499%_
                                          _%slot137502%_
                                          _%$e137525%_)
                                         '#!void)))))
                           _%super137494%_))
                        _%mixin-slots137493%_)
                       (for-each
                        (lambda (_%slot-spec137532%_)
                          (let ((_%slot137535%_
                                 (let ()
                                   (declare (not safe))
                                   (_%slot-name132305%_ _%slot-spec137532%_)))
                                (_%a137537%_
                                 (_%contract-e137495%_ _%slot-spec137532%_)))
                            (if _%a137537%_
                                (let ((_%$e137539%_
                                       (hash-get
                                        _%tab137499%_
                                        _%slot137535%_)))
                                  (if _%$e137539%_
                                      (hash-put!
                                       _%tab137499%_
                                       _%slot137535%_
                                       (_%mixf137497%_
                                        _%slot137535%_
                                        _%a137537%_
                                        _%$e137539%_))
                                      (hash-put!
                                       _%tab137499%_
                                       _%slot137535%_
                                       _%a137537%_)))
                                '#!void)))
                        _%slots137491%_)
                       _%tab137499%_)))
                  (_%get-slot-defaults132315%_
                   (lambda (_%slots137481%_
                            _%mixin-slots137483%_
                            _%super137484%_)
                     (let ((__tmp160191
                            (lambda (_%slot137486%_ _%a137488%_ _%b137489%_)
                              _%a137488%_)))
                       (declare (not safe))
                       (_%get-slot-table132314%_
                        _%slots137481%_
                        _%mixin-slots137483%_
                        _%super137484%_
                        _%slot-default132311%_
                        |gerbil/core/contract~Using[1]#!class-slot-default|
                        __tmp160191))))
                  (_%syntax-local-value/context132316%_
                   (lambda (_%id137475%_)
                     (gx#syntax-local-value
                      _%id137475%_
                      (lambda (_%id137478%_)
                        (gx#raise-syntax-error
                         '#f
                         '"not a class meta type binding"
                         _%stx132298%_
                         _%id137478%_)))))
                  (_%order-slots132317%_
                   (lambda (_%slots137454%_ _%super137456%_)
                     (let ((_g160192_
                            (c4-linearize
                             '()
                             _%super137456%_
                             'get-precedence-list:
                             (lambda (_%id137458%_)
                               (cons _%id137458%_
                                     (let ((__tmp160194
                                            (let ()
                                              (declare (not safe))
                                              (_%syntax-local-value/context132316%_
                                               _%id137458%_))))
                                       (declare (not safe))
                                       (gerbil/core/contract~ClassMeta#!class-precedence-list
                                        __tmp160194))))
                             'struct:
                             (lambda (_%id137461%_)
                               (let ((__obj157857
                                      (let ()
                                        (declare (not safe))
                                        (_%syntax-local-value/context132316%_
                                         _%id137461%_))))
                                 (if (##structure-direct-instance-of?
                                      __obj157857
                                      'gerbil/core#class-type-info::t)
                                     (##unchecked-structure-ref
                                      __obj157857
                                      '10
                                      '#f
                                      '#f)
                                     (class-slot-ref
                                      gerbil/core/mop~MOP-2#class-type-info::t
                                      __obj157857
                                      'struct?))))
                             'eq:
                             gx#free-identifier=?
                             'get-name:
                             gx#stx-e)))
                       (begin
                         (let ((_g160193_
                                (if (##values? _g160192_)
                                    (##values-length _g160192_)
                                    1)))
                           (if (not (##fx= _g160193_ 2))
                               (error "Context expects 2 values" _g160193_)))
                         (let ((_%precedence137464%_
                                (##values-ref _g160192_ 0))
                               (_%base-struct137466%_
                                (##values-ref _g160192_ 1)))
                           (c4-compute-class-slots
                            _%precedence137464%_
                            _%slots137454%_
                            (lambda (_%id137468%_)
                              (let ((__obj157858
                                     (let ()
                                       (declare (not safe))
                                       (_%syntax-local-value/context132316%_
                                        _%id137468%_))))
                                (if (##structure-direct-instance-of?
                                     __obj157858
                                     'gerbil/core#class-type-info::t)
                                    (##unchecked-structure-ref
                                     __obj157858
                                     '7
                                     '#f
                                     '#f)
                                    (class-slot-ref
                                     gerbil/core/mop~MOP-2#class-type-info::t
                                     __obj157858
                                     'slots))))
                            (lambda (_%layout137471%_ _%offsets137473%_)
                              (cdr _%layout137471%_))))))))
                  (_%wrap132318%_
                   (lambda (_%e-stx137451%_)
                     (gx#stx-wrap-source
                      _%e-stx137451%_
                      (gx#stx-source _%stx132298%_))))
                  (_%generate-defclass132319%_
                   (lambda (_%id132469%_
                            _%declared-supers132471%_
                            _%slots132472%_
                            _%body132473%_)
                     (letrec ((_%make-id132475%_
                               (lambda _%args137448%_
                                 (apply gx#stx-identifier
                                        _%id132469%_
                                        _%args137448%_))))
                       (gx#check-duplicate-identifiers
                        (map _%slot-name132305%_ _%slots132472%_)
                        _%stx132298%_)
                       (let ()
                         (declare (not safe))
                         (|gerbil/core/contract~Interface[1]#check-signature-spec!__%|
                          '#f
                          absent-value
                          '#f
                          _%stx132298%_
                          _%slots132472%_))
                       (let ()
                         (declare (not safe))
                         (_%check-typedef-body!132304%_ _%body132473%_))
                       (let* ((_%super-ref132557%_
                               (let* ((_%__stx156745156747%_ _%mode132301%_)
                                      (_%$%g132479132494%_
                                       (lambda ()
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%__stx156745156747%_))))
                                 (let ((_%__kont156748156749%_
                                        (lambda (_%$%g132481132536%_)
                                          (cons _%$%g132481132536%_ '())))
                                       (_%__kont156750156751%_
                                        (lambda () _%declared-supers132471%_)))
                                   (if (gx#stx-pair? _%__stx156745156747%_)
                                       (let ((_%$%e132482132512%_
                                              (gx#syntax-e
                                               _%__stx156745156747%_)))
                                         (let ((_%$%tl132484132519%_
                                                (##cdr _%$%e132482132512%_))
                                               (_%$%hd132483132516%_
                                                (##car _%$%e132482132512%_)))
                                           (if (gx#stx-datum?
                                                _%$%hd132483132516%_)
                                               (let ((_%$%e132485132522%_
                                                      (gx#stx-e
                                                       _%$%hd132483132516%_)))
                                                 (if (equal? _%$%e132485132522%_
                                                             'instance:)
                                                     (if (gx#stx-pair?
                                                          _%$%tl132484132519%_)
                                                         (let ((_%$%e132486132526%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl132484132519%_)))
                   (let ((_%$%tl132488132533%_ (##cdr _%$%e132486132526%_))
                         (_%$%hd132487132530%_ (##car _%$%e132486132526%_)))
                     (if (gx#stx-null? _%$%tl132488132533%_)
                         (_%__kont156748156749%_ _%$%hd132487132530%_)
                         (_%__kont156750156751%_))))
                 (_%__kont156750156751%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont156750156751%_)))
                                               (_%__kont156750156751%_))))
                                       (_%__kont156750156751%_)))))
                              (_g160195_
                               (let ()
                                 (declare (not safe))
                                 (_%collect-slots132313%_
                                  _%id132469%_
                                  _%slots132472%_
                                  _%declared-supers132471%_))))
                         (begin
                           #!void
                           (let ((_%mixin-slots132560%_
                                  (##values-ref _g160195_ 0))
                                 (_%slot-type-table132562%_
                                  (##values-ref _g160195_ 1))
                                 (_%slot-contract-table132563%_
                                  (##values-ref _g160195_ 2))
                                 (_%guards132564%_ (##values-ref _g160195_ 3)))
                             (let* ((_%slot-default-table132566%_
                                     (let ()
                                       (declare (not safe))
                                       (_%get-slot-defaults132315%_
                                        _%slots132472%_
                                        _%mixin-slots132560%_
                                        _%declared-supers132471%_)))
                                    (_%ordered-slots132569%_
                                     (let ((__tmp160196
                                            (map _%slot-name132305%_
                                                 _%slots132472%_)))
                                       (declare (not safe))
                                       (_%order-slots132317%_
                                        __tmp160196
                                        _%super-ref132557%_)))
                                    (_%slots132574%_
                                     (map _%slot-name132305%_ _%slots132472%_))
                                    (_%mixin-slots132580%_
                                     (filter (lambda (_%slot132577%_)
                                               (not (memq _%slot132577%_
                                                          _%slots132574%_)))
                                             _%mixin-slots132560%_))
                                    (_%name132583%_
                                     (symbol->string (gx#stx-e _%id132469%_)))
                                    (_%super132586%_
                                     (map gx#syntax-local-value
                                          _%super-ref132557%_))
                                    (_%struct?132589%_
                                     (gx#stx-e
                                      (gx#stx-getq 'struct: _%body132473%_)))
                                    (_%$%g132592132600%_
                                     (lambda (_%$%g132593132596%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g132593132596%_)))
                                    (_%$%g132591137444%_
                                     (lambda (_%$%g132593132604%_)
                                       (let* ((_%$%g132628132636%_
                                               (lambda (_%$%g132629132632%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g132629132632%_)))
                                              (_%$%g132627137440%_
                                               (lambda (_%$%g132629132640%_)
                                                 (let* ((_%$%g132656132664%_
                                                         (lambda (_%$%g132657132660%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g132657132660%_)))
                                                        (_%$%g132655137436%_
                                                         (lambda (_%$%g132657132668%_)
                                                           (let* ((_%$%g132684132692%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g132685132688%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g132685132688%_)))
                          (_%$%g132683137432%_
                           (lambda (_%$%g132685132696%_)
                             (let* ((_%$%g132712132720%_
                                     (lambda (_%$%g132713132716%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g132713132716%_)))
                                    (_%$%g132711137428%_
                                     (lambda (_%$%g132713132724%_)
                                       (let* ((_%$%g132740132757%_
                                               (lambda (_%$%g132741132753%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g132741132753%_)))
                                              (_%$%g132739137424%_
                                               (lambda (_%$%g132741132761%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g132741132761%_)
                                                     (let ((_g160197_
                                                            (gx#syntax-split-splice
                                                             _%$%g132741132761%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g160198_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g160197_)
                            (##values-length _g160197_)
                            1)))
                   (if (not (##fx= _g160198_ 2))
                       (error "Context expects 2 values" _g160198_)))
                 (let ((_%$%target132743132764%_ (##values-ref _g160197_ 0))
                       (_%$%tl132745132767%_ (##values-ref _g160197_ 1)))
                   (if (gx#stx-null? _%$%tl132745132767%_)
                       (letrec ((_%$%loop132746132770%_
                                 (lambda (_%$%hd132744132774%_
                                          _%$%slot132750132777%_)
                                   (if (gx#stx-pair? _%$%hd132744132774%_)
                                       (let ((_%$%e132747132779%_
                                              (gx#syntax-e
                                               _%$%hd132744132774%_)))
                                         (let ((_%$%lp-hd132748132783%_
                                                (##car _%$%e132747132779%_))
                                               (_%$%lp-tl132749132786%_
                                                (##cdr _%$%e132747132779%_)))
                                           (let ((__tmp160199
                                                  (cons _%$%lp-hd132748132783%_
                                                        _%$%slot132750132777%_)))
                                             (declare (not safe))
                                             (_%$%loop132746132770%_
                                              _%$%lp-tl132749132786%_
                                              __tmp160199))))
                                       (let* ((_%$%slot132751132789%_
                                               (reverse _%$%slot132750132777%_))
                                              (_%$%g132809132826%_
                                               (lambda (_%$%g132810132822%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g132810132822%_)))
                                              (_%$%g132808137420%_
                                               (lambda (_%$%g132810132830%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g132810132830%_)
                                                     (let ((_g160200_
                                                            (gx#syntax-split-splice
                                                             _%$%g132810132830%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g160201_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g160200_)
                            (##values-length _g160200_)
                            1)))
                   (if (not (##fx= _g160201_ 2))
                       (error "Context expects 2 values" _g160201_)))
                 (let ((_%$%target132812132833%_ (##values-ref _g160200_ 0))
                       (_%$%tl132814132836%_ (##values-ref _g160200_ 1)))
                   (if (gx#stx-null? _%$%tl132814132836%_)
                       (letrec ((_%$%loop132815132839%_
                                 (lambda (_%$%hd132813132843%_
                                          _%$%ordered-slot132819132846%_)
                                   (if (gx#stx-pair? _%$%hd132813132843%_)
                                       (let ((_%$%e132816132848%_
                                              (gx#syntax-e
                                               _%$%hd132813132843%_)))
                                         (let ((_%$%lp-hd132817132852%_
                                                (##car _%$%e132816132848%_))
                                               (_%$%lp-tl132818132855%_
                                                (##cdr _%$%e132816132848%_)))
                                           (let ((__tmp160202
                                                  (cons _%$%lp-hd132817132852%_
                                                        _%$%ordered-slot132819132846%_)))
                                             (declare (not safe))
                                             (_%$%loop132815132839%_
                                              _%$%lp-tl132818132855%_
                                              __tmp160202))))
                                       (let* ((_%$%ordered-slot132820132858%_
                                               (reverse _%$%ordered-slot132819132846%_))
                                              (_%$%g132878132895%_
                                               (lambda (_%$%g132879132891%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g132879132891%_)))
                                              (_%$%g132877137411%_
                                               (lambda (_%$%g132879132899%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g132879132899%_)
                                                     (let ((_g160203_
                                                            (gx#syntax-split-splice
                                                             _%$%g132879132899%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g160204_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g160203_)
                            (##values-length _g160203_)
                            1)))
                   (if (not (##fx= _g160204_ 2))
                       (error "Context expects 2 values" _g160204_)))
                 (let ((_%$%target132881132902%_ (##values-ref _g160203_ 0))
                       (_%$%tl132883132905%_ (##values-ref _g160203_ 1)))
                   (if (gx#stx-null? _%$%tl132883132905%_)
                       (letrec ((_%$%loop132884132908%_
                                 (lambda (_%$%hd132882132912%_
                                          _%$%getf132888132915%_)
                                   (if (gx#stx-pair? _%$%hd132882132912%_)
                                       (let ((_%$%e132885132917%_
                                              (gx#syntax-e
                                               _%$%hd132882132912%_)))
                                         (let ((_%$%lp-hd132886132921%_
                                                (##car _%$%e132885132917%_))
                                               (_%$%lp-tl132887132924%_
                                                (##cdr _%$%e132885132917%_)))
                                           (let ((__tmp160205
                                                  (cons _%$%lp-hd132886132921%_
                                                        _%$%getf132888132915%_)))
                                             (declare (not safe))
                                             (_%$%loop132884132908%_
                                              _%$%lp-tl132887132924%_
                                              __tmp160205))))
                                       (let* ((_%$%getf132889132927%_
                                               (reverse _%$%getf132888132915%_))
                                              (_%$%g132947132964%_
                                               (lambda (_%$%g132948132960%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g132948132960%_)))
                                              (_%$%g132946137402%_
                                               (lambda (_%$%g132948132968%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g132948132968%_)
                                                     (let ((_g160206_
                                                            (gx#syntax-split-splice
                                                             _%$%g132948132968%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g160207_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g160206_)
                            (##values-length _g160206_)
                            1)))
                   (if (not (##fx= _g160207_ 2))
                       (error "Context expects 2 values" _g160207_)))
                 (let ((_%$%target132950132971%_ (##values-ref _g160206_ 0))
                       (_%$%tl132952132974%_ (##values-ref _g160206_ 1)))
                   (if (gx#stx-null? _%$%tl132952132974%_)
                       (letrec ((_%$%loop132953132977%_
                                 (lambda (_%$%hd132951132981%_
                                          _%$%setf132957132984%_)
                                   (if (gx#stx-pair? _%$%hd132951132981%_)
                                       (let ((_%$%e132954132986%_
                                              (gx#syntax-e
                                               _%$%hd132951132981%_)))
                                         (let ((_%$%lp-hd132955132990%_
                                                (##car _%$%e132954132986%_))
                                               (_%$%lp-tl132956132993%_
                                                (##cdr _%$%e132954132986%_)))
                                           (let ((__tmp160208
                                                  (cons _%$%lp-hd132955132990%_
                                                        _%$%setf132957132984%_)))
                                             (declare (not safe))
                                             (_%$%loop132953132977%_
                                              _%$%lp-tl132956132993%_
                                              __tmp160208))))
                                       (let* ((_%$%setf132958132996%_
                                               (reverse _%$%setf132957132984%_))
                                              (_%$%g133016133033%_
                                               (lambda (_%$%g133017133029%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g133017133029%_)))
                                              (_%$%g133015137393%_
                                               (lambda (_%$%g133017133037%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g133017133037%_)
                                                     (let ((_g160209_
                                                            (gx#syntax-split-splice
                                                             _%$%g133017133037%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g160210_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g160209_)
                            (##values-length _g160209_)
                            1)))
                   (if (not (##fx= _g160210_ 2))
                       (error "Context expects 2 values" _g160210_)))
                 (let ((_%$%target133019133040%_ (##values-ref _g160209_ 0))
                       (_%$%tl133021133043%_ (##values-ref _g160209_ 1)))
                   (if (gx#stx-null? _%$%tl133021133043%_)
                       (letrec ((_%$%loop133022133046%_
                                 (lambda (_%$%hd133020133050%_
                                          _%$%rawsetf133026133053%_)
                                   (if (gx#stx-pair? _%$%hd133020133050%_)
                                       (let ((_%$%e133023133055%_
                                              (gx#syntax-e
                                               _%$%hd133020133050%_)))
                                         (let ((_%$%lp-hd133024133059%_
                                                (##car _%$%e133023133055%_))
                                               (_%$%lp-tl133025133062%_
                                                (##cdr _%$%e133023133055%_)))
                                           (let ((__tmp160211
                                                  (cons _%$%lp-hd133024133059%_
                                                        _%$%rawsetf133026133053%_)))
                                             (declare (not safe))
                                             (_%$%loop133022133046%_
                                              _%$%lp-tl133025133062%_
                                              __tmp160211))))
                                       (let* ((_%$%rawsetf133027133065%_
                                               (reverse _%$%rawsetf133026133053%_))
                                              (_%$%g133085133102%_
                                               (lambda (_%$%g133086133098%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g133086133098%_)))
                                              (_%$%g133084137389%_
                                               (lambda (_%$%g133086133106%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g133086133106%_)
                                                     (let ((_g160212_
                                                            (gx#syntax-split-splice
                                                             _%$%g133086133106%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g160213_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g160212_)
                            (##values-length _g160212_)
                            1)))
                   (if (not (##fx= _g160213_ 2))
                       (error "Context expects 2 values" _g160213_)))
                 (let ((_%$%target133088133109%_ (##values-ref _g160212_ 0))
                       (_%$%tl133090133112%_ (##values-ref _g160212_ 1)))
                   (if (gx#stx-null? _%$%tl133090133112%_)
                       (letrec ((_%$%loop133091133115%_
                                 (lambda (_%$%hd133089133119%_
                                          _%$%mixin-slot133095133122%_)
                                   (if (gx#stx-pair? _%$%hd133089133119%_)
                                       (let ((_%$%e133092133124%_
                                              (gx#syntax-e
                                               _%$%hd133089133119%_)))
                                         (let ((_%$%lp-hd133093133128%_
                                                (##car _%$%e133092133124%_))
                                               (_%$%lp-tl133094133131%_
                                                (##cdr _%$%e133092133124%_)))
                                           (let ((__tmp160214
                                                  (cons _%$%lp-hd133093133128%_
                                                        _%$%mixin-slot133095133122%_)))
                                             (declare (not safe))
                                             (_%$%loop133091133115%_
                                              _%$%lp-tl133094133131%_
                                              __tmp160214))))
                                       (let* ((_%$%mixin-slot133096133134%_
                                               (reverse _%$%mixin-slot133095133122%_))
                                              (_%$%g133154133171%_
                                               (lambda (_%$%g133155133167%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g133155133167%_)))
                                              (_%$%g133153137380%_
                                               (lambda (_%$%g133155133175%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g133155133175%_)
                                                     (let ((_g160215_
                                                            (gx#syntax-split-splice
                                                             _%$%g133155133175%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g160216_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g160215_)
                            (##values-length _g160215_)
                            1)))
                   (if (not (##fx= _g160216_ 2))
                       (error "Context expects 2 values" _g160216_)))
                 (let ((_%$%target133157133178%_ (##values-ref _g160215_ 0))
                       (_%$%tl133159133181%_ (##values-ref _g160215_ 1)))
                   (if (gx#stx-null? _%$%tl133159133181%_)
                       (letrec ((_%$%loop133160133184%_
                                 (lambda (_%$%hd133158133188%_
                                          _%$%mixin-getf133164133191%_)
                                   (if (gx#stx-pair? _%$%hd133158133188%_)
                                       (let ((_%$%e133161133193%_
                                              (gx#syntax-e
                                               _%$%hd133158133188%_)))
                                         (let ((_%$%lp-hd133162133197%_
                                                (##car _%$%e133161133193%_))
                                               (_%$%lp-tl133163133200%_
                                                (##cdr _%$%e133161133193%_)))
                                           (let ((__tmp160217
                                                  (cons _%$%lp-hd133162133197%_
                                                        _%$%mixin-getf133164133191%_)))
                                             (declare (not safe))
                                             (_%$%loop133160133184%_
                                              _%$%lp-tl133163133200%_
                                              __tmp160217))))
                                       (let* ((_%$%mixin-getf133165133203%_
                                               (reverse _%$%mixin-getf133164133191%_))
                                              (_%$%g133223133240%_
                                               (lambda (_%$%g133224133236%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g133224133236%_)))
                                              (_%$%g133222137371%_
                                               (lambda (_%$%g133224133244%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g133224133244%_)
                                                     (let ((_g160218_
                                                            (gx#syntax-split-splice
                                                             _%$%g133224133244%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g160219_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g160218_)
                            (##values-length _g160218_)
                            1)))
                   (if (not (##fx= _g160219_ 2))
                       (error "Context expects 2 values" _g160219_)))
                 (let ((_%$%target133226133247%_ (##values-ref _g160218_ 0))
                       (_%$%tl133228133250%_ (##values-ref _g160218_ 1)))
                   (if (gx#stx-null? _%$%tl133228133250%_)
                       (letrec ((_%$%loop133229133253%_
                                 (lambda (_%$%hd133227133257%_
                                          _%$%mixin-setf133233133260%_)
                                   (if (gx#stx-pair? _%$%hd133227133257%_)
                                       (let ((_%$%e133230133262%_
                                              (gx#syntax-e
                                               _%$%hd133227133257%_)))
                                         (let ((_%$%lp-hd133231133266%_
                                                (##car _%$%e133230133262%_))
                                               (_%$%lp-tl133232133269%_
                                                (##cdr _%$%e133230133262%_)))
                                           (let ((__tmp160220
                                                  (cons _%$%lp-hd133231133266%_
                                                        _%$%mixin-setf133233133260%_)))
                                             (declare (not safe))
                                             (_%$%loop133229133253%_
                                              _%$%lp-tl133232133269%_
                                              __tmp160220))))
                                       (let* ((_%$%mixin-setf133234133272%_
                                               (reverse _%$%mixin-setf133233133260%_))
                                              (_%$%g133292133309%_
                                               (lambda (_%$%g133293133305%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g133293133305%_)))
                                              (_%$%g133291137362%_
                                               (lambda (_%$%g133293133313%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g133293133313%_)
                                                     (let ((_g160221_
                                                            (gx#syntax-split-splice
                                                             _%$%g133293133313%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g160222_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g160221_)
                            (##values-length _g160221_)
                            1)))
                   (if (not (##fx= _g160222_ 2))
                       (error "Context expects 2 values" _g160222_)))
                 (let ((_%$%target133295133316%_ (##values-ref _g160221_ 0))
                       (_%$%tl133297133319%_ (##values-ref _g160221_ 1)))
                   (if (gx#stx-null? _%$%tl133297133319%_)
                       (letrec ((_%$%loop133298133322%_
                                 (lambda (_%$%hd133296133326%_
                                          _%$%mixin-rawsetf133302133329%_)
                                   (if (gx#stx-pair? _%$%hd133296133326%_)
                                       (let ((_%$%e133299133331%_
                                              (gx#syntax-e
                                               _%$%hd133296133326%_)))
                                         (let ((_%$%lp-hd133300133335%_
                                                (##car _%$%e133299133331%_))
                                               (_%$%lp-tl133301133338%_
                                                (##cdr _%$%e133299133331%_)))
                                           (let ((__tmp160223
                                                  (cons _%$%lp-hd133300133335%_
                                                        _%$%mixin-rawsetf133302133329%_)))
                                             (declare (not safe))
                                             (_%$%loop133298133322%_
                                              _%$%lp-tl133301133338%_
                                              __tmp160223))))
                                       (let* ((_%$%mixin-rawsetf133303133341%_
                                               (reverse _%$%mixin-rawsetf133302133329%_))
                                              (_%$%g133361133378%_
                                               (lambda (_%$%g133362133374%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g133362133374%_)))
                                              (_%$%g133360137345%_
                                               (lambda (_%$%g133362133382%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g133362133382%_)
                                                     (let ((_g160224_
                                                            (gx#syntax-split-splice
                                                             _%$%g133362133382%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g160225_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g160224_)
                            (##values-length _g160224_)
                            1)))
                   (if (not (##fx= _g160225_ 2))
                       (error "Context expects 2 values" _g160225_)))
                 (let ((_%$%target133364133385%_ (##values-ref _g160224_ 0))
                       (_%$%tl133366133388%_ (##values-ref _g160224_ 1)))
                   (if (gx#stx-null? _%$%tl133366133388%_)
                       (letrec ((_%$%loop133367133391%_
                                 (lambda (_%$%hd133365133395%_
                                          _%$%ugetf133371133398%_)
                                   (if (gx#stx-pair? _%$%hd133365133395%_)
                                       (let ((_%$%e133368133400%_
                                              (gx#syntax-e
                                               _%$%hd133365133395%_)))
                                         (let ((_%$%lp-hd133369133404%_
                                                (##car _%$%e133368133400%_))
                                               (_%$%lp-tl133370133407%_
                                                (##cdr _%$%e133368133400%_)))
                                           (let ((__tmp160226
                                                  (cons _%$%lp-hd133369133404%_
                                                        _%$%ugetf133371133398%_)))
                                             (declare (not safe))
                                             (_%$%loop133367133391%_
                                              _%$%lp-tl133370133407%_
                                              __tmp160226))))
                                       (let* ((_%$%ugetf133372133410%_
                                               (reverse _%$%ugetf133371133398%_))
                                              (_%$%g133430133447%_
                                               (lambda (_%$%g133431133443%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g133431133443%_)))
                                              (_%$%g133429137328%_
                                               (lambda (_%$%g133431133451%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g133431133451%_)
                                                     (let ((_g160227_
                                                            (gx#syntax-split-splice
                                                             _%$%g133431133451%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g160228_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g160227_)
                            (##values-length _g160227_)
                            1)))
                   (if (not (##fx= _g160228_ 2))
                       (error "Context expects 2 values" _g160228_)))
                 (let ((_%$%target133433133454%_ (##values-ref _g160227_ 0))
                       (_%$%tl133435133457%_ (##values-ref _g160227_ 1)))
                   (if (gx#stx-null? _%$%tl133435133457%_)
                       (letrec ((_%$%loop133436133460%_
                                 (lambda (_%$%hd133434133464%_
                                          _%$%usetf133440133467%_)
                                   (if (gx#stx-pair? _%$%hd133434133464%_)
                                       (let ((_%$%e133437133469%_
                                              (gx#syntax-e
                                               _%$%hd133434133464%_)))
                                         (let ((_%$%lp-hd133438133473%_
                                                (##car _%$%e133437133469%_))
                                               (_%$%lp-tl133439133476%_
                                                (##cdr _%$%e133437133469%_)))
                                           (let ((__tmp160229
                                                  (cons _%$%lp-hd133438133473%_
                                                        _%$%usetf133440133467%_)))
                                             (declare (not safe))
                                             (_%$%loop133436133460%_
                                              _%$%lp-tl133439133476%_
                                              __tmp160229))))
                                       (let* ((_%$%usetf133441133479%_
                                               (reverse _%$%usetf133440133467%_))
                                              (_%$%g133499133516%_
                                               (lambda (_%$%g133500133512%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g133500133512%_)))
                                              (_%$%g133498137311%_
                                               (lambda (_%$%g133500133520%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g133500133520%_)
                                                     (let ((_g160230_
                                                            (gx#syntax-split-splice
                                                             _%$%g133500133520%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g160231_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g160230_)
                            (##values-length _g160230_)
                            1)))
                   (if (not (##fx= _g160231_ 2))
                       (error "Context expects 2 values" _g160231_)))
                 (let ((_%$%target133502133523%_ (##values-ref _g160230_ 0))
                       (_%$%tl133504133526%_ (##values-ref _g160230_ 1)))
                   (if (gx#stx-null? _%$%tl133504133526%_)
                       (letrec ((_%$%loop133505133529%_
                                 (lambda (_%$%hd133503133533%_
                                          _%$%mixin-ugetf133509133536%_)
                                   (if (gx#stx-pair? _%$%hd133503133533%_)
                                       (let ((_%$%e133506133538%_
                                              (gx#syntax-e
                                               _%$%hd133503133533%_)))
                                         (let ((_%$%lp-hd133507133542%_
                                                (##car _%$%e133506133538%_))
                                               (_%$%lp-tl133508133545%_
                                                (##cdr _%$%e133506133538%_)))
                                           (let ((__tmp160232
                                                  (cons _%$%lp-hd133507133542%_
                                                        _%$%mixin-ugetf133509133536%_)))
                                             (declare (not safe))
                                             (_%$%loop133505133529%_
                                              _%$%lp-tl133508133545%_
                                              __tmp160232))))
                                       (let* ((_%$%mixin-ugetf133510133548%_
                                               (reverse _%$%mixin-ugetf133509133536%_))
                                              (_%$%g133568133585%_
                                               (lambda (_%$%g133569133581%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g133569133581%_)))
                                              (_%$%g133567137294%_
                                               (lambda (_%$%g133569133589%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g133569133589%_)
                                                     (let ((_g160233_
                                                            (gx#syntax-split-splice
                                                             _%$%g133569133589%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g160234_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g160233_)
                            (##values-length _g160233_)
                            1)))
                   (if (not (##fx= _g160234_ 2))
                       (error "Context expects 2 values" _g160234_)))
                 (let ((_%$%target133571133592%_ (##values-ref _g160233_ 0))
                       (_%$%tl133573133595%_ (##values-ref _g160233_ 1)))
                   (if (gx#stx-null? _%$%tl133573133595%_)
                       (letrec ((_%$%loop133574133598%_
                                 (lambda (_%$%hd133572133602%_
                                          _%$%mixin-usetf133578133605%_)
                                   (if (gx#stx-pair? _%$%hd133572133602%_)
                                       (let ((_%$%e133575133607%_
                                              (gx#syntax-e
                                               _%$%hd133572133602%_)))
                                         (let ((_%$%lp-hd133576133611%_
                                                (##car _%$%e133575133607%_))
                                               (_%$%lp-tl133577133614%_
                                                (##cdr _%$%e133575133607%_)))
                                           (let ((__tmp160235
                                                  (cons _%$%lp-hd133576133611%_
                                                        _%$%mixin-usetf133578133605%_)))
                                             (declare (not safe))
                                             (_%$%loop133574133598%_
                                              _%$%lp-tl133577133614%_
                                              __tmp160235))))
                                       (let* ((_%$%mixin-usetf133579133617%_
                                               (reverse _%$%mixin-usetf133578133605%_))
                                              (_%type-slots133782%_
                                               (if (gx#stx-null?
                                                    _%slots132574%_)
                                                   '()
                                                   (cons 'slots:
                                                         (cons (map (lambda (_%slot133641%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%getf133643%_
                                     _%setf133644%_
                                     _%rawsetf133645%_)
                              (let* ((_%$%g133647133670%_
                                      (lambda (_%$%g133648133666%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g133648133666%_)))
                                     (_%$%g133646133746%_
                                      (lambda (_%$%g133648133674%_)
                                        (if (gx#stx-pair? _%$%g133648133674%_)
                                            (let ((_%$%e133653133677%_
                                                   (gx#syntax-e
                                                    _%$%g133648133674%_)))
                                              (let ((_%$%hd133654133681%_
                                                     (##car _%$%e133653133677%_))
                                                    (_%$%tl133655133684%_
                                                     (##cdr _%$%e133653133677%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl133655133684%_)
                                                    (let ((_%$%e133656133687%_
                                                           (gx#syntax-e
                                                            _%$%tl133655133684%_)))
                                                      (let ((_%$%hd133657133691%_
                                                             (##car _%$%e133656133687%_))
                                                            (_%$%tl133658133694%_
                                                             (##cdr _%$%e133656133687%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl133658133694%_)
                                                            (let ((_%$%e133659133697%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl133658133694%_)))
                      (let ((_%$%hd133660133701%_ (##car _%$%e133659133697%_))
                            (_%$%tl133661133704%_ (##cdr _%$%e133659133697%_)))
                        (if (gx#stx-pair? _%$%tl133661133704%_)
                            (let ((_%$%e133662133707%_
                                   (gx#syntax-e _%$%tl133661133704%_)))
                              (let ((_%$%hd133663133711%_
                                     (##car _%$%e133662133707%_))
                                    (_%$%tl133664133714%_
                                     (##cdr _%$%e133662133707%_)))
                                (if (gx#stx-null? _%$%tl133664133714%_)
                                    (if (hash-get
                                         _%slot-contract-table132563%_
                                         (gx#stx-e _%$%hd133654133681%_))
                                        (cons _%$%hd133654133681%_
                                              (cons _%$%hd133657133691%_
                                                    (cons _%$%hd133663133711%_
                                                          '())))
                                        (cons _%$%hd133654133681%_
                                              (cons _%$%hd133657133691%_
                                                    (cons _%$%hd133660133701%_
                                                          '()))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g133647133670%_
                                       _%$%g133648133674%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g133647133670%_ _%$%g133648133674%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g133647133670%_ _%$%g133648133674%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g133647133670%_
                                                       _%$%g133648133674%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g133647133670%_
                                               _%$%g133648133674%_)))))
                                     (__tmp160236
                                      (list _%slot133641%_
                                            _%getf133643%_
                                            _%setf133644%_
                                            _%rawsetf133645%_)))
                                (declare (not safe))
                                (_%$%g133646133746%_ __tmp160236)))
                            (foldr (lambda (_%$%g133749133752%_
                                            _%$%g133750133755%_)
                                     (cons _%$%g133749133752%_
                                           _%$%g133750133755%_))
                                   '()
                                   _%$%slot132751132789%_)
                            (foldr (lambda (_%$%g133757133760%_
                                            _%$%g133758133763%_)
                                     (cons _%$%g133757133760%_
                                           _%$%g133758133763%_))
                                   '()
                                   _%$%getf132889132927%_)
                            (foldr (lambda (_%$%g133765133768%_
                                            _%$%g133766133771%_)
                                     (cons _%$%g133765133768%_
                                           _%$%g133766133771%_))
                                   '()
                                   _%$%setf132958132996%_)
                            (foldr (lambda (_%$%g133773133776%_
                                            _%$%g133774133779%_)
                                     (cons _%$%g133773133776%_
                                           _%$%g133774133779%_))
                                   '()
                                   _%$%rawsetf133027133065%_))
                       '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%type-mixin-slots133929%_
                                               (if (gx#stx-null?
                                                    _%mixin-slots132580%_)
                                                   '()
                                                   (cons 'mixin:
                                                         (cons (map (lambda (_%slot133789%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%getf133791%_
                                     _%setf133792%_
                                     _%rawsetf133793%_)
                              (let* ((_%$%g133795133818%_
                                      (lambda (_%$%g133796133814%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g133796133814%_)))
                                     (_%$%g133794133893%_
                                      (lambda (_%$%g133796133822%_)
                                        (if (gx#stx-pair? _%$%g133796133822%_)
                                            (let ((_%$%e133801133825%_
                                                   (gx#syntax-e
                                                    _%$%g133796133822%_)))
                                              (let ((_%$%hd133802133829%_
                                                     (##car _%$%e133801133825%_))
                                                    (_%$%tl133803133832%_
                                                     (##cdr _%$%e133801133825%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl133803133832%_)
                                                    (let ((_%$%e133804133835%_
                                                           (gx#syntax-e
                                                            _%$%tl133803133832%_)))
                                                      (let ((_%$%hd133805133839%_
                                                             (##car _%$%e133804133835%_))
                                                            (_%$%tl133806133842%_
                                                             (##cdr _%$%e133804133835%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl133806133842%_)
                                                            (let ((_%$%e133807133845%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl133806133842%_)))
                      (let ((_%$%hd133808133849%_ (##car _%$%e133807133845%_))
                            (_%$%tl133809133852%_ (##cdr _%$%e133807133845%_)))
                        (if (gx#stx-pair? _%$%tl133809133852%_)
                            (let ((_%$%e133810133855%_
                                   (gx#syntax-e _%$%tl133809133852%_)))
                              (let ((_%$%hd133811133859%_
                                     (##car _%$%e133810133855%_))
                                    (_%$%tl133812133862%_
                                     (##cdr _%$%e133810133855%_)))
                                (if (gx#stx-null? _%$%tl133812133862%_)
                                    (if (hash-get
                                         _%slot-contract-table132563%_
                                         (gx#stx-e _%$%hd133802133829%_))
                                        (cons _%$%hd133802133829%_
                                              (cons _%$%hd133805133839%_
                                                    (cons _%$%hd133811133859%_
                                                          '())))
                                        (cons _%$%hd133802133829%_
                                              (cons _%$%hd133805133839%_
                                                    (cons _%$%hd133808133849%_
                                                          '()))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g133795133818%_
                                       _%$%g133796133822%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g133795133818%_ _%$%g133796133822%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g133795133818%_ _%$%g133796133822%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g133795133818%_
                                                       _%$%g133796133822%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g133795133818%_
                                               _%$%g133796133822%_)))))
                                     (__tmp160237
                                      (list _%slot133789%_
                                            _%getf133791%_
                                            _%setf133792%_
                                            _%rawsetf133793%_)))
                                (declare (not safe))
                                (_%$%g133794133893%_ __tmp160237)))
                            (foldr (lambda (_%$%g133896133899%_
                                            _%$%g133897133902%_)
                                     (cons _%$%g133896133899%_
                                           _%$%g133897133902%_))
                                   '()
                                   _%$%mixin-slot133096133134%_)
                            (foldr (lambda (_%$%g133904133907%_
                                            _%$%g133905133910%_)
                                     (cons _%$%g133904133907%_
                                           _%$%g133905133910%_))
                                   '()
                                   _%$%mixin-getf133165133203%_)
                            (foldr (lambda (_%$%g133912133915%_
                                            _%$%g133913133918%_)
                                     (cons _%$%g133912133915%_
                                           _%$%g133913133918%_))
                                   '()
                                   _%$%mixin-setf133234133272%_)
                            (foldr (lambda (_%$%g133920133923%_
                                            _%$%g133921133926%_)
                                     (cons _%$%g133920133923%_
                                           _%$%g133921133926%_))
                                   '()
                                   _%$%mixin-rawsetf133303133341%_))
                       '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%type-name133936%_
                                               (cons 'name:
                                                     (cons (let ((_%$e133932%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#stx-getq 'name: _%body132473%_)))
                     (if _%$e133932%_ _%$e133932%_ _%id132469%_))
                   '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%type-id133943%_
                                               (cons 'id:
                                                     (cons (let ((_%$e133939%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#stx-getq 'id: _%body132473%_)))
                     (if _%$e133939%_
                         _%$e133939%_
                         (let ()
                           (declare (not safe))
                           (|gerbil/core/mop~MOP-1[1]#make-class-type-id|
                            _%$%g132593132604%_))))
                   '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%type-constructor133961%_
                                               (let ((_%$e133957%_
                                                      (let ((_%$%e133945133951%_
                                                             (let ((_%$e133947%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#stx-getq 'constructor: _%body132473%_)))
                       (if _%$e133947%_
                           _%$e133947%_
                           (ormap gerbil/core/mop~MOP-2#!class-type-constructor-method
                                  _%super132586%_)))))
                (if _%$%e133945133951%_
                    (let ((_%e133954%_ _%$%e133945133951%_))
                      (cons 'constructor: (cons _%e133954%_ '())))
                    '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if _%$e133957%_
                                                     _%$e133957%_
                                                     '())))
                                              (_%abstract?133964%_
                                               (gx#stx-e
                                                (gx#stx-getq
                                                 'abstract:
                                                 _%body132473%_)))
                                              (_%properties134017%_
                                               (let* ((_%properties133976%_
                                                       (let ((_%$e133967%_
                                                              (gx#stx-plist-assq
                                                               'transparent:
                                                               _%body132473%_)))
                                                         (if _%$e133967%_
                                                             (cons _%$e133967%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())
                     '())))
              (_%properties133988%_
               (let ((_%$e133979%_ (gx#stx-plist-assq 'print: _%body132473%_)))
                 (if _%$e133979%_
                     (cons _%$e133979%_ _%properties133976%_)
                     _%properties133976%_)))
              (_%properties134000%_
               (let ((_%$e133991%_ (gx#stx-plist-assq 'equal: _%body132473%_)))
                 (if _%$e133991%_
                     (cons _%$e133991%_ _%properties133988%_)
                     _%properties133988%_)))
              (_%properties134012%_
               (let ((_%$e134003%_
                      (gx#stx-plist-assq 'acyclic: _%body132473%_)))
                 (if _%$e134003%_
                     (cons _%$e134003%_ _%properties134000%_)
                     _%properties134000%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if _%abstract?133964%_
                                                     (cons '(abstract: . #t)
                                                           _%properties134012%_)
                                                     _%properties134012%_)))
                                              (_%type-properties134056%_
                                               (if (null? _%properties134017%_)
                                                   '()
                                                   (let* ((_%$%g134020134028%_
                                                           (lambda (_%$%g134021134024%_)
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g134021134024%_)))
                                                          (_%$%g134019134052%_
                                                           (lambda (_%$%g134021134032%_)
                                                             (cons 'properties:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons (cons (gx#datum->syntax '#f 'quote)
                                       (cons _%$%g134021134032%_ '()))
                                 '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g134019134052%_
                                                      _%properties134017%_))))
                                              (_%metaclass134068%_
                                               (let ((_%$e134059%_
                                                      (gx#stx-getq
                                                       'metaclass:
                                                       _%body132473%_)))
                                                 (if _%$e134059%_
                                                     (if (gx#identifier?
                                                          _%$e134059%_)
                                                         _%$e134059%_
                                                         '#f)
                                                     '#f)))
                                              (_%final?134071%_
                                               (gx#stx-e
                                                (gx#stx-getq
                                                 'final:
                                                 _%body132473%_)))
                                              (_%type-struct134074%_
                                               (cons 'struct:
                                                     (cons _%struct?132589%_
                                                           '())))
                                              (_%type-final134077%_
                                               (cons 'final:
                                                     (cons _%final?134071%_
                                                           '())))
                                              (_%type-metaclass134080%_
                                               (if _%metaclass134068%_
                                                   (cons 'metaclass:
                                                         (cons _%metaclass134068%_
                                                               '()))
                                                   '()))
                                              (_%$%g134083134100%_
                                               (lambda (_%$%g134084134096%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g134084134096%_)))
                                              (_%$%g134082137290%_
                                               (lambda (_%$%g134084134104%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g134084134104%_)
                                                     (let ((_g160238_
                                                            (gx#syntax-split-splice
                                                             _%$%g134084134104%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g160239_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g160238_)
                            (##values-length _g160238_)
                            1)))
                   (if (not (##fx= _g160239_ 2))
                       (error "Context expects 2 values" _g160239_)))
                 (let ((_%$%target134086134107%_ (##values-ref _g160238_ 0))
                       (_%$%tl134088134110%_ (##values-ref _g160238_ 1)))
                   (if (gx#stx-null? _%$%tl134088134110%_)
                       (letrec ((_%$%loop134089134113%_
                                 (lambda (_%$%hd134087134117%_
                                          _%$%type-body134093134120%_)
                                   (if (gx#stx-pair? _%$%hd134087134117%_)
                                       (let ((_%$%e134090134122%_
                                              (gx#syntax-e
                                               _%$%hd134087134117%_)))
                                         (let ((_%$%lp-hd134091134126%_
                                                (##car _%$%e134090134122%_))
                                               (_%$%lp-tl134092134129%_
                                                (##cdr _%$%e134090134122%_)))
                                           (let ((__tmp160240
                                                  (cons _%$%lp-hd134091134126%_
                                                        _%$%type-body134093134120%_)))
                                             (declare (not safe))
                                             (_%$%loop134089134113%_
                                              _%$%lp-tl134092134129%_
                                              __tmp160240))))
                                       (let* ((_%$%type-body134094134132%_
                                               (reverse _%$%type-body134093134120%_))
                                              (_%$%g134156134164%_
                                               (lambda (_%$%g134157134160%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g134157134160%_)))
                                              (_%$%g134155137278%_
                                               (lambda (_%$%g134157134168%_)
                                                 (let* ((_%$%g134184134192%_
                                                         (lambda (_%$%g134185134188%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g134185134188%_)))
                                                        (_%$%g134183137266%_
                                                         (lambda (_%$%g134185134196%_)
                                                           (let* ((_%$%g134212134220%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g134213134216%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g134213134216%_)))
                          (_%$%g134211137195%_
                           (lambda (_%$%g134213134224%_)
                             (let* ((_%$%g134240134248%_
                                     (lambda (_%$%g134241134244%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g134241134244%_)))
                                    (_%$%g134239137160%_
                                     (lambda (_%$%g134241134252%_)
                                       (let* ((_%$%g134268134276%_
                                               (lambda (_%$%g134269134272%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g134269134272%_)))
                                              (_%$%g134267137076%_
                                               (lambda (_%$%g134269134280%_)
                                                 (let* ((_%$%g134296134304%_
                                                         (lambda (_%$%g134297134300%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g134297134300%_)))
                                                        (_%$%g134295137064%_
                                                         (lambda (_%$%g134297134308%_)
                                                           (let* ((_%$%g134324134332%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g134325134328%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g134325134328%_)))
                          (_%$%g134323137052%_
                           (lambda (_%$%g134325134336%_)
                             (let* ((_%$%g134352134360%_
                                     (lambda (_%$%g134353134356%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g134353134356%_)))
                                    (_%$%g134351136856%_
                                     (lambda (_%$%g134353134364%_)
                                       (let* ((_%$%g134380134388%_
                                               (lambda (_%$%g134381134384%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g134381134384%_)))
                                              (_%$%g134379136663%_
                                               (lambda (_%$%g134381134392%_)
                                                 (let* ((_%$%g134408134416%_
                                                         (lambda (_%$%g134409134412%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g134409134412%_)))
                                                        (_%$%g134407136556%_
                                                         (lambda (_%$%g134409134420%_)
                                                           (let* ((_%$%g134436134444%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g134437134440%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g134437134440%_)))
                          (_%$%g134435136552%_
                           (lambda (_%$%g134437134448%_)
                             (let* ((_%$%g134464134472%_
                                     (lambda (_%$%g134465134468%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g134465134468%_)))
                                    (_%$%g134463136548%_
                                     (lambda (_%$%g134465134476%_)
                                       (let* ((_%$%g134492134500%_
                                               (lambda (_%$%g134493134496%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g134493134496%_)))
                                              (_%$%g134491136513%_
                                               (lambda (_%$%g134493134504%_)
                                                 (let* ((_%$%g134520134528%_
                                                         (lambda (_%$%g134521134524%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g134521134524%_)))
                                                        (_%$%g134519136442%_
                                                         (lambda (_%$%g134521134532%_)
                                                           (let* ((_%$%g134548134556%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g134549134552%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g134549134552%_)))
                          (_%$%g134547136438%_
                           (lambda (_%$%g134549134560%_)
                             (let* ((_%$%g134576134584%_
                                     (lambda (_%$%g134577134580%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g134577134580%_)))
                                    (_%$%g134575136434%_
                                     (lambda (_%$%g134577134588%_)
                                       (let* ((_%$%g134604134612%_
                                               (lambda (_%$%g134605134608%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g134605134608%_)))
                                              (_%$%g134603136430%_
                                               (lambda (_%$%g134605134616%_)
                                                 (let* ((_%$%g134632134640%_
                                                         (lambda (_%$%g134633134636%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g134633134636%_)))
                                                        (_%$%g134631136404%_
                                                         (lambda (_%$%g134633134644%_)
                                                           (let* ((_%$%g134660134668%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g134661134664%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g134661134664%_)))
                          (_%$%g134659136378%_
                           (lambda (_%$%g134661134672%_)
                             (let* ((_%$%g134688134696%_
                                     (lambda (_%$%g134689134692%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g134689134692%_)))
                                    (_%$%g134687136352%_
                                     (lambda (_%$%g134689134700%_)
                                       (let* ((_%map-slot-usetf134726%_
                                               (lambda (_%slot134716%_
                                                        _%setf134718%_
                                                        _%rawsetf134719%_)
                                                 (cons 'cons
                                                       (cons (list 'quote
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%slot134716%_)
                     (cons (if (hash-get
                                _%slot-contract-table132563%_
                                (gx#stx-e _%slot134716%_))
                               (list 'quote-syntax
                                     (gx#stx-identifier
                                      _%rawsetf134719%_
                                      '"&"
                                      _%rawsetf134719%_))
                               (list 'quote-syntax _%setf134718%_))
                           '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%$%g134729134737%_
                                               (lambda (_%$%g134730134733%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g134730134733%_)))
                                              (_%$%g134728136138%_
                                               (lambda (_%$%g134730134741%_)
                                                 (let* ((_%$%g134758134766%_
                                                         (lambda (_%$%g134759134762%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g134759134762%_)))
                                                        (_%$%g134757136134%_
                                                         (lambda (_%$%g134759134770%_)
                                                           (let* ((_%$%g134786134794%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g134787134790%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g134787134790%_)))
                          (_%$%g134785135630%_
                           (lambda (_%$%g134787134798%_)
                             (let* ((_%$%g134814134831%_
                                     (lambda (_%$%g134815134827%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g134815134827%_)))
                                    (_%$%g134813135338%_
                                     (lambda (_%$%g134815134835%_)
                                       (if (gx#stx-pair/null?
                                            _%$%g134815134835%_)
                                           (let ((_g160241_
                                                  (gx#syntax-split-splice
                                                   _%$%g134815134835%_
                                                   '0)))
                                             (begin
                                               (let ((_g160242_
                                                      (if (##values? _g160241_)
                                                          (##values-length
                                                           _g160241_)
                                                          1)))
                                                 (if (not (##fx= _g160242_ 2))
                                                     (error "Context expects 2 values"
                                                            _g160242_)))
                                               (let ((_%$%target134817134838%_
                                                      (##values-ref
                                                       _g160241_
                                                       0))
                                                     (_%$%tl134819134841%_
                                                      (##values-ref
                                                       _g160241_
                                                       1)))
                                                 (if (gx#stx-null?
                                                      _%$%tl134819134841%_)
                                                     (letrec ((_%$%loop134820134844%_
                                                               (lambda (_%$%hd134818134848%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%defsetf134824134851%_)
                         (if (gx#stx-pair? _%$%hd134818134848%_)
                             (let ((_%$%e134821134853%_
                                    (gx#syntax-e _%$%hd134818134848%_)))
                               (let ((_%$%lp-hd134822134857%_
                                      (##car _%$%e134821134853%_))
                                     (_%$%lp-tl134823134860%_
                                      (##cdr _%$%e134821134853%_)))
                                 (let ((__tmp160243
                                        (cons _%$%lp-hd134822134857%_
                                              _%$%defsetf134824134851%_)))
                                   (declare (not safe))
                                   (_%$%loop134820134844%_
                                    _%$%lp-tl134823134860%_
                                    __tmp160243))))
                             (let ((_%$%defsetf134825134863%_
                                    (reverse _%$%defsetf134824134851%_)))
                               (letrec ((_%operation134885%_
                                         (lambda (_%id135213%_
                                                  _%kind135215%_
                                                  _%slot135216%_
                                                  _%checked?135217%_
                                                  _%contract?135218%_)
                                           (let* ((_%$%g135220135247%_
                                                   (lambda (_%$%g135221135243%_)
                                                     (gx#raise-syntax-error
                                                      '#f
                                                      '"Bad syntax; invalid match target"
                                                      _%$%g135221135243%_)))
                                                  (_%$%g135219135334%_
                                                   (lambda (_%$%g135221135251%_)
                                                     (if (gx#stx-pair?
                                                          _%$%g135221135251%_)
                                                         (let ((_%$%e135227135254%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g135221135251%_)))
                   (let ((_%$%hd135228135258%_ (##car _%$%e135227135254%_))
                         (_%$%tl135229135261%_ (##cdr _%$%e135227135254%_)))
                     (if (gx#stx-pair? _%$%tl135229135261%_)
                         (let ((_%$%e135230135264%_
                                (gx#syntax-e _%$%tl135229135261%_)))
                           (let ((_%$%hd135231135268%_
                                  (##car _%$%e135230135264%_))
                                 (_%$%tl135232135271%_
                                  (##cdr _%$%e135230135264%_)))
                             (if (gx#stx-pair? _%$%tl135232135271%_)
                                 (let ((_%$%e135233135274%_
                                        (gx#syntax-e _%$%tl135232135271%_)))
                                   (let ((_%$%hd135234135278%_
                                          (##car _%$%e135233135274%_))
                                         (_%$%tl135235135281%_
                                          (##cdr _%$%e135233135274%_)))
                                     (if (gx#stx-pair? _%$%tl135235135281%_)
                                         (let ((_%$%e135236135284%_
                                                (gx#syntax-e
                                                 _%$%tl135235135281%_)))
                                           (let ((_%$%hd135237135288%_
                                                  (##car _%$%e135236135284%_))
                                                 (_%$%tl135238135291%_
                                                  (##cdr _%$%e135236135284%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl135238135291%_)
                                                 (let ((_%$%e135239135294%_
                                                        (gx#syntax-e
                                                         _%$%tl135238135291%_)))
                                                   (let ((_%$%hd135240135298%_
                                                          (##car _%$%e135239135294%_))
                                                         (_%$%tl135241135301%_
                                                          (##cdr _%$%e135239135294%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl135241135301%_)
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                '%#bind-runtime-properties!)
                                                               (cons (cons _%$%hd135228135258%_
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
                         (cons _%$%hd135231135268%_ '()))
                   (cons (cons (gx#datum->syntax '#f 'declaration-type-value)
                               (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                           (cons _%$%g132593132604%_ '()))
                                     '()))
                         (cons (cons (gx#datum->syntax '#f 'quote)
                                     (cons _%$%hd135234135278%_ '()))
                               (cons _%$%hd135237135288%_
                                     (cons _%$%hd135240135298%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '()))
                                   '())))
                 (let ()
                   (declare (not safe))
                   (_%$%g135220135247%_ _%$%g135221135251%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g135220135247%_
                                                    _%$%g135221135251%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g135220135247%_
                                            _%$%g135221135251%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g135220135247%_
                                    _%$%g135221135251%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g135220135247%_ _%$%g135221135251%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g135220135247%_ _%$%g135221135251%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (__tmp160244
                                                   (list _%id135213%_
                                                         _%kind135215%_
                                                         _%slot135216%_
                                                         _%checked?135217%_
                                                         _%contract?135218%_)))
                                             (declare (not safe))
                                             (_%$%g135219135334%_
                                              __tmp160244))))
                                        (_%slot-operations134887%_
                                         (lambda (_%slot135194%_
                                                  _%get135196%_
                                                  _%set135197%_
                                                  _%raw135198%_
                                                  _%uget135199%_
                                                  _%uset135200%_)
                                           (let* ((_%contract?135202%_
                                                   (if (hash-get
                                                        _%slot-contract-table132563%_
                                                        (gx#stx-e
                                                         _%slot135194%_))
                                                       '#t
                                                       '#f))
                                                  (_%actual135205%_
                                                   (if _%contract?135202%_
                                                       _%raw135198%_
                                                       _%set135197%_))
                                                  (_%uactual135208%_
                                                   (if _%contract?135202%_
                                                       (gx#stx-identifier
                                                        _%raw135198%_
                                                        '"&"
                                                        _%raw135198%_)
                                                       _%uset135200%_)))
                                             (cons (let ()
                                                     (declare (not safe))
                                                     (_%operation134885%_
                                                      _%get135196%_
                                                      'accessor
                                                      _%slot135194%_
                                                      '#t
                                                      '#f))
                                                   (cons (let ()
                                                           (declare (not safe))
                                                           (_%operation134885%_
                                                            _%uget135199%_
                                                            'accessor
                                                            _%slot135194%_
                                                            '#f
                                                            '#f))
                                                         (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (_%operation134885%_
                          _%actual135205%_
                          'mutator
                          _%slot135194%_
                          '#t
                          '#f))
                       (cons (let ()
                               (declare (not safe))
                               (_%operation134885%_
                                _%uactual135208%_
                                'mutator
                                _%slot135194%_
                                '#f
                                '#f))
                             (if _%contract?135202%_
                                 (cons (let ()
                                         (declare (not safe))
                                         (_%operation134885%_
                                          _%set135197%_
                                          'mutator
                                          _%slot135194%_
                                          '#t
                                          '#t))
                                       '())
                                 '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (let* ((_%$%g134889134930%_
                                         (lambda (_%$%g134890134926%_)
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g134890134926%_)))
                                        (_%$%g134888135094%_
                                         (lambda (_%$%g134890134934%_)
                                           (if (gx#stx-pair?
                                                _%$%g134890134934%_)
                                               (let ((_%$%e134895134937%_
                                                      (gx#syntax-e
                                                       _%$%g134890134934%_)))
                                                 (let ((_%$%hd134896134941%_
                                                        (##car _%$%e134895134937%_))
                                                       (_%$%tl134897134944%_
                                                        (##cdr _%$%e134895134937%_)))
                                                   (if (gx#stx-pair/null?
                                                        _%$%hd134896134941%_)
                                                       (let ((_g160245_
                                                              (gx#syntax-split-splice
                                                               _%$%hd134896134941%_
                                                               '0)))
                                                         (begin
                                                           (let ((_g160246_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (if (##values? _g160245_)
                              (##values-length _g160245_)
                              1)))
                     (if (not (##fx= _g160246_ 2))
                         (error "Context expects 2 values" _g160246_)))
                   (let ((_%$%target134898134947%_ (##values-ref _g160245_ 0))
                         (_%$%tl134900134950%_ (##values-ref _g160245_ 1)))
                     (if (gx#stx-null? _%$%tl134900134950%_)
                         (letrec ((_%$%loop134901134953%_
                                   (lambda (_%$%hd134899134957%_
                                            _%$%guard134905134960%_)
                                     (if (gx#stx-pair? _%$%hd134899134957%_)
                                         (let ((_%$%e134902134962%_
                                                (gx#syntax-e
                                                 _%$%hd134899134957%_)))
                                           (let ((_%$%lp-hd134903134966%_
                                                  (##car _%$%e134902134962%_))
                                                 (_%$%lp-tl134904134969%_
                                                  (##cdr _%$%e134902134962%_)))
                                             (let ((__tmp160247
                                                    (cons _%$%lp-hd134903134966%_
                                                          _%$%guard134905134960%_)))
                                               (declare (not safe))
                                               (_%$%loop134901134953%_
                                                _%$%lp-tl134904134969%_
                                                __tmp160247))))
                                         (let ((_%$%guard134906134972%_
                                                (reverse _%$%guard134905134960%_)))
                                           (if (gx#stx-pair?
                                                _%$%tl134897134944%_)
                                               (let ((_%$%e134907134975%_
                                                      (gx#syntax-e
                                                       _%$%tl134897134944%_)))
                                                 (let ((_%$%hd134908134979%_
                                                        (##car _%$%e134907134975%_))
                                                       (_%$%tl134909134982%_
                                                        (##cdr _%$%e134907134975%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%tl134909134982%_)
                                                       (let ((_%$%e134910134985%_
                                                              (gx#syntax-e
                                                               _%$%tl134909134982%_)))
                                                         (let ((_%$%hd134911134989%_
                                                                (##car _%$%e134910134985%_))
                                                               (_%$%tl134912134992%_
                                                                (##cdr _%$%e134910134985%_)))
                                                           (if (gx#stx-pair?
                                                                _%$%tl134912134992%_)
                                                               (let ((_%$%e134913134995%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%tl134912134992%_)))
                         (let ((_%$%hd134914134999%_
                                (##car _%$%e134913134995%_))
                               (_%$%tl134915135002%_
                                (##cdr _%$%e134913134995%_)))
                           (if (gx#stx-pair/null? _%$%hd134914134999%_)
                               (let ((_g160248_
                                      (gx#syntax-split-splice
                                       _%$%hd134914134999%_
                                       '0)))
                                 (begin
                                   (let ((_g160249_
                                          (if (##values? _g160248_)
                                              (##values-length _g160248_)
                                              1)))
                                     (if (not (##fx= _g160249_ 2))
                                         (error "Context expects 2 values"
                                                _g160249_)))
                                   (let ((_%$%target134916135005%_
                                          (##values-ref _g160248_ 0))
                                         (_%$%tl134918135008%_
                                          (##values-ref _g160248_ 1)))
                                     (if (gx#stx-null? _%$%tl134918135008%_)
                                         (letrec ((_%$%loop134919135011%_
                                                   (lambda (_%$%hd134917135015%_
                                                            _%$%slot-decl134923135018%_)
                                                     (if (gx#stx-pair?
                                                          _%$%hd134917135015%_)
                                                         (let ((_%$%e134920135020%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd134917135015%_)))
                   (let ((_%$%lp-hd134921135024%_ (##car _%$%e134920135020%_))
                         (_%$%lp-tl134922135027%_ (##cdr _%$%e134920135020%_)))
                     (let ((__tmp160250
                            (cons _%$%lp-hd134921135024%_
                                  _%$%slot-decl134923135018%_)))
                       (declare (not safe))
                       (_%$%loop134919135011%_
                        _%$%lp-tl134922135027%_
                        __tmp160250))))
                 (let ((_%$%slot-decl134924135030%_
                        (reverse _%$%slot-decl134923135018%_)))
                   (if (gx#stx-null? _%$%tl134915135002%_)
                       (cons (gx#datum->syntax '#f 'begin)
                             (foldr (lambda (_%$%g135069135076%_
                                             _%$%g135070135079%_)
                                      (cons _%$%g135069135076%_
                                            _%$%g135070135079%_))
                                    (cons _%$%g134185134196%_
                                          (cons _%$%g134759134770%_
                                                (cons _%$%g134787134798%_
                                                      (foldr (lambda (_%$%g135071135082%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g135072135085%_)
                       (cons _%$%g135071135082%_ _%$%g135072135085%_))
                     (cons _%$%hd134908134979%_
                           (cons _%$%hd134911134989%_
                                 (foldr (lambda (_%$%g135073135088%_
                                                 _%$%g135074135091%_)
                                          (cons _%$%g135073135088%_
                                                _%$%g135074135091%_))
                                        '()
                                        _%$%slot-decl134924135030%_)))
                     _%$%defsetf134825134863%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    _%$%guard134906134972%_))
                       (let ()
                         (declare (not safe))
                         (_%$%g134889134930%_ _%$%g134890134934%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let ()
                                             (declare (not safe))
                                             (_%$%loop134919135011%_
                                              _%$%target134916135005%_
                                              '())))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g134889134930%_
                                            _%$%g134890134934%_))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g134889134930%_ _%$%g134890134934%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g134889134930%_ _%$%g134890134934%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g134889134930%_ _%$%g134890134934%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g134889134930%_
                                                  _%$%g134890134934%_))))))))
                           (let ()
                             (declare (not safe))
                             (_%$%loop134901134953%_
                              _%$%target134898134947%_
                              '())))
                         (let ()
                           (declare (not safe))
                           (_%$%g134889134930%_ _%$%g134890134934%_))))))
               (let ()
                 (declare (not safe))
                 (_%$%g134889134930%_ _%$%g134890134934%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g134889134930%_
                                                  _%$%g134890134934%_)))))
                                        (__tmp160251
                                         (list _%guards132564%_
                                               (if (gx#stx-e
                                                    _%$%g134157134168%_)
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          '%#bind-runtime-properties!)
                                                         (cons (cons _%$%g132657132668%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '())
                       (cons (cons 'constructor-result:
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                'declaration-type-value)
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'quote-syntax)
                                                           (cons _%$%g132593132604%_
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
                                                 (_%operation134885%_
                                                  _%$%g132685132696%_
                                                  'predicate
                                                  '#f
                                                  '#f
                                                  '#f))
                                               (let ((_g157859_ append)
                                                     (_g157860_
                                                      (map _%slot-operations134887%_
                                                           (foldr (lambda (_%$%g135097135102%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%$%g135098135105%_)
                            (cons _%$%g135097135102%_ _%$%g135098135105%_))
                          (foldr (lambda (_%$%g135099135108%_
                                          _%$%g135100135111%_)
                                   (cons _%$%g135099135108%_
                                         _%$%g135100135111%_))
                                 '()
                                 _%$%mixin-slot133096133134%_)
                          _%$%slot132751132789%_)
                   (foldr (lambda (_%$%g135113135118%_ _%$%g135114135121%_)
                            (cons _%$%g135113135118%_ _%$%g135114135121%_))
                          (foldr (lambda (_%$%g135115135124%_
                                          _%$%g135116135127%_)
                                   (cons _%$%g135115135124%_
                                         _%$%g135116135127%_))
                                 '()
                                 _%$%mixin-getf133165133203%_)
                          _%$%getf132889132927%_)
                   (foldr (lambda (_%$%g135129135134%_ _%$%g135130135137%_)
                            (cons _%$%g135129135134%_ _%$%g135130135137%_))
                          (foldr (lambda (_%$%g135131135140%_
                                          _%$%g135132135143%_)
                                   (cons _%$%g135131135140%_
                                         _%$%g135132135143%_))
                                 '()
                                 _%$%mixin-setf133234133272%_)
                          _%$%setf132958132996%_)
                   (foldr (lambda (_%$%g135145135150%_ _%$%g135146135153%_)
                            (cons _%$%g135145135150%_ _%$%g135146135153%_))
                          (foldr (lambda (_%$%g135147135156%_
                                          _%$%g135148135159%_)
                                   (cons _%$%g135147135156%_
                                         _%$%g135148135159%_))
                                 '()
                                 _%$%mixin-rawsetf133303133341%_)
                          _%$%rawsetf133027133065%_)
                   (foldr (lambda (_%$%g135161135166%_ _%$%g135162135169%_)
                            (cons _%$%g135161135166%_ _%$%g135162135169%_))
                          (foldr (lambda (_%$%g135163135172%_
                                          _%$%g135164135175%_)
                                   (cons _%$%g135163135172%_
                                         _%$%g135164135175%_))
                                 '()
                                 _%$%mixin-ugetf133510133548%_)
                          _%$%ugetf133372133410%_)
                   (foldr (lambda (_%$%g135177135182%_ _%$%g135178135185%_)
                            (cons _%$%g135177135182%_ _%$%g135178135185%_))
                          (foldr (lambda (_%$%g135179135188%_
                                          _%$%g135180135191%_)
                                   (cons _%$%g135179135188%_
                                         _%$%g135180135191%_))
                                 '()
                                 _%$%mixin-usetf133579133617%_)
                          _%$%usetf133441133479%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (list? _g157860_)
                                                     (##apply _g157859_
                                                              _g157860_)
                                                     (apply _g157859_
                                                            _g157860_))))))
                                   (declare (not safe))
                                   (_%$%g134888135094%_ __tmp160251))))))))
               (let ()
                 (declare (not safe))
                 (_%$%loop134820134844%_ _%$%target134817134838%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g134814134831%_
                                                        _%$%g134815134835%_))))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g134814134831%_
                                              _%$%g134815134835%_)))))
                                    (__tmp160252
                                     (filter identity
                                             (map (lambda (_%slot135342%_
                                                           _%setf135344%_
                                                           _%rawsetf135345%_)
                                                    (let ((_%$%contract135346135348%_
                                                           (hash-get
                                                            _%slot-contract-table132563%_
                                                            (gx#stx-e
                                                             _%slot135342%_))))
                                                      (if _%$%contract135346135348%_
                                                          (let* ((_%contract135351%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%contract135346135348%_)
                         (_%$%g135354135381%_
                          (lambda (_%$%g135355135377%_)
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g135355135377%_)))
                         (_%$%g135353135578%_
                          (lambda (_%$%g135355135385%_)
                            (if (gx#stx-pair? _%$%g135355135385%_)
                                (let ((_%$%e135361135388%_
                                       (gx#syntax-e _%$%g135355135385%_)))
                                  (let ((_%$%hd135362135392%_
                                         (##car _%$%e135361135388%_))
                                        (_%$%tl135363135395%_
                                         (##cdr _%$%e135361135388%_)))
                                    (if (gx#stx-pair? _%$%tl135363135395%_)
                                        (let ((_%$%e135364135398%_
                                               (gx#syntax-e
                                                _%$%tl135363135395%_)))
                                          (let ((_%$%hd135365135402%_
                                                 (##car _%$%e135364135398%_))
                                                (_%$%tl135366135405%_
                                                 (##cdr _%$%e135364135398%_)))
                                            (if (gx#stx-pair?
                                                 _%$%tl135366135405%_)
                                                (let ((_%$%e135367135408%_
                                                       (gx#syntax-e
                                                        _%$%tl135366135405%_)))
                                                  (let ((_%$%hd135368135412%_
                                                         (##car _%$%e135367135408%_))
                                                        (_%$%tl135369135415%_
                                                         (##cdr _%$%e135367135408%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl135369135415%_)
                                                        (let ((_%$%e135370135418%_
                                                               (gx#syntax-e
                                                                _%$%tl135369135415%_)))
                                                          (let ((_%$%hd135371135422%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e135370135418%_))
                        (_%$%tl135372135425%_ (##cdr _%$%e135370135418%_)))
                    (if (gx#stx-pair? _%$%tl135372135425%_)
                        (let ((_%$%e135373135428%_
                               (gx#syntax-e _%$%tl135372135425%_)))
                          (let ((_%$%hd135374135432%_
                                 (##car _%$%e135373135428%_))
                                (_%$%tl135375135435%_
                                 (##cdr _%$%e135373135428%_)))
                            (if (gx#stx-null? _%$%tl135375135435%_)
                                (let ((__tmp160253
                                       (let* ((_%__stx156775156777%_
                                               _%mode132301%_)
                                              (_%$%g135472135486%_
                                               (lambda ()
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%__stx156775156777%_))))
                                         (let ((_%__kont156778156779%_
                                                (lambda ()
                                                  (let* ((_%$%g135532135540%_
                                                          (lambda (_%$%g135533135536%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g135533135536%_)))
                                                         (_%$%g135531135570%_
                                                          (lambda (_%$%g135533135544%_)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'def/c)
                          (cons (cons _%$%hd135368135412%_
                                      (cons (cons (gx#datum->syntax '#f '$obj)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         ':)
                                                        (cons _%$%g132593132604%_
                                                              '())))
                                            (cons _%$%hd135365135402%_ '())))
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
                                  (cons _%$%g135533135544%_ '()))
                            (cons _%$%hd135365135402%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'void)
                                                              '())
                                                        '()))))))))
                 (__tmp160254
                  (let ((__tmp160255 (gx#stx-e _%$%hd135365135402%_)))
                    (declare (not safe))
                    (gerbil/core/contract~TypeInfo#slot-set-selector
                     __tmp160255))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g135531135570%_
                                                     __tmp160254))))
                                               (_%__kont156780156781%_
                                                (lambda ()
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'begin)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'defsyntax)
                            (cons _%$%hd135371135422%_
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               'make-typed-call-expander)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'syntax)
                                                          (cons _%$%hd135368135412%_
                                                                '()))
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'syntax)
                        (cons _%$%hd135374135432%_ '()))
                  (cons (cons (gx#datum->syntax '#f 'syntax)
                              (cons (cons (cons (gx#datum->syntax '#f '$obj)
                                                (cons (gx#datum->syntax '#f ':)
                                                      (cons _%$%g132593132604%_
                                                            '())))
                                          (cons _%$%hd135362135392%_ '()))
                                    '()))
                        '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))
                      (cons (cons (gx#datum->syntax '#f 'def/c)
                                  (cons (cons _%$%hd135368135412%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           '$obj)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         ':)
                        (cons _%$%g132593132604%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%$%hd135362135392%_
                                                          '())))
                                        (cons (gx#datum->syntax '#f '=>)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     ':void)
                                                    (cons 'macro:
                                                          (cons _%$%hd135371135422%_
                                                                (cons (cons _%$%hd135374135432%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    (cons (gx#datum->syntax '#f '$obj)
                                          (cons _%$%hd135365135402%_ '())))
                              '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                            '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (if (gx#stx-pair?
                                                _%__stx156775156777%_)
                                               (let ((_%$%e135474135504%_
                                                      (gx#syntax-e
                                                       _%__stx156775156777%_)))
                                                 (let ((_%$%tl135476135511%_
                                                        (##cdr _%$%e135474135504%_))
                                                       (_%$%hd135475135508%_
                                                        (##car _%$%e135474135504%_)))
                                                   (if (gx#stx-datum?
                                                        _%$%hd135475135508%_)
                                                       (let ((_%$%e135477135514%_
                                                              (gx#stx-e
                                                               _%$%hd135475135508%_)))
                                                         (if (equal? _%$%e135477135514%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             'template:)
                     (if (gx#stx-pair? _%$%tl135476135511%_)
                         (let ((_%$%e135478135518%_
                                (gx#syntax-e _%$%tl135476135511%_)))
                           (let ((_%$%tl135480135525%_
                                  (##cdr _%$%e135478135518%_))
                                 (_%$%hd135479135522%_
                                  (##car _%$%e135478135518%_)))
                             (if (gx#stx-null? _%$%tl135480135525%_)
                                 (let ()
                                   (declare (not safe))
                                   (_%__kont156778156779%_))
                                 (let ()
                                   (declare (not safe))
                                   (_%__kont156780156781%_)))))
                         (let ()
                           (declare (not safe))
                           (_%__kont156780156781%_)))
                     (let () (declare (not safe)) (_%__kont156780156781%_))))
               (let () (declare (not safe)) (_%__kont156780156781%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%__kont156780156781%_)))))))
                                  (declare (not safe))
                                  (_%wrap132318%_ __tmp160253))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g135354135381%_ _%$%g135355135385%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g135354135381%_ _%$%g135355135385%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g135354135381%_ _%$%g135355135385%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g135354135381%_
                                                   _%$%g135355135385%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g135354135381%_
                                           _%$%g135355135385%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g135354135381%_ _%$%g135355135385%_)))))
                         (__tmp160256
                          (list (cons _%slot135342%_ _%contract135351%_)
                                _%slot135342%_
                                _%setf135344%_
                                (gx#stx-identifier
                                 _%setf135344%_
                                 '"@"
                                 _%setf135344%_)
                                (gx#stx-identifier
                                 _%rawsetf135345%_
                                 '"&"
                                 _%rawsetf135345%_))))
                    (declare (not safe))
                    (_%$%g135353135578%_ __tmp160256))
                  '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (foldr (lambda (_%$%g135581135586%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g135582135589%_)
                   (cons _%$%g135581135586%_ _%$%g135582135589%_))
                 (foldr (lambda (_%$%g135583135592%_ _%$%g135584135595%_)
                          (cons _%$%g135583135592%_ _%$%g135584135595%_))
                        '()
                        _%$%mixin-slot133096133134%_)
                 _%$%slot132751132789%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (foldr (lambda (_%$%g135597135602%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g135598135605%_)
                   (cons _%$%g135597135602%_ _%$%g135598135605%_))
                 (foldr (lambda (_%$%g135599135608%_ _%$%g135600135611%_)
                          (cons _%$%g135599135608%_ _%$%g135600135611%_))
                        '()
                        _%$%mixin-setf133234133272%_)
                 _%$%setf132958132996%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (foldr (lambda (_%$%g135613135618%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g135614135621%_)
                   (cons _%$%g135613135618%_ _%$%g135614135621%_))
                 (foldr (lambda (_%$%g135615135624%_ _%$%g135616135627%_)
                          (cons _%$%g135615135624%_ _%$%g135616135627%_))
                        '()
                        _%$%mixin-rawsetf133303133341%_)
                 _%$%rawsetf133027133065%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               (declare (not safe))
                               (_%$%g134813135338%_ __tmp160252))))
                          (__tmp160257
                           (if (or _%abstract?133964%_
                                   (gx#stx-e _%$%g134157134168%_))
                               (cons (gx#datum->syntax '#f 'begin) '())
                               (if (and _%struct?132589%_
                                        (zero? (hash-length
                                                _%slot-default-table132566%_)))
                                   (let* ((_%$%g135642135657%_
                                           (lambda (_%$%g135643135653%_)
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g135643135653%_)))
                                          (_%$%g135641135711%_
                                           (lambda (_%$%g135643135661%_)
                                             (if (gx#stx-pair?
                                                  _%$%g135643135661%_)
                                                 (let ((_%$%e135646135664%_
                                                        (gx#syntax-e
                                                         _%$%g135643135661%_)))
                                                   (let ((_%$%hd135647135668%_
                                                          (##car _%$%e135646135664%_))
                                                         (_%$%tl135648135671%_
                                                          (##cdr _%$%e135646135664%_)))
                                                     (if (gx#stx-pair?
                                                          _%$%tl135648135671%_)
                                                         (let ((_%$%e135649135674%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl135648135671%_)))
                   (let ((_%$%hd135650135678%_ (##car _%$%e135649135674%_))
                         (_%$%tl135651135681%_ (##cdr _%$%e135649135674%_)))
                     (if (gx#stx-null? _%$%tl135651135681%_)
                         (let ((__tmp160258
                                (cons (gx#datum->syntax '#f 'def/c)
                                      (cons (cons _%$%g132657132668%_
                                                  _%$%hd135647135668%_)
                                            (cons (gx#datum->syntax '#f '=>)
                                                  (cons _%$%g132593132604%_
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'begin-annotation)
                            (cons (cons (gx#datum->syntax '#f '@type)
                                        (cons _%$%hd135650135678%_ '()))
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '##structure)
                                              (cons _%$%hd135650135678%_
                                                    (foldr (lambda (_%$%g135702135705%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g135703135708%_)
                     (cons _%$%g135702135705%_ _%$%g135703135708%_))
                   '()
                   _%$%ordered-slot132820132858%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))
                      '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                           (declare (not safe))
                           (_%wrap132318%_ __tmp160258))
                         (let ()
                           (declare (not safe))
                           (_%$%g135642135657%_ _%$%g135643135661%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g135642135657%_ _%$%g135643135661%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g135642135657%_
                                                    _%$%g135643135661%_)))))
                                          (__tmp160259
                                           (list (foldr (lambda (_%slot135715%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%r135717%_)
                  (let ((_%$e135719%_
                         (hash-get
                          _%slot-contract-table132563%_
                          (gx#stx-e _%slot135715%_))))
                    (if _%$e135719%_
                        (let* ((_%$%g135726135750%_
                                (lambda (_%$%g135727135746%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g135727135746%_)))
                               (_%$%g135725135838%_
                                (lambda (_%$%g135727135754%_)
                                  (if (gx#stx-pair? _%$%g135727135754%_)
                                      (let ((_%$%e135730135757%_
                                             (gx#syntax-e
                                              _%$%g135727135754%_)))
                                        (let ((_%$%hd135731135761%_
                                               (##car _%$%e135730135757%_))
                                              (_%$%tl135732135764%_
                                               (##cdr _%$%e135730135757%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl135732135764%_)
                                              (let ((_%$%e135733135767%_
                                                     (gx#syntax-e
                                                      _%$%tl135732135764%_)))
                                                (let ((_%$%hd135734135771%_
                                                       (##car _%$%e135733135767%_))
                                                      (_%$%tl135735135774%_
                                                       (##cdr _%$%e135733135767%_)))
                                                  (if (gx#stx-pair/null?
                                                       _%$%hd135734135771%_)
                                                      (let ((_g160260_
                                                             (gx#syntax-split-splice
                                                              _%$%hd135734135771%_
                                                              '0)))
                                                        (begin
                                                          (let ((_g160261_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (if (##values? _g160260_)
                             (##values-length _g160260_)
                             1)))
                    (if (not (##fx= _g160261_ 2))
                        (error "Context expects 2 values" _g160261_)))
                  (let ((_%$%target135736135777%_ (##values-ref _g160260_ 0))
                        (_%$%tl135738135780%_ (##values-ref _g160260_ 1)))
                    (if (gx#stx-null? _%$%tl135738135780%_)
                        (letrec ((_%$%loop135739135783%_
                                  (lambda (_%$%hd135737135787%_
                                           _%$%contract135743135790%_)
                                    (if (gx#stx-pair? _%$%hd135737135787%_)
                                        (let ((_%$%e135740135792%_
                                               (gx#syntax-e
                                                _%$%hd135737135787%_)))
                                          (let ((_%$%lp-hd135741135796%_
                                                 (##car _%$%e135740135792%_))
                                                (_%$%lp-tl135742135799%_
                                                 (##cdr _%$%e135740135792%_)))
                                            (let ((__tmp160262
                                                   (cons _%$%lp-hd135741135796%_
                                                         _%$%contract135743135790%_)))
                                              (declare (not safe))
                                              (_%$%loop135739135783%_
                                               _%$%lp-tl135742135799%_
                                               __tmp160262))))
                                        (let ((_%$%contract135744135802%_
                                               (reverse _%$%contract135743135790%_)))
                                          (if (gx#stx-null?
                                               _%$%tl135735135774%_)
                                              (cons (cons _%$%hd135731135761%_
                                                          (foldr (lambda (_%$%g135829135832%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  _%$%g135830135835%_)
                           (cons _%$%g135829135832%_ _%$%g135830135835%_))
                         '()
                         _%$%contract135744135802%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%r135717%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g135726135750%_
                                                 _%$%g135727135754%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop135739135783%_
                             _%$%target135736135777%_
                             '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g135726135750%_ _%$%g135727135754%_))))))
              (let ()
                (declare (not safe))
                (_%$%g135726135750%_ _%$%g135727135754%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g135726135750%_
                                                 _%$%g135727135754%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g135726135750%_
                                         _%$%g135727135754%_)))))
                               (__tmp160263
                                (list _%slot135715%_ _%$e135719%_)))
                          (declare (not safe))
                          (_%$%g135725135838%_ __tmp160263))
                        (cons _%slot135715%_ _%r135717%_))))
                '()
                (foldr (lambda (_%$%g135843135846%_ _%$%g135844135849%_)
                         (cons _%$%g135843135846%_ _%$%g135844135849%_))
                       '()
                       _%$%ordered-slot132820132858%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (gx#core-quote-syntax
                                                  _%$%g132629132640%_))))
                                     (declare (not safe))
                                     (_%$%g135641135711%_ __tmp160259))
                                   (let* ((_%$%g135854135869%_
                                           (lambda (_%$%g135855135865%_)
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g135855135865%_)))
                                          (_%$%g135853135922%_
                                           (lambda (_%$%g135855135873%_)
                                             (if (gx#stx-pair?
                                                  _%$%g135855135873%_)
                                                 (let ((_%$%e135858135876%_
                                                        (gx#syntax-e
                                                         _%$%g135855135873%_)))
                                                   (let ((_%$%hd135859135880%_
                                                          (##car _%$%e135858135876%_))
                                                         (_%$%tl135860135883%_
                                                          (##cdr _%$%e135858135876%_)))
                                                     (if (gx#stx-pair?
                                                          _%$%tl135860135883%_)
                                                         (let ((_%$%e135861135886%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl135860135883%_)))
                   (let ((_%$%hd135862135890%_ (##car _%$%e135861135886%_))
                         (_%$%tl135863135893%_ (##cdr _%$%e135861135886%_)))
                     (if (gx#stx-null? _%$%tl135863135893%_)
                         (let ((__tmp160264
                                (cons (gx#datum->syntax '#f 'def/c)
                                      (cons (cons _%$%g132657132668%_
                                                  _%$%hd135859135880%_)
                                            (cons (gx#datum->syntax '#f '=>)
                                                  (cons _%$%g132593132604%_
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'begin-annotation)
                            (cons (cons (gx#datum->syntax '#f '@type)
                                        (cons _%$%hd135862135890%_ '()))
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '##structure)
                                              (cons _%$%hd135862135890%_
                                                    (foldr (lambda (_%$%g135913135916%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g135914135919%_)
                     (cons _%$%g135913135916%_ _%$%g135914135919%_))
                   '()
                   _%$%ordered-slot132820132858%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))
                      '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                           (declare (not safe))
                           (_%wrap132318%_ __tmp160264))
                         (let ()
                           (declare (not safe))
                           (_%$%g135854135869%_ _%$%g135855135873%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g135854135869%_ _%$%g135855135873%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g135854135869%_
                                                    _%$%g135855135873%_)))))
                                          (__tmp160265
                                           (list (foldr (lambda (_%slot135926%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%r135928%_)
                  (let* ((_%default135930%_
                          (hash-get
                           _%slot-default-table132566%_
                           (gx#stx-e _%slot135926%_)))
                         (_%$e135933%_
                          (hash-get
                           _%slot-contract-table132563%_
                           (gx#stx-e _%slot135926%_))))
                    (if _%$e135933%_
                        (let* ((_%$%g135940135977%_
                                (lambda (_%$%g135941135973%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g135941135973%_)))
                               (_%$%g135939136120%_
                                (lambda (_%$%g135941135981%_)
                                  (if (gx#stx-pair? _%$%g135941135981%_)
                                      (let ((_%$%e135945135984%_
                                             (gx#syntax-e
                                              _%$%g135941135981%_)))
                                        (let ((_%$%hd135946135988%_
                                               (##car _%$%e135945135984%_))
                                              (_%$%tl135947135991%_
                                               (##cdr _%$%e135945135984%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl135947135991%_)
                                              (let ((_%$%e135948135994%_
                                                     (gx#syntax-e
                                                      _%$%tl135947135991%_)))
                                                (let ((_%$%hd135949135998%_
                                                       (##car _%$%e135948135994%_))
                                                      (_%$%tl135950136001%_
                                                       (##cdr _%$%e135948135994%_)))
                                                  (if (gx#stx-pair/null?
                                                       _%$%hd135949135998%_)
                                                      (let ((_g160266_
                                                             (gx#syntax-split-splice
                                                              _%$%hd135949135998%_
                                                              '0)))
                                                        (begin
                                                          (let ((_g160267_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (if (##values? _g160266_)
                             (##values-length _g160266_)
                             1)))
                    (if (not (##fx= _g160267_ 2))
                        (error "Context expects 2 values" _g160267_)))
                  (let ((_%$%target135951136004%_ (##values-ref _g160266_ 0))
                        (_%$%tl135953136007%_ (##values-ref _g160266_ 1)))
                    (if (gx#stx-null? _%$%tl135953136007%_)
                        (letrec ((_%$%loop135954136010%_
                                  (lambda (_%$%hd135952136014%_
                                           _%$%contract135958136017%_)
                                    (if (gx#stx-pair? _%$%hd135952136014%_)
                                        (let ((_%$%e135955136019%_
                                               (gx#syntax-e
                                                _%$%hd135952136014%_)))
                                          (let ((_%$%lp-hd135956136023%_
                                                 (##car _%$%e135955136019%_))
                                                (_%$%lp-tl135957136026%_
                                                 (##cdr _%$%e135955136019%_)))
                                            (let ((__tmp160268
                                                   (cons _%$%lp-hd135956136023%_
                                                         _%$%contract135958136017%_)))
                                              (declare (not safe))
                                              (_%$%loop135954136010%_
                                               _%$%lp-tl135957136026%_
                                               __tmp160268))))
                                        (let ((_%$%contract135959136029%_
                                               (reverse _%$%contract135958136017%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl135950136001%_)
                                              (let ((_%$%e135960136032%_
                                                     (gx#syntax-e
                                                      _%$%tl135950136001%_)))
                                                (let ((_%$%hd135961136036%_
                                                       (##car _%$%e135960136032%_))
                                                      (_%$%tl135962136039%_
                                                       (##cdr _%$%e135960136032%_)))
                                                  (if (gx#stx-pair/null?
                                                       _%$%hd135961136036%_)
                                                      (let ((_g160269_
                                                             (gx#syntax-split-splice
                                                              _%$%hd135961136036%_
                                                              '0)))
                                                        (begin
                                                          (let ((_g160270_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (if (##values? _g160269_)
                             (##values-length _g160269_)
                             1)))
                    (if (not (##fx= _g160270_ 2))
                        (error "Context expects 2 values" _g160270_)))
                  (let ((_%$%target135963136042%_ (##values-ref _g160269_ 0))
                        (_%$%tl135965136045%_ (##values-ref _g160269_ 1)))
                    (if (gx#stx-null? _%$%tl135965136045%_)
                        (letrec ((_%$%loop135966136048%_
                                  (lambda (_%$%hd135964136052%_
                                           _%$%default135970136055%_)
                                    (if (gx#stx-pair? _%$%hd135964136052%_)
                                        (let ((_%$%e135967136057%_
                                               (gx#syntax-e
                                                _%$%hd135964136052%_)))
                                          (let ((_%$%lp-hd135968136061%_
                                                 (##car _%$%e135967136057%_))
                                                (_%$%lp-tl135969136064%_
                                                 (##cdr _%$%e135967136057%_)))
                                            (let ((__tmp160271
                                                   (cons _%$%lp-hd135968136061%_
                                                         _%$%default135970136055%_)))
                                              (declare (not safe))
                                              (_%$%loop135966136048%_
                                               _%$%lp-tl135969136064%_
                                               __tmp160271))))
                                        (let ((_%$%default135971136067%_
                                               (reverse _%$%default135970136055%_)))
                                          (if (gx#stx-null?
                                               _%$%tl135962136039%_)
                                              (cons (symbol->keyword
                                                     (gx#stx-e
                                                      _%$%hd135946135988%_))
                                                    (cons (cons _%$%hd135946135988%_
                                                                (foldr (lambda (_%$%g136103136108%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                        _%$%g136104136111%_)
                                 (cons _%$%g136103136108%_
                                       _%$%g136104136111%_))
                               (foldr (lambda (_%$%g136105136114%_
                                               _%$%g136106136117%_)
                                        (cons _%$%g136105136114%_
                                              _%$%g136106136117%_))
                                      '()
                                      _%$%default135971136067%_)
                               _%$%contract135959136029%_))
                  _%r135928%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g135940135977%_
                                                 _%$%g135941135981%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop135966136048%_
                             _%$%target135963136042%_
                             '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g135940135977%_ _%$%g135941135981%_))))))
              (let ()
                (declare (not safe))
                (_%$%g135940135977%_ _%$%g135941135981%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g135940135977%_
                                                 _%$%g135941135981%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop135954136010%_
                             _%$%target135951136004%_
                             '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g135940135977%_ _%$%g135941135981%_))))))
              (let ()
                (declare (not safe))
                (_%$%g135940135977%_ _%$%g135941135981%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g135940135977%_
                                                 _%$%g135941135981%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g135940135977%_
                                         _%$%g135941135981%_)))))
                               (__tmp160272
                                (list _%slot135926%_
                                      _%$e135933%_
                                      (if _%default135930%_
                                          (cons ':=
                                                (cons _%default135930%_ '()))
                                          '()))))
                          (declare (not safe))
                          (_%$%g135939136120%_ __tmp160272))
                        (cons (symbol->keyword (gx#stx-e _%slot135926%_))
                              (cons (cons _%slot135926%_
                                          (cons _%default135930%_ '()))
                                    _%r135928%_)))))
                '()
                (foldr (lambda (_%$%g136125136128%_ _%$%g136126136131%_)
                         (cons _%$%g136125136128%_ _%$%g136126136131%_))
                       '()
                       _%$%ordered-slot132820132858%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (gx#core-quote-syntax
                                                  _%$%g132629132640%_))))
                                     (declare (not safe))
                                     (_%$%g135853135922%_ __tmp160265))))))
                     (declare (not safe))
                     (_%$%g134785135630%_ __tmp160257))))
                (__tmp160273
                 (let ((__tmp160274
                        (cons (gx#datum->syntax '#f 'defsyntax)
                              (cons _%$%g132593132604%_
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'make-class-type-info)
                                                (cons 'id:
                                                      (cons _%$%g134213134224%_
                                                            (cons 'name:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%g134241134252%_
                                (cons 'type-identifier:
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'quote-syntax)
                                                  (cons _%$%g132593132604%_
                                                        '()))
                                            (cons 'slots:
                                                  (cons _%$%g134297134308%_
                                                        (cons 'ordered-slots:
                                                              (cons _%$%g134325134336%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons 'super:
                                  (cons _%$%g134269134280%_
                                        (cons 'struct?:
                                              (cons _%$%g134437134448%_
                                                    (cons 'final?:
                                                          (cons _%$%g134465134476%_
                                                                (cons 'metaclass:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%g134493134504%_
                                    (cons 'constructor-method:
                                          (cons _%$%g134521134532%_
                                                (cons 'type-descriptor:
                                                      (cons _%$%g134549134560%_
                                                            (cons 'constructor:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%g134577134588%_
                                (cons 'predicate:
                                      (cons _%$%g134605134616%_
                                            (cons 'accessors:
                                                  (cons _%$%g134633134644%_
                                                        (cons 'mutators:
                                                              (cons _%$%g134689134700%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons 'unchecked-accessors:
                                  (cons _%$%g134661134672%_
                                        (cons 'unchecked-mutators:
                                              (cons _%$%g134730134741%_
                                                    (cons 'slot-types:
                                                          (cons _%$%g134353134364%_
                                                                (cons 'slot-contracts:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%g134381134392%_
                                    (cons 'slot-defaults:
                                          (cons _%$%g134409134420%_
                                                '())))))))))))))))))))))))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '())))))
                   (declare (not safe))
                   (_%wrap132318%_ __tmp160274))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g134757136134%_
                                                    __tmp160273))))
                                              (__tmp160275
                                               (let* ((_%$%g136142136175%_
                                                       (lambda (_%$%g136143136171%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g136143136171%_)))
                                                      (_%$%g136141136300%_
                                                       (lambda (_%$%g136143136179%_)
                                                         (if (gx#stx-pair?
                                                              _%$%g136143136179%_)
                                                             (let ((_%$%e136146136182%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%g136143136179%_)))
                       (let ((_%$%hd136147136186%_ (##car _%$%e136146136182%_))
                             (_%$%tl136148136189%_
                              (##cdr _%$%e136146136182%_)))
                         (if (gx#stx-pair/null? _%$%hd136147136186%_)
                             (let ((_g160276_
                                    (gx#syntax-split-splice
                                     _%$%hd136147136186%_
                                     '0)))
                               (begin
                                 (let ((_g160277_
                                        (if (##values? _g160276_)
                                            (##values-length _g160276_)
                                            1)))
                                   (if (not (##fx= _g160277_ 2))
                                       (error "Context expects 2 values"
                                              _g160277_)))
                                 (let ((_%$%target136149136192%_
                                        (##values-ref _g160276_ 0))
                                       (_%$%tl136151136195%_
                                        (##values-ref _g160276_ 1)))
                                   (if (gx#stx-null? _%$%tl136151136195%_)
                                       (letrec ((_%$%loop136152136198%_
                                                 (lambda (_%$%hd136150136202%_
                                                          _%$%slot-usetf136156136205%_)
                                                   (if (gx#stx-pair?
                                                        _%$%hd136150136202%_)
                                                       (let ((_%$%e136153136207%_
                                                              (gx#syntax-e
                                                               _%$%hd136150136202%_)))
                                                         (let ((_%$%lp-hd136154136211%_
                                                                (##car _%$%e136153136207%_))
                                                               (_%$%lp-tl136155136214%_
                                                                (##cdr _%$%e136153136207%_)))
                                                           (let ((__tmp160278
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%lp-hd136154136211%_
                                _%$%slot-usetf136156136205%_)))
                     (declare (not safe))
                     (_%$%loop136152136198%_
                      _%$%lp-tl136155136214%_
                      __tmp160278))))
               (let ((_%$%slot-usetf136157136217%_
                      (reverse _%$%slot-usetf136156136205%_)))
                 (if (gx#stx-pair? _%$%tl136148136189%_)
                     (let ((_%$%e136158136220%_
                            (gx#syntax-e _%$%tl136148136189%_)))
                       (let ((_%$%hd136159136224%_ (##car _%$%e136158136220%_))
                             (_%$%tl136160136227%_
                              (##cdr _%$%e136158136220%_)))
                         (if (gx#stx-pair/null? _%$%hd136159136224%_)
                             (let ((_g160279_
                                    (gx#syntax-split-splice
                                     _%$%hd136159136224%_
                                     '0)))
                               (begin
                                 (let ((_g160280_
                                        (if (##values? _g160279_)
                                            (##values-length _g160279_)
                                            1)))
                                   (if (not (##fx= _g160280_ 2))
                                       (error "Context expects 2 values"
                                              _g160280_)))
                                 (let ((_%$%target136161136230%_
                                        (##values-ref _g160279_ 0))
                                       (_%$%tl136163136233%_
                                        (##values-ref _g160279_ 1)))
                                   (if (gx#stx-null? _%$%tl136163136233%_)
                                       (letrec ((_%$%loop136164136236%_
                                                 (lambda (_%$%hd136162136240%_
                                                          _%$%mixin-slot-usetf136168136243%_)
                                                   (if (gx#stx-pair?
                                                        _%$%hd136162136240%_)
                                                       (let ((_%$%e136165136245%_
                                                              (gx#syntax-e
                                                               _%$%hd136162136240%_)))
                                                         (let ((_%$%lp-hd136166136249%_
                                                                (##car _%$%e136165136245%_))
                                                               (_%$%lp-tl136167136252%_
                                                                (##cdr _%$%e136165136245%_)))
                                                           (let ((__tmp160281
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%lp-hd136166136249%_
                                _%$%mixin-slot-usetf136168136243%_)))
                     (declare (not safe))
                     (_%$%loop136164136236%_
                      _%$%lp-tl136167136252%_
                      __tmp160281))))
               (let ((_%$%mixin-slot-usetf136169136255%_
                      (reverse _%$%mixin-slot-usetf136168136243%_)))
                 (if (gx#stx-null? _%$%tl136160136227%_)
                     (cons (gx#datum->syntax '#f '@list)
                           (foldr (lambda (_%$%g136283136288%_
                                           _%$%g136284136291%_)
                                    (cons _%$%g136283136288%_
                                          _%$%g136284136291%_))
                                  (foldr (lambda (_%$%g136285136294%_
                                                  _%$%g136286136297%_)
                                           (cons _%$%g136285136294%_
                                                 _%$%g136286136297%_))
                                         '()
                                         _%$%mixin-slot-usetf136169136255%_)
                                  _%$%slot-usetf136157136217%_))
                     (let ()
                       (declare (not safe))
                       (_%$%g136142136175%_ _%$%g136143136179%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (let ()
                                           (declare (not safe))
                                           (_%$%loop136164136236%_
                                            _%$%target136161136230%_
                                            '())))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g136142136175%_
                                          _%$%g136143136179%_))))))
                             (let ()
                               (declare (not safe))
                               (_%$%g136142136175%_ _%$%g136143136179%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g136142136175%_ _%$%g136143136179%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (let ()
                                           (declare (not safe))
                                           (_%$%loop136152136198%_
                                            _%$%target136149136192%_
                                            '())))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g136142136175%_
                                          _%$%g136143136179%_))))))
                             (let ()
                               (declare (not safe))
                               (_%$%g136142136175%_ _%$%g136143136179%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g136142136175%_ _%$%g136143136179%_)))))
              (__tmp160282
               (list (map _%map-slot-usetf134726%_
                          (foldr (lambda (_%$%g136303136306%_
                                          _%$%g136304136309%_)
                                   (cons _%$%g136303136306%_
                                         _%$%g136304136309%_))
                                 '()
                                 _%$%slot132751132789%_)
                          (foldr (lambda (_%$%g136311136314%_
                                          _%$%g136312136317%_)
                                   (cons _%$%g136311136314%_
                                         _%$%g136312136317%_))
                                 '()
                                 _%$%usetf133441133479%_)
                          (foldr (lambda (_%$%g136319136322%_
                                          _%$%g136320136325%_)
                                   (cons _%$%g136319136322%_
                                         _%$%g136320136325%_))
                                 '()
                                 _%$%rawsetf133027133065%_))
                     (map _%map-slot-usetf134726%_
                          (foldr (lambda (_%$%g136327136330%_
                                          _%$%g136328136333%_)
                                   (cons _%$%g136327136330%_
                                         _%$%g136328136333%_))
                                 '()
                                 _%$%mixin-slot133096133134%_)
                          (foldr (lambda (_%$%g136335136338%_
                                          _%$%g136336136341%_)
                                   (cons _%$%g136335136338%_
                                         _%$%g136336136341%_))
                                 '()
                                 _%$%mixin-usetf133579133617%_)
                          (foldr (lambda (_%$%g136343136346%_
                                          _%$%g136344136349%_)
                                   (cons _%$%g136343136346%_
                                         _%$%g136344136349%_))
                                 '()
                                 _%$%mixin-rawsetf133303133341%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g136141136300%_
                                                  __tmp160282))))
                                         (declare (not safe))
                                         (_%$%g134728136138%_ __tmp160275))))
                                    (__tmp160283
                                     (cons (gx#datum->syntax '#f '@list)
                                           (begin
                                             (gx#syntax-check-splice-targets
                                              _%$%setf132958132996%_
                                              _%$%slot132751132789%_)
                                             (foldr (lambda (_%$%g136355136362%_
                                                             _%$%g136356136365%_
                                                             _%$%g136357136367%_)
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           '@list)
                          (cons (cons (gx#datum->syntax '#f 'quote)
                                      (cons _%$%g136356136365%_ '()))
                                (cons '::
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'quote-syntax)
                                                  (cons _%$%g136355136362%_
                                                        '()))
                                            '()))))
                    _%$%g136357136367%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (begin
                                                      (gx#syntax-check-splice-targets
                                                       _%$%mixin-setf133234133272%_
                                                       _%$%mixin-slot133096133134%_)
                                                      (foldr (lambda (_%$%g136358136370%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g136359136373%_
                              _%$%g136360136375%_)
                       (cons (cons (gx#datum->syntax '#f '@list)
                                   (cons (cons (gx#datum->syntax '#f 'quote)
                                               (cons _%$%g136359136373%_ '()))
                                         (cons '::
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'quote-syntax)
                                                           (cons _%$%g136358136370%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()))))
                             _%$%g136360136375%_))
                     '()
                     _%$%mixin-setf133234133272%_
                     _%$%mixin-slot133096133134%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%$%setf132958132996%_
                                                    _%$%slot132751132789%_)))))
                               (declare (not safe))
                               (_%$%g134687136352%_ __tmp160283))))
                          (__tmp160284
                           (cons (gx#datum->syntax '#f '@list)
                                 (begin
                                   (gx#syntax-check-splice-targets
                                    _%$%ugetf133372133410%_
                                    _%$%slot132751132789%_)
                                   (foldr (lambda (_%$%g136381136388%_
                                                   _%$%g136382136391%_
                                                   _%$%g136383136393%_)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '@list)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'quote)
                            (cons _%$%g136382136391%_ '()))
                      (cons '::
                            (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                        (cons _%$%g136381136388%_ '()))
                                  '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%$%g136383136393%_))
                                          (begin
                                            (gx#syntax-check-splice-targets
                                             _%$%mixin-ugetf133510133548%_
                                             _%$%mixin-slot133096133134%_)
                                            (foldr (lambda (_%$%g136384136396%_
                                                            _%$%g136385136399%_
                                                            _%$%g136386136401%_)
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          '@list)
                         (cons (cons (gx#datum->syntax '#f 'quote)
                                     (cons _%$%g136385136399%_ '()))
                               (cons '::
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'quote-syntax)
                                                 (cons _%$%g136384136396%_
                                                       '()))
                                           '()))))
                   _%$%g136386136401%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '()
                                                   _%$%mixin-ugetf133510133548%_
                                                   _%$%mixin-slot133096133134%_))
                                          _%$%ugetf133372133410%_
                                          _%$%slot132751132789%_)))))
                     (declare (not safe))
                     (_%$%g134659136378%_ __tmp160284))))
                (__tmp160285
                 (cons (gx#datum->syntax '#f '@list)
                       (begin
                         (gx#syntax-check-splice-targets
                          _%$%getf132889132927%_
                          _%$%slot132751132789%_)
                         (foldr (lambda (_%$%g136407136414%_
                                         _%$%g136408136417%_
                                         _%$%g136409136419%_)
                                  (cons (cons (gx#datum->syntax '#f '@list)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'quote)
                                                          (cons _%$%g136408136417%_
                                                                '()))
                                                    (cons '::
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'quote-syntax)
                              (cons _%$%g136407136414%_ '()))
                        '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        _%$%g136409136419%_))
                                (begin
                                  (gx#syntax-check-splice-targets
                                   _%$%mixin-getf133165133203%_
                                   _%$%mixin-slot133096133134%_)
                                  (foldr (lambda (_%$%g136410136422%_
                                                  _%$%g136411136425%_
                                                  _%$%g136412136427%_)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '@list)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'quote)
                           (cons _%$%g136411136425%_ '()))
                     (cons '::
                           (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                       (cons _%$%g136410136422%_ '()))
                                 '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 _%$%g136412136427%_))
                                         '()
                                         _%$%mixin-getf133165133203%_
                                         _%$%mixin-slot133096133134%_))
                                _%$%getf132889132927%_
                                _%$%slot132751132789%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g134631136404%_
                                                    __tmp160285))))
                                              (__tmp160286
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'quote-syntax)
                                                     (cons _%$%g132685132696%_
                                                           '()))))
                                         (declare (not safe))
                                         (_%$%g134603136430%_ __tmp160286))))
                                    (__tmp160287
                                     (if _%abstract?133964%_
                                         '#f
                                         (cons (gx#datum->syntax
                                                '#f
                                                'quote-syntax)
                                               (cons _%$%g132657132668%_
                                                     '())))))
                               (declare (not safe))
                               (_%$%g134575136434%_ __tmp160287))))
                          (__tmp160288
                           (cons (gx#datum->syntax '#f 'quote-syntax)
                                 (cons _%$%g132629132640%_ '()))))
                     (declare (not safe))
                     (_%$%g134547136438%_ __tmp160288))))
                (__tmp160289
                 (if (null? _%type-constructor133961%_)
                     '#f
                     (let* ((_%$%g136446136461%_
                             (lambda (_%$%g136447136457%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g136447136457%_)))
                            (_%$%g136445136509%_
                             (lambda (_%$%g136447136465%_)
                               (if (gx#stx-pair? _%$%g136447136465%_)
                                   (let ((_%$%e136449136468%_
                                          (gx#syntax-e _%$%g136447136465%_)))
                                     (let ((_%$%hd136450136472%_
                                            (##car _%$%e136449136468%_))
                                           (_%$%tl136451136475%_
                                            (##cdr _%$%e136449136468%_)))
                                       (if (gx#stx-datum? _%$%hd136450136472%_)
                                           (let ((_%$%e136452136478%_
                                                  (gx#stx-e
                                                   _%$%hd136450136472%_)))
                                             (if (equal? _%$%e136452136478%_
                                                         'constructor:)
                                                 (if (gx#stx-pair?
                                                      _%$%tl136451136475%_)
                                                     (let ((_%$%e136453136482%_
                                                            (gx#syntax-e
                                                             _%$%tl136451136475%_)))
                                                       (let ((_%$%hd136454136486%_
                                                              (##car _%$%e136453136482%_))
                                                             (_%$%tl136455136489%_
                                                              (##cdr _%$%e136453136482%_)))
                                                         (if (gx#stx-null?
                                                              _%$%tl136455136489%_)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'quote)
                           (cons _%$%hd136454136486%_ '()))
                     (let ()
                       (declare (not safe))
                       (_%$%g136446136461%_ _%$%g136447136465%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g136446136461%_
                                                        _%$%g136447136465%_)))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g136446136461%_
                                                    _%$%g136447136465%_))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g136446136461%_
                                              _%$%g136447136465%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g136446136461%_
                                      _%$%g136447136465%_))))))
                       (declare (not safe))
                       (_%$%g136445136509%_ _%type-constructor133961%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g134519136442%_
                                                    __tmp160289))))
                                              (__tmp160290
                                               (if _%metaclass134068%_
                                                   (let* ((_%$%g136517136525%_
                                                           (lambda (_%$%g136518136521%_)
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g136518136521%_)))
                                                          (_%$%g136516136544%_
                                                           (lambda (_%$%g136518136529%_)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'quote-syntax)
                           (cons _%$%g136518136529%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g136516136544%_
                                                      _%metaclass134068%_))
                                                   '#f)))
                                         (declare (not safe))
                                         (_%$%g134491136513%_ __tmp160290)))))
                               (declare (not safe))
                               (_%$%g134463136548%_ _%final?134071%_)))))
                     (declare (not safe))
                     (_%$%g134435136552%_ _%struct?132589%_))))
                (__tmp160291
                 (let* ((_%$%g136560136583%_
                         (lambda (_%$%g136561136579%_)
                           (gx#raise-syntax-error
                            '#f
                            '"Bad syntax; invalid match target"
                            _%$%g136561136579%_)))
                        (_%$%g136559136659%_
                         (lambda (_%$%g136561136587%_)
                           (if (gx#stx-pair/null? _%$%g136561136587%_)
                               (let ((_g160292_
                                      (gx#syntax-split-splice
                                       _%$%g136561136587%_
                                       '0)))
                                 (begin
                                   (let ((_g160293_
                                          (if (##values? _g160292_)
                                              (##values-length _g160292_)
                                              1)))
                                     (if (not (##fx= _g160293_ 2))
                                         (error "Context expects 2 values"
                                                _g160293_)))
                                   (let ((_%$%target136564136590%_
                                          (##values-ref _g160292_ 0))
                                         (_%$%tl136566136593%_
                                          (##values-ref _g160292_ 1)))
                                     (if (gx#stx-null? _%$%tl136566136593%_)
                                         (letrec ((_%$%loop136567136596%_
                                                   (lambda (_%$%hd136565136600%_
                                                            _%$%default136571136603%_
                                                            _%$%slot136572136604%_)
                                                     (if (gx#stx-pair?
                                                          _%$%hd136565136600%_)
                                                         (let ((_%$%e136568136606%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd136565136600%_)))
                   (let ((_%$%lp-hd136569136610%_ (##car _%$%e136568136606%_))
                         (_%$%lp-tl136570136613%_ (##cdr _%$%e136568136606%_)))
                     (if (gx#stx-pair? _%$%lp-hd136569136610%_)
                         (let ((_%$%e136575136616%_
                                (gx#syntax-e _%$%lp-hd136569136610%_)))
                           (let ((_%$%hd136576136620%_
                                  (##car _%$%e136575136616%_))
                                 (_%$%tl136577136623%_
                                  (##cdr _%$%e136575136616%_)))
                             (let ((__tmp160295
                                    (cons _%$%tl136577136623%_
                                          _%$%default136571136603%_))
                                   (__tmp160294
                                    (cons _%$%hd136576136620%_
                                          _%$%slot136572136604%_)))
                               (declare (not safe))
                               (_%$%loop136567136596%_
                                _%$%lp-tl136570136613%_
                                __tmp160295
                                __tmp160294))))
                         (let ()
                           (declare (not safe))
                           (_%$%g136560136583%_ _%$%g136561136587%_)))))
                 (let ((_%$%default136573136626%_
                        (reverse _%$%default136571136603%_))
                       (_%$%slot136574136628%_
                        (reverse _%$%slot136572136604%_)))
                   (cons (gx#datum->syntax '#f '@list)
                         (begin
                           (gx#syntax-check-splice-targets
                            _%$%default136573136626%_
                            _%$%slot136574136628%_)
                           (foldr (lambda (_%$%g136647136651%_
                                           _%$%g136648136654%_
                                           _%$%g136649136656%_)
                                    (cons (cons (gx#datum->syntax '#f '@list)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote)
                                                            (cons _%$%g136648136654%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons '::
                    (cons (cons (gx#datum->syntax '#f 'quote)
                                (cons _%$%g136647136651%_ '()))
                          '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          _%$%g136649136656%_))
                                  '()
                                  _%$%default136573136626%_
                                  _%$%slot136574136628%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let ()
                                             (declare (not safe))
                                             (_%$%loop136567136596%_
                                              _%$%target136564136590%_
                                              '()
                                              '())))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g136560136583%_
                                            _%$%g136561136587%_))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g136560136583%_ _%$%g136561136587%_)))))
                        (__tmp160296
                         (hash->list _%slot-default-table132566%_)))
                   (declare (not safe))
                   (_%$%g136559136659%_ __tmp160296))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g134407136556%_
                                                    __tmp160291))))
                                              (__tmp160297
                                               (let* ((_%$%g136667136690%_
                                                       (lambda (_%$%g136668136686%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g136668136686%_)))
                                                      (_%$%g136666136852%_
                                                       (lambda (_%$%g136668136694%_)
                                                         (if (gx#stx-pair/null?
                                                              _%$%g136668136694%_)
                                                             (let ((_g160298_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-split-splice _%$%g136668136694%_ '0)))
                       (begin
                         (let ((_g160299_
                                (if (##values? _g160298_)
                                    (##values-length _g160298_)
                                    1)))
                           (if (not (##fx= _g160299_ 2))
                               (error "Context expects 2 values" _g160299_)))
                         (let ((_%$%target136671136697%_
                                (##values-ref _g160298_ 0))
                               (_%$%tl136673136700%_
                                (##values-ref _g160298_ 1)))
                           (if (gx#stx-null? _%$%tl136673136700%_)
                               (letrec ((_%$%loop136674136703%_
                                         (lambda (_%$%hd136672136707%_
                                                  _%$%contract136678136710%_
                                                  _%$%slot136679136711%_)
                                           (if (gx#stx-pair?
                                                _%$%hd136672136707%_)
                                               (let ((_%$%e136675136713%_
                                                      (gx#syntax-e
                                                       _%$%hd136672136707%_)))
                                                 (let ((_%$%lp-hd136676136717%_
                                                        (##car _%$%e136675136713%_))
                                                       (_%$%lp-tl136677136720%_
                                                        (##cdr _%$%e136675136713%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%lp-hd136676136717%_)
                                                       (let ((_%$%e136682136723%_
                                                              (gx#syntax-e
                                                               _%$%lp-hd136676136717%_)))
                                                         (let ((_%$%hd136683136727%_
                                                                (##car _%$%e136682136723%_))
                                                               (_%$%tl136684136730%_
                                                                (##cdr _%$%e136682136723%_)))
                                                           (let ((__tmp160301
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%tl136684136730%_
                                _%$%contract136678136710%_))
                         (__tmp160300
                          (cons _%$%hd136683136727%_ _%$%slot136679136711%_)))
                     (declare (not safe))
                     (_%$%loop136674136703%_
                      _%$%lp-tl136677136720%_
                      __tmp160301
                      __tmp160300))))
               (let ()
                 (declare (not safe))
                 (_%$%g136667136690%_ _%$%g136668136694%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ((_%$%contract136680136733%_
                                                      (reverse _%$%contract136678136710%_))
                                                     (_%$%slot136681136735%_
                                                      (reverse _%$%slot136679136711%_)))
                                                 (let* ((_%$%g136755136772%_
                                                         (lambda (_%$%g136756136768%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g136756136768%_)))
                                                        (_%$%g136754136837%_
                                                         (lambda (_%$%g136756136776%_)
                                                           (if (gx#stx-pair/null?
                                                                _%$%g136756136776%_)
                                                               (let ((_g160302_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-split-splice _%$%g136756136776%_ '0)))
                         (begin
                           (let ((_g160303_
                                  (if (##values? _g160302_)
                                      (##values-length _g160302_)
                                      1)))
                             (if (not (##fx= _g160303_ 2))
                                 (error "Context expects 2 values" _g160303_)))
                           (let ((_%$%target136758136779%_
                                  (##values-ref _g160302_ 0))
                                 (_%$%tl136760136782%_
                                  (##values-ref _g160302_ 1)))
                             (if (gx#stx-null? _%$%tl136760136782%_)
                                 (letrec ((_%$%loop136761136785%_
                                           (lambda (_%$%hd136759136789%_
                                                    _%$%repr136765136792%_)
                                             (if (gx#stx-pair?
                                                  _%$%hd136759136789%_)
                                                 (let ((_%$%e136762136794%_
                                                        (gx#syntax-e
                                                         _%$%hd136759136789%_)))
                                                   (let ((_%$%lp-hd136763136798%_
                                                          (##car _%$%e136762136794%_))
                                                         (_%$%lp-tl136764136801%_
                                                          (##cdr _%$%e136762136794%_)))
                                                     (let ((__tmp160304
                                                            (cons _%$%lp-hd136763136798%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%repr136765136792%_)))
               (declare (not safe))
               (_%$%loop136761136785%_ _%$%lp-tl136764136801%_ __tmp160304))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%repr136766136804%_
                                                        (reverse _%$%repr136765136792%_)))
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          '@list)
                                                         (begin
                                                           (gx#syntax-check-splice-targets
                                                            _%$%repr136766136804%_
                                                            _%$%slot136681136735%_)
                                                           (foldr (lambda (_%$%g136825136829%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%$%g136826136832%_
                                   _%$%g136827136834%_)
                            (cons (cons (gx#datum->syntax '#f '@list)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'quote)
                                                    (cons _%$%g136826136832%_
                                                          '()))
                                              (cons '::
                                                    (cons _%$%g136825136829%_
                                                          '()))))
                                  _%$%g136827136834%_))
                          '()
                          _%$%repr136766136804%_
                          _%$%slot136681136735%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop136761136785%_
                                      _%$%target136758136779%_
                                      '())))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g136755136772%_
                                    _%$%g136756136776%_))))))
                       (let ()
                         (declare (not safe))
                         (_%$%g136755136772%_ _%$%g136756136776%_)))))
                (__tmp160305
                 (gx#stx-map
                  (lambda (_%contract136841%_)
                    (let ()
                      (declare (not safe))
                      (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                       _%contract136841%_
                       '#f)))
                  (foldr (lambda (_%$%g136843136846%_ _%$%g136844136849%_)
                           (cons _%$%g136843136846%_ _%$%g136844136849%_))
                         '()
                         _%$%contract136680136733%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g136754136837%_
                                                    __tmp160305)))))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop136674136703%_
                                    _%$%target136671136697%_
                                    '()
                                    '())))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g136667136690%_ _%$%g136668136694%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%g136667136690%_ _%$%g136668136694%_)))))
              (__tmp160306 (hash->list _%slot-contract-table132563%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g136666136852%_
                                                  __tmp160306))))
                                         (declare (not safe))
                                         (_%$%g134379136663%_ __tmp160297))))
                                    (__tmp160307
                                     (let* ((_%$%g136860136883%_
                                             (lambda (_%$%g136861136879%_)
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g136861136879%_)))
                                            (_%$%g136859137045%_
                                             (lambda (_%$%g136861136887%_)
                                               (if (gx#stx-pair/null?
                                                    _%$%g136861136887%_)
                                                   (let ((_g160308_
                                                          (gx#syntax-split-splice
                                                           _%$%g136861136887%_
                                                           '0)))
                                                     (begin
                                                       (let ((_g160309_
                                                              (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _g160308_)
                          (##values-length _g160308_)
                          1)))
                 (if (not (##fx= _g160309_ 2))
                     (error "Context expects 2 values" _g160309_)))
               (let ((_%$%target136864136890%_ (##values-ref _g160308_ 0))
                     (_%$%tl136866136893%_ (##values-ref _g160308_ 1)))
                 (if (gx#stx-null? _%$%tl136866136893%_)
                     (letrec ((_%$%loop136867136896%_
                               (lambda (_%$%hd136865136900%_
                                        _%$%type136871136903%_
                                        _%$%slot136872136904%_)
                                 (if (gx#stx-pair? _%$%hd136865136900%_)
                                     (let ((_%$%e136868136906%_
                                            (gx#syntax-e
                                             _%$%hd136865136900%_)))
                                       (let ((_%$%lp-hd136869136910%_
                                              (##car _%$%e136868136906%_))
                                             (_%$%lp-tl136870136913%_
                                              (##cdr _%$%e136868136906%_)))
                                         (if (gx#stx-pair?
                                              _%$%lp-hd136869136910%_)
                                             (let ((_%$%e136875136916%_
                                                    (gx#syntax-e
                                                     _%$%lp-hd136869136910%_)))
                                               (let ((_%$%hd136876136920%_
                                                      (##car _%$%e136875136916%_))
                                                     (_%$%tl136877136923%_
                                                      (##cdr _%$%e136875136916%_)))
                                                 (let ((__tmp160311
                                                        (cons _%$%tl136877136923%_
                                                              _%$%type136871136903%_))
                                                       (__tmp160310
                                                        (cons _%$%hd136876136920%_
                                                              _%$%slot136872136904%_)))
                                                   (declare (not safe))
                                                   (_%$%loop136867136896%_
                                                    _%$%lp-tl136870136913%_
                                                    __tmp160311
                                                    __tmp160310))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g136860136883%_
                                                _%$%g136861136887%_)))))
                                     (let ((_%$%type136873136926%_
                                            (reverse _%$%type136871136903%_))
                                           (_%$%slot136874136928%_
                                            (reverse _%$%slot136872136904%_)))
                                       (let* ((_%$%g136948136965%_
                                               (lambda (_%$%g136949136961%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g136949136961%_)))
                                              (_%$%g136947137030%_
                                               (lambda (_%$%g136949136969%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g136949136969%_)
                                                     (let ((_g160312_
                                                            (gx#syntax-split-splice
                                                             _%$%g136949136969%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g160313_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g160312_)
                            (##values-length _g160312_)
                            1)))
                   (if (not (##fx= _g160313_ 2))
                       (error "Context expects 2 values" _g160313_)))
                 (let ((_%$%target136951136972%_ (##values-ref _g160312_ 0))
                       (_%$%tl136953136975%_ (##values-ref _g160312_ 1)))
                   (if (gx#stx-null? _%$%tl136953136975%_)
                       (letrec ((_%$%loop136954136978%_
                                 (lambda (_%$%hd136952136982%_
                                          _%$%repr136958136985%_)
                                   (if (gx#stx-pair? _%$%hd136952136982%_)
                                       (let ((_%$%e136955136987%_
                                              (gx#syntax-e
                                               _%$%hd136952136982%_)))
                                         (let ((_%$%lp-hd136956136991%_
                                                (##car _%$%e136955136987%_))
                                               (_%$%lp-tl136957136994%_
                                                (##cdr _%$%e136955136987%_)))
                                           (let ((__tmp160314
                                                  (cons _%$%lp-hd136956136991%_
                                                        _%$%repr136958136985%_)))
                                             (declare (not safe))
                                             (_%$%loop136954136978%_
                                              _%$%lp-tl136957136994%_
                                              __tmp160314))))
                                       (let ((_%$%repr136959136997%_
                                              (reverse _%$%repr136958136985%_)))
                                         (cons (gx#datum->syntax '#f '@list)
                                               (begin
                                                 (gx#syntax-check-splice-targets
                                                  _%$%repr136959136997%_
                                                  _%$%slot136874136928%_)
                                                 (foldr (lambda (_%$%g137018137022%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g137019137025%_
                         _%$%g137020137027%_)
                  (cons (cons (gx#datum->syntax '#f '@list)
                              (cons (cons (gx#datum->syntax '#f 'quote)
                                          (cons _%$%g137019137025%_ '()))
                                    (cons ':: (cons _%$%g137018137022%_ '()))))
                        _%$%g137020137027%_))
                '()
                _%$%repr136959136997%_
                _%$%slot136874136928%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         (let ()
                           (declare (not safe))
                           (_%$%loop136954136978%_
                            _%$%target136951136972%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g136948136965%_ _%$%g136949136969%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g136948136965%_
                                                        _%$%g136949136969%_)))))
                                              (__tmp160315
                                               (gx#stx-map
                                                (lambda (_%type137034%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                                                     _%type137034%_
                                                     '#f)))
                                                (foldr (lambda (_%$%g137036137039%_
                                                                _%$%g137037137042%_)
                                                         (cons _%$%g137036137039%_
                                                               _%$%g137037137042%_))
                                                       '()
                                                       _%$%type136873136926%_))))
                                         (declare (not safe))
                                         (_%$%g136947137030%_
                                          __tmp160315)))))))
                       (let ()
                         (declare (not safe))
                         (_%$%loop136867136896%_
                          _%$%target136864136890%_
                          '()
                          '())))
                     (let ()
                       (declare (not safe))
                       (_%$%g136860136883%_ _%$%g136861136887%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g136860136883%_
                                                      _%$%g136861136887%_)))))
                                            (__tmp160316
                                             (filter (lambda (_%st137049%_)
                                                       (cdr _%st137049%_))
                                                     (hash->list
                                                      _%slot-type-table132562%_))))
                                       (declare (not safe))
                                       (_%$%g136859137045%_ __tmp160316))))
                               (declare (not safe))
                               (_%$%g134351136856%_ __tmp160307))))
                          (__tmp160317
                           (cons (gx#datum->syntax '#f 'quote)
                                 (cons (foldr (lambda (_%$%g137055137058%_
                                                       _%$%g137056137061%_)
                                                (cons _%$%g137055137058%_
                                                      _%$%g137056137061%_))
                                              '()
                                              _%$%ordered-slot132820132858%_)
                                       '()))))
                     (declare (not safe))
                     (_%$%g134323137052%_ __tmp160317))))
                (__tmp160318
                 (cons (gx#datum->syntax '#f 'quote)
                       (cons (foldr (lambda (_%$%g137067137070%_
                                             _%$%g137068137073%_)
                                      (cons _%$%g137067137070%_
                                            _%$%g137068137073%_))
                                    '()
                                    _%$%slot132751132789%_)
                             '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g134295137064%_
                                                    __tmp160318))))
                                              (__tmp160319
                                               (let* ((_%$%g137080137097%_
                                                       (lambda (_%$%g137081137093%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g137081137093%_)))
                                                      (_%$%g137079137156%_
                                                       (lambda (_%$%g137081137101%_)
                                                         (if (gx#stx-pair/null?
                                                              _%$%g137081137101%_)
                                                             (let ((_g160320_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-split-splice _%$%g137081137101%_ '0)))
                       (begin
                         (let ((_g160321_
                                (if (##values? _g160320_)
                                    (##values-length _g160320_)
                                    1)))
                           (if (not (##fx= _g160321_ 2))
                               (error "Context expects 2 values" _g160321_)))
                         (let ((_%$%target137083137104%_
                                (##values-ref _g160320_ 0))
                               (_%$%tl137085137107%_
                                (##values-ref _g160320_ 1)))
                           (if (gx#stx-null? _%$%tl137085137107%_)
                               (letrec ((_%$%loop137086137110%_
                                         (lambda (_%$%hd137084137114%_
                                                  _%$%super-id137090137117%_)
                                           (if (gx#stx-pair?
                                                _%$%hd137084137114%_)
                                               (let ((_%$%e137087137119%_
                                                      (gx#syntax-e
                                                       _%$%hd137084137114%_)))
                                                 (let ((_%$%lp-hd137088137123%_
                                                        (##car _%$%e137087137119%_))
                                                       (_%$%lp-tl137089137126%_
                                                        (##cdr _%$%e137087137119%_)))
                                                   (let ((__tmp160322
                                                          (cons _%$%lp-hd137088137123%_
                                                                _%$%super-id137090137117%_)))
                                                     (declare (not safe))
                                                     (_%$%loop137086137110%_
                                                      _%$%lp-tl137089137126%_
                                                      __tmp160322))))
                                               (let ((_%$%super-id137091137129%_
                                                      (reverse _%$%super-id137090137117%_)))
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        '@list)
                                                       (foldr (lambda (_%$%g137147137150%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g137148137153%_)
                        (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                    (cons _%$%g137147137150%_ '()))
                              _%$%g137148137153%_))
                      '()
                      _%$%super-id137091137129%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop137086137110%_
                                    _%$%target137083137104%_
                                    '())))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g137080137097%_ _%$%g137081137101%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%g137080137097%_ _%$%g137081137101%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g137079137156%_
                                                  _%super-ref132557%_))))
                                         (declare (not safe))
                                         (_%$%g134267137076%_ __tmp160319))))
                                    (__tmp160323
                                     (let* ((_%$%g137164137172%_
                                             (lambda (_%$%g137165137168%_)
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g137165137168%_)))
                                            (_%$%g137163137191%_
                                             (lambda (_%$%g137165137176%_)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'quote)
                                                     (cons _%$%g137165137176%_
                                                           '()))))
                                            (__tmp160324
                                             (gx#stx-car
                                              (gx#stx-cdr
                                               _%type-name133936%_))))
                                       (declare (not safe))
                                       (_%$%g137163137191%_ __tmp160324))))
                               (declare (not safe))
                               (_%$%g134239137160%_ __tmp160323))))
                          (__tmp160325
                           (let* ((_%$%g137199137214%_
                                   (lambda (_%$%g137200137210%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g137200137210%_)))
                                  (_%$%g137198137262%_
                                   (lambda (_%$%g137200137218%_)
                                     (if (gx#stx-pair? _%$%g137200137218%_)
                                         (let ((_%$%e137202137221%_
                                                (gx#syntax-e
                                                 _%$%g137200137218%_)))
                                           (let ((_%$%hd137203137225%_
                                                  (##car _%$%e137202137221%_))
                                                 (_%$%tl137204137228%_
                                                  (##cdr _%$%e137202137221%_)))
                                             (if (gx#stx-datum?
                                                  _%$%hd137203137225%_)
                                                 (let ((_%$%e137205137231%_
                                                        (gx#stx-e
                                                         _%$%hd137203137225%_)))
                                                   (if (equal? _%$%e137205137231%_
                                                               'id:)
                                                       (if (gx#stx-pair?
                                                            _%$%tl137204137228%_)
                                                           (let ((_%$%e137206137235%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%tl137204137228%_)))
                     (let ((_%$%hd137207137239%_ (##car _%$%e137206137235%_))
                           (_%$%tl137208137242%_ (##cdr _%$%e137206137235%_)))
                       (if (gx#stx-null? _%$%tl137208137242%_)
                           (cons (gx#datum->syntax '#f 'quote)
                                 (cons _%$%hd137207137239%_ '()))
                           (let ()
                             (declare (not safe))
                             (_%$%g137199137214%_ _%$%g137200137218%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g137199137214%_ _%$%g137200137218%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g137199137214%_ _%$%g137200137218%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g137199137214%_
                                                    _%$%g137200137218%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g137199137214%_
                                            _%$%g137200137218%_))))))
                             (declare (not safe))
                             (_%$%g137198137262%_ _%type-id133943%_))))
                     (declare (not safe))
                     (_%$%g134211137195%_ __tmp160325))))
                (__tmp160326
                 (let ((__tmp160327
                        (cons (gx#datum->syntax '#f 'defclass-type)
                              (cons _%$%g132629132640%_
                                    (cons _%$%g132713132724%_
                                          (cons _%$%g134157134168%_
                                                (cons _%$%g132685132696%_
                                                      (foldr (lambda (_%$%g137269137272%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g137270137275%_)
                       (cons _%$%g137269137272%_ _%$%g137270137275%_))
                     '()
                     _%$%type-body134094134132%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                   (declare (not safe))
                   (_%wrap132318%_ __tmp160327))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g134183137266%_
                                                    __tmp160326))))
                                              (__tmp160328
                                               (if (if _%abstract?133964%_
                                                       '#f
                                                       (or (not (null? _%type-constructor133961%_))
                                                           (and (zero? (hash-length
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%slot-contract-table132563%_))
                        (zero? (hash-length _%slot-default-table132566%_)))
                   _%metaclass134068%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%$%g132657132668%_
                                                   '#f)))
                                         (declare (not safe))
                                         (_%$%g134155137278%_ __tmp160328))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop134089134113%_
                            _%$%target134086134107%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g134083134100%_ _%$%g134084134104%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g134083134100%_
                                                        _%$%g134084134104%_)))))
                                              (__tmp160329
                                               (append _%type-id133943%_
                                                       (append _%type-name133936%_
                                                               (append _%type-constructor133961%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (append _%type-struct134074%_
                                       (append _%type-final134077%_
                                               (append _%type-metaclass134080%_
                                                       (append _%type-properties134056%_
                                                               (append _%type-slots133782%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%type-mixin-slots133929%_))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (declare (not safe))
                                         (_%$%g134082137290%_ __tmp160329))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop133574133598%_
                            _%$%target133571133592%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g133568133585%_ _%$%g133569133589%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g133568133585%_
                                                        _%$%g133569133589%_)))))
                                              (__tmp160330
                                               (gx#stx-map
                                                (lambda (_%$%g137297137299%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id132475%_
                                                     '"&"
                                                     _%$%g137297137299%_)))
                                                (foldr (lambda (_%$%g137302137305%_
                                                                _%$%g137303137308%_)
                                                         (cons _%$%g137302137305%_
                                                               _%$%g137303137308%_))
                                                       '()
                                                       _%$%mixin-setf133234133272%_))))
                                         (declare (not safe))
                                         (_%$%g133567137294%_ __tmp160330))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop133505133529%_
                            _%$%target133502133523%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g133499133516%_ _%$%g133500133520%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g133499133516%_
                                                        _%$%g133500133520%_)))))
                                              (__tmp160331
                                               (gx#stx-map
                                                (lambda (_%$%g137314137316%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id132475%_
                                                     '"&"
                                                     _%$%g137314137316%_)))
                                                (foldr (lambda (_%$%g137319137322%_
                                                                _%$%g137320137325%_)
                                                         (cons _%$%g137319137322%_
                                                               _%$%g137320137325%_))
                                                       '()
                                                       _%$%mixin-getf133165133203%_))))
                                         (declare (not safe))
                                         (_%$%g133498137311%_ __tmp160331))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop133436133460%_
                            _%$%target133433133454%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g133430133447%_ _%$%g133431133451%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g133430133447%_
                                                        _%$%g133431133451%_)))))
                                              (__tmp160332
                                               (gx#stx-map
                                                (lambda (_%$%g137331137333%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id132475%_
                                                     '"&"
                                                     _%$%g137331137333%_)))
                                                (foldr (lambda (_%$%g137336137339%_
                                                                _%$%g137337137342%_)
                                                         (cons _%$%g137336137339%_
                                                               _%$%g137337137342%_))
                                                       '()
                                                       _%$%setf132958132996%_))))
                                         (declare (not safe))
                                         (_%$%g133429137328%_ __tmp160332))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop133367133391%_
                            _%$%target133364133385%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g133361133378%_ _%$%g133362133382%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g133361133378%_
                                                        _%$%g133362133382%_)))))
                                              (__tmp160333
                                               (gx#stx-map
                                                (lambda (_%$%g137348137350%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id132475%_
                                                     '"&"
                                                     _%$%g137348137350%_)))
                                                (foldr (lambda (_%$%g137353137356%_
                                                                _%$%g137354137359%_)
                                                         (cons _%$%g137353137356%_
                                                               _%$%g137354137359%_))
                                                       '()
                                                       _%$%getf132889132927%_))))
                                         (declare (not safe))
                                         (_%$%g133360137345%_ __tmp160333))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop133298133322%_
                            _%$%target133295133316%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g133292133309%_ _%$%g133293133313%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g133292133309%_
                                                        _%$%g133293133313%_)))))
                                              (__tmp160334
                                               (gx#stx-map
                                                (lambda (_%$%g137365137367%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id132475%_
                                                     _%name132583%_
                                                     '"-unchecked-"
                                                     _%$%g137365137367%_
                                                     '"-set!")))
                                                _%mixin-slots132580%_)))
                                         (declare (not safe))
                                         (_%$%g133291137362%_ __tmp160334))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop133229133253%_
                            _%$%target133226133247%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g133223133240%_ _%$%g133224133244%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g133223133240%_
                                                        _%$%g133224133244%_)))))
                                              (__tmp160335
                                               (gx#stx-map
                                                (lambda (_%$%g137374137376%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id132475%_
                                                     _%name132583%_
                                                     '"-"
                                                     _%$%g137374137376%_
                                                     '"-set!")))
                                                _%mixin-slots132580%_)))
                                         (declare (not safe))
                                         (_%$%g133222137371%_ __tmp160335))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop133160133184%_
                            _%$%target133157133178%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g133154133171%_ _%$%g133155133175%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g133154133171%_
                                                        _%$%g133155133175%_)))))
                                              (__tmp160336
                                               (gx#stx-map
                                                (lambda (_%$%g137383137385%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id132475%_
                                                     _%name132583%_
                                                     '"-"
                                                     _%$%g137383137385%_)))
                                                _%mixin-slots132580%_)))
                                         (declare (not safe))
                                         (_%$%g133153137380%_ __tmp160336))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop133091133115%_
                            _%$%target133088133109%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g133085133102%_ _%$%g133086133106%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g133085133102%_
                                                        _%$%g133086133106%_))))))
                                         (declare (not safe))
                                         (_%$%g133084137389%_
                                          _%mixin-slots132580%_))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop133022133046%_
                            _%$%target133019133040%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g133016133033%_ _%$%g133017133037%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g133016133033%_
                                                        _%$%g133017133037%_)))))
                                              (__tmp160337
                                               (gx#stx-map
                                                (lambda (_%$%g137396137398%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id132475%_
                                                     _%name132583%_
                                                     '"-unchecked-"
                                                     _%$%g137396137398%_
                                                     '"-set!")))
                                                _%slots132574%_)))
                                         (declare (not safe))
                                         (_%$%g133015137393%_ __tmp160337))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop132953132977%_
                            _%$%target132950132971%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g132947132964%_ _%$%g132948132968%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g132947132964%_
                                                        _%$%g132948132968%_)))))
                                              (__tmp160338
                                               (gx#stx-map
                                                (lambda (_%$%g137405137407%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id132475%_
                                                     _%name132583%_
                                                     '"-"
                                                     _%$%g137405137407%_
                                                     '"-set!")))
                                                _%slots132574%_)))
                                         (declare (not safe))
                                         (_%$%g132946137402%_ __tmp160338))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop132884132908%_
                            _%$%target132881132902%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g132878132895%_ _%$%g132879132899%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g132878132895%_
                                                        _%$%g132879132899%_)))))
                                              (__tmp160339
                                               (gx#stx-map
                                                (lambda (_%$%g137414137416%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id132475%_
                                                     _%name132583%_
                                                     '"-"
                                                     _%$%g137414137416%_)))
                                                _%slots132574%_)))
                                         (declare (not safe))
                                         (_%$%g132877137411%_ __tmp160339))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop132815132839%_
                            _%$%target132812132833%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g132809132826%_ _%$%g132810132830%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g132809132826%_
                                                        _%$%g132810132830%_))))))
                                         (declare (not safe))
                                         (_%$%g132808137420%_
                                          _%ordered-slots132569%_))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop132746132770%_
                            _%$%target132743132764%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g132740132757%_ _%$%g132741132761%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g132740132757%_
                                                        _%$%g132741132761%_))))))
                                         (declare (not safe))
                                         (_%$%g132739137424%_
                                          _%slots132574%_))))
                                    (__tmp160340
                                     (map gerbil/core/mop~MOP-2#!class-type-descriptor
                                          _%super132586%_)))
                               (declare (not safe))
                               (_%$%g132711137428%_ __tmp160340))))
                          (__tmp160341
                           (let ()
                             (declare (not safe))
                             (_%make-id132475%_ _%name132583%_ '"?"))))
                     (declare (not safe))
                     (_%$%g132683137432%_ __tmp160341))))
                (__tmp160342
                 (let ()
                   (declare (not safe))
                   (_%make-id132475%_ '"make-" _%name132583%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g132655137436%_
                                                    __tmp160342))))
                                              (__tmp160343
                                               (let ()
                                                 (declare (not safe))
                                                 (_%make-id132475%_
                                                  _%name132583%_
                                                  '"::t"))))
                                         (declare (not safe))
                                         (_%$%g132627137440%_ __tmp160343)))))
                               (declare (not safe))
                               (_%$%g132591137444%_ _%id132469%_)))))))))
          (let* ((_%$%g132321132353%_
                  (lambda (_%$%g132322132349%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g132322132349%_)))
                 (_%$%g132320132465%_
                  (lambda (_%$%g132322132357%_)
                    (if (gx#stx-pair? _%$%g132322132357%_)
                        (let ((_%$%e132327132360%_
                               (gx#syntax-e _%$%g132322132357%_)))
                          (let ((_%$%hd132328132364%_
                                 (##car _%$%e132327132360%_))
                                (_%$%tl132329132367%_
                                 (##cdr _%$%e132327132360%_)))
                            (if (gx#stx-pair? _%$%tl132329132367%_)
                                (let ((_%$%e132330132370%_
                                       (gx#syntax-e _%$%tl132329132367%_)))
                                  (let ((_%$%hd132331132374%_
                                         (##car _%$%e132330132370%_))
                                        (_%$%tl132332132377%_
                                         (##cdr _%$%e132330132370%_)))
                                    (if (gx#stx-pair? _%$%tl132332132377%_)
                                        (let ((_%$%e132333132380%_
                                               (gx#syntax-e
                                                _%$%tl132332132377%_)))
                                          (let ((_%$%hd132334132384%_
                                                 (##car _%$%e132333132380%_))
                                                (_%$%tl132335132387%_
                                                 (##cdr _%$%e132333132380%_)))
                                            (if (gx#stx-pair?
                                                 _%$%tl132335132387%_)
                                                (let ((_%$%e132336132390%_
                                                       (gx#syntax-e
                                                        _%$%tl132335132387%_)))
                                                  (let ((_%$%hd132337132394%_
                                                         (##car _%$%e132336132390%_))
                                                        (_%$%tl132338132397%_
                                                         (##cdr _%$%e132336132390%_)))
                                                    (if (gx#stx-pair/null?
                                                         _%$%hd132337132394%_)
                                                        (let ((_g160344_
                                                               (gx#syntax-split-splice
                                                                _%$%hd132337132394%_
                                                                '0)))
                                                          (begin
                                                            (let ((_g160345_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (if (##values? _g160344_)
                               (##values-length _g160344_)
                               1)))
                      (if (not (##fx= _g160345_ 2))
                          (error "Context expects 2 values" _g160345_)))
                    (let ((_%$%target132339132400%_ (##values-ref _g160344_ 0))
                          (_%$%tl132341132403%_ (##values-ref _g160344_ 1)))
                      (if (gx#stx-null? _%$%tl132341132403%_)
                          (letrec ((_%$%loop132342132406%_
                                    (lambda (_%$%hd132340132410%_
                                             _%$%slot132346132413%_)
                                      (if (gx#stx-pair? _%$%hd132340132410%_)
                                          (let ((_%$%e132343132415%_
                                                 (gx#syntax-e
                                                  _%$%hd132340132410%_)))
                                            (let ((_%$%lp-hd132344132419%_
                                                   (##car _%$%e132343132415%_))
                                                  (_%$%lp-tl132345132422%_
                                                   (##cdr _%$%e132343132415%_)))
                                              (let ((__tmp160346
                                                     (cons _%$%lp-hd132344132419%_
                                                           _%$%slot132346132413%_)))
                                                (declare (not safe))
                                                (_%$%loop132342132406%_
                                                 _%$%lp-tl132345132422%_
                                                 __tmp160346))))
                                          (let* ((_%$%slot132347132425%_
                                                  (reverse _%$%slot132346132413%_))
                                                 (__tmp160347
                                                  (foldr (lambda (_%$%g132456132459%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g132457132462%_)
                   (cons _%$%g132456132459%_ _%$%g132457132462%_))
                 '()
                 _%$%slot132347132425%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%generate132303%_
                                             _%$%hd132334132384%_
                                             __tmp160347
                                             _%$%tl132338132397%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop132342132406%_
                               _%$%target132339132400%_
                               '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g132321132353%_ _%$%g132322132357%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g132321132353%_ _%$%g132322132357%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g132321132353%_
                                                   _%$%g132322132357%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g132321132353%_
                                           _%$%g132322132357%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g132321132353%_ _%$%g132322132357%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g132321132353%_ _%$%g132322132357%_))))))
            (declare (not safe))
            (_%$%g132320132465%_ _%stx132298%_)))))
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#defclass/c|
      (lambda (_%$stx138881%_)
        (let* ((_%$%g138885138904%_
                (lambda (_%$%g138886138900%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g138886138900%_)))
               (_%$%g138884138961%_
                (lambda (_%$%g138886138908%_)
                  (if (gx#stx-pair? _%$%g138886138908%_)
                      (let ((_%$%e138890138911%_
                             (gx#syntax-e _%$%g138886138908%_)))
                        (let ((_%$%hd138891138915%_
                               (##car _%$%e138890138911%_))
                              (_%$%tl138892138918%_
                               (##cdr _%$%e138890138911%_)))
                          (if (gx#stx-pair? _%$%tl138892138918%_)
                              (let ((_%$%e138893138921%_
                                     (gx#syntax-e _%$%tl138892138918%_)))
                                (let ((_%$%hd138894138925%_
                                       (##car _%$%e138893138921%_))
                                      (_%$%tl138895138928%_
                                       (##cdr _%$%e138893138921%_)))
                                  (if (gx#stx-pair? _%$%tl138895138928%_)
                                      (let ((_%$%e138896138931%_
                                             (gx#syntax-e
                                              _%$%tl138895138928%_)))
                                        (let ((_%$%hd138897138935%_
                                               (##car _%$%e138896138931%_))
                                              (_%$%tl138898138938%_
                                               (##cdr _%$%e138896138931%_)))
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'declare-class/c)
                                                (cons '#f
                                                      (cons _%$%hd138894138925%_
                                                            (cons _%$%hd138897138935%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%tl138898138938%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g138885138904%_
                                         _%$%g138886138908%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g138885138904%_ _%$%g138886138908%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g138885138904%_ _%$%g138886138908%_))))))
          (declare (not safe))
          (_%$%g138884138961%_ _%$stx138881%_))))
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#defstruct/c|
      (lambda (_%$stx138965%_)
        (let* ((_%$%g138969138988%_
                (lambda (_%$%g138970138984%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g138970138984%_)))
               (_%$%g138968139045%_
                (lambda (_%$%g138970138992%_)
                  (if (gx#stx-pair? _%$%g138970138992%_)
                      (let ((_%$%e138974138995%_
                             (gx#syntax-e _%$%g138970138992%_)))
                        (let ((_%$%hd138975138999%_
                               (##car _%$%e138974138995%_))
                              (_%$%tl138976139002%_
                               (##cdr _%$%e138974138995%_)))
                          (if (gx#stx-pair? _%$%tl138976139002%_)
                              (let ((_%$%e138977139005%_
                                     (gx#syntax-e _%$%tl138976139002%_)))
                                (let ((_%$%hd138978139009%_
                                       (##car _%$%e138977139005%_))
                                      (_%$%tl138979139012%_
                                       (##cdr _%$%e138977139005%_)))
                                  (if (gx#stx-pair? _%$%tl138979139012%_)
                                      (let ((_%$%e138980139015%_
                                             (gx#syntax-e
                                              _%$%tl138979139012%_)))
                                        (let ((_%$%hd138981139019%_
                                               (##car _%$%e138980139015%_))
                                              (_%$%tl138982139022%_
                                               (##cdr _%$%e138980139015%_)))
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'defclass/c)
                                                (cons _%$%hd138978139009%_
                                                      (cons _%$%hd138981139019%_
                                                            (cons 'struct:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons '#t _%$%tl138982139022%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g138969138988%_
                                         _%$%g138970138992%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g138969138988%_ _%$%g138970138992%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g138969138988%_ _%$%g138970138992%_))))))
          (declare (not safe))
          (_%$%g138968139045%_ _%$stx138965%_))))))
