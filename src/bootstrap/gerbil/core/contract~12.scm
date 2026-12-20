(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/contract~TypedDefinitions[1]#_g159752_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g159755_|
    (##structure
     gx#syntax-quote::t
     'quantified-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g159756_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g159759_|
    (##structure
     gx#syntax-quote::t
     'unchecked-quantified-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g159760_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g159764_|
    (##structure
     gx#syntax-quote::t
     '@method
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g159767_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g159775_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g159790_|
    (##structure
     gx#syntax-quote::t
     'quantified-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g159794_|
    (##structure
     gx#syntax-quote::t
     'values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g159800_|
    (##structure
     gx#syntax-quote::t
     'values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g159801_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g159831_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g159836_|
    (##structure
     gx#syntax-quote::t
     'values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g159837_|
    (##structure
     gx#syntax-quote::t
     'lambda/c
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/contract~TypedDefinitions[:0:]#with-procedure-signature|
      |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-procedure-signature|)
    (define |gerbil/core/contract~TypedDefinitions[:0:]#with-quantified-call-contract|
      |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-quantified-call-contract|)
    (define |gerbil/core/contract~TypedDefinitions[:0:]#with-procedure-contract|
      |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-procedure-contract|)
    (define |gerbil/core/contract~TypedDefinitions[:0:]#with-procedure-unchecked-contract|
      |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-procedure-unchecked-contract|)
    (define |gerbil/core/contract~TypedDefinitions[:0:]#lambda/c|
      (lambda (_%stx122158%_)
        (letrec* ((_%make-lambda__145316145318%_
                   (lambda (_%signature122952%_
                            _%return122954%_
                            _%body122955%_
                            _%options122956%_)
                     (let ()
                       (declare (not safe))
                       (|gerbil/core/contract~Interface[1]#check-signature!__%|
                        '#f
                        absent-value
                        absent-value
                        _%stx122158%_
                        _%signature122952%_
                        _%return122954%_))
                     (let* ((_%$%g122958123003%_
                             (lambda (_%$%g122959122999%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g122959122999%_)))
                            (_%$%g122957123170%_
                             (lambda (_%$%g122959123007%_)
                               (if (gx#stx-pair? _%$%g122959123007%_)
                                   (let ((_%$%e122965123010%_
                                          (gx#syntax-e _%$%g122959123007%_)))
                                     (let ((_%$%hd122966123014%_
                                            (##car _%$%e122965123010%_))
                                           (_%$%tl122967123017%_
                                            (##cdr _%$%e122965123010%_)))
                                       (if (gx#stx-pair? _%$%tl122967123017%_)
                                           (let ((_%$%e122968123020%_
                                                  (gx#syntax-e
                                                   _%$%tl122967123017%_)))
                                             (let ((_%$%hd122969123024%_
                                                    (##car _%$%e122968123020%_))
                                                   (_%$%tl122970123027%_
                                                    (##cdr _%$%e122968123020%_)))
                                               (if (gx#stx-pair?
                                                    _%$%tl122970123027%_)
                                                   (let ((_%$%e122971123030%_
                                                          (gx#syntax-e
                                                           _%$%tl122970123027%_)))
                                                     (let ((_%$%hd122972123034%_
                                                            (##car _%$%e122971123030%_))
                                                           (_%$%tl122973123037%_
                                                            (##cdr _%$%e122971123030%_)))
                                                       (if (gx#stx-pair?
                                                            _%$%tl122973123037%_)
                                                           (let ((_%$%e122974123040%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%tl122973123037%_)))
                     (let ((_%$%hd122975123044%_ (##car _%$%e122974123040%_))
                           (_%$%tl122976123047%_ (##cdr _%$%e122974123040%_)))
                       (if (gx#stx-pair/null? _%$%hd122975123044%_)
                           (let ((_g159729_
                                  (gx#syntax-split-splice
                                   _%$%hd122975123044%_
                                   '0)))
                             (begin
                               (let ((_g159730_
                                      (if (##values? _g159729_)
                                          (##values-length _g159729_)
                                          1)))
                                 (if (not (##fx= _g159730_ 2))
                                     (error "Context expects 2 values"
                                            _g159730_)))
                               (let ((_%$%target122977123050%_
                                      (##values-ref _g159729_ 0))
                                     (_%$%tl122979123053%_
                                      (##values-ref _g159729_ 1)))
                                 (if (gx#stx-null? _%$%tl122979123053%_)
                                     (letrec ((_%$%loop122980123056%_
                                               (lambda (_%$%hd122978123060%_
                                                        _%$%option122984123063%_)
                                                 (if (gx#stx-pair?
                                                      _%$%hd122978123060%_)
                                                     (let ((_%$%e122981123065%_
                                                            (gx#syntax-e
                                                             _%$%hd122978123060%_)))
                                                       (let ((_%$%lp-hd122982123069%_
                                                              (##car _%$%e122981123065%_))
                                                             (_%$%lp-tl122983123072%_
                                                              (##cdr _%$%e122981123065%_)))
                                                         (let ((__tmp159731
                                                                (cons _%$%lp-hd122982123069%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%option122984123063%_)))
                   (declare (not safe))
                   (_%$%loop122980123056%_
                    _%$%lp-tl122983123072%_
                    __tmp159731))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((_%$%option122985123075%_
                                                            (reverse _%$%option122984123063%_)))
                                                       (if (gx#stx-pair?
                                                            _%$%tl122976123047%_)
                                                           (let ((_%$%e122986123078%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%tl122976123047%_)))
                     (let ((_%$%hd122987123082%_ (##car _%$%e122986123078%_))
                           (_%$%tl122988123085%_ (##cdr _%$%e122986123078%_)))
                       (if (gx#stx-pair/null? _%$%hd122987123082%_)
                           (let ((_g159732_
                                  (gx#syntax-split-splice
                                   _%$%hd122987123082%_
                                   '0)))
                             (begin
                               (let ((_g159733_
                                      (if (##values? _g159732_)
                                          (##values-length _g159732_)
                                          1)))
                                 (if (not (##fx= _g159733_ 2))
                                     (error "Context expects 2 values"
                                            _g159733_)))
                               (let ((_%$%target122989123088%_
                                      (##values-ref _g159732_ 0))
                                     (_%$%tl122991123091%_
                                      (##values-ref _g159732_ 1)))
                                 (if (gx#stx-null? _%$%tl122991123091%_)
                                     (letrec ((_%$%loop122992123094%_
                                               (lambda (_%$%hd122990123098%_
                                                        _%$%body122996123101%_)
                                                 (if (gx#stx-pair?
                                                      _%$%hd122990123098%_)
                                                     (let ((_%$%e122993123103%_
                                                            (gx#syntax-e
                                                             _%$%hd122990123098%_)))
                                                       (let ((_%$%lp-hd122994123107%_
                                                              (##car _%$%e122993123103%_))
                                                             (_%$%lp-tl122995123110%_
                                                              (##cdr _%$%e122993123103%_)))
                                                         (let ((__tmp159734
                                                                (cons _%$%lp-hd122994123107%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%body122996123101%_)))
                   (declare (not safe))
                   (_%$%loop122992123094%_
                    _%$%lp-tl122995123110%_
                    __tmp159734))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((_%$%body122997123113%_
                                                            (reverse _%$%body122996123101%_)))
                                                       (if (gx#stx-null?
                                                            _%$%tl122988123085%_)
                                                           (gx#stx-wrap-source
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'lambda)
                          (cons _%$%hd122966123014%_
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             'with-procedure-signature)
                                            (cons (cons _%$%hd122969123024%_
                                                        (cons _%$%hd122972123034%_
                                                              '()))
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'with-procedure-contract)
                                                              (foldr (lambda (_%$%g123153123158%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      _%$%g123154123161%_)
                               (cons _%$%g123153123158%_ _%$%g123154123161%_))
                             (cons _%$%hd122969123024%_
                                   (foldr (lambda (_%$%g123155123164%_
                                                   _%$%g123156123167%_)
                                            (cons _%$%g123155123164%_
                                                  _%$%g123156123167%_))
                                          '()
                                          _%$%body122997123113%_))
                             _%$%option122985123075%_))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '())))
                    (gx#stx-source _%stx122158%_))
                   (let ()
                     (declare (not safe))
                     (_%$%g122958123003%_ _%$%g122959123007%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (let ()
                                         (declare (not safe))
                                         (_%$%loop122992123094%_
                                          _%$%target122989123088%_
                                          '())))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g122958123003%_
                                        _%$%g122959123007%_))))))
                           (let ()
                             (declare (not safe))
                             (_%$%g122958123003%_ _%$%g122959123007%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g122958123003%_ _%$%g122959123007%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (let ()
                                         (declare (not safe))
                                         (_%$%loop122980123056%_
                                          _%$%target122977123050%_
                                          '())))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g122958123003%_
                                        _%$%g122959123007%_))))))
                           (let ()
                             (declare (not safe))
                             (_%$%g122958123003%_ _%$%g122959123007%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g122958123003%_ _%$%g122959123007%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g122958123003%_
                                                      _%$%g122959123007%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g122958123003%_
                                              _%$%g122959123007%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g122958123003%_
                                      _%$%g122959123007%_)))))
                            (__tmp159735
                             (list (let ((__tmp159736
                                          (gx#stx-pair? _%options122956%_)))
                                     (declare (not safe))
                                     (|gerbil/core/contract~Interface[1]#signature-arguments-in__%|
                                      _%signature122952%_
                                      __tmp159736))
                                   _%signature122952%_
                                   _%return122954%_
                                   _%options122956%_
                                   _%body122955%_)))
                       (declare (not safe))
                       (_%$%g122957123170%_ __tmp159735))))
                  (_%make-lambda__0__145319145320%_
                   (lambda (_%signature123178%_
                            _%return123180%_
                            _%body123181%_)
                     (let ((_%options123183%_ '()))
                       (declare (not safe))
                       (_%make-lambda__145316145318%_
                        _%signature123178%_
                        _%return123180%_
                        _%body123181%_
                        _%options123183%_))))
                  (_%make-lambda122161%_
                   (lambda (_g159737_
                            _g159738_
                            _g159739_
                            #!optional
                            (_g159740_ '#!missing-argument))
                     (cond ((##eq? _g159740_ '#!missing-argument)
                            ((lambda (_%signature123178%_
                                      _%return123180%_
                                      _%body123181%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-lambda__0__145319145320%_
                                  _%signature123178%_
                                  _%return123180%_
                                  _%body123181%_)))
                             _g159737_
                             _g159738_
                             _g159739_))
                           (else
                            ((lambda (_%signature123186%_
                                      _%return123188%_
                                      _%body123189%_
                                      _%options123190%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-lambda__145316145318%_
                                  _%signature123186%_
                                  _%return123188%_
                                  _%body123189%_
                                  _%options123190%_)))
                             _g159737_
                             _g159738_
                             _g159739_
                             _g159740_))))))
          (let* ((_%__stx154606154608%_ _%stx122158%_)
                 (_%$%g122169122311%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx154606154608%_))))
            (let ((_%__kont154609154610%_
                   (lambda (_%$%g122171122912%_
                            _%$%g122172122914%_
                            _%$%g122173122915%_)
                     (let ((__tmp159742
                            (foldr (lambda (_%$%g122938122941%_
                                            _%$%g122939122944%_)
                                     (cons _%$%g122938122941%_
                                           _%$%g122939122944%_))
                                   '()
                                   _%$%g122171122912%_))
                           (__tmp159741
                            (cons (gx#datum->syntax
                                   '#f
                                   'unchecked-quantified-entry)
                                  '())))
                       (declare (not safe))
                       (_%make-lambda__145316145318%_
                        _%$%g122173122915%_
                        _%$%g122172122914%_
                        __tmp159742
                        __tmp159741))))
                  (_%__kont154613154614%_
                   (lambda (_%$%g122198122798%_ _%$%g122199122800%_)
                     (let ((__tmp159744
                            (foldr (lambda (_%$%g122818122821%_
                                            _%$%g122819122824%_)
                                     (cons _%$%g122818122821%_
                                           _%$%g122819122824%_))
                                   '()
                                   _%$%g122198122798%_))
                           (__tmp159743
                            (cons (gx#datum->syntax
                                   '#f
                                   'unchecked-quantified-entry)
                                  '())))
                       (declare (not safe))
                       (_%make-lambda__145316145318%_
                        _%$%g122199122800%_
                        '#f
                        __tmp159744
                        __tmp159743))))
                  (_%__kont154617154618%_
                   (lambda (_%$%g122218122698%_
                            _%$%g122219122700%_
                            _%$%g122220122701%_)
                     (let ((__tmp159746
                            (foldr (lambda (_%$%g122724122727%_
                                            _%$%g122725122730%_)
                                     (cons _%$%g122724122727%_
                                           _%$%g122725122730%_))
                                   '()
                                   _%$%g122218122698%_))
                           (__tmp159745
                            (cons (gx#datum->syntax '#f 'quantified-entry)
                                  '())))
                       (declare (not safe))
                       (_%make-lambda__145316145318%_
                        _%$%g122220122701%_
                        _%$%g122219122700%_
                        __tmp159746
                        __tmp159745))))
                  (_%__kont154621154622%_
                   (lambda (_%$%g122245122584%_ _%$%g122246122586%_)
                     (let ((__tmp159748
                            (foldr (lambda (_%$%g122604122607%_
                                            _%$%g122605122610%_)
                                     (cons _%$%g122604122607%_
                                           _%$%g122605122610%_))
                                   '()
                                   _%$%g122245122584%_))
                           (__tmp159747
                            (cons (gx#datum->syntax '#f 'quantified-entry)
                                  '())))
                       (declare (not safe))
                       (_%make-lambda__145316145318%_
                        _%$%g122246122586%_
                        '#f
                        __tmp159748
                        __tmp159747))))
                  (_%__kont154625154626%_
                   (lambda (_%$%g122265122478%_
                            _%$%g122266122480%_
                            _%$%g122267122481%_)
                     (if (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                          _%$%g122267122481%_)
                         (let ((__tmp159749
                                (foldr (lambda (_%$%g122502122505%_
                                                _%$%g122503122508%_)
                                         (cons _%$%g122502122505%_
                                               _%$%g122503122508%_))
                                       '()
                                       _%$%g122265122478%_)))
                           (declare (not safe))
                           (_%make-lambda__0__145319145320%_
                            _%$%g122267122481%_
                            _%$%g122266122480%_
                            __tmp159749))
                         (cons (gx#datum->syntax '#f 'lambda)
                               (cons _%$%g122267122481%_
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'with-procedure-signature)
                                                 (cons (cons '#f
                                                             (cons _%$%g122266122480%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               (foldr (lambda (_%$%g122510122513%_ _%$%g122511122516%_)
                        (cons _%$%g122510122513%_ _%$%g122511122516%_))
                      '()
                      _%$%g122265122478%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '()))))))
                  (_%__kont154629154630%_
                   (lambda (_%$%g122289122366%_ _%$%g122290122368%_)
                     (if (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                          _%$%g122290122368%_)
                         (cons (gx#datum->syntax '#f 'lambda/c)
                               (cons _%$%g122290122368%_
                                     (cons (gx#datum->syntax '#f '=>)
                                           (cons '#f
                                                 (foldr (lambda (_%$%g122386122389%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g122387122392%_)
                  (cons _%$%g122386122389%_ _%$%g122387122392%_))
                '()
                _%$%g122289122366%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         (cons (gx#datum->syntax '#f 'lambda)
                               (cons _%$%g122290122368%_
                                     (foldr (lambda (_%$%g122394122397%_
                                                     _%$%g122395122400%_)
                                              (cons _%$%g122394122397%_
                                                    _%$%g122395122400%_))
                                            '()
                                            _%$%g122289122366%_)))))))
              (let* ((_%__match154841154842%_
                      (lambda (_%$%e122291122318%_
                               _%$%hd122292122322%_
                               _%$%tl122293122325%_
                               _%$%e122294122328%_
                               _%$%hd122295122332%_
                               _%$%tl122296122335%_
                               _%__splice154631154632%_
                               _%$%target122297122338%_
                               _%$%tl122299122341%_)
                        (letrec ((_%$%loop122300122344%_
                                  (lambda (_%$%hd122298122348%_
                                           _%$%body122304122351%_)
                                    (if (gx#stx-pair? _%$%hd122298122348%_)
                                        (let ((_%$%e122301122353%_
                                               (gx#syntax-e
                                                _%$%hd122298122348%_)))
                                          (let ((_%$%lp-tl122303122360%_
                                                 (##cdr _%$%e122301122353%_))
                                                (_%$%lp-hd122302122357%_
                                                 (##car _%$%e122301122353%_)))
                                            (let ((__tmp159750
                                                   (cons _%$%lp-hd122302122357%_
                                                         _%$%body122304122351%_)))
                                              (declare (not safe))
                                              (_%$%loop122300122344%_
                                               _%$%lp-tl122303122360%_
                                               __tmp159750))))
                                        (let ((_%$%body122305122363%_
                                               (reverse _%$%body122304122351%_)))
                                          (_%__kont154629154630%_
                                           _%$%body122305122363%_
                                           _%$%hd122295122332%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop122300122344%_
                             _%$%target122297122338%_
                             '())))))
                     (_%__match154833154834%_
                      (lambda (_%$%e122291122318%_
                               _%$%hd122292122322%_
                               _%$%tl122293122325%_
                               _%$%e122294122328%_
                               _%$%hd122295122332%_
                               _%$%tl122296122335%_)
                        (if (gx#stx-pair/null? _%$%tl122296122335%_)
                            (let ((_%__splice154631154632%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl122296122335%_
                                    '0)))
                              (let ((_%$%tl122299122341%_
                                     (##vector-ref
                                      _%__splice154631154632%_
                                      '1))
                                    (_%$%target122297122338%_
                                     (##vector-ref
                                      _%__splice154631154632%_
                                      '0)))
                                (if (gx#stx-null? _%$%tl122299122341%_)
                                    (_%__match154841154842%_
                                     _%$%e122291122318%_
                                     _%$%hd122292122322%_
                                     _%$%tl122293122325%_
                                     _%$%e122294122328%_
                                     _%$%hd122295122332%_
                                     _%$%tl122296122335%_
                                     _%__splice154631154632%_
                                     _%$%target122297122338%_
                                     _%$%tl122299122341%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g122169122311%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g122169122311%_)))))
                     (_%__match154821154822%_
                      (lambda (_%$%e122268122410%_
                               _%$%hd122269122414%_
                               _%$%tl122270122417%_
                               _%$%e122271122420%_
                               _%$%hd122272122424%_
                               _%$%tl122273122427%_
                               _%$%e122274122430%_
                               _%$%hd122275122434%_
                               _%$%tl122276122437%_
                               _%$%e122277122440%_
                               _%$%hd122278122444%_
                               _%$%tl122279122447%_
                               _%__splice154627154628%_
                               _%$%target122280122450%_
                               _%$%tl122282122453%_)
                        (letrec ((_%$%loop122283122456%_
                                  (lambda (_%$%hd122281122460%_
                                           _%$%body122287122463%_)
                                    (if (gx#stx-pair? _%$%hd122281122460%_)
                                        (let ((_%$%e122284122465%_
                                               (gx#syntax-e
                                                _%$%hd122281122460%_)))
                                          (let ((_%$%lp-tl122286122472%_
                                                 (##cdr _%$%e122284122465%_))
                                                (_%$%lp-hd122285122469%_
                                                 (##car _%$%e122284122465%_)))
                                            (let ((__tmp159751
                                                   (cons _%$%lp-hd122285122469%_
                                                         _%$%body122287122463%_)))
                                              (declare (not safe))
                                              (_%$%loop122283122456%_
                                               _%$%lp-tl122286122472%_
                                               __tmp159751))))
                                        (let ((_%$%body122288122475%_
                                               (reverse _%$%body122287122463%_)))
                                          (_%__kont154625154626%_
                                           _%$%body122288122475%_
                                           _%$%hd122278122444%_
                                           _%$%hd122272122424%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop122283122456%_
                             _%$%target122280122450%_
                             '())))))
                     (_%__match154803154804%_
                      (lambda (_%$%e122268122410%_
                               _%$%hd122269122414%_
                               _%$%tl122270122417%_
                               _%$%e122271122420%_
                               _%$%hd122272122424%_
                               _%$%tl122273122427%_
                               _%$%e122274122430%_
                               _%$%hd122275122434%_
                               _%$%tl122276122437%_)
                        (if (gx#identifier? _%$%hd122275122434%_)
                            (if (gx#free-identifier=?
                                 |gerbil/core/contract~TypedDefinitions[1]#_g159752_|
                                 _%$%hd122275122434%_)
                                (if (gx#stx-pair? _%$%tl122276122437%_)
                                    (let ((_%$%e122277122440%_
                                           (gx#syntax-e _%$%tl122276122437%_)))
                                      (let ((_%$%tl122279122447%_
                                             (##cdr _%$%e122277122440%_))
                                            (_%$%hd122278122444%_
                                             (##car _%$%e122277122440%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl122279122447%_)
                                            (let ((_%__splice154627154628%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl122279122447%_
                                                    '0)))
                                              (let ((_%$%tl122282122453%_
                                                     (##vector-ref
                                                      _%__splice154627154628%_
                                                      '1))
                                                    (_%$%target122280122450%_
                                                     (##vector-ref
                                                      _%__splice154627154628%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl122282122453%_)
                                                    (_%__match154821154822%_
                                                     _%$%e122268122410%_
                                                     _%$%hd122269122414%_
                                                     _%$%tl122270122417%_
                                                     _%$%e122271122420%_
                                                     _%$%hd122272122424%_
                                                     _%$%tl122273122427%_
                                                     _%$%e122274122430%_
                                                     _%$%hd122275122434%_
                                                     _%$%tl122276122437%_
                                                     _%$%e122277122440%_
                                                     _%$%hd122278122444%_
                                                     _%$%tl122279122447%_
                                                     _%__splice154627154628%_
                                                     _%$%target122280122450%_
                                                     _%$%tl122282122453%_)
                                                    (_%__match154833154834%_
                                                     _%$%e122268122410%_
                                                     _%$%hd122269122414%_
                                                     _%$%tl122270122417%_
                                                     _%$%e122271122420%_
                                                     _%$%hd122272122424%_
                                                     _%$%tl122273122427%_))))
                                            (_%__match154833154834%_
                                             _%$%e122268122410%_
                                             _%$%hd122269122414%_
                                             _%$%tl122270122417%_
                                             _%$%e122271122420%_
                                             _%$%hd122272122424%_
                                             _%$%tl122273122427%_))))
                                    (_%__match154833154834%_
                                     _%$%e122268122410%_
                                     _%$%hd122269122414%_
                                     _%$%tl122270122417%_
                                     _%$%e122271122420%_
                                     _%$%hd122272122424%_
                                     _%$%tl122273122427%_))
                                (_%__match154833154834%_
                                 _%$%e122268122410%_
                                 _%$%hd122269122414%_
                                 _%$%tl122270122417%_
                                 _%$%e122271122420%_
                                 _%$%hd122272122424%_
                                 _%$%tl122273122427%_))
                            (_%__match154833154834%_
                             _%$%e122268122410%_
                             _%$%hd122269122414%_
                             _%$%tl122270122417%_
                             _%$%e122271122420%_
                             _%$%hd122272122424%_
                             _%$%tl122273122427%_))))
                     (_%__match154797154798%_
                      (lambda (_%$%e122268122410%_
                               _%$%hd122269122414%_
                               _%$%tl122270122417%_
                               _%$%e122271122420%_
                               _%$%hd122272122424%_
                               _%$%tl122273122427%_)
                        (if (gx#stx-pair? _%$%tl122273122427%_)
                            (let ((_%$%e122274122430%_
                                   (gx#syntax-e _%$%tl122273122427%_)))
                              (let ((_%$%tl122276122437%_
                                     (##cdr _%$%e122274122430%_))
                                    (_%$%hd122275122434%_
                                     (##car _%$%e122274122430%_)))
                                (if (gx#identifier? _%$%hd122275122434%_)
                                    (if (gx#free-identifier=?
                                         |gerbil/core/contract~TypedDefinitions[1]#_g159752_|
                                         _%$%hd122275122434%_)
                                        (if (gx#stx-pair? _%$%tl122276122437%_)
                                            (let ((_%$%e122277122440%_
                                                   (gx#syntax-e
                                                    _%$%tl122276122437%_)))
                                              (let ((_%$%tl122279122447%_
                                                     (##cdr _%$%e122277122440%_))
                                                    (_%$%hd122278122444%_
                                                     (##car _%$%e122277122440%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl122279122447%_)
                                                    (let ((_%__splice154627154628%_
                                                           (gx#syntax-split-splice->vector
                                                            _%$%tl122279122447%_
                                                            '0)))
                                                      (let ((_%$%tl122282122453%_
                                                             (##vector-ref
                                                              _%__splice154627154628%_
                                                              '1))
                                                            (_%$%target122280122450%_
                                                             (##vector-ref
                                                              _%__splice154627154628%_
                                                              '0)))
                                                        (if (gx#stx-null?
                                                             _%$%tl122282122453%_)
                                                            (_%__match154821154822%_
                                                             _%$%e122268122410%_
                                                             _%$%hd122269122414%_
                                                             _%$%tl122270122417%_
                                                             _%$%e122271122420%_
                                                             _%$%hd122272122424%_
                                                             _%$%tl122273122427%_
                                                             _%$%e122274122430%_
                                                             _%$%hd122275122434%_
                                                             _%$%tl122276122437%_
                                                             _%$%e122277122440%_
                                                             _%$%hd122278122444%_
                                                             _%$%tl122279122447%_
                                                             _%__splice154627154628%_
                                                             _%$%target122280122450%_
                                                             _%$%tl122282122453%_)
                                                            (_%__match154833154834%_
                                                             _%$%e122268122410%_
                                                             _%$%hd122269122414%_
                                                             _%$%tl122270122417%_
                                                             _%$%e122271122420%_
                                                             _%$%hd122272122424%_
                                                             _%$%tl122273122427%_))))
                                                    (_%__match154833154834%_
                                                     _%$%e122268122410%_
                                                     _%$%hd122269122414%_
                                                     _%$%tl122270122417%_
                                                     _%$%e122271122420%_
                                                     _%$%hd122272122424%_
                                                     _%$%tl122273122427%_))))
                                            (_%__match154833154834%_
                                             _%$%e122268122410%_
                                             _%$%hd122269122414%_
                                             _%$%tl122270122417%_
                                             _%$%e122271122420%_
                                             _%$%hd122272122424%_
                                             _%$%tl122273122427%_))
                                        (_%__match154833154834%_
                                         _%$%e122268122410%_
                                         _%$%hd122269122414%_
                                         _%$%tl122270122417%_
                                         _%$%e122271122420%_
                                         _%$%hd122272122424%_
                                         _%$%tl122273122427%_))
                                    (_%__match154833154834%_
                                     _%$%e122268122410%_
                                     _%$%hd122269122414%_
                                     _%$%tl122270122417%_
                                     _%$%e122271122420%_
                                     _%$%hd122272122424%_
                                     _%$%tl122273122427%_))))
                            (_%__match154833154834%_
                             _%$%e122268122410%_
                             _%$%hd122269122414%_
                             _%$%tl122270122417%_
                             _%$%e122271122420%_
                             _%$%hd122272122424%_
                             _%$%tl122273122427%_))))
                     (_%__match154785154786%_
                      (lambda (_%$%e122247122526%_
                               _%$%hd122248122530%_
                               _%$%tl122249122533%_
                               _%$%e122250122536%_
                               _%$%hd122251122540%_
                               _%$%tl122252122543%_
                               _%$%e122253122546%_
                               _%$%hd122254122550%_
                               _%$%tl122255122553%_
                               _%__splice154623154624%_
                               _%$%target122256122556%_
                               _%$%tl122258122559%_)
                        (letrec ((_%$%loop122259122562%_
                                  (lambda (_%$%hd122257122566%_
                                           _%$%body122263122569%_)
                                    (if (gx#stx-pair? _%$%hd122257122566%_)
                                        (let ((_%$%e122260122571%_
                                               (gx#syntax-e
                                                _%$%hd122257122566%_)))
                                          (let ((_%$%lp-tl122262122578%_
                                                 (##cdr _%$%e122260122571%_))
                                                (_%$%lp-hd122261122575%_
                                                 (##car _%$%e122260122571%_)))
                                            (let ((__tmp159753
                                                   (cons _%$%lp-hd122261122575%_
                                                         _%$%body122263122569%_)))
                                              (declare (not safe))
                                              (_%$%loop122259122562%_
                                               _%$%lp-tl122262122578%_
                                               __tmp159753))))
                                        (let ((_%$%body122264122581%_
                                               (reverse _%$%body122263122569%_)))
                                          (_%__kont154621154622%_
                                           _%$%body122264122581%_
                                           _%$%hd122254122550%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop122259122562%_
                             _%$%target122256122556%_
                             '())))))
                     (_%__match154777154778%_
                      (lambda (_%$%e122247122526%_
                               _%$%hd122248122530%_
                               _%$%tl122249122533%_
                               _%$%e122250122536%_
                               _%$%hd122251122540%_
                               _%$%tl122252122543%_
                               _%$%e122253122546%_
                               _%$%hd122254122550%_
                               _%$%tl122255122553%_)
                        (if (gx#stx-pair/null? _%$%tl122255122553%_)
                            (let ((_%__splice154623154624%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl122255122553%_
                                    '0)))
                              (let ((_%$%tl122258122559%_
                                     (##vector-ref
                                      _%__splice154623154624%_
                                      '1))
                                    (_%$%target122256122556%_
                                     (##vector-ref
                                      _%__splice154623154624%_
                                      '0)))
                                (if (gx#stx-null? _%$%tl122258122559%_)
                                    (_%__match154785154786%_
                                     _%$%e122247122526%_
                                     _%$%hd122248122530%_
                                     _%$%tl122249122533%_
                                     _%$%e122250122536%_
                                     _%$%hd122251122540%_
                                     _%$%tl122252122543%_
                                     _%$%e122253122546%_
                                     _%$%hd122254122550%_
                                     _%$%tl122255122553%_
                                     _%__splice154623154624%_
                                     _%$%target122256122556%_
                                     _%$%tl122258122559%_)
                                    (_%__match154803154804%_
                                     _%$%e122247122526%_
                                     _%$%hd122248122530%_
                                     _%$%tl122249122533%_
                                     _%$%e122250122536%_
                                     _%$%hd122251122540%_
                                     _%$%tl122252122543%_
                                     _%$%e122253122546%_
                                     _%$%hd122254122550%_
                                     _%$%tl122255122553%_))))
                            (_%__match154803154804%_
                             _%$%e122247122526%_
                             _%$%hd122248122530%_
                             _%$%tl122249122533%_
                             _%$%e122250122536%_
                             _%$%hd122251122540%_
                             _%$%tl122252122543%_
                             _%$%e122253122546%_
                             _%$%hd122254122550%_
                             _%$%tl122255122553%_))))
                     (_%__match154755154756%_
                      (lambda (_%$%e122221122620%_
                               _%$%hd122222122624%_
                               _%$%tl122223122627%_
                               _%$%e122224122630%_
                               _%$%hd122225122634%_
                               _%$%tl122226122637%_
                               _%$%e122227122640%_
                               _%$%hd122228122644%_
                               _%$%tl122229122647%_
                               _%$%e122230122650%_
                               _%$%hd122231122654%_
                               _%$%tl122232122657%_
                               _%$%e122233122660%_
                               _%$%hd122234122664%_
                               _%$%tl122235122667%_
                               _%__splice154619154620%_
                               _%$%target122236122670%_
                               _%$%tl122238122673%_)
                        (letrec ((_%$%loop122239122676%_
                                  (lambda (_%$%hd122237122680%_
                                           _%$%body122243122683%_)
                                    (if (gx#stx-pair? _%$%hd122237122680%_)
                                        (let ((_%$%e122240122685%_
                                               (gx#syntax-e
                                                _%$%hd122237122680%_)))
                                          (let ((_%$%lp-tl122242122692%_
                                                 (##cdr _%$%e122240122685%_))
                                                (_%$%lp-hd122241122689%_
                                                 (##car _%$%e122240122685%_)))
                                            (let ((__tmp159754
                                                   (cons _%$%lp-hd122241122689%_
                                                         _%$%body122243122683%_)))
                                              (declare (not safe))
                                              (_%$%loop122239122676%_
                                               _%$%lp-tl122242122692%_
                                               __tmp159754))))
                                        (let ((_%$%body122244122695%_
                                               (reverse _%$%body122243122683%_)))
                                          (_%__kont154617154618%_
                                           _%$%body122244122695%_
                                           _%$%hd122234122664%_
                                           _%$%hd122228122644%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop122239122676%_
                             _%$%target122236122670%_
                             '())))))
                     (_%__match154723154724%_
                      (lambda (_%$%e122221122620%_
                               _%$%hd122222122624%_
                               _%$%tl122223122627%_
                               _%$%e122224122630%_
                               _%$%hd122225122634%_
                               _%$%tl122226122637%_)
                        (if (gx#free-identifier=?
                             |gerbil/core/contract~TypedDefinitions[1]#_g159755_|
                             _%$%hd122225122634%_)
                            (if (gx#stx-pair? _%$%tl122226122637%_)
                                (let ((_%$%e122227122640%_
                                       (gx#syntax-e _%$%tl122226122637%_)))
                                  (let ((_%$%tl122229122647%_
                                         (##cdr _%$%e122227122640%_))
                                        (_%$%hd122228122644%_
                                         (##car _%$%e122227122640%_)))
                                    (if (gx#stx-pair? _%$%tl122229122647%_)
                                        (let ((_%$%e122230122650%_
                                               (gx#syntax-e
                                                _%$%tl122229122647%_)))
                                          (let ((_%$%tl122232122657%_
                                                 (##cdr _%$%e122230122650%_))
                                                (_%$%hd122231122654%_
                                                 (##car _%$%e122230122650%_)))
                                            (if (gx#identifier?
                                                 _%$%hd122231122654%_)
                                                (if (gx#free-identifier=?
                                                     |gerbil/core/contract~TypedDefinitions[1]#_g159756_|
                                                     _%$%hd122231122654%_)
                                                    (if (gx#stx-pair?
                                                         _%$%tl122232122657%_)
                                                        (let ((_%$%e122233122660%_
                                                               (gx#syntax-e
                                                                _%$%tl122232122657%_)))
                                                          (let ((_%$%tl122235122667%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%e122233122660%_))
                        (_%$%hd122234122664%_ (##car _%$%e122233122660%_)))
                    (if (gx#stx-pair/null? _%$%tl122235122667%_)
                        (let ((_%__splice154619154620%_
                               (gx#syntax-split-splice->vector
                                _%$%tl122235122667%_
                                '0)))
                          (let ((_%$%tl122238122673%_
                                 (##vector-ref _%__splice154619154620%_ '1))
                                (_%$%target122236122670%_
                                 (##vector-ref _%__splice154619154620%_ '0)))
                            (if (gx#stx-null? _%$%tl122238122673%_)
                                (_%__match154755154756%_
                                 _%$%e122221122620%_
                                 _%$%hd122222122624%_
                                 _%$%tl122223122627%_
                                 _%$%e122224122630%_
                                 _%$%hd122225122634%_
                                 _%$%tl122226122637%_
                                 _%$%e122227122640%_
                                 _%$%hd122228122644%_
                                 _%$%tl122229122647%_
                                 _%$%e122230122650%_
                                 _%$%hd122231122654%_
                                 _%$%tl122232122657%_
                                 _%$%e122233122660%_
                                 _%$%hd122234122664%_
                                 _%$%tl122235122667%_
                                 _%__splice154619154620%_
                                 _%$%target122236122670%_
                                 _%$%tl122238122673%_)
                                (_%__match154777154778%_
                                 _%$%e122221122620%_
                                 _%$%hd122222122624%_
                                 _%$%tl122223122627%_
                                 _%$%e122224122630%_
                                 _%$%hd122225122634%_
                                 _%$%tl122226122637%_
                                 _%$%e122227122640%_
                                 _%$%hd122228122644%_
                                 _%$%tl122229122647%_))))
                        (_%__match154777154778%_
                         _%$%e122221122620%_
                         _%$%hd122222122624%_
                         _%$%tl122223122627%_
                         _%$%e122224122630%_
                         _%$%hd122225122634%_
                         _%$%tl122226122637%_
                         _%$%e122227122640%_
                         _%$%hd122228122644%_
                         _%$%tl122229122647%_))))
                (_%__match154777154778%_
                 _%$%e122221122620%_
                 _%$%hd122222122624%_
                 _%$%tl122223122627%_
                 _%$%e122224122630%_
                 _%$%hd122225122634%_
                 _%$%tl122226122637%_
                 _%$%e122227122640%_
                 _%$%hd122228122644%_
                 _%$%tl122229122647%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match154777154778%_
                                                     _%$%e122221122620%_
                                                     _%$%hd122222122624%_
                                                     _%$%tl122223122627%_
                                                     _%$%e122224122630%_
                                                     _%$%hd122225122634%_
                                                     _%$%tl122226122637%_
                                                     _%$%e122227122640%_
                                                     _%$%hd122228122644%_
                                                     _%$%tl122229122647%_))
                                                (_%__match154777154778%_
                                                 _%$%e122221122620%_
                                                 _%$%hd122222122624%_
                                                 _%$%tl122223122627%_
                                                 _%$%e122224122630%_
                                                 _%$%hd122225122634%_
                                                 _%$%tl122226122637%_
                                                 _%$%e122227122640%_
                                                 _%$%hd122228122644%_
                                                 _%$%tl122229122647%_))))
                                        (_%__match154777154778%_
                                         _%$%e122221122620%_
                                         _%$%hd122222122624%_
                                         _%$%tl122223122627%_
                                         _%$%e122224122630%_
                                         _%$%hd122225122634%_
                                         _%$%tl122226122637%_
                                         _%$%e122227122640%_
                                         _%$%hd122228122644%_
                                         _%$%tl122229122647%_))))
                                (_%__match154833154834%_
                                 _%$%e122221122620%_
                                 _%$%hd122222122624%_
                                 _%$%tl122223122627%_
                                 _%$%e122224122630%_
                                 _%$%hd122225122634%_
                                 _%$%tl122226122637%_))
                            (_%__match154797154798%_
                             _%$%e122221122620%_
                             _%$%hd122222122624%_
                             _%$%tl122223122627%_
                             _%$%e122224122630%_
                             _%$%hd122225122634%_
                             _%$%tl122226122637%_))))
                     (_%__match154709154710%_
                      (lambda (_%$%e122200122740%_
                               _%$%hd122201122744%_
                               _%$%tl122202122747%_
                               _%$%e122203122750%_
                               _%$%hd122204122754%_
                               _%$%tl122205122757%_
                               _%$%e122206122760%_
                               _%$%hd122207122764%_
                               _%$%tl122208122767%_
                               _%__splice154615154616%_
                               _%$%target122209122770%_
                               _%$%tl122211122773%_)
                        (letrec ((_%$%loop122212122776%_
                                  (lambda (_%$%hd122210122780%_
                                           _%$%body122216122783%_)
                                    (if (gx#stx-pair? _%$%hd122210122780%_)
                                        (let ((_%$%e122213122785%_
                                               (gx#syntax-e
                                                _%$%hd122210122780%_)))
                                          (let ((_%$%lp-tl122215122792%_
                                                 (##cdr _%$%e122213122785%_))
                                                (_%$%lp-hd122214122789%_
                                                 (##car _%$%e122213122785%_)))
                                            (let ((__tmp159757
                                                   (cons _%$%lp-hd122214122789%_
                                                         _%$%body122216122783%_)))
                                              (declare (not safe))
                                              (_%$%loop122212122776%_
                                               _%$%lp-tl122215122792%_
                                               __tmp159757))))
                                        (let ((_%$%body122217122795%_
                                               (reverse _%$%body122216122783%_)))
                                          (_%__kont154613154614%_
                                           _%$%body122217122795%_
                                           _%$%hd122207122764%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop122212122776%_
                             _%$%target122209122770%_
                             '())))))
                     (_%__match154701154702%_
                      (lambda (_%$%e122200122740%_
                               _%$%hd122201122744%_
                               _%$%tl122202122747%_
                               _%$%e122203122750%_
                               _%$%hd122204122754%_
                               _%$%tl122205122757%_
                               _%$%e122206122760%_
                               _%$%hd122207122764%_
                               _%$%tl122208122767%_)
                        (if (gx#stx-pair/null? _%$%tl122208122767%_)
                            (let ((_%__splice154615154616%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl122208122767%_
                                    '0)))
                              (let ((_%$%tl122211122773%_
                                     (##vector-ref
                                      _%__splice154615154616%_
                                      '1))
                                    (_%$%target122209122770%_
                                     (##vector-ref
                                      _%__splice154615154616%_
                                      '0)))
                                (if (gx#stx-null? _%$%tl122211122773%_)
                                    (_%__match154709154710%_
                                     _%$%e122200122740%_
                                     _%$%hd122201122744%_
                                     _%$%tl122202122747%_
                                     _%$%e122203122750%_
                                     _%$%hd122204122754%_
                                     _%$%tl122205122757%_
                                     _%$%e122206122760%_
                                     _%$%hd122207122764%_
                                     _%$%tl122208122767%_
                                     _%__splice154615154616%_
                                     _%$%target122209122770%_
                                     _%$%tl122211122773%_)
                                    (_%__match154803154804%_
                                     _%$%e122200122740%_
                                     _%$%hd122201122744%_
                                     _%$%tl122202122747%_
                                     _%$%e122203122750%_
                                     _%$%hd122204122754%_
                                     _%$%tl122205122757%_
                                     _%$%e122206122760%_
                                     _%$%hd122207122764%_
                                     _%$%tl122208122767%_))))
                            (_%__match154803154804%_
                             _%$%e122200122740%_
                             _%$%hd122201122744%_
                             _%$%tl122202122747%_
                             _%$%e122203122750%_
                             _%$%hd122204122754%_
                             _%$%tl122205122757%_
                             _%$%e122206122760%_
                             _%$%hd122207122764%_
                             _%$%tl122208122767%_))))
                     (_%__match154679154680%_
                      (lambda (_%$%e122174122834%_
                               _%$%hd122175122838%_
                               _%$%tl122176122841%_
                               _%$%e122177122844%_
                               _%$%hd122178122848%_
                               _%$%tl122179122851%_
                               _%$%e122180122854%_
                               _%$%hd122181122858%_
                               _%$%tl122182122861%_
                               _%$%e122183122864%_
                               _%$%hd122184122868%_
                               _%$%tl122185122871%_
                               _%$%e122186122874%_
                               _%$%hd122187122878%_
                               _%$%tl122188122881%_
                               _%__splice154611154612%_
                               _%$%target122189122884%_
                               _%$%tl122191122887%_)
                        (letrec ((_%$%loop122192122890%_
                                  (lambda (_%$%hd122190122894%_
                                           _%$%body122196122897%_)
                                    (if (gx#stx-pair? _%$%hd122190122894%_)
                                        (let ((_%$%e122193122899%_
                                               (gx#syntax-e
                                                _%$%hd122190122894%_)))
                                          (let ((_%$%lp-tl122195122906%_
                                                 (##cdr _%$%e122193122899%_))
                                                (_%$%lp-hd122194122903%_
                                                 (##car _%$%e122193122899%_)))
                                            (let ((__tmp159758
                                                   (cons _%$%lp-hd122194122903%_
                                                         _%$%body122196122897%_)))
                                              (declare (not safe))
                                              (_%$%loop122192122890%_
                                               _%$%lp-tl122195122906%_
                                               __tmp159758))))
                                        (let ((_%$%body122197122909%_
                                               (reverse _%$%body122196122897%_)))
                                          (_%__kont154609154610%_
                                           _%$%body122197122909%_
                                           _%$%hd122187122878%_
                                           _%$%hd122181122858%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop122192122890%_
                             _%$%target122189122884%_
                             '()))))))
                (if (gx#stx-pair? _%__stx154606154608%_)
                    (let ((_%$%e122174122834%_
                           (gx#syntax-e _%__stx154606154608%_)))
                      (let ((_%$%tl122176122841%_ (##cdr _%$%e122174122834%_))
                            (_%$%hd122175122838%_ (##car _%$%e122174122834%_)))
                        (if (gx#stx-pair? _%$%tl122176122841%_)
                            (let ((_%$%e122177122844%_
                                   (gx#syntax-e _%$%tl122176122841%_)))
                              (let ((_%$%tl122179122851%_
                                     (##cdr _%$%e122177122844%_))
                                    (_%$%hd122178122848%_
                                     (##car _%$%e122177122844%_)))
                                (if (gx#identifier? _%$%hd122178122848%_)
                                    (if (gx#free-identifier=?
                                         |gerbil/core/contract~TypedDefinitions[1]#_g159759_|
                                         _%$%hd122178122848%_)
                                        (if (gx#stx-pair? _%$%tl122179122851%_)
                                            (let ((_%$%e122180122854%_
                                                   (gx#syntax-e
                                                    _%$%tl122179122851%_)))
                                              (let ((_%$%tl122182122861%_
                                                     (##cdr _%$%e122180122854%_))
                                                    (_%$%hd122181122858%_
                                                     (##car _%$%e122180122854%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl122182122861%_)
                                                    (let ((_%$%e122183122864%_
                                                           (gx#syntax-e
                                                            _%$%tl122182122861%_)))
                                                      (let ((_%$%tl122185122871%_
                                                             (##cdr _%$%e122183122864%_))
                                                            (_%$%hd122184122868%_
                                                             (##car _%$%e122183122864%_)))
                                                        (if (gx#identifier?
                                                             _%$%hd122184122868%_)
                                                            (if (gx#free-identifier=?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         |gerbil/core/contract~TypedDefinitions[1]#_g159760_|
                         _%$%hd122184122868%_)
                        (if (gx#stx-pair? _%$%tl122185122871%_)
                            (let ((_%$%e122186122874%_
                                   (gx#syntax-e _%$%tl122185122871%_)))
                              (let ((_%$%tl122188122881%_
                                     (##cdr _%$%e122186122874%_))
                                    (_%$%hd122187122878%_
                                     (##car _%$%e122186122874%_)))
                                (if (gx#stx-pair/null? _%$%tl122188122881%_)
                                    (let ((_%__splice154611154612%_
                                           (gx#syntax-split-splice->vector
                                            _%$%tl122188122881%_
                                            '0)))
                                      (let ((_%$%tl122191122887%_
                                             (##vector-ref
                                              _%__splice154611154612%_
                                              '1))
                                            (_%$%target122189122884%_
                                             (##vector-ref
                                              _%__splice154611154612%_
                                              '0)))
                                        (if (gx#stx-null? _%$%tl122191122887%_)
                                            (_%__match154679154680%_
                                             _%$%e122174122834%_
                                             _%$%hd122175122838%_
                                             _%$%tl122176122841%_
                                             _%$%e122177122844%_
                                             _%$%hd122178122848%_
                                             _%$%tl122179122851%_
                                             _%$%e122180122854%_
                                             _%$%hd122181122858%_
                                             _%$%tl122182122861%_
                                             _%$%e122183122864%_
                                             _%$%hd122184122868%_
                                             _%$%tl122185122871%_
                                             _%$%e122186122874%_
                                             _%$%hd122187122878%_
                                             _%$%tl122188122881%_
                                             _%__splice154611154612%_
                                             _%$%target122189122884%_
                                             _%$%tl122191122887%_)
                                            (_%__match154701154702%_
                                             _%$%e122174122834%_
                                             _%$%hd122175122838%_
                                             _%$%tl122176122841%_
                                             _%$%e122177122844%_
                                             _%$%hd122178122848%_
                                             _%$%tl122179122851%_
                                             _%$%e122180122854%_
                                             _%$%hd122181122858%_
                                             _%$%tl122182122861%_))))
                                    (_%__match154701154702%_
                                     _%$%e122174122834%_
                                     _%$%hd122175122838%_
                                     _%$%tl122176122841%_
                                     _%$%e122177122844%_
                                     _%$%hd122178122848%_
                                     _%$%tl122179122851%_
                                     _%$%e122180122854%_
                                     _%$%hd122181122858%_
                                     _%$%tl122182122861%_))))
                            (_%__match154701154702%_
                             _%$%e122174122834%_
                             _%$%hd122175122838%_
                             _%$%tl122176122841%_
                             _%$%e122177122844%_
                             _%$%hd122178122848%_
                             _%$%tl122179122851%_
                             _%$%e122180122854%_
                             _%$%hd122181122858%_
                             _%$%tl122182122861%_))
                        (_%__match154701154702%_
                         _%$%e122174122834%_
                         _%$%hd122175122838%_
                         _%$%tl122176122841%_
                         _%$%e122177122844%_
                         _%$%hd122178122848%_
                         _%$%tl122179122851%_
                         _%$%e122180122854%_
                         _%$%hd122181122858%_
                         _%$%tl122182122861%_))
                    (_%__match154701154702%_
                     _%$%e122174122834%_
                     _%$%hd122175122838%_
                     _%$%tl122176122841%_
                     _%$%e122177122844%_
                     _%$%hd122178122848%_
                     _%$%tl122179122851%_
                     _%$%e122180122854%_
                     _%$%hd122181122858%_
                     _%$%tl122182122861%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match154701154702%_
                                                     _%$%e122174122834%_
                                                     _%$%hd122175122838%_
                                                     _%$%tl122176122841%_
                                                     _%$%e122177122844%_
                                                     _%$%hd122178122848%_
                                                     _%$%tl122179122851%_
                                                     _%$%e122180122854%_
                                                     _%$%hd122181122858%_
                                                     _%$%tl122182122861%_))))
                                            (_%__match154833154834%_
                                             _%$%e122174122834%_
                                             _%$%hd122175122838%_
                                             _%$%tl122176122841%_
                                             _%$%e122177122844%_
                                             _%$%hd122178122848%_
                                             _%$%tl122179122851%_))
                                        (_%__match154723154724%_
                                         _%$%e122174122834%_
                                         _%$%hd122175122838%_
                                         _%$%tl122176122841%_
                                         _%$%e122177122844%_
                                         _%$%hd122178122848%_
                                         _%$%tl122179122851%_))
                                    (_%__match154797154798%_
                                     _%$%e122174122834%_
                                     _%$%hd122175122838%_
                                     _%$%tl122176122841%_
                                     _%$%e122177122844%_
                                     _%$%hd122178122848%_
                                     _%$%tl122179122851%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g122169122311%_)))))
                    (let () (declare (not safe)) (_%$%g122169122311%_)))))))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#def*/c|
      (lambda (_%$stx123202%_)
        (let* ((_%__stx154844154846%_ _%$stx123202%_)
               (_%$%g123207123264%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx154844154846%_))))
          (let ((_%__kont154847154848%_
                 (lambda (_%$%g123209123450%_
                          _%$%g123210123452%_
                          _%$%g123211123453%_)
                   (cons (gx#datum->syntax '#f 'def/c)
                         (cons (cons (gx#datum->syntax '#f '@method)
                                     (foldr (lambda (_%$%g123478123483%_
                                                     _%$%g123479123486%_)
                                              (cons _%$%g123478123483%_
                                                    _%$%g123479123486%_))
                                            '()
                                            _%$%g123211123453%_))
                               (cons _%$%g123210123452%_
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'case-lambda/c)
                                                 (foldr (lambda (_%$%g123480123489%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g123481123492%_)
                  (cons _%$%g123480123489%_ _%$%g123481123492%_))
                '()
                _%$%g123209123450%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '()))))))
                (_%__kont154853154854%_
                 (lambda (_%$%g123242123319%_ _%$%g123243123321%_)
                   (cons (gx#datum->syntax '#f 'def/c)
                         (cons _%$%g123243123321%_
                               (cons (cons (gx#datum->syntax
                                            '#f
                                            'case-lambda/c)
                                           (foldr (lambda (_%$%g123338123341%_
                                                           _%$%g123339123344%_)
                                                    (cons _%$%g123338123341%_
                                                          _%$%g123339123344%_))
                                                  '()
                                                  _%$%g123242123319%_))
                                     '()))))))
            (let* ((_%__match154907154908%_
                    (lambda (_%$%e123244123271%_
                             _%$%hd123245123275%_
                             _%$%tl123246123278%_
                             _%$%e123247123281%_
                             _%$%hd123248123285%_
                             _%$%tl123249123288%_
                             _%__splice154855154856%_
                             _%$%target123250123291%_
                             _%$%tl123252123294%_)
                      (letrec ((_%$%loop123253123297%_
                                (lambda (_%$%hd123251123301%_
                                         _%$%clause123257123304%_)
                                  (if (gx#stx-pair? _%$%hd123251123301%_)
                                      (let ((_%$%e123254123306%_
                                             (gx#syntax-e
                                              _%$%hd123251123301%_)))
                                        (let ((_%$%lp-tl123256123313%_
                                               (##cdr _%$%e123254123306%_))
                                              (_%$%lp-hd123255123310%_
                                               (##car _%$%e123254123306%_)))
                                          (let ((__tmp159761
                                                 (cons _%$%lp-hd123255123310%_
                                                       _%$%clause123257123304%_)))
                                            (declare (not safe))
                                            (_%$%loop123253123297%_
                                             _%$%lp-tl123256123313%_
                                             __tmp159761))))
                                      (let ((_%$%clause123258123316%_
                                             (reverse _%$%clause123257123304%_)))
                                        (_%__kont154853154854%_
                                         _%$%clause123258123316%_
                                         _%$%hd123248123285%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop123253123297%_
                           _%$%target123250123291%_
                           '())))))
                   (_%__match154899154900%_
                    (lambda (_%$%e123244123271%_
                             _%$%hd123245123275%_
                             _%$%tl123246123278%_
                             _%$%e123247123281%_
                             _%$%hd123248123285%_
                             _%$%tl123249123288%_)
                      (if (gx#stx-pair/null? _%$%tl123249123288%_)
                          (let ((_%__splice154855154856%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl123249123288%_
                                  '0)))
                            (let ((_%$%tl123252123294%_
                                   (##vector-ref _%__splice154855154856%_ '1))
                                  (_%$%target123250123291%_
                                   (##vector-ref _%__splice154855154856%_ '0)))
                              (if (gx#stx-null? _%$%tl123252123294%_)
                                  (_%__match154907154908%_
                                   _%$%e123244123271%_
                                   _%$%hd123245123275%_
                                   _%$%tl123246123278%_
                                   _%$%e123247123281%_
                                   _%$%hd123248123285%_
                                   _%$%tl123249123288%_
                                   _%__splice154855154856%_
                                   _%$%target123250123291%_
                                   _%$%tl123252123294%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g123207123264%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g123207123264%_)))))
                   (_%__match154887154888%_
                    (lambda (_%$%e123212123354%_
                             _%$%hd123213123358%_
                             _%$%tl123214123361%_
                             _%$%e123215123364%_
                             _%$%hd123216123368%_
                             _%$%tl123217123371%_
                             _%$%e123218123374%_
                             _%$%hd123219123378%_
                             _%$%tl123220123381%_
                             _%__splice154849154850%_
                             _%$%target123221123384%_
                             _%$%tl123223123387%_)
                      (letrec ((_%$%loop123224123390%_
                                (lambda (_%$%hd123222123394%_
                                         _%$%param123228123397%_)
                                  (if (gx#stx-pair? _%$%hd123222123394%_)
                                      (let ((_%$%e123225123399%_
                                             (gx#syntax-e
                                              _%$%hd123222123394%_)))
                                        (let ((_%$%lp-tl123227123406%_
                                               (##cdr _%$%e123225123399%_))
                                              (_%$%lp-hd123226123403%_
                                               (##car _%$%e123225123399%_)))
                                          (let ((__tmp159762
                                                 (cons _%$%lp-hd123226123403%_
                                                       _%$%param123228123397%_)))
                                            (declare (not safe))
                                            (_%$%loop123224123390%_
                                             _%$%lp-tl123227123406%_
                                             __tmp159762))))
                                      (let ((_%$%param123229123409%_
                                             (reverse _%$%param123228123397%_)))
                                        (if (gx#stx-pair? _%$%tl123217123371%_)
                                            (let ((_%$%e123230123412%_
                                                   (gx#syntax-e
                                                    _%$%tl123217123371%_)))
                                              (let ((_%$%tl123232123419%_
                                                     (##cdr _%$%e123230123412%_))
                                                    (_%$%hd123231123416%_
                                                     (##car _%$%e123230123412%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl123232123419%_)
                                                    (let ((_%__splice154851154852%_
                                                           (gx#syntax-split-splice->vector
                                                            _%$%tl123232123419%_
                                                            '0)))
                                                      (let ((_%$%tl123235123425%_
                                                             (##vector-ref
                                                              _%__splice154851154852%_
                                                              '1))
                                                            (_%$%target123233123422%_
                                                             (##vector-ref
                                                              _%__splice154851154852%_
                                                              '0)))
                                                        (if (gx#stx-null?
                                                             _%$%tl123235123425%_)
                                                            (letrec ((_%$%loop123236123428%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (lambda (_%$%hd123234123432%_
                                       _%$%clause123240123435%_)
                                (if (gx#stx-pair? _%$%hd123234123432%_)
                                    (let ((_%$%e123237123437%_
                                           (gx#syntax-e _%$%hd123234123432%_)))
                                      (let ((_%$%lp-tl123239123444%_
                                             (##cdr _%$%e123237123437%_))
                                            (_%$%lp-hd123238123441%_
                                             (##car _%$%e123237123437%_)))
                                        (let ((__tmp159763
                                               (cons _%$%lp-hd123238123441%_
                                                     _%$%clause123240123435%_)))
                                          (declare (not safe))
                                          (_%$%loop123236123428%_
                                           _%$%lp-tl123239123444%_
                                           __tmp159763))))
                                    (let ((_%$%clause123241123447%_
                                           (reverse _%$%clause123240123435%_)))
                                      (_%__kont154847154848%_
                                       _%$%clause123241123447%_
                                       _%$%hd123231123416%_
                                       _%$%param123229123409%_))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop123236123428%_ _%$%target123233123422%_ '())))
                    (_%__match154899154900%_
                     _%$%e123212123354%_
                     _%$%hd123213123358%_
                     _%$%tl123214123361%_
                     _%$%e123215123364%_
                     _%$%hd123216123368%_
                     _%$%tl123217123371%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match154899154900%_
                                                     _%$%e123212123354%_
                                                     _%$%hd123213123358%_
                                                     _%$%tl123214123361%_
                                                     _%$%e123215123364%_
                                                     _%$%hd123216123368%_
                                                     _%$%tl123217123371%_))))
                                            (_%__match154899154900%_
                                             _%$%e123212123354%_
                                             _%$%hd123213123358%_
                                             _%$%tl123214123361%_
                                             _%$%e123215123364%_
                                             _%$%hd123216123368%_
                                             _%$%tl123217123371%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop123224123390%_
                           _%$%target123221123384%_
                           '()))))))
              (if (gx#stx-pair? _%__stx154844154846%_)
                  (let ((_%$%e123212123354%_
                         (gx#syntax-e _%__stx154844154846%_)))
                    (let ((_%$%tl123214123361%_ (##cdr _%$%e123212123354%_))
                          (_%$%hd123213123358%_ (##car _%$%e123212123354%_)))
                      (if (gx#stx-pair? _%$%tl123214123361%_)
                          (let ((_%$%e123215123364%_
                                 (gx#syntax-e _%$%tl123214123361%_)))
                            (let ((_%$%tl123217123371%_
                                   (##cdr _%$%e123215123364%_))
                                  (_%$%hd123216123368%_
                                   (##car _%$%e123215123364%_)))
                              (if (gx#stx-pair? _%$%hd123216123368%_)
                                  (let ((_%$%e123218123374%_
                                         (gx#syntax-e _%$%hd123216123368%_)))
                                    (let ((_%$%tl123220123381%_
                                           (##cdr _%$%e123218123374%_))
                                          (_%$%hd123219123378%_
                                           (##car _%$%e123218123374%_)))
                                      (if (gx#identifier? _%$%hd123219123378%_)
                                          (if (gx#free-identifier=?
                                               |gerbil/core/contract~TypedDefinitions[1]#_g159764_|
                                               _%$%hd123219123378%_)
                                              (if (gx#stx-pair/null?
                                                   _%$%tl123220123381%_)
                                                  (let ((_%__splice154849154850%_
                                                         (gx#syntax-split-splice->vector
                                                          _%$%tl123220123381%_
                                                          '0)))
                                                    (let ((_%$%tl123223123387%_
                                                           (##vector-ref
                                                            _%__splice154849154850%_
                                                            '1))
                                                          (_%$%target123221123384%_
                                                           (##vector-ref
                                                            _%__splice154849154850%_
                                                            '0)))
                                                      (if (gx#stx-null?
                                                           _%$%tl123223123387%_)
                                                          (_%__match154887154888%_
                                                           _%$%e123212123354%_
                                                           _%$%hd123213123358%_
                                                           _%$%tl123214123361%_
                                                           _%$%e123215123364%_
                                                           _%$%hd123216123368%_
                                                           _%$%tl123217123371%_
                                                           _%$%e123218123374%_
                                                           _%$%hd123219123378%_
                                                           _%$%tl123220123381%_
                                                           _%__splice154849154850%_
                                                           _%$%target123221123384%_
                                                           _%$%tl123223123387%_)
                                                          (_%__match154899154900%_
                                                           _%$%e123212123354%_
                                                           _%$%hd123213123358%_
                                                           _%$%tl123214123361%_
                                                           _%$%e123215123364%_
                                                           _%$%hd123216123368%_
                                                           _%$%tl123217123371%_))))
                                                  (_%__match154899154900%_
                                                   _%$%e123212123354%_
                                                   _%$%hd123213123358%_
                                                   _%$%tl123214123361%_
                                                   _%$%e123215123364%_
                                                   _%$%hd123216123368%_
                                                   _%$%tl123217123371%_))
                                              (_%__match154899154900%_
                                               _%$%e123212123354%_
                                               _%$%hd123213123358%_
                                               _%$%tl123214123361%_
                                               _%$%e123215123364%_
                                               _%$%hd123216123368%_
                                               _%$%tl123217123371%_))
                                          (_%__match154899154900%_
                                           _%$%e123212123354%_
                                           _%$%hd123213123358%_
                                           _%$%tl123214123361%_
                                           _%$%e123215123364%_
                                           _%$%hd123216123368%_
                                           _%$%tl123217123371%_))))
                                  (_%__match154899154900%_
                                   _%$%e123212123354%_
                                   _%$%hd123213123358%_
                                   _%$%tl123214123361%_
                                   _%$%e123215123364%_
                                   _%$%hd123216123368%_
                                   _%$%tl123217123371%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g123207123264%_)))))
                  (let () (declare (not safe)) (_%$%g123207123264%_))))))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#case-lambda/c|
      (lambda (_%stx123502%_)
        (letrec* ((_%is-clause-signature?123505%_
                   (lambda (_%clause124309%_)
                     (let* ((_%__stx154910154912%_ _%clause124309%_)
                            (_%$%g124313124355%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx154910154912%_))))
                       (let ((_%__kont154913154914%_
                              (lambda (_%$%g124315124483%_
                                       _%$%g124316124485%_
                                       _%$%g124317124486%_)
                                '#t))
                             (_%__kont154917154918%_
                              (lambda (_%$%g124336124400%_ _%$%g124337124402%_)
                                (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                                 _%$%g124337124402%_))))
                         (let* ((_%__match154965154966%_
                                 (lambda (_%$%e124338124362%_
                                          _%$%hd124339124366%_
                                          _%$%tl124340124369%_
                                          _%__splice154919154920%_
                                          _%$%target124341124372%_
                                          _%$%tl124343124375%_)
                                   (letrec ((_%$%loop124344124378%_
                                             (lambda (_%$%hd124342124382%_
                                                      _%$%body124348124385%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd124342124382%_)
                                                   (let ((_%$%e124345124387%_
                                                          (gx#syntax-e
                                                           _%$%hd124342124382%_)))
                                                     (let ((_%$%lp-tl124347124394%_
                                                            (##cdr _%$%e124345124387%_))
                                                           (_%$%lp-hd124346124391%_
                                                            (##car _%$%e124345124387%_)))
                                                       (let ((__tmp159765
                                                              (cons _%$%lp-hd124346124391%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%body124348124385%_)))
                 (declare (not safe))
                 (_%$%loop124344124378%_
                  _%$%lp-tl124347124394%_
                  __tmp159765))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%body124349124397%_
                                                          (reverse _%$%body124348124385%_)))
                                                     (_%__kont154917154918%_
                                                      _%$%body124349124397%_
                                                      _%$%hd124339124366%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop124344124378%_
                                        _%$%target124341124372%_
                                        '())))))
                                (_%__match154957154958%_
                                 (lambda (_%$%e124338124362%_
                                          _%$%hd124339124366%_
                                          _%$%tl124340124369%_)
                                   (if (gx#stx-pair/null? _%$%tl124340124369%_)
                                       (let ((_%__splice154919154920%_
                                              (gx#syntax-split-splice->vector
                                               _%$%tl124340124369%_
                                               '0)))
                                         (let ((_%$%tl124343124375%_
                                                (##vector-ref
                                                 _%__splice154919154920%_
                                                 '1))
                                               (_%$%target124341124372%_
                                                (##vector-ref
                                                 _%__splice154919154920%_
                                                 '0)))
                                           (if (gx#stx-null?
                                                _%$%tl124343124375%_)
                                               (_%__match154965154966%_
                                                _%$%e124338124362%_
                                                _%$%hd124339124366%_
                                                _%$%tl124340124369%_
                                                _%__splice154919154920%_
                                                _%$%target124341124372%_
                                                _%$%tl124343124375%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g124313124355%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g124313124355%_)))))
                                (_%__match154951154952%_
                                 (lambda (_%$%e124318124425%_
                                          _%$%hd124319124429%_
                                          _%$%tl124320124432%_
                                          _%$%e124321124435%_
                                          _%$%hd124322124439%_
                                          _%$%tl124323124442%_
                                          _%$%e124324124445%_
                                          _%$%hd124325124449%_
                                          _%$%tl124326124452%_
                                          _%__splice154915154916%_
                                          _%$%target124327124455%_
                                          _%$%tl124329124458%_)
                                   (letrec ((_%$%loop124330124461%_
                                             (lambda (_%$%hd124328124465%_
                                                      _%$%body124334124468%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd124328124465%_)
                                                   (let ((_%$%e124331124470%_
                                                          (gx#syntax-e
                                                           _%$%hd124328124465%_)))
                                                     (let ((_%$%lp-tl124333124477%_
                                                            (##cdr _%$%e124331124470%_))
                                                           (_%$%lp-hd124332124474%_
                                                            (##car _%$%e124331124470%_)))
                                                       (let ((__tmp159766
                                                              (cons _%$%lp-hd124332124474%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%body124334124468%_)))
                 (declare (not safe))
                 (_%$%loop124330124461%_
                  _%$%lp-tl124333124477%_
                  __tmp159766))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%body124335124480%_
                                                          (reverse _%$%body124334124468%_)))
                                                     (_%__kont154913154914%_
                                                      _%$%body124335124480%_
                                                      _%$%hd124325124449%_
                                                      _%$%hd124319124429%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop124330124461%_
                                        _%$%target124327124455%_
                                        '()))))))
                           (if (gx#stx-pair? _%__stx154910154912%_)
                               (let ((_%$%e124318124425%_
                                      (gx#syntax-e _%__stx154910154912%_)))
                                 (let ((_%$%tl124320124432%_
                                        (##cdr _%$%e124318124425%_))
                                       (_%$%hd124319124429%_
                                        (##car _%$%e124318124425%_)))
                                   (if (gx#stx-pair? _%$%tl124320124432%_)
                                       (let ((_%$%e124321124435%_
                                              (gx#syntax-e
                                               _%$%tl124320124432%_)))
                                         (let ((_%$%tl124323124442%_
                                                (##cdr _%$%e124321124435%_))
                                               (_%$%hd124322124439%_
                                                (##car _%$%e124321124435%_)))
                                           (if (gx#identifier?
                                                _%$%hd124322124439%_)
                                               (if (gx#free-identifier=?
                                                    |gerbil/core/contract~TypedDefinitions[1]#_g159767_|
                                                    _%$%hd124322124439%_)
                                                   (if (gx#stx-pair?
                                                        _%$%tl124323124442%_)
                                                       (let ((_%$%e124324124445%_
                                                              (gx#syntax-e
                                                               _%$%tl124323124442%_)))
                                                         (let ((_%$%tl124326124452%_
                                                                (##cdr _%$%e124324124445%_))
                                                               (_%$%hd124325124449%_
                                                                (##car _%$%e124324124445%_)))
                                                           (if (gx#stx-pair/null?
                                                                _%$%tl124326124452%_)
                                                               (let ((_%__splice154915154916%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-split-splice->vector
                               _%$%tl124326124452%_
                               '0)))
                         (let ((_%$%tl124329124458%_
                                (##vector-ref _%__splice154915154916%_ '1))
                               (_%$%target124327124455%_
                                (##vector-ref _%__splice154915154916%_ '0)))
                           (if (gx#stx-null? _%$%tl124329124458%_)
                               (_%__match154951154952%_
                                _%$%e124318124425%_
                                _%$%hd124319124429%_
                                _%$%tl124320124432%_
                                _%$%e124321124435%_
                                _%$%hd124322124439%_
                                _%$%tl124323124442%_
                                _%$%e124324124445%_
                                _%$%hd124325124449%_
                                _%$%tl124326124452%_
                                _%__splice154915154916%_
                                _%$%target124327124455%_
                                _%$%tl124329124458%_)
                               (_%__match154957154958%_
                                _%$%e124318124425%_
                                _%$%hd124319124429%_
                                _%$%tl124320124432%_))))
                       (_%__match154957154958%_
                        _%$%e124318124425%_
                        _%$%hd124319124429%_
                        _%$%tl124320124432%_))))
               (_%__match154957154958%_
                _%$%e124318124425%_
                _%$%hd124319124429%_
                _%$%tl124320124432%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__match154957154958%_
                                                    _%$%e124318124425%_
                                                    _%$%hd124319124429%_
                                                    _%$%tl124320124432%_))
                                               (_%__match154957154958%_
                                                _%$%e124318124425%_
                                                _%$%hd124319124429%_
                                                _%$%tl124320124432%_))))
                                       (_%__match154957154958%_
                                        _%$%e124318124425%_
                                        _%$%hd124319124429%_
                                        _%$%tl124320124432%_))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g124313124355%_))))))))
                  (_%clause-e__145322145324%_
                   (lambda (_%clause123956%_ _%options123958%_)
                     (let* ((_%__stx154968154970%_ _%clause123956%_)
                            (_%$%g123961124003%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx154968154970%_))))
                       (let ((_%__kont154971154972%_
                              (lambda (_%$%g123963124139%_
                                       _%$%g123964124141%_
                                       _%$%g123965124142%_)
                                (if (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                                     _%$%g123965124142%_)
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (|gerbil/core/contract~Interface[1]#check-signature!__%|
                                         '#f
                                         '#f
                                         '#f
                                         _%stx123502%_
                                         _%$%g123965124142%_
                                         _%$%g123964124141%_))
                                      (let* ((_%$%g124162124186%_
                                              (lambda (_%$%g124163124182%_)
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g124163124182%_)))
                                             (_%$%g124161124279%_
                                              (lambda (_%$%g124163124190%_)
                                                (if (gx#stx-pair?
                                                     _%$%g124163124190%_)
                                                    (let ((_%$%e124166124193%_
                                                           (gx#syntax-e
                                                            _%$%g124163124190%_)))
                                                      (let ((_%$%hd124167124197%_
                                                             (##car _%$%e124166124193%_))
                                                            (_%$%tl124168124200%_
                                                             (##cdr _%$%e124166124193%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl124168124200%_)
                                                            (let ((_%$%e124169124203%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl124168124200%_)))
                      (let ((_%$%hd124170124207%_ (##car _%$%e124169124203%_))
                            (_%$%tl124171124210%_ (##cdr _%$%e124169124203%_)))
                        (if (gx#stx-pair/null? _%$%hd124170124207%_)
                            (let ((_g159768_
                                   (gx#syntax-split-splice
                                    _%$%hd124170124207%_
                                    '0)))
                              (begin
                                (let ((_g159769_
                                       (if (##values? _g159768_)
                                           (##values-length _g159768_)
                                           1)))
                                  (if (not (##fx= _g159769_ 2))
                                      (error "Context expects 2 values"
                                             _g159769_)))
                                (let ((_%$%target124172124213%_
                                       (##values-ref _g159768_ 0))
                                      (_%$%tl124174124216%_
                                       (##values-ref _g159768_ 1)))
                                  (if (gx#stx-null? _%$%tl124174124216%_)
                                      (letrec ((_%$%loop124175124219%_
                                                (lambda (_%$%hd124173124223%_
                                                         _%$%option124179124226%_)
                                                  (if (gx#stx-pair?
                                                       _%$%hd124173124223%_)
                                                      (let ((_%$%e124176124228%_
                                                             (gx#syntax-e
                                                              _%$%hd124173124223%_)))
                                                        (let ((_%$%lp-hd124177124232%_
                                                               (##car _%$%e124176124228%_))
                                                              (_%$%lp-tl124178124235%_
                                                               (##cdr _%$%e124176124228%_)))
                                                          (let ((__tmp159770
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd124177124232%_
                               _%$%option124179124226%_)))
                    (declare (not safe))
                    (_%$%loop124175124219%_
                     _%$%lp-tl124178124235%_
                     __tmp159770))))
              (let ((_%$%option124180124238%_
                     (reverse _%$%option124179124226%_)))
                (if (gx#stx-null? _%$%tl124171124210%_)
                    (cons _%$%hd124167124197%_
                          (cons (cons (gx#datum->syntax
                                       '#f
                                       'with-procedure-signature)
                                      (cons (cons _%$%g123965124142%_
                                                  (cons _%$%g123964124141%_
                                                        '()))
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'with-procedure-contract)
                                                        (foldr (lambda (_%$%g124262124267%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g124263124270%_)
                         (cons _%$%g124262124267%_ _%$%g124263124270%_))
                       (cons _%$%g123965124142%_
                             (foldr (lambda (_%$%g124264124273%_
                                             _%$%g124265124276%_)
                                      (cons _%$%g124264124273%_
                                            _%$%g124265124276%_))
                                    '()
                                    _%$%g123963124139%_))
                       _%$%option124180124238%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                '()))
                    (let ()
                      (declare (not safe))
                      (_%$%g124162124186%_ _%$%g124163124190%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop124175124219%_
                                           _%$%target124172124213%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g124162124186%_
                                         _%$%g124163124190%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g124162124186%_ _%$%g124163124190%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g124162124186%_ _%$%g124163124190%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g124162124186%_
                                                       _%$%g124163124190%_)))))
                                             (__tmp159771
                                              (list (let ()
                                                      (declare (not safe))
                                                      (|gerbil/core/contract~Interface[1]#signature-arguments-in__0|
                                                       _%$%g123965124142%_))
                                                    _%options123958%_)))
                                        (declare (not safe))
                                        (_%$%g124161124279%_ __tmp159771)))
                                    (cons _%$%g123965124142%_
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'with-procedure-signature)
                                                      (cons (cons '#f
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%g123964124141%_ '()))
                    (foldr (lambda (_%$%g124282124285%_ _%$%g124283124288%_)
                             (cons _%$%g124282124285%_ _%$%g124283124288%_))
                           '()
                           _%$%g123963124139%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '())))))
                             (_%__kont154975154976%_
                              (lambda (_%$%g123984124048%_ _%$%g123985124050%_)
                                (if (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                                     _%$%g123985124050%_)
                                    (let ((__tmp159772
                                           (cons _%$%g123985124050%_
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        '=>)
                                                       (cons '#f
                                                             (foldr (lambda (_%$%g124065124068%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%$%g124066124071%_)
                              (cons _%$%g124065124068%_ _%$%g124066124071%_))
                            '()
                            _%$%g123984124048%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (declare (not safe))
                                      (_%clause-e__145322145324%_
                                       __tmp159772
                                       _%options123958%_))
                                    _%clause123956%_))))
                         (let* ((_%__match155023155024%_
                                 (lambda (_%$%e123986124010%_
                                          _%$%hd123987124014%_
                                          _%$%tl123988124017%_
                                          _%__splice154977154978%_
                                          _%$%target123989124020%_
                                          _%$%tl123991124023%_)
                                   (letrec ((_%$%loop123992124026%_
                                             (lambda (_%$%hd123990124030%_
                                                      _%$%body123996124033%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd123990124030%_)
                                                   (let ((_%$%e123993124035%_
                                                          (gx#syntax-e
                                                           _%$%hd123990124030%_)))
                                                     (let ((_%$%lp-tl123995124042%_
                                                            (##cdr _%$%e123993124035%_))
                                                           (_%$%lp-hd123994124039%_
                                                            (##car _%$%e123993124035%_)))
                                                       (let ((__tmp159773
                                                              (cons _%$%lp-hd123994124039%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%body123996124033%_)))
                 (declare (not safe))
                 (_%$%loop123992124026%_
                  _%$%lp-tl123995124042%_
                  __tmp159773))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%body123997124045%_
                                                          (reverse _%$%body123996124033%_)))
                                                     (_%__kont154975154976%_
                                                      _%$%body123997124045%_
                                                      _%$%hd123987124014%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop123992124026%_
                                        _%$%target123989124020%_
                                        '())))))
                                (_%__match155015155016%_
                                 (lambda (_%$%e123986124010%_
                                          _%$%hd123987124014%_
                                          _%$%tl123988124017%_)
                                   (if (gx#stx-pair/null? _%$%tl123988124017%_)
                                       (let ((_%__splice154977154978%_
                                              (gx#syntax-split-splice->vector
                                               _%$%tl123988124017%_
                                               '0)))
                                         (let ((_%$%tl123991124023%_
                                                (##vector-ref
                                                 _%__splice154977154978%_
                                                 '1))
                                               (_%$%target123989124020%_
                                                (##vector-ref
                                                 _%__splice154977154978%_
                                                 '0)))
                                           (if (gx#stx-null?
                                                _%$%tl123991124023%_)
                                               (_%__match155023155024%_
                                                _%$%e123986124010%_
                                                _%$%hd123987124014%_
                                                _%$%tl123988124017%_
                                                _%__splice154977154978%_
                                                _%$%target123989124020%_
                                                _%$%tl123991124023%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g123961124003%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g123961124003%_)))))
                                (_%__match155009155010%_
                                 (lambda (_%$%e123966124081%_
                                          _%$%hd123967124085%_
                                          _%$%tl123968124088%_
                                          _%$%e123969124091%_
                                          _%$%hd123970124095%_
                                          _%$%tl123971124098%_
                                          _%$%e123972124101%_
                                          _%$%hd123973124105%_
                                          _%$%tl123974124108%_
                                          _%__splice154973154974%_
                                          _%$%target123975124111%_
                                          _%$%tl123977124114%_)
                                   (letrec ((_%$%loop123978124117%_
                                             (lambda (_%$%hd123976124121%_
                                                      _%$%body123982124124%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd123976124121%_)
                                                   (let ((_%$%e123979124126%_
                                                          (gx#syntax-e
                                                           _%$%hd123976124121%_)))
                                                     (let ((_%$%lp-tl123981124133%_
                                                            (##cdr _%$%e123979124126%_))
                                                           (_%$%lp-hd123980124130%_
                                                            (##car _%$%e123979124126%_)))
                                                       (let ((__tmp159774
                                                              (cons _%$%lp-hd123980124130%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%body123982124124%_)))
                 (declare (not safe))
                 (_%$%loop123978124117%_
                  _%$%lp-tl123981124133%_
                  __tmp159774))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%body123983124136%_
                                                          (reverse _%$%body123982124124%_)))
                                                     (_%__kont154971154972%_
                                                      _%$%body123983124136%_
                                                      _%$%hd123973124105%_
                                                      _%$%hd123967124085%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop123978124117%_
                                        _%$%target123975124111%_
                                        '()))))))
                           (if (gx#stx-pair? _%__stx154968154970%_)
                               (let ((_%$%e123966124081%_
                                      (gx#syntax-e _%__stx154968154970%_)))
                                 (let ((_%$%tl123968124088%_
                                        (##cdr _%$%e123966124081%_))
                                       (_%$%hd123967124085%_
                                        (##car _%$%e123966124081%_)))
                                   (if (gx#stx-pair? _%$%tl123968124088%_)
                                       (let ((_%$%e123969124091%_
                                              (gx#syntax-e
                                               _%$%tl123968124088%_)))
                                         (let ((_%$%tl123971124098%_
                                                (##cdr _%$%e123969124091%_))
                                               (_%$%hd123970124095%_
                                                (##car _%$%e123969124091%_)))
                                           (if (gx#identifier?
                                                _%$%hd123970124095%_)
                                               (if (gx#free-identifier=?
                                                    |gerbil/core/contract~TypedDefinitions[1]#_g159775_|
                                                    _%$%hd123970124095%_)
                                                   (if (gx#stx-pair?
                                                        _%$%tl123971124098%_)
                                                       (let ((_%$%e123972124101%_
                                                              (gx#syntax-e
                                                               _%$%tl123971124098%_)))
                                                         (let ((_%$%tl123974124108%_
                                                                (##cdr _%$%e123972124101%_))
                                                               (_%$%hd123973124105%_
                                                                (##car _%$%e123972124101%_)))
                                                           (if (gx#stx-pair/null?
                                                                _%$%tl123974124108%_)
                                                               (let ((_%__splice154973154974%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-split-splice->vector
                               _%$%tl123974124108%_
                               '0)))
                         (let ((_%$%tl123977124114%_
                                (##vector-ref _%__splice154973154974%_ '1))
                               (_%$%target123975124111%_
                                (##vector-ref _%__splice154973154974%_ '0)))
                           (if (gx#stx-null? _%$%tl123977124114%_)
                               (_%__match155009155010%_
                                _%$%e123966124081%_
                                _%$%hd123967124085%_
                                _%$%tl123968124088%_
                                _%$%e123969124091%_
                                _%$%hd123970124095%_
                                _%$%tl123971124098%_
                                _%$%e123972124101%_
                                _%$%hd123973124105%_
                                _%$%tl123974124108%_
                                _%__splice154973154974%_
                                _%$%target123975124111%_
                                _%$%tl123977124114%_)
                               (_%__match155015155016%_
                                _%$%e123966124081%_
                                _%$%hd123967124085%_
                                _%$%tl123968124088%_))))
                       (_%__match155015155016%_
                        _%$%e123966124081%_
                        _%$%hd123967124085%_
                        _%$%tl123968124088%_))))
               (_%__match155015155016%_
                _%$%e123966124081%_
                _%$%hd123967124085%_
                _%$%tl123968124088%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__match155015155016%_
                                                    _%$%e123966124081%_
                                                    _%$%hd123967124085%_
                                                    _%$%tl123968124088%_))
                                               (_%__match155015155016%_
                                                _%$%e123966124081%_
                                                _%$%hd123967124085%_
                                                _%$%tl123968124088%_))))
                                       (_%__match155015155016%_
                                        _%$%e123966124081%_
                                        _%$%hd123967124085%_
                                        _%$%tl123968124088%_))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g123961124003%_))))))))
                  (_%clause-e__0__145325145326%_
                   (lambda (_%clause124299%_)
                     (let ((_%options124302%_ '()))
                       (declare (not safe))
                       (_%clause-e__145322145324%_
                        _%clause124299%_
                        _%options124302%_))))
                  (_%clause-e123507%_
                   (lambda (_g159776_
                            #!optional
                            (_g159777_ '#!missing-argument))
                     (cond ((##eq? _g159777_ '#!missing-argument)
                            ((lambda (_%clause124299%_)
                               (let ()
                                 (declare (not safe))
                                 (_%clause-e__0__145325145326%_
                                  _%clause124299%_)))
                             _g159776_))
                           (else
                            ((lambda (_%clause124305%_ _%options124307%_)
                               (let ()
                                 (declare (not safe))
                                 (_%clause-e__145322145324%_
                                  _%clause124305%_
                                  _%options124307%_)))
                             _g159776_
                             _g159777_))))))
          (let* ((_%__stx155026155028%_ _%stx123502%_)
                 (_%$%g123511123560%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx155026155028%_))))
            (let ((_%__kont155029155030%_
                   (lambda (_%$%g123513123841%_)
                     (let* ((_%$%g123858123875%_
                             (lambda (_%$%g123859123871%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g123859123871%_)))
                            (_%$%g123857123934%_
                             (lambda (_%$%g123859123879%_)
                               (if (gx#stx-pair/null? _%$%g123859123879%_)
                                   (let ((_g159778_
                                          (gx#syntax-split-splice
                                           _%$%g123859123879%_
                                           '0)))
                                     (begin
                                       (let ((_g159779_
                                              (if (##values? _g159778_)
                                                  (##values-length _g159778_)
                                                  1)))
                                         (if (not (##fx= _g159779_ 2))
                                             (error "Context expects 2 values"
                                                    _g159779_)))
                                       (let ((_%$%target123861123882%_
                                              (##values-ref _g159778_ 0))
                                             (_%$%tl123863123885%_
                                              (##values-ref _g159778_ 1)))
                                         (if (gx#stx-null?
                                              _%$%tl123863123885%_)
                                             (letrec ((_%$%loop123864123888%_
                                                       (lambda (_%$%hd123862123892%_
                                                                _%$%clause123868123895%_)
                                                         (if (gx#stx-pair?
                                                              _%$%hd123862123892%_)
                                                             (let ((_%$%e123865123897%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%hd123862123892%_)))
                       (let ((_%$%lp-hd123866123901%_
                              (##car _%$%e123865123897%_))
                             (_%$%lp-tl123867123904%_
                              (##cdr _%$%e123865123897%_)))
                         (let ((__tmp159780
                                (cons _%$%lp-hd123866123901%_
                                      _%$%clause123868123895%_)))
                           (declare (not safe))
                           (_%$%loop123864123888%_
                            _%$%lp-tl123867123904%_
                            __tmp159780))))
                     (let ((_%$%clause123869123907%_
                            (reverse _%$%clause123868123895%_)))
                       (cons (gx#datum->syntax '#f 'case-lambda)
                             (foldr (lambda (_%$%g123925123928%_
                                             _%$%g123926123931%_)
                                      (cons _%$%g123925123928%_
                                            _%$%g123926123931%_))
                                    '()
                                    _%$%clause123869123907%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop123864123888%_
                                                  _%$%target123861123882%_
                                                  '())))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g123858123875%_
                                                _%$%g123859123879%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g123858123875%_
                                      _%$%g123859123879%_)))))
                            (__tmp159781
                             (gx#stx-map
                              (lambda (_%$%g123937123939%_)
                                (let ((__tmp159782
                                       (cons (gx#datum->syntax
                                              '#f
                                              'quantified-entry)
                                             '())))
                                  (declare (not safe))
                                  (_%clause-e__145322145324%_
                                   _%$%g123937123939%_
                                   __tmp159782)))
                              (foldr (lambda (_%$%g123942123945%_
                                              _%$%g123943123948%_)
                                       (cons _%$%g123942123945%_
                                             _%$%g123943123948%_))
                                     '()
                                     _%$%g123513123841%_))))
                       (declare (not safe))
                       (_%$%g123857123934%_ __tmp159781))))
                  (_%__kont155033155034%_
                   (lambda (_%$%g123529123675%_)
                     (let* ((_%$%g123698123715%_
                             (lambda (_%$%g123699123711%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g123699123711%_)))
                            (_%$%g123697123774%_
                             (lambda (_%$%g123699123719%_)
                               (if (gx#stx-pair/null? _%$%g123699123719%_)
                                   (let ((_g159783_
                                          (gx#syntax-split-splice
                                           _%$%g123699123719%_
                                           '0)))
                                     (begin
                                       (let ((_g159784_
                                              (if (##values? _g159783_)
                                                  (##values-length _g159783_)
                                                  1)))
                                         (if (not (##fx= _g159784_ 2))
                                             (error "Context expects 2 values"
                                                    _g159784_)))
                                       (let ((_%$%target123701123722%_
                                              (##values-ref _g159783_ 0))
                                             (_%$%tl123703123725%_
                                              (##values-ref _g159783_ 1)))
                                         (if (gx#stx-null?
                                              _%$%tl123703123725%_)
                                             (letrec ((_%$%loop123704123728%_
                                                       (lambda (_%$%hd123702123732%_
                                                                _%$%clause123708123735%_)
                                                         (if (gx#stx-pair?
                                                              _%$%hd123702123732%_)
                                                             (let ((_%$%e123705123737%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%hd123702123732%_)))
                       (let ((_%$%lp-hd123706123741%_
                              (##car _%$%e123705123737%_))
                             (_%$%lp-tl123707123744%_
                              (##cdr _%$%e123705123737%_)))
                         (let ((__tmp159785
                                (cons _%$%lp-hd123706123741%_
                                      _%$%clause123708123735%_)))
                           (declare (not safe))
                           (_%$%loop123704123728%_
                            _%$%lp-tl123707123744%_
                            __tmp159785))))
                     (let ((_%$%clause123709123747%_
                            (reverse _%$%clause123708123735%_)))
                       (cons (gx#datum->syntax '#f 'case-lambda)
                             (foldr (lambda (_%$%g123765123768%_
                                             _%$%g123766123771%_)
                                      (cons _%$%g123765123768%_
                                            _%$%g123766123771%_))
                                    '()
                                    _%$%clause123709123747%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop123704123728%_
                                                  _%$%target123701123722%_
                                                  '())))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g123698123715%_
                                                _%$%g123699123719%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g123698123715%_
                                      _%$%g123699123719%_)))))
                            (__tmp159786
                             (map _%clause-e123507%_
                                  (foldr (lambda (_%$%g123777123780%_
                                                  _%$%g123778123783%_)
                                           (cons _%$%g123777123780%_
                                                 _%$%g123778123783%_))
                                         '()
                                         _%$%g123529123675%_))))
                       (declare (not safe))
                       (_%$%g123697123774%_ __tmp159786))))
                  (_%__kont155037155038%_
                   (lambda (_%$%g123542123605%_)
                     (cons (gx#datum->syntax '#f 'case-lambda)
                           (foldr (lambda (_%$%g123621123624%_
                                           _%$%g123622123627%_)
                                    (cons _%$%g123621123624%_
                                          _%$%g123622123627%_))
                                  '()
                                  _%$%g123542123605%_)))))
              (let* ((_%__match155093155094%_
                      (lambda (_%$%e123543123567%_
                               _%$%hd123544123571%_
                               _%$%tl123545123574%_
                               _%__splice155039155040%_
                               _%$%target123546123577%_
                               _%$%tl123548123580%_)
                        (letrec ((_%$%loop123549123583%_
                                  (lambda (_%$%hd123547123587%_
                                           _%$%clause123553123590%_)
                                    (if (gx#stx-pair? _%$%hd123547123587%_)
                                        (let ((_%$%e123550123592%_
                                               (gx#syntax-e
                                                _%$%hd123547123587%_)))
                                          (let ((_%$%lp-tl123552123599%_
                                                 (##cdr _%$%e123550123592%_))
                                                (_%$%lp-hd123551123596%_
                                                 (##car _%$%e123550123592%_)))
                                            (let ((__tmp159787
                                                   (cons _%$%lp-hd123551123596%_
                                                         _%$%clause123553123590%_)))
                                              (declare (not safe))
                                              (_%$%loop123549123583%_
                                               _%$%lp-tl123552123599%_
                                               __tmp159787))))
                                        (let ((_%$%clause123554123602%_
                                               (reverse _%$%clause123553123590%_)))
                                          (_%__kont155037155038%_
                                           _%$%clause123554123602%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop123549123583%_
                             _%$%target123546123577%_
                             '())))))
                     (_%__match155079155080%_
                      (lambda (_%$%e123530123637%_
                               _%$%hd123531123641%_
                               _%$%tl123532123644%_
                               _%__splice155035155036%_
                               _%$%target123533123647%_
                               _%$%tl123535123650%_)
                        (letrec ((_%$%loop123536123653%_
                                  (lambda (_%$%hd123534123657%_
                                           _%$%clause123540123660%_)
                                    (if (gx#stx-pair? _%$%hd123534123657%_)
                                        (let ((_%$%e123537123662%_
                                               (gx#syntax-e
                                                _%$%hd123534123657%_)))
                                          (let ((_%$%lp-tl123539123669%_
                                                 (##cdr _%$%e123537123662%_))
                                                (_%$%lp-hd123538123666%_
                                                 (##car _%$%e123537123662%_)))
                                            (let ((__tmp159788
                                                   (cons _%$%lp-hd123538123666%_
                                                         _%$%clause123540123660%_)))
                                              (declare (not safe))
                                              (_%$%loop123536123653%_
                                               _%$%lp-tl123539123669%_
                                               __tmp159788))))
                                        (let* ((_%$%clause123541123672%_
                                                (reverse _%$%clause123540123660%_))
                                               (_%$%g123529123675%_
                                                _%$%clause123541123672%_))
                                          (if (ormap _%is-clause-signature?123505%_
                                                     (foldr (lambda (_%$%g123689123692%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g123690123695%_)
                      (cons _%$%g123689123692%_ _%$%g123690123695%_))
                    '()
                    _%$%g123529123675%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont155033155034%_
                                               _%$%g123529123675%_)
                                              (_%__match155093155094%_
                                               _%$%e123530123637%_
                                               _%$%hd123531123641%_
                                               _%$%tl123532123644%_
                                               _%__splice155035155036%_
                                               _%$%target123533123647%_
                                               _%$%tl123535123650%_)))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop123536123653%_
                             _%$%target123533123647%_
                             '())))))
                     (_%__match155071155072%_
                      (lambda (_%$%e123530123637%_
                               _%$%hd123531123641%_
                               _%$%tl123532123644%_)
                        (if (gx#stx-pair/null? _%$%tl123532123644%_)
                            (let ((_%__splice155035155036%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl123532123644%_
                                    '0)))
                              (let ((_%$%tl123535123650%_
                                     (##vector-ref
                                      _%__splice155035155036%_
                                      '1))
                                    (_%$%target123533123647%_
                                     (##vector-ref
                                      _%__splice155035155036%_
                                      '0)))
                                (if (gx#stx-null? _%$%tl123535123650%_)
                                    (_%__match155079155080%_
                                     _%$%e123530123637%_
                                     _%$%hd123531123641%_
                                     _%$%tl123532123644%_
                                     _%__splice155035155036%_
                                     _%$%target123533123647%_
                                     _%$%tl123535123650%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g123511123560%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g123511123560%_)))))
                     (_%__match155065155066%_
                      (lambda (_%$%e123514123793%_
                               _%$%hd123515123797%_
                               _%$%tl123516123800%_
                               _%$%e123517123803%_
                               _%$%hd123518123807%_
                               _%$%tl123519123810%_
                               _%__splice155031155032%_
                               _%$%target123520123813%_
                               _%$%tl123522123816%_)
                        (letrec ((_%$%loop123523123819%_
                                  (lambda (_%$%hd123521123823%_
                                           _%$%clause123527123826%_)
                                    (if (gx#stx-pair? _%$%hd123521123823%_)
                                        (let ((_%$%e123524123828%_
                                               (gx#syntax-e
                                                _%$%hd123521123823%_)))
                                          (let ((_%$%lp-tl123526123835%_
                                                 (##cdr _%$%e123524123828%_))
                                                (_%$%lp-hd123525123832%_
                                                 (##car _%$%e123524123828%_)))
                                            (let ((__tmp159789
                                                   (cons _%$%lp-hd123525123832%_
                                                         _%$%clause123527123826%_)))
                                              (declare (not safe))
                                              (_%$%loop123523123819%_
                                               _%$%lp-tl123526123835%_
                                               __tmp159789))))
                                        (let ((_%$%clause123528123838%_
                                               (reverse _%$%clause123527123826%_)))
                                          (_%__kont155029155030%_
                                           _%$%clause123528123838%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop123523123819%_
                             _%$%target123520123813%_
                             '()))))))
                (if (gx#stx-pair? _%__stx155026155028%_)
                    (let ((_%$%e123514123793%_
                           (gx#syntax-e _%__stx155026155028%_)))
                      (let ((_%$%tl123516123800%_ (##cdr _%$%e123514123793%_))
                            (_%$%hd123515123797%_ (##car _%$%e123514123793%_)))
                        (if (gx#stx-pair? _%$%tl123516123800%_)
                            (let ((_%$%e123517123803%_
                                   (gx#syntax-e _%$%tl123516123800%_)))
                              (let ((_%$%tl123519123810%_
                                     (##cdr _%$%e123517123803%_))
                                    (_%$%hd123518123807%_
                                     (##car _%$%e123517123803%_)))
                                (if (gx#identifier? _%$%hd123518123807%_)
                                    (if (gx#free-identifier=?
                                         |gerbil/core/contract~TypedDefinitions[1]#_g159790_|
                                         _%$%hd123518123807%_)
                                        (if (gx#stx-pair/null?
                                             _%$%tl123519123810%_)
                                            (let ((_%__splice155031155032%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl123519123810%_
                                                    '0)))
                                              (let ((_%$%tl123522123816%_
                                                     (##vector-ref
                                                      _%__splice155031155032%_
                                                      '1))
                                                    (_%$%target123520123813%_
                                                     (##vector-ref
                                                      _%__splice155031155032%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl123522123816%_)
                                                    (_%__match155065155066%_
                                                     _%$%e123514123793%_
                                                     _%$%hd123515123797%_
                                                     _%$%tl123516123800%_
                                                     _%$%e123517123803%_
                                                     _%$%hd123518123807%_
                                                     _%$%tl123519123810%_
                                                     _%__splice155031155032%_
                                                     _%$%target123520123813%_
                                                     _%$%tl123522123816%_)
                                                    (_%__match155071155072%_
                                                     _%$%e123514123793%_
                                                     _%$%hd123515123797%_
                                                     _%$%tl123516123800%_))))
                                            (_%__match155071155072%_
                                             _%$%e123514123793%_
                                             _%$%hd123515123797%_
                                             _%$%tl123516123800%_))
                                        (_%__match155071155072%_
                                         _%$%e123514123793%_
                                         _%$%hd123515123797%_
                                         _%$%tl123516123800%_))
                                    (_%__match155071155072%_
                                     _%$%e123514123793%_
                                     _%$%hd123515123797%_
                                     _%$%tl123516123800%_))))
                            (_%__match155071155072%_
                             _%$%e123514123793%_
                             _%$%hd123515123797%_
                             _%$%tl123516123800%_))))
                    (let () (declare (not safe)) (_%$%g123511123560%_)))))))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#@method|
      (lambda (_%stx124522%_)
        (let* ((_%__stx155096155098%_ _%stx124522%_)
               (_%$%g124526124571%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx155096155098%_))))
          (let ((_%__kont155099155100%_
                 (lambda (_%$%g124528124723%_ _%$%g124529124725%_)
                   (let* ((_%str124742%_
                           (symbol->string (gx#stx-e _%$%g124529124725%_)))
                          (_%ix124745%_ (string-rindex _%str124742%_ '#\.))
                          (_%$%g124750124765%_
                           (lambda (_%$%g124751124761%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g124751124761%_)))
                          (_%$%g124749124821%_
                           (lambda (_%$%g124751124769%_)
                             (if (gx#stx-pair? _%$%g124751124769%_)
                                 (let ((_%$%e124754124772%_
                                        (gx#syntax-e _%$%g124751124769%_)))
                                   (let ((_%$%hd124755124776%_
                                          (##car _%$%e124754124772%_))
                                         (_%$%tl124756124779%_
                                          (##cdr _%$%e124754124772%_)))
                                     (if (gx#stx-pair? _%$%tl124756124779%_)
                                         (let ((_%$%e124757124782%_
                                                (gx#syntax-e
                                                 _%$%tl124756124779%_)))
                                           (let ((_%$%hd124758124786%_
                                                  (##car _%$%e124757124782%_))
                                                 (_%$%tl124759124789%_
                                                  (##cdr _%$%e124757124782%_)))
                                             (if (gx#stx-null?
                                                  _%$%tl124759124789%_)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'call-method)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '%%ref-dotted)
                           (cons _%$%hd124755124776%_ '()))
                     (cons (cons (gx#datum->syntax '#f 'quote)
                                 (cons _%$%hd124758124786%_ '()))
                           (foldr (lambda (_%$%g124812124815%_
                                           _%$%g124813124818%_)
                                    (cons _%$%g124812124815%_
                                          _%$%g124813124818%_))
                                  '()
                                  _%$%g124528124723%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g124750124765%_
                                                    _%$%g124751124769%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g124750124765%_
                                            _%$%g124751124769%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g124750124765%_
                                    _%$%g124751124769%_)))))
                          (__tmp159791
                           (list (gx#stx-identifier
                                  _%$%g124529124725%_
                                  (substring _%str124742%_ '0 _%ix124745%_))
                                 (##string->symbol
                                  (substring
                                   _%str124742%_
                                   (fx1+ _%ix124745%_)
                                   (##string-length _%str124742%_))))))
                     (declare (not safe))
                     (_%$%g124749124821%_ __tmp159791))))
                (_%__kont155103155104%_
                 (lambda (_%$%g124545124636%_
                          _%$%g124546124638%_
                          _%$%g124547124639%_)
                   (cons (gx#datum->syntax '#f 'call-method)
                         (cons _%$%g124546124638%_
                               (cons (cons (gx#datum->syntax '#f 'quote)
                                           (cons _%$%g124547124639%_ '()))
                                     (foldr (lambda (_%$%g124659124662%_
                                                     _%$%g124660124665%_)
                                              (cons _%$%g124659124662%_
                                                    _%$%g124660124665%_))
                                            '()
                                            _%$%g124545124636%_)))))))
            (let* ((_%__match155153155154%_
                    (lambda (_%$%e124548124578%_
                             _%$%hd124549124582%_
                             _%$%tl124550124585%_
                             _%$%e124551124588%_
                             _%$%hd124552124592%_
                             _%$%tl124553124595%_
                             _%$%e124554124598%_
                             _%$%hd124555124602%_
                             _%$%tl124556124605%_
                             _%__splice155105155106%_
                             _%$%target124557124608%_
                             _%$%tl124559124611%_)
                      (letrec ((_%$%loop124560124614%_
                                (lambda (_%$%hd124558124618%_
                                         _%$%arg124564124621%_)
                                  (if (gx#stx-pair? _%$%hd124558124618%_)
                                      (let ((_%$%e124561124623%_
                                             (gx#syntax-e
                                              _%$%hd124558124618%_)))
                                        (let ((_%$%lp-tl124563124630%_
                                               (##cdr _%$%e124561124623%_))
                                              (_%$%lp-hd124562124627%_
                                               (##car _%$%e124561124623%_)))
                                          (let ((__tmp159792
                                                 (cons _%$%lp-hd124562124627%_
                                                       _%$%arg124564124621%_)))
                                            (declare (not safe))
                                            (_%$%loop124560124614%_
                                             _%$%lp-tl124563124630%_
                                             __tmp159792))))
                                      (let ((_%$%arg124565124633%_
                                             (reverse _%$%arg124564124621%_)))
                                        (let ((_%$%g124545124636%_
                                               _%$%arg124565124633%_)
                                              (_%$%g124546124638%_
                                               _%$%hd124555124602%_)
                                              (_%$%g124547124639%_
                                               _%$%hd124552124592%_))
                                          (if (gx#identifier?
                                               _%$%g124547124639%_)
                                              (_%__kont155103155104%_
                                               _%$%g124545124636%_
                                               _%$%g124546124638%_
                                               _%$%g124547124639%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g124526124571%_)))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop124560124614%_
                           _%$%target124557124608%_
                           '())))))
                   (_%__match155139155140%_
                    (lambda (_%$%e124548124578%_
                             _%$%hd124549124582%_
                             _%$%tl124550124585%_
                             _%$%e124551124588%_
                             _%$%hd124552124592%_
                             _%$%tl124553124595%_)
                      (if (gx#stx-pair? _%$%tl124553124595%_)
                          (let ((_%$%e124554124598%_
                                 (gx#syntax-e _%$%tl124553124595%_)))
                            (let ((_%$%tl124556124605%_
                                   (##cdr _%$%e124554124598%_))
                                  (_%$%hd124555124602%_
                                   (##car _%$%e124554124598%_)))
                              (if (gx#stx-pair/null? _%$%tl124556124605%_)
                                  (let ((_%__splice155105155106%_
                                         (gx#syntax-split-splice->vector
                                          _%$%tl124556124605%_
                                          '0)))
                                    (let ((_%$%tl124559124611%_
                                           (##vector-ref
                                            _%__splice155105155106%_
                                            '1))
                                          (_%$%target124557124608%_
                                           (##vector-ref
                                            _%__splice155105155106%_
                                            '0)))
                                      (if (gx#stx-null? _%$%tl124559124611%_)
                                          (_%__match155153155154%_
                                           _%$%e124548124578%_
                                           _%$%hd124549124582%_
                                           _%$%tl124550124585%_
                                           _%$%e124551124588%_
                                           _%$%hd124552124592%_
                                           _%$%tl124553124595%_
                                           _%$%e124554124598%_
                                           _%$%hd124555124602%_
                                           _%$%tl124556124605%_
                                           _%__splice155105155106%_
                                           _%$%target124557124608%_
                                           _%$%tl124559124611%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g124526124571%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g124526124571%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g124526124571%_)))))
                   (_%__match155127155128%_
                    (lambda (_%$%e124530124675%_
                             _%$%hd124531124679%_
                             _%$%tl124532124682%_
                             _%$%e124533124685%_
                             _%$%hd124534124689%_
                             _%$%tl124535124692%_
                             _%__splice155101155102%_
                             _%$%target124536124695%_
                             _%$%tl124538124698%_)
                      (letrec ((_%$%loop124539124701%_
                                (lambda (_%$%hd124537124705%_
                                         _%$%arg124543124708%_)
                                  (if (gx#stx-pair? _%$%hd124537124705%_)
                                      (let ((_%$%e124540124710%_
                                             (gx#syntax-e
                                              _%$%hd124537124705%_)))
                                        (let ((_%$%lp-tl124542124717%_
                                               (##cdr _%$%e124540124710%_))
                                              (_%$%lp-hd124541124714%_
                                               (##car _%$%e124540124710%_)))
                                          (let ((__tmp159793
                                                 (cons _%$%lp-hd124541124714%_
                                                       _%$%arg124543124708%_)))
                                            (declare (not safe))
                                            (_%$%loop124539124701%_
                                             _%$%lp-tl124542124717%_
                                             __tmp159793))))
                                      (let ((_%$%arg124544124720%_
                                             (reverse _%$%arg124543124708%_)))
                                        (let ((_%$%g124528124723%_
                                               _%$%arg124544124720%_)
                                              (_%$%g124529124725%_
                                               _%$%hd124534124689%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (|gerbil/core/contract~Using[1]#dotted-identifier?|
                                                 _%$%g124529124725%_))
                                              (_%__kont155099155100%_
                                               _%$%g124528124723%_
                                               _%$%g124529124725%_)
                                              (_%__match155139155140%_
                                               _%$%e124530124675%_
                                               _%$%hd124531124679%_
                                               _%$%tl124532124682%_
                                               _%$%e124533124685%_
                                               _%$%hd124534124689%_
                                               _%$%tl124535124692%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop124539124701%_
                           _%$%target124536124695%_
                           '()))))))
              (if (gx#stx-pair? _%__stx155096155098%_)
                  (let ((_%$%e124530124675%_
                         (gx#syntax-e _%__stx155096155098%_)))
                    (let ((_%$%tl124532124682%_ (##cdr _%$%e124530124675%_))
                          (_%$%hd124531124679%_ (##car _%$%e124530124675%_)))
                      (if (gx#stx-pair? _%$%tl124532124682%_)
                          (let ((_%$%e124533124685%_
                                 (gx#syntax-e _%$%tl124532124682%_)))
                            (let ((_%$%tl124535124692%_
                                   (##cdr _%$%e124533124685%_))
                                  (_%$%hd124534124689%_
                                   (##car _%$%e124533124685%_)))
                              (if (gx#stx-pair/null? _%$%tl124535124692%_)
                                  (let ((_%__splice155101155102%_
                                         (gx#syntax-split-splice->vector
                                          _%$%tl124535124692%_
                                          '0)))
                                    (let ((_%$%tl124538124698%_
                                           (##vector-ref
                                            _%__splice155101155102%_
                                            '1))
                                          (_%$%target124536124695%_
                                           (##vector-ref
                                            _%__splice155101155102%_
                                            '0)))
                                      (if (gx#stx-null? _%$%tl124538124698%_)
                                          (_%__match155127155128%_
                                           _%$%e124530124675%_
                                           _%$%hd124531124679%_
                                           _%$%tl124532124682%_
                                           _%$%e124533124685%_
                                           _%$%hd124534124689%_
                                           _%$%tl124535124692%_
                                           _%__splice155101155102%_
                                           _%$%target124536124695%_
                                           _%$%tl124538124698%_)
                                          (_%__match155139155140%_
                                           _%$%e124530124675%_
                                           _%$%hd124531124679%_
                                           _%$%tl124532124682%_
                                           _%$%e124533124685%_
                                           _%$%hd124534124689%_
                                           _%$%tl124535124692%_))))
                                  (_%__match155139155140%_
                                   _%$%e124530124675%_
                                   _%$%hd124531124679%_
                                   _%$%tl124532124682%_
                                   _%$%e124533124685%_
                                   _%$%hd124534124689%_
                                   _%$%tl124535124692%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g124526124571%_)))))
                  (let () (declare (not safe)) (_%$%g124526124571%_))))))))
    (define |gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
      (lambda (_%stx124831%_ _%form124833%_)
        (letrec ((_%head?124835%_
                  (lambda (_%hd125726%_)
                    (let* ((_%__stx155156155158%_ _%hd125726%_)
                           (_%$%g125730125741%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx155156155158%_))))
                      (let ((_%__kont155159155160%_
                             (lambda (_%$%g125732125769%_)
                               (gx#stx-andmap
                                gx#identifier?
                                _%$%g125732125769%_)))
                            (_%__kont155161155162%_
                             (lambda () (gx#identifier? _%hd125726%_))))
                        (if (gx#stx-pair? _%__stx155156155158%_)
                            (let ((_%$%e125733125759%_
                                   (gx#syntax-e _%__stx155156155158%_)))
                              (let ((_%$%tl125735125766%_
                                     (##cdr _%$%e125733125759%_))
                                    (_%$%hd125734125763%_
                                     (##car _%$%e125733125759%_)))
                                (if (gx#identifier? _%$%hd125734125763%_)
                                    (if (gx#free-identifier=?
                                         |gerbil/core/contract~TypedDefinitions[1]#_g159794_|
                                         _%$%hd125734125763%_)
                                        (_%__kont155159155160%_
                                         _%$%tl125735125766%_)
                                        (_%__kont155161155162%_))
                                    (_%__kont155161155162%_))))
                            (_%__kont155161155162%_))))))
                 (_%declared-binding124837%_
                  (lambda (_%clause125518%_
                           _%id125520%_
                           _%expr125521%_
                           _%contract125522%_
                           _%properties125523%_)
                    (let* ((_%$%g125525125544%_
                            (lambda (_%$%g125526125540%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g125526125540%_)))
                           (_%$%g125524125722%_
                            (lambda (_%$%g125526125548%_)
                              (if (gx#stx-pair? _%$%g125526125548%_)
                                  (let ((_%$%e125530125551%_
                                         (gx#syntax-e _%$%g125526125548%_)))
                                    (let ((_%$%hd125531125555%_
                                           (##car _%$%e125530125551%_))
                                          (_%$%tl125532125558%_
                                           (##cdr _%$%e125530125551%_)))
                                      (if (gx#stx-pair? _%$%tl125532125558%_)
                                          (let ((_%$%e125533125561%_
                                                 (gx#syntax-e
                                                  _%$%tl125532125558%_)))
                                            (let ((_%$%hd125534125565%_
                                                   (##car _%$%e125533125561%_))
                                                  (_%$%tl125535125568%_
                                                   (##cdr _%$%e125533125561%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl125535125568%_)
                                                  (let ((_%$%e125536125571%_
                                                         (gx#syntax-e
                                                          _%$%tl125535125568%_)))
                                                    (let ((_%$%hd125537125575%_
                                                           (##car _%$%e125536125571%_))
                                                          (_%$%tl125538125578%_
                                                           (##cdr _%$%e125536125571%_)))
                                                      (if (gx#stx-null?
                                                           _%$%tl125538125578%_)
                                                          (let* ((_%__stx155176155178%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (|gerbil/core/contract~TypeCast[1]#normalized-formal-contract|
                             _%contract125522%_)))
                         (_%$%g125605125620%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx155176155178%_))))
                    (let ((_%__kont155179155180%_
                           (lambda ()
                             (cons (cons _%$%hd125531125555%_ '())
                                   (cons _%$%hd125534125565%_
                                         _%$%hd125537125575%_))))
                          (_%__kont155181155182%_
                           (lambda (_%$%g125607125658%_ _%$%g125608125660%_)
                             (let* ((_%$%g125676125684%_
                                     (lambda (_%$%g125677125680%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g125677125680%_)))
                                    (_%$%g125675125703%_
                                     (lambda (_%$%g125677125688%_)
                                       (cons (cons _%$%hd125531125555%_ '())
                                             (cons (cons _%$%g125608125660%_
                                                         (cons _%$%hd125534125565%_
                                                               (cons _%$%g125677125688%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (cons 'type:
                                                         (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '#f
                              'quote)
                             (cons _%$%g125677125688%_ '()))
                       _%$%hd125537125575%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (__tmp159795
                                     (let ()
                                       (declare (not safe))
                                       (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                        _%stx124831%_
                                        _%$%g125607125658%_))))
                               (declare (not safe))
                               (_%$%g125675125703%_ __tmp159795))))
                          (_%__kont155183155184%_
                           (lambda ()
                             (gx#raise-syntax-error
                              '#f
                              '"Expected : Type or :- Type after the binding expression or predicate"
                              _%stx124831%_
                              _%clause125518%_))))
                      (let* ((_%__match155201155202%_
                              (lambda (_%$%e125609125638%_
                                       _%$%hd125610125642%_
                                       _%$%tl125611125645%_
                                       _%$%e125612125648%_
                                       _%$%hd125613125652%_
                                       _%$%tl125614125655%_)
                                (let ((_%$%g125607125658%_
                                       _%$%hd125613125652%_)
                                      (_%$%g125608125660%_
                                       _%$%hd125610125642%_))
                                  (if (and (gx#identifier? _%$%g125608125660%_)
                                           (member _%$%g125608125660%_
                                                   '(: :-)
                                                   gx#free-identifier=?))
                                      (let ()
                                        (declare (not safe))
                                        (_%__kont155181155182%_
                                         _%$%g125607125658%_
                                         _%$%g125608125660%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%__kont155183155184%_))))))
                             (_%$%g125603125707%_
                              (lambda ()
                                (if (gx#stx-pair? _%__stx155176155178%_)
                                    (let ((_%$%e125609125638%_
                                           (gx#syntax-e
                                            _%__stx155176155178%_)))
                                      (let ((_%$%tl125611125645%_
                                             (##cdr _%$%e125609125638%_))
                                            (_%$%hd125610125642%_
                                             (##car _%$%e125609125638%_)))
                                        (if (gx#stx-pair? _%$%tl125611125645%_)
                                            (let ((_%$%e125612125648%_
                                                   (gx#syntax-e
                                                    _%$%tl125611125645%_)))
                                              (let ((_%$%tl125614125655%_
                                                     (##cdr _%$%e125612125648%_))
                                                    (_%$%hd125613125652%_
                                                     (##car _%$%e125612125648%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl125614125655%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%__match155201155202%_
                                                       _%$%e125609125638%_
                                                       _%$%hd125610125642%_
                                                       _%$%tl125611125645%_
                                                       _%$%e125612125648%_
                                                       _%$%hd125613125652%_
                                                       _%$%tl125614125655%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%__kont155183155184%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%__kont155183155184%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%__kont155183155184%_))))))
                        (if (gx#stx-null? _%__stx155176155178%_)
                            (let ()
                              (declare (not safe))
                              (_%__kont155179155180%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g125603125707%_))))))
                  (let ()
                    (declare (not safe))
                    (_%$%g125525125544%_ _%$%g125526125548%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g125525125544%_
                                                     _%$%g125526125548%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g125525125544%_
                                             _%$%g125526125548%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g125525125544%_
                                     _%$%g125526125548%_)))))
                           (__tmp159796
                            (list _%id125520%_
                                  _%expr125521%_
                                  _%properties125523%_)))
                      (declare (not safe))
                      (_%$%g125524125722%_ __tmp159796))))
                 (_%add-binding124838%_
                  (lambda (_%clause125166%_ _%rest125168%_)
                    (let* ((_%__stx155204155206%_ _%clause125166%_)
                           (_%$%g125174125225%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx155204155206%_))))
                      (let ((_%__kont155207155208%_
                             (lambda (_%$%g125176125460%_
                                      _%$%g125177125462%_
                                      _%$%g125178125463%_
                                      _%$%g125179125464%_)
                               (let* ((_%$%g125483125491%_
                                       (lambda (_%$%g125484125487%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g125484125487%_)))
                                      (_%$%g125482125510%_
                                       (lambda (_%$%g125484125495%_)
                                         (cons (cons (cons _%$%g125484125495%_
                                                           '())
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'lambda)
                         (cons (cons (gx#datum->syntax '#f 'value) '())
                               (cons (cons (gx#datum->syntax '#f ':~)
                                           (cons (gx#datum->syntax '#f 'value)
                                                 (cons _%$%g125177125462%_
                                                       '())))
                                     '())))
                   '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (cons (let ((__tmp159798
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           ':~)
                          (cons _%$%g125178125463%_
                                (cons _%$%g125177125462%_ '()))))
                   (__tmp159797
                    (cons 'check-assignment:
                          (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                      (cons _%$%g125484125495%_ '()))
                                '()))))
               (declare (not safe))
               (_%declared-binding124837%_
                _%clause125166%_
                _%$%g125179125464%_
                __tmp159798
                _%$%g125176125460%_
                __tmp159797))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%rest125168%_))))
                                      (__tmp159799
                                       (gx#genident _%$%g125179125464%_)))
                                 (declare (not safe))
                                 (_%$%g125482125510%_ __tmp159799))))
                            (_%__kont155209155210%_
                             (lambda (_%$%g125192125396%_ _%$%g125193125398%_)
                               (cons (cons _%$%g125193125398%_
                                           (cons _%$%g125192125396%_ '()))
                                     _%rest125168%_)))
                            (_%__kont155211155212%_
                             (lambda (_%$%g125203125309%_ _%$%g125204125311%_)
                               (let ((_%type125324%_
                                      (if (memq (gx#stx-e _%form124833%_)
                                                '(letrec-values letrec*-values))
                                          '#f
                                          (let ()
                                            (declare (not safe))
                                            (|gerbil/core/contract~Using[1]#shallow-type|
                                             _%$%g125203125309%_)))))
                                 (if _%type125324%_
                                     (let* ((_%$%g125327125335%_
                                             (lambda (_%$%g125328125331%_)
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g125328125331%_)))
                                            (_%$%g125326125355%_
                                             (lambda (_%$%g125328125339%_)
                                               (cons (cons (cons _%$%g125204125311%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())
                   (cons _%$%g125203125309%_
                         (cons 'inferred-type:
                               (cons (cons (gx#datum->syntax '#f 'quote)
                                           (cons _%$%g125328125339%_ '()))
                                     '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%rest125168%_))))
                                       (declare (not safe))
                                       (_%$%g125326125355%_ _%type125324%_))
                                     (cons (cons (cons _%$%g125204125311%_ '())
                                                 (cons _%$%g125203125309%_
                                                       '()))
                                           _%rest125168%_)))))
                            (_%__kont155213155214%_
                             (lambda (_%$%g125211125263%_
                                      _%$%g125212125265%_
                                      _%$%g125213125266%_)
                               (cons (let ()
                                       (declare (not safe))
                                       (_%declared-binding124837%_
                                        _%clause125166%_
                                        _%$%g125213125266%_
                                        _%$%g125212125265%_
                                        _%$%g125211125263%_
                                        '()))
                                     _%rest125168%_)))
                            (_%__kont155215155216%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Expected a name and initializer, optionally followed by a contract, or a values binding"
                                _%stx124831%_
                                _%clause125166%_))))
                        (let* ((_%__match155295155296%_
                                (lambda (_%$%e125214125243%_
                                         _%$%hd125215125247%_
                                         _%$%tl125216125250%_
                                         _%$%e125217125253%_
                                         _%$%hd125218125257%_
                                         _%$%tl125219125260%_)
                                  (let ((_%$%g125211125263%_
                                         _%$%tl125219125260%_)
                                        (_%$%g125212125265%_
                                         _%$%hd125218125257%_)
                                        (_%$%g125213125266%_
                                         _%$%hd125215125247%_))
                                    (if (gx#identifier? _%$%g125213125266%_)
                                        (_%__kont155213155214%_
                                         _%$%g125211125263%_
                                         _%$%g125212125265%_
                                         _%$%g125213125266%_)
                                        (_%__kont155215155216%_)))))
                               (_%__match155283155284%_
                                (lambda (_%$%e125205125289%_
                                         _%$%hd125206125293%_
                                         _%$%tl125207125296%_
                                         _%$%e125208125299%_
                                         _%$%hd125209125303%_
                                         _%$%tl125210125306%_)
                                  (let ((_%$%g125203125309%_
                                         _%$%hd125209125303%_)
                                        (_%$%g125204125311%_
                                         _%$%hd125206125293%_))
                                    (if (gx#identifier? _%$%g125204125311%_)
                                        (_%__kont155211155212%_
                                         _%$%g125203125309%_
                                         _%$%g125204125311%_)
                                        (_%__match155295155296%_
                                         _%$%e125205125289%_
                                         _%$%hd125206125293%_
                                         _%$%tl125207125296%_
                                         _%$%e125208125299%_
                                         _%$%hd125209125303%_
                                         _%$%tl125210125306%_)))))
                               (_%__match155275155276%_
                                (lambda (_%$%e125205125289%_
                                         _%$%hd125206125293%_
                                         _%$%tl125207125296%_)
                                  (if (gx#stx-pair? _%$%tl125207125296%_)
                                      (let ((_%$%e125208125299%_
                                             (gx#syntax-e
                                              _%$%tl125207125296%_)))
                                        (let ((_%$%tl125210125306%_
                                               (##cdr _%$%e125208125299%_))
                                              (_%$%hd125209125303%_
                                               (##car _%$%e125208125299%_)))
                                          (if (gx#stx-null?
                                               _%$%tl125210125306%_)
                                              (_%__match155283155284%_
                                               _%$%e125205125289%_
                                               _%$%hd125206125293%_
                                               _%$%tl125207125296%_
                                               _%$%e125208125299%_
                                               _%$%hd125209125303%_
                                               _%$%tl125210125306%_)
                                              (_%__match155295155296%_
                                               _%$%e125205125289%_
                                               _%$%hd125206125293%_
                                               _%$%tl125207125296%_
                                               _%$%e125208125299%_
                                               _%$%hd125209125303%_
                                               _%$%tl125210125306%_))))
                                      (_%__kont155215155216%_))))
                               (_%__match155269155270%_
                                (lambda (_%$%e125194125366%_
                                         _%$%hd125195125370%_
                                         _%$%tl125196125373%_
                                         _%$%e125197125376%_
                                         _%$%hd125198125380%_
                                         _%$%tl125199125383%_
                                         _%$%e125200125386%_
                                         _%$%hd125201125390%_
                                         _%$%tl125202125393%_)
                                  (let ((_%$%g125192125396%_
                                         _%$%hd125201125390%_)
                                        (_%$%g125193125398%_
                                         _%$%tl125199125383%_))
                                    (if (gx#stx-andmap
                                         gx#identifier?
                                         _%$%g125193125398%_)
                                        (_%__kont155209155210%_
                                         _%$%g125192125396%_
                                         _%$%g125193125398%_)
                                        (_%__match155283155284%_
                                         _%$%e125194125366%_
                                         _%$%hd125195125370%_
                                         _%$%tl125196125373%_
                                         _%$%e125200125386%_
                                         _%$%hd125201125390%_
                                         _%$%tl125202125393%_)))))
                               (_%__match155251155252%_
                                (lambda (_%$%e125194125366%_
                                         _%$%hd125195125370%_
                                         _%$%tl125196125373%_)
                                  (if (gx#stx-pair? _%$%hd125195125370%_)
                                      (let ((_%$%e125197125376%_
                                             (gx#syntax-e
                                              _%$%hd125195125370%_)))
                                        (let ((_%$%tl125199125383%_
                                               (##cdr _%$%e125197125376%_))
                                              (_%$%hd125198125380%_
                                               (##car _%$%e125197125376%_)))
                                          (if (gx#identifier?
                                               _%$%hd125198125380%_)
                                              (if (gx#free-identifier=?
                                                   |gerbil/core/contract~TypedDefinitions[1]#_g159800_|
                                                   _%$%hd125198125380%_)
                                                  (if (gx#stx-pair?
                                                       _%$%tl125196125373%_)
                                                      (let ((_%$%e125200125386%_
                                                             (gx#syntax-e
                                                              _%$%tl125196125373%_)))
                                                        (let ((_%$%tl125202125393%_
                                                               (##cdr _%$%e125200125386%_))
                                                              (_%$%hd125201125390%_
                                                               (##car _%$%e125200125386%_)))
                                                          (if (gx#stx-null?
                                                               _%$%tl125202125393%_)
                                                              (_%__match155269155270%_
                                                               _%$%e125194125366%_
                                                               _%$%hd125195125370%_
                                                               _%$%tl125196125373%_
                                                               _%$%e125197125376%_
                                                               _%$%hd125198125380%_
                                                               _%$%tl125199125383%_
                                                               _%$%e125200125386%_
                                                               _%$%hd125201125390%_
                                                               _%$%tl125202125393%_)
                                                              (_%__match155295155296%_
                                                               _%$%e125194125366%_
                                                               _%$%hd125195125370%_
                                                               _%$%tl125196125373%_
                                                               _%$%e125200125386%_
                                                               _%$%hd125201125390%_
                                                               _%$%tl125202125393%_))))
                                                      (_%__kont155215155216%_))
                                                  (_%__match155275155276%_
                                                   _%$%e125194125366%_
                                                   _%$%hd125195125370%_
                                                   _%$%tl125196125373%_))
                                              (_%__match155275155276%_
                                               _%$%e125194125366%_
                                               _%$%hd125195125370%_
                                               _%$%tl125196125373%_))))
                                      (_%__match155275155276%_
                                       _%$%e125194125366%_
                                       _%$%hd125195125370%_
                                       _%$%tl125196125373%_))))
                               (_%__match155245155246%_
                                (lambda (_%$%e125180125420%_
                                         _%$%hd125181125424%_
                                         _%$%tl125182125427%_
                                         _%$%e125183125430%_
                                         _%$%hd125184125434%_
                                         _%$%tl125185125437%_
                                         _%$%e125186125440%_
                                         _%$%hd125187125444%_
                                         _%$%tl125188125447%_
                                         _%$%e125189125450%_
                                         _%$%hd125190125454%_
                                         _%$%tl125191125457%_)
                                  (let ((_%$%g125176125460%_
                                         _%$%tl125191125457%_)
                                        (_%$%g125177125462%_
                                         _%$%hd125190125454%_)
                                        (_%$%g125178125463%_
                                         _%$%hd125184125434%_)
                                        (_%$%g125179125464%_
                                         _%$%hd125181125424%_))
                                    (if (gx#identifier? _%$%g125179125464%_)
                                        (_%__kont155207155208%_
                                         _%$%g125176125460%_
                                         _%$%g125177125462%_
                                         _%$%g125178125463%_
                                         _%$%g125179125464%_)
                                        (_%__match155251155252%_
                                         _%$%e125180125420%_
                                         _%$%hd125181125424%_
                                         _%$%tl125182125427%_))))))
                          (if (gx#stx-pair? _%__stx155204155206%_)
                              (let ((_%$%e125180125420%_
                                     (gx#syntax-e _%__stx155204155206%_)))
                                (let ((_%$%tl125182125427%_
                                       (##cdr _%$%e125180125420%_))
                                      (_%$%hd125181125424%_
                                       (##car _%$%e125180125420%_)))
                                  (if (gx#stx-pair? _%$%tl125182125427%_)
                                      (let ((_%$%e125183125430%_
                                             (gx#syntax-e
                                              _%$%tl125182125427%_)))
                                        (let ((_%$%tl125185125437%_
                                               (##cdr _%$%e125183125430%_))
                                              (_%$%hd125184125434%_
                                               (##car _%$%e125183125430%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl125185125437%_)
                                              (let ((_%$%e125186125440%_
                                                     (gx#syntax-e
                                                      _%$%tl125185125437%_)))
                                                (let ((_%$%tl125188125447%_
                                                       (##cdr _%$%e125186125440%_))
                                                      (_%$%hd125187125444%_
                                                       (##car _%$%e125186125440%_)))
                                                  (if (gx#identifier?
                                                       _%$%hd125187125444%_)
                                                      (if (gx#free-identifier=?
                                                           |gerbil/core/contract~TypedDefinitions[1]#_g159801_|
                                                           _%$%hd125187125444%_)
                                                          (if (gx#stx-pair?
                                                               _%$%tl125188125447%_)
                                                              (let ((_%$%e125189125450%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl125188125447%_)))
                        (let ((_%$%tl125191125457%_
                               (##cdr _%$%e125189125450%_))
                              (_%$%hd125190125454%_
                               (##car _%$%e125189125450%_)))
                          (_%__match155245155246%_
                           _%$%e125180125420%_
                           _%$%hd125181125424%_
                           _%$%tl125182125427%_
                           _%$%e125183125430%_
                           _%$%hd125184125434%_
                           _%$%tl125185125437%_
                           _%$%e125186125440%_
                           _%$%hd125187125444%_
                           _%$%tl125188125447%_
                           _%$%e125189125450%_
                           _%$%hd125190125454%_
                           _%$%tl125191125457%_)))
                      (_%__match155251155252%_
                       _%$%e125180125420%_
                       _%$%hd125181125424%_
                       _%$%tl125182125427%_))
                  (_%__match155251155252%_
                   _%$%e125180125420%_
                   _%$%hd125181125424%_
                   _%$%tl125182125427%_))
              (_%__match155251155252%_
               _%$%e125180125420%_
               _%$%hd125181125424%_
               _%$%tl125182125427%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__match155251155252%_
                                               _%$%e125180125420%_
                                               _%$%hd125181125424%_
                                               _%$%tl125182125427%_))))
                                      (_%__match155251155252%_
                                       _%$%e125180125420%_
                                       _%$%hd125181125424%_
                                       _%$%tl125182125427%_))))
                              (_%__kont155215155216%_))))))))
          (let* ((_%$%g124840124868%_
                  (lambda (_%$%g124841124864%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g124841124864%_)))
                 (_%$%g124839125162%_
                  (lambda (_%$%g124841124872%_)
                    (if (gx#stx-pair? _%$%g124841124872%_)
                        (let ((_%$%e124845124875%_
                               (gx#syntax-e _%$%g124841124872%_)))
                          (let ((_%$%hd124846124879%_
                                 (##car _%$%e124845124875%_))
                                (_%$%tl124847124882%_
                                 (##cdr _%$%e124845124875%_)))
                            (if (gx#stx-pair? _%$%tl124847124882%_)
                                (let ((_%$%e124848124885%_
                                       (gx#syntax-e _%$%tl124847124882%_)))
                                  (let ((_%$%hd124849124889%_
                                         (##car _%$%e124848124885%_))
                                        (_%$%tl124850124892%_
                                         (##cdr _%$%e124848124885%_)))
                                    (if (gx#stx-pair? _%$%tl124850124892%_)
                                        (let ((_%$%e124851124895%_
                                               (gx#syntax-e
                                                _%$%tl124850124892%_)))
                                          (let ((_%$%hd124852124899%_
                                                 (##car _%$%e124851124895%_))
                                                (_%$%tl124853124902%_
                                                 (##cdr _%$%e124851124895%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%tl124853124902%_)
                                                (let ((_g159802_
                                                       (gx#syntax-split-splice
                                                        _%$%tl124853124902%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g159803_
                                                           (if (##values?
                                                                _g159802_)
                                                               (##values-length
                                                                _g159802_)
                                                               1)))
                                                      (if (not (##fx= _g159803_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g159803_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target124854124905%_
                                                           (##values-ref
                                                            _g159802_
                                                            0))
                                                          (_%$%tl124856124908%_
                                                           (##values-ref
                                                            _g159802_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl124856124908%_)
                                                          (letrec ((_%$%loop124857124911%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd124855124915%_
                                     _%$%rest124861124918%_)
                              (if (gx#stx-pair? _%$%hd124855124915%_)
                                  (let ((_%$%e124858124920%_
                                         (gx#syntax-e _%$%hd124855124915%_)))
                                    (let ((_%$%lp-hd124859124924%_
                                           (##car _%$%e124858124920%_))
                                          (_%$%lp-tl124860124927%_
                                           (##cdr _%$%e124858124920%_)))
                                      (let ((__tmp159804
                                             (cons _%$%lp-hd124859124924%_
                                                   _%$%rest124861124918%_)))
                                        (declare (not safe))
                                        (_%$%loop124857124911%_
                                         _%$%lp-tl124860124927%_
                                         __tmp159804))))
                                  (let* ((_%$%rest124862124930%_
                                          (reverse _%$%rest124861124918%_))
                                         (_%$%g124958124982%_
                                          (lambda (_%$%g124959124978%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g124959124978%_)))
                                         (_%$%g124957125075%_
                                          (lambda (_%$%g124959124986%_)
                                            (if (gx#stx-pair?
                                                 _%$%g124959124986%_)
                                                (let ((_%$%e124962124989%_
                                                       (gx#syntax-e
                                                        _%$%g124959124986%_)))
                                                  (let ((_%$%hd124963124993%_
                                                         (##car _%$%e124962124989%_))
                                                        (_%$%tl124964124996%_
                                                         (##cdr _%$%e124962124989%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl124964124996%_)
                                                        (let ((_%$%e124965124999%_
                                                               (gx#syntax-e
                                                                _%$%tl124964124996%_)))
                                                          (let ((_%$%hd124966125003%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e124965124999%_))
                        (_%$%tl124967125006%_ (##cdr _%$%e124965124999%_)))
                    (if (gx#stx-pair/null? _%$%hd124966125003%_)
                        (let ((_g159805_
                               (gx#syntax-split-splice
                                _%$%hd124966125003%_
                                '0)))
                          (begin
                            (let ((_g159806_
                                   (if (##values? _g159805_)
                                       (##values-length _g159805_)
                                       1)))
                              (if (not (##fx= _g159806_ 2))
                                  (error "Context expects 2 values"
                                         _g159806_)))
                            (let ((_%$%target124968125009%_
                                   (##values-ref _g159805_ 0))
                                  (_%$%tl124970125012%_
                                   (##values-ref _g159805_ 1)))
                              (if (gx#stx-null? _%$%tl124970125012%_)
                                  (letrec ((_%$%loop124971125015%_
                                            (lambda (_%$%hd124969125019%_
                                                     _%$%clause124975125022%_)
                                              (if (gx#stx-pair?
                                                   _%$%hd124969125019%_)
                                                  (let ((_%$%e124972125024%_
                                                         (gx#syntax-e
                                                          _%$%hd124969125019%_)))
                                                    (let ((_%$%lp-hd124973125028%_
                                                           (##car _%$%e124972125024%_))
                                                          (_%$%lp-tl124974125031%_
                                                           (##cdr _%$%e124972125024%_)))
                                                      (let ((__tmp159807
                                                             (cons _%$%lp-hd124973125028%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clause124975125022%_)))
                (declare (not safe))
                (_%$%loop124971125015%_ _%$%lp-tl124974125031%_ __tmp159807))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%clause124976125034%_
                                                         (reverse _%$%clause124975125022%_)))
                                                    (if (gx#stx-null?
                                                         _%$%tl124967125006%_)
                                                        (cons _%$%hd124963124993%_
                                                              (cons (foldr (lambda (_%$%g125058125063%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                            _%$%g125059125066%_)
                                     (cons _%$%g125058125063%_
                                           _%$%g125059125066%_))
                                   '()
                                   _%$%clause124976125034%_)
                            (cons _%$%hd124852124899%_
                                  (foldr (lambda (_%$%g125060125069%_
                                                  _%$%g125061125072%_)
                                           (cons _%$%g125060125069%_
                                                 _%$%g125061125072%_))
                                         '()
                                         _%$%rest124862124930%_))))
                (let ()
                  (declare (not safe))
                  (_%$%g124958124982%_ _%$%g124959124986%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%loop124971125015%_
                                       _%$%target124968125009%_
                                       '())))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g124958124982%_
                                     _%$%g124959124986%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%g124958124982%_ _%$%g124959124986%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g124958124982%_ _%$%g124959124986%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g124958124982%_
                                                   _%$%g124959124986%_)))))
                                         (__tmp159808
                                          (list _%form124833%_
                                                (let* ((_%__stx155298155300%_
                                                        _%$%hd124849124889%_)
                                                       (_%$%g125080125097%_
                                                        (lambda ()
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%__stx155298155300%_))))
                                                  (let ((_%__kont155301155302%_
                                                         (lambda (_%$%g125082125141%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g125083125143%_
                          _%$%g125084125144%_)
                   (let ()
                     (declare (not safe))
                     (_%add-binding124838%_ _%$%hd124849124889%_ '()))))
                (_%__kont155303155304%_
                 (lambda (_%$%g125091125104%_)
                   (gx#stx-foldr
                    _%add-binding124838%_
                    '()
                    _%$%g125091125104%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let* ((_%$%g125079125114%_
                                                            (lambda ()
                                                              (let ((_%$%g125091125104%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%__stx155298155300%_))
                        (if (gx#stx-list? _%$%g125091125104%_)
                            (let ()
                              (declare (not safe))
                              (_%__kont155303155304%_ _%$%g125091125104%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g125080125097%_))))))
                   (_%__match155317155318%_
                    (lambda (_%$%e125085125121%_
                             _%$%hd125086125125%_
                             _%$%tl125087125128%_
                             _%$%e125088125131%_
                             _%$%hd125089125135%_
                             _%$%tl125090125138%_)
                      (let ((_%$%g125082125141%_ _%$%tl125090125138%_)
                            (_%$%g125083125143%_ _%$%hd125089125135%_)
                            (_%$%g125084125144%_ _%$%hd125086125125%_))
                        (if (let ()
                              (declare (not safe))
                              (_%head?124835%_ _%$%g125084125144%_))
                            (let ()
                              (declare (not safe))
                              (_%__kont155301155302%_
                               _%$%g125082125141%_
                               _%$%g125083125143%_
                               _%$%g125084125144%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g125079125114%_)))))))
              (if (gx#stx-pair? _%__stx155298155300%_)
                  (let ((_%$%e125085125121%_
                         (gx#syntax-e _%__stx155298155300%_)))
                    (let ((_%$%tl125087125128%_ (##cdr _%$%e125085125121%_))
                          (_%$%hd125086125125%_ (##car _%$%e125085125121%_)))
                      (if (gx#stx-pair? _%$%tl125087125128%_)
                          (let ((_%$%e125088125131%_
                                 (gx#syntax-e _%$%tl125087125128%_)))
                            (let ((_%$%tl125090125138%_
                                   (##cdr _%$%e125088125131%_))
                                  (_%$%hd125089125135%_
                                   (##car _%$%e125088125131%_)))
                              (let ()
                                (declare (not safe))
                                (_%__match155317155318%_
                                 _%$%e125085125121%_
                                 _%$%hd125086125125%_
                                 _%$%tl125087125128%_
                                 _%$%e125088125131%_
                                 _%$%hd125089125135%_
                                 _%$%tl125090125138%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g125079125114%_)))))
                  (let () (declare (not safe)) (_%$%g125079125114%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (declare (not safe))
                                    (_%$%g124957125075%_ __tmp159808))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop124857124911%_ _%$%target124854124905%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g124840124868%_ _%$%g124841124872%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g124840124868%_
                                                   _%$%g124841124872%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g124840124868%_
                                           _%$%g124841124872%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g124840124868%_ _%$%g124841124872%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g124840124868%_ _%$%g124841124872%_))))))
            (declare (not safe))
            (_%$%g124839125162%_ _%stx124831%_)))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#let/c|
      (lambda (_%stx125788%_)
        (let* ((_%__stx155368155370%_ _%stx125788%_)
               (_%$%g125794125931%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx155368155370%_))))
          (let ((_%__kont155371155372%_
                 (lambda (_%$%g125796126433%_
                          _%$%g125797126435%_
                          _%$%g125798126436%_
                          _%$%g125799126437%_
                          _%$%g125800126438%_
                          _%$%g125801126439%_)
                   (let* ((_%$%g126470126478%_
                           (lambda (_%$%g126471126474%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g126471126474%_)))
                          (_%$%g126469126505%_
                           (lambda (_%$%g126471126482%_)
                             (cons (gx#datum->syntax '#f 'begin-annotation)
                                   (cons (gx#datum->syntax '#f '@loop)
                                         (cons (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'letrec)
                                                           (cons (cons (cons _%$%g125801126439%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     (cons _%$%g126471126482%_ '()))
                               '())
                         (cons _%$%g125801126439%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (foldr (lambda (_%$%g126496126499%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g126497126502%_)
                      (cons _%$%g126496126499%_ _%$%g126497126502%_))
                    '()
                    _%$%g125799126437%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '())))))
                          (__tmp159809
                           (let _%loop126509%_ ((_%rest126512%_
                                                 (begin
                                                   (gx#syntax-check-splice-targets
                                                    _%$%g125798126436%_
                                                    _%$%g125800126438%_)
                                                   (foldr (lambda (_%$%g126788126794%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g126789126797%_
                           _%$%g126790126799%_)
                    (cons (cons _%$%g126789126797%_
                                (foldr (lambda (_%$%g126791126802%_
                                                _%$%g126792126805%_)
                                         (cons _%$%g126791126802%_
                                               _%$%g126792126805%_))
                                       '()
                                       _%$%g126788126794%_))
                          _%$%g126790126799%_))
                  '()
                  _%$%g125798126436%_
                  _%$%g125800126438%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%formals126514%_ '()))
                             (let* ((_%__stx155320155322%_ _%rest126512%_)
                                    (_%$%g126518126552%_
                                     (lambda ()
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%__stx155320155322%_))))
                               (let ((_%__kont155323155324%_
                                      (lambda (_%$%g126520126770%_
                                               _%$%g126521126772%_)
                                        (let ((__tmp159810
                                               (cons _%$%g126521126772%_
                                                     _%formals126514%_)))
                                          (declare (not safe))
                                          (_%loop126509%_
                                           _%$%g126520126770%_
                                           __tmp159810))))
                                     (_%__kont155325155326%_
                                      (lambda (_%$%g126528126714%_
                                               _%$%g126529126716%_
                                               _%$%g126530126717%_)
                                        (let ((__tmp159811
                                               (cons (cons _%$%g126530126717%_
                                                           (foldr (lambda (_%$%g126734126737%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%$%g126735126740%_)
                            (cons _%$%g126734126737%_ _%$%g126735126740%_))
                          '()
                          _%$%g126529126716%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%formals126514%_)))
                                          (declare (not safe))
                                          (_%loop126509%_
                                           _%$%g126528126714%_
                                           __tmp159811))))
                                     (_%__kont155329155330%_
                                      (lambda (_%$%g126546126559%_)
                                        (let* ((_%$%g126571126588%_
                                                (lambda (_%$%g126572126584%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g126572126584%_)))
                                               (_%$%g126570126655%_
                                                (lambda (_%$%g126572126592%_)
                                                  (if (gx#stx-pair/null?
                                                       _%$%g126572126592%_)
                                                      (let ((_g159812_
                                                             (gx#syntax-split-splice
                                                              _%$%g126572126592%_
                                                              '0)))
                                                        (begin
                                                          (let ((_g159813_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (if (##values? _g159812_)
                             (##values-length _g159812_)
                             1)))
                    (if (not (##fx= _g159813_ 2))
                        (error "Context expects 2 values" _g159813_)))
                  (let ((_%$%target126574126595%_ (##values-ref _g159812_ 0))
                        (_%$%tl126576126598%_ (##values-ref _g159812_ 1)))
                    (if (gx#stx-null? _%$%tl126576126598%_)
                        (letrec ((_%$%loop126577126601%_
                                  (lambda (_%$%hd126575126605%_
                                           _%$%formal126581126608%_)
                                    (if (gx#stx-pair? _%$%hd126575126605%_)
                                        (let ((_%$%e126578126610%_
                                               (gx#syntax-e
                                                _%$%hd126575126605%_)))
                                          (let ((_%$%lp-hd126579126614%_
                                                 (##car _%$%e126578126610%_))
                                                (_%$%lp-tl126580126617%_
                                                 (##cdr _%$%e126578126610%_)))
                                            (let ((__tmp159814
                                                   (cons _%$%lp-hd126579126614%_
                                                         _%$%formal126581126608%_)))
                                              (declare (not safe))
                                              (_%$%loop126577126601%_
                                               _%$%lp-tl126580126617%_
                                               __tmp159814))))
                                        (let ((_%$%formal126582126620%_
                                               (reverse _%$%formal126581126608%_)))
                                          (gx#stx-wrap-source
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  'lambda/c)
                                                 (cons (foldr (lambda (_%$%g126638126643%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g126639126646%_)
                        (cons _%$%g126638126643%_ _%$%g126639126646%_))
                      _%$%g126546126559%_
                      _%$%formal126582126620%_)
               (cons (gx#datum->syntax '#f '=>)
                     (cons _%$%g125797126435%_
                           (foldr (lambda (_%$%g126640126649%_
                                           _%$%g126641126652%_)
                                    (cons _%$%g126640126649%_
                                          _%$%g126641126652%_))
                                  '()
                                  _%$%g125796126433%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (gx#stx-source _%stx125788%_)))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop126577126601%_
                             _%$%target126574126595%_
                             '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g126571126588%_ _%$%g126572126592%_))))))
              (let ()
                (declare (not safe))
                (_%$%g126571126588%_ _%$%g126572126592%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (__tmp159815
                                                (reverse! _%formals126514%_)))
                                          (declare (not safe))
                                          (_%$%g126570126655%_ __tmp159815)))))
                                 (let* ((_%__match155365155366%_
                                         (lambda (_%$%e126531126666%_
                                                  _%$%hd126532126670%_
                                                  _%$%tl126533126673%_
                                                  _%$%e126534126676%_
                                                  _%$%hd126535126680%_
                                                  _%$%tl126536126683%_
                                                  _%__splice155327155328%_
                                                  _%$%target126537126686%_
                                                  _%$%tl126539126689%_)
                                           (letrec ((_%$%loop126540126692%_
                                                     (lambda (_%$%hd126538126696%_
                                                              _%$%contract126544126699%_)
                                                       (if (gx#stx-pair?
                                                            _%$%hd126538126696%_)
                                                           (let ((_%$%e126541126701%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%hd126538126696%_)))
                     (let ((_%$%lp-tl126543126708%_
                            (##cdr _%$%e126541126701%_))
                           (_%$%lp-hd126542126705%_
                            (##car _%$%e126541126701%_)))
                       (let ((__tmp159816
                              (cons _%$%lp-hd126542126705%_
                                    _%$%contract126544126699%_)))
                         (declare (not safe))
                         (_%$%loop126540126692%_
                          _%$%lp-tl126543126708%_
                          __tmp159816))))
                   (let ((_%$%contract126545126711%_
                          (reverse _%$%contract126544126699%_)))
                     (_%__kont155325155326%_
                      _%$%tl126533126673%_
                      _%$%contract126545126711%_
                      _%$%hd126535126680%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%$%loop126540126692%_
                                                _%$%target126537126686%_
                                                '())))))
                                        (_%__match155357155358%_
                                         (lambda (_%$%e126531126666%_
                                                  _%$%hd126532126670%_
                                                  _%$%tl126533126673%_
                                                  _%$%e126534126676%_
                                                  _%$%hd126535126680%_
                                                  _%$%tl126536126683%_)
                                           (if (gx#stx-pair/null?
                                                _%$%tl126536126683%_)
                                               (let ((_%__splice155327155328%_
                                                      (gx#syntax-split-splice->vector
                                                       _%$%tl126536126683%_
                                                       '0)))
                                                 (let ((_%$%tl126539126689%_
                                                        (##vector-ref
                                                         _%__splice155327155328%_
                                                         '1))
                                                       (_%$%target126537126686%_
                                                        (##vector-ref
                                                         _%__splice155327155328%_
                                                         '0)))
                                                   (if (gx#stx-null?
                                                        _%$%tl126539126689%_)
                                                       (_%__match155365155366%_
                                                        _%$%e126531126666%_
                                                        _%$%hd126532126670%_
                                                        _%$%tl126533126673%_
                                                        _%$%e126534126676%_
                                                        _%$%hd126535126680%_
                                                        _%$%tl126536126683%_
                                                        _%__splice155327155328%_
                                                        _%$%target126537126686%_
                                                        _%$%tl126539126689%_)
                                                       (_%__kont155329155330%_
                                                        _%__stx155320155322%_))))
                                               (_%__kont155329155330%_
                                                _%__stx155320155322%_))))
                                        (_%__match155345155346%_
                                         (lambda (_%$%e126522126750%_
                                                  _%$%hd126523126754%_
                                                  _%$%tl126524126757%_
                                                  _%$%e126525126760%_
                                                  _%$%hd126526126764%_
                                                  _%$%tl126527126767%_)
                                           (let ((_%$%g126520126770%_
                                                  _%$%tl126524126757%_)
                                                 (_%$%g126521126772%_
                                                  _%$%hd126526126764%_))
                                             (if (gx#identifier?
                                                  _%$%g126521126772%_)
                                                 (_%__kont155323155324%_
                                                  _%$%g126520126770%_
                                                  _%$%g126521126772%_)
                                                 (_%__match155357155358%_
                                                  _%$%e126522126750%_
                                                  _%$%hd126523126754%_
                                                  _%$%tl126524126757%_
                                                  _%$%e126525126760%_
                                                  _%$%hd126526126764%_
                                                  _%$%tl126527126767%_))))))
                                   (if (gx#stx-pair? _%__stx155320155322%_)
                                       (let ((_%$%e126522126750%_
                                              (gx#syntax-e
                                               _%__stx155320155322%_)))
                                         (let ((_%$%tl126524126757%_
                                                (##cdr _%$%e126522126750%_))
                                               (_%$%hd126523126754%_
                                                (##car _%$%e126522126750%_)))
                                           (if (gx#stx-pair?
                                                _%$%hd126523126754%_)
                                               (let ((_%$%e126525126760%_
                                                      (gx#syntax-e
                                                       _%$%hd126523126754%_)))
                                                 (let ((_%$%tl126527126767%_
                                                        (##cdr _%$%e126525126760%_))
                                                       (_%$%hd126526126764%_
                                                        (##car _%$%e126525126760%_)))
                                                   (if (gx#stx-null?
                                                        _%$%tl126527126767%_)
                                                       (_%__match155345155346%_
                                                        _%$%e126522126750%_
                                                        _%$%hd126523126754%_
                                                        _%$%tl126524126757%_
                                                        _%$%e126525126760%_
                                                        _%$%hd126526126764%_
                                                        _%$%tl126527126767%_)
                                                       (_%__match155357155358%_
                                                        _%$%e126522126750%_
                                                        _%$%hd126523126754%_
                                                        _%$%tl126524126757%_
                                                        _%$%e126525126760%_
                                                        _%$%hd126526126764%_
                                                        _%$%tl126527126767%_))))
                                               (_%__kont155329155330%_
                                                _%__stx155320155322%_))))
                                       (_%__kont155329155330%_
                                        _%__stx155320155322%_))))))))
                     (declare (not safe))
                     (_%$%g126469126505%_ __tmp159809))))
                (_%__kont155377155378%_
                 (lambda (_%$%g125854126185%_
                          _%$%g125855126187%_
                          _%$%g125856126188%_
                          _%$%g125857126189%_
                          _%$%g125858126190%_)
                   (cons (gx#datum->syntax '#f 'let/c)
                         (cons _%$%g125858126190%_
                               (cons (begin
                                       (gx#syntax-check-splice-targets
                                        _%$%g125855126187%_
                                        _%$%g125856126188%_
                                        _%$%g125857126189%_)
                                       (foldr (lambda (_%$%g126237126246%_
                                                       _%$%g126238126249%_
                                                       _%$%g126239126251%_
                                                       _%$%g126240126253%_)
                                                (cons (cons _%$%g126239126251%_
                                                            (cons _%$%g126238126249%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (foldr (lambda (_%$%g126241126256%_
                                          _%$%g126242126259%_)
                                   (cons _%$%g126241126256%_
                                         _%$%g126242126259%_))
                                 '()
                                 _%$%g126237126246%_)))
              _%$%g126240126253%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()
                                              _%$%g125855126187%_
                                              _%$%g125856126188%_
                                              _%$%g125857126189%_))
                                     (cons (gx#datum->syntax '#f '=>)
                                           (cons '#f
                                                 (foldr (lambda (_%$%g126243126262%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g126244126265%_)
                  (cons _%$%g126243126262%_ _%$%g126244126265%_))
                '()
                _%$%g125854126185%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                (_%__kont155383155384%_
                 (lambda (_%$%g125905126007%_
                          _%$%g125906126009%_
                          _%$%g125907126010%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons _%$%g125907126010%_
                               (cons _%$%g125906126009%_
                                     (foldr (lambda (_%$%g126031126034%_
                                                     _%$%g126032126037%_)
                                              (cons _%$%g126031126034%_
                                                    _%$%g126032126037%_))
                                            '()
                                            _%$%g125905126007%_))))))
                (_%__kont155387155388%_
                 (lambda ()
                   (|gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
                    _%stx125788%_
                    (gx#datum->syntax '#f 'let-values)))))
            (let* ((_%__match155467155468%_
                    (lambda (_%$%e125908125949%_
                             _%$%hd125909125953%_
                             _%$%tl125910125956%_
                             _%$%e125911125959%_
                             _%$%hd125912125963%_
                             _%$%tl125913125966%_
                             _%$%e125914125969%_
                             _%$%hd125915125973%_
                             _%$%tl125916125976%_
                             _%__splice155385155386%_
                             _%$%target125917125979%_
                             _%$%tl125919125982%_)
                      (letrec ((_%$%loop125920125985%_
                                (lambda (_%$%hd125918125989%_
                                         _%$%body125924125992%_)
                                  (if (gx#stx-pair? _%$%hd125918125989%_)
                                      (let ((_%$%e125921125994%_
                                             (gx#syntax-e
                                              _%$%hd125918125989%_)))
                                        (let ((_%$%lp-tl125923126001%_
                                               (##cdr _%$%e125921125994%_))
                                              (_%$%lp-hd125922125998%_
                                               (##car _%$%e125921125994%_)))
                                          (let ((__tmp159817
                                                 (cons _%$%lp-hd125922125998%_
                                                       _%$%body125924125992%_)))
                                            (declare (not safe))
                                            (_%$%loop125920125985%_
                                             _%$%lp-tl125923126001%_
                                             __tmp159817))))
                                      (let ((_%$%body125925126004%_
                                             (reverse _%$%body125924125992%_)))
                                        (let ((_%$%g125905126007%_
                                               _%$%body125925126004%_)
                                              (_%$%g125906126009%_
                                               _%$%hd125915125973%_)
                                              (_%$%g125907126010%_
                                               _%$%hd125912125963%_))
                                          (if (gx#identifier?
                                               _%$%g125907126010%_)
                                              (_%__kont155383155384%_
                                               _%$%g125905126007%_
                                               _%$%g125906126009%_
                                               _%$%g125907126010%_)
                                              (_%__kont155387155388%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop125920125985%_
                           _%$%target125917125979%_
                           '())))))
                   (_%__match155459155460%_
                    (lambda (_%$%e125908125949%_
                             _%$%hd125909125953%_
                             _%$%tl125910125956%_
                             _%$%e125911125959%_
                             _%$%hd125912125963%_
                             _%$%tl125913125966%_
                             _%$%e125914125969%_
                             _%$%hd125915125973%_
                             _%$%tl125916125976%_)
                      (if (gx#stx-pair/null? _%$%tl125916125976%_)
                          (let ((_%__splice155385155386%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl125916125976%_
                                  '0)))
                            (let ((_%$%tl125919125982%_
                                   (##vector-ref _%__splice155385155386%_ '1))
                                  (_%$%target125917125979%_
                                   (##vector-ref _%__splice155385155386%_ '0)))
                              (if (gx#stx-null? _%$%tl125919125982%_)
                                  (_%__match155467155468%_
                                   _%$%e125908125949%_
                                   _%$%hd125909125953%_
                                   _%$%tl125910125956%_
                                   _%$%e125911125959%_
                                   _%$%hd125912125963%_
                                   _%$%tl125913125966%_
                                   _%$%e125914125969%_
                                   _%$%hd125915125973%_
                                   _%$%tl125916125976%_
                                   _%__splice155385155386%_
                                   _%$%target125917125979%_
                                   _%$%tl125919125982%_)
                                  (_%__kont155387155388%_))))
                          (_%__kont155387155388%_))))
                   (_%$%g125792126040%_
                    (lambda ()
                      (let ((_%$%e125908125949%_
                             (gx#syntax-e _%__stx155368155370%_)))
                        (let ((_%$%tl125910125956%_
                               (##cdr _%$%e125908125949%_))
                              (_%$%hd125909125953%_
                               (##car _%$%e125908125949%_)))
                          (if (gx#stx-pair? _%$%tl125910125956%_)
                              (let ((_%$%e125911125959%_
                                     (gx#syntax-e _%$%tl125910125956%_)))
                                (let ((_%$%tl125913125966%_
                                       (##cdr _%$%e125911125959%_))
                                      (_%$%hd125912125963%_
                                       (##car _%$%e125911125959%_)))
                                  (if (gx#stx-pair? _%$%tl125913125966%_)
                                      (let ((_%$%e125914125969%_
                                             (gx#syntax-e
                                              _%$%tl125913125966%_)))
                                        (let ((_%$%tl125916125976%_
                                               (##cdr _%$%e125914125969%_))
                                              (_%$%hd125915125973%_
                                               (##car _%$%e125914125969%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl125916125976%_)
                                              (let ((_%__splice155385155386%_
                                                     (gx#syntax-split-splice->vector
                                                      _%$%tl125916125976%_
                                                      '0)))
                                                (let ((_%$%tl125919125982%_
                                                       (##vector-ref
                                                        _%__splice155385155386%_
                                                        '1))
                                                      (_%$%target125917125979%_
                                                       (##vector-ref
                                                        _%__splice155385155386%_
                                                        '0)))
                                                  (if (gx#stx-null?
                                                       _%$%tl125919125982%_)
                                                      (_%__match155467155468%_
                                                       _%$%e125908125949%_
                                                       _%$%hd125909125953%_
                                                       _%$%tl125910125956%_
                                                       _%$%e125911125959%_
                                                       _%$%hd125912125963%_
                                                       _%$%tl125913125966%_
                                                       _%$%e125914125969%_
                                                       _%$%hd125915125973%_
                                                       _%$%tl125916125976%_
                                                       _%__splice155385155386%_
                                                       _%$%target125917125979%_
                                                       _%$%tl125919125982%_)
                                                      (_%__kont155387155388%_))))
                                              (_%__kont155387155388%_))))
                                      (_%__kont155387155388%_))))
                              (_%__kont155387155388%_))))))
                   (_%__match155441155442%_
                    (lambda (_%$%e125859126047%_
                             _%$%hd125860126051%_
                             _%$%tl125861126054%_
                             _%$%e125862126057%_
                             _%$%hd125863126061%_
                             _%$%tl125864126064%_
                             _%$%e125865126067%_
                             _%$%hd125866126071%_
                             _%$%tl125867126074%_
                             _%__splice155379155380%_
                             _%$%target125868126077%_
                             _%$%tl125870126080%_)
                      (letrec ((_%$%loop125871126083%_
                                (lambda (_%$%hd125869126087%_
                                         _%$%contract125875126090%_
                                         _%$%init125876126091%_
                                         _%$%var125877126092%_)
                                  (if (gx#stx-pair? _%$%hd125869126087%_)
                                      (let ((_%$%e125872126094%_
                                             (gx#syntax-e
                                              _%$%hd125869126087%_)))
                                        (let ((_%$%lp-tl125874126101%_
                                               (##cdr _%$%e125872126094%_))
                                              (_%$%lp-hd125873126098%_
                                               (##car _%$%e125872126094%_)))
                                          (if (gx#stx-pair?
                                               _%$%lp-hd125873126098%_)
                                              (let ((_%$%e125881126104%_
                                                     (gx#syntax-e
                                                      _%$%lp-hd125873126098%_)))
                                                (let ((_%$%tl125883126111%_
                                                       (##cdr _%$%e125881126104%_))
                                                      (_%$%hd125882126108%_
                                                       (##car _%$%e125881126104%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl125883126111%_)
                                                      (let ((_%$%e125884126114%_
                                                             (gx#syntax-e
                                                              _%$%tl125883126111%_)))
                                                        (let ((_%$%tl125886126121%_
                                                               (##cdr _%$%e125884126114%_))
                                                              (_%$%hd125885126118%_
                                                               (##car _%$%e125884126114%_)))
                                                          (if (gx#stx-pair/null?
                                                               _%$%tl125886126121%_)
                                                              (let ((_g159818_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-split-splice _%$%tl125886126121%_ '0)))
                        (begin
                          (let ((_g159819_
                                 (if (##values? _g159818_)
                                     (##values-length _g159818_)
                                     1)))
                            (if (not (##fx= _g159819_ 2))
                                (error "Context expects 2 values" _g159819_)))
                          (let ((_%$%target125887126124%_
                                 (##values-ref _g159818_ 0))
                                (_%$%tl125889126127%_
                                 (##values-ref _g159818_ 1)))
                            (if (gx#stx-null? _%$%tl125889126127%_)
                                (letrec ((_%$%loop125890126130%_
                                          (lambda (_%$%hd125888126134%_
                                                   _%$%contract125894126137%_)
                                            (if (gx#stx-pair?
                                                 _%$%hd125888126134%_)
                                                (let ((_%$%e125891126139%_
                                                       (gx#syntax-e
                                                        _%$%hd125888126134%_)))
                                                  (let ((_%$%lp-hd125892126143%_
                                                         (##car _%$%e125891126139%_))
                                                        (_%$%lp-tl125893126146%_
                                                         (##cdr _%$%e125891126139%_)))
                                                    (let ((__tmp159820
                                                           (cons _%$%lp-hd125892126143%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%contract125894126137%_)))
              (declare (not safe))
              (_%$%loop125890126130%_ _%$%lp-tl125893126146%_ __tmp159820))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%contract125895126149%_
                                                       (reverse _%$%contract125894126137%_)))
                                                  (let ((__tmp159823
                                                         (cons _%$%contract125895126149%_
                                                               _%$%contract125875126090%_))
                                                        (__tmp159822
                                                         (cons _%$%hd125885126118%_
                                                               _%$%init125876126091%_))
                                                        (__tmp159821
                                                         (cons _%$%hd125882126108%_
                                                               _%$%var125877126092%_)))
                                                    (declare (not safe))
                                                    (_%$%loop125871126083%_
                                                     _%$%lp-tl125874126101%_
                                                     __tmp159823
                                                     __tmp159822
                                                     __tmp159821)))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop125890126130%_
                                     _%$%target125887126124%_
                                     '())))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g125792126040%_))))))
                      (_%__match155459155460%_
                       _%$%e125859126047%_
                       _%$%hd125860126051%_
                       _%$%tl125861126054%_
                       _%$%e125862126057%_
                       _%$%hd125863126061%_
                       _%$%tl125864126064%_
                       _%$%e125865126067%_
                       _%$%hd125866126071%_
                       _%$%tl125867126074%_))))
              (_%__match155459155460%_
               _%$%e125859126047%_
               _%$%hd125860126051%_
               _%$%tl125861126054%_
               _%$%e125862126057%_
               _%$%hd125863126061%_
               _%$%tl125864126064%_
               _%$%e125865126067%_
               _%$%hd125866126071%_
               _%$%tl125867126074%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__match155459155460%_
                                               _%$%e125859126047%_
                                               _%$%hd125860126051%_
                                               _%$%tl125861126054%_
                                               _%$%e125862126057%_
                                               _%$%hd125863126061%_
                                               _%$%tl125864126064%_
                                               _%$%e125865126067%_
                                               _%$%hd125866126071%_
                                               _%$%tl125867126074%_))))
                                      (let ((_%$%var125880126155%_
                                             (reverse _%$%var125877126092%_))
                                            (_%$%init125879126154%_
                                             (reverse _%$%init125876126091%_))
                                            (_%$%contract125878126152%_
                                             (reverse _%$%contract125875126090%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl125867126074%_)
                                            (let ((_%__splice155381155382%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl125867126074%_
                                                    '0)))
                                              (let ((_%$%tl125898126160%_
                                                     (##vector-ref
                                                      _%__splice155381155382%_
                                                      '1))
                                                    (_%$%target125896126157%_
                                                     (##vector-ref
                                                      _%__splice155381155382%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl125898126160%_)
                                                    (letrec ((_%$%loop125899126163%_
                                                              (lambda (_%$%hd125897126167%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%body125903126170%_)
                        (if (gx#stx-pair? _%$%hd125897126167%_)
                            (let ((_%$%e125900126172%_
                                   (gx#syntax-e _%$%hd125897126167%_)))
                              (let ((_%$%lp-tl125902126179%_
                                     (##cdr _%$%e125900126172%_))
                                    (_%$%lp-hd125901126176%_
                                     (##car _%$%e125900126172%_)))
                                (let ((__tmp159824
                                       (cons _%$%lp-hd125901126176%_
                                             _%$%body125903126170%_)))
                                  (declare (not safe))
                                  (_%$%loop125899126163%_
                                   _%$%lp-tl125902126179%_
                                   __tmp159824))))
                            (let ((_%$%body125904126182%_
                                   (reverse _%$%body125903126170%_)))
                              (let ((_%$%g125854126185%_
                                     _%$%body125904126182%_)
                                    (_%$%g125855126187%_
                                     _%$%contract125878126152%_)
                                    (_%$%g125856126188%_
                                     _%$%init125879126154%_)
                                    (_%$%g125857126189%_ _%$%var125880126155%_)
                                    (_%$%g125858126190%_ _%$%hd125863126061%_))
                                (if (and (gx#identifier? _%$%g125858126190%_)
                                         (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                                          (begin
                                            (gx#syntax-check-splice-targets
                                             _%$%g125855126187%_
                                             _%$%g125856126188%_
                                             _%$%g125857126189%_)
                                            (foldr (lambda (_%$%g126215126222%_
                                                            _%$%g126216126225%_
                                                            _%$%g126217126227%_
                                                            _%$%g126218126229%_)
                                                     (cons (cons _%$%g126217126227%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g126216126225%_
                               (foldr (lambda (_%$%g126219126232%_
                                               _%$%g126220126235%_)
                                        (cons _%$%g126219126232%_
                                              _%$%g126220126235%_))
                                      '()
                                      _%$%g126215126222%_)))
                   _%$%g126218126229%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '()
                                                   _%$%g125855126187%_
                                                   _%$%g125856126188%_
                                                   _%$%g125857126189%_))))
                                    (_%__kont155377155378%_
                                     _%$%g125854126185%_
                                     _%$%g125855126187%_
                                     _%$%g125856126188%_
                                     _%$%g125857126189%_
                                     _%$%g125858126190%_)
                                    (_%__match155467155468%_
                                     _%$%e125859126047%_
                                     _%$%hd125860126051%_
                                     _%$%tl125861126054%_
                                     _%$%e125862126057%_
                                     _%$%hd125863126061%_
                                     _%$%tl125864126064%_
                                     _%$%e125865126067%_
                                     _%$%hd125866126071%_
                                     _%$%tl125867126074%_
                                     _%__splice155381155382%_
                                     _%$%target125896126157%_
                                     _%$%tl125898126160%_))))))))
              (let ()
                (declare (not safe))
                (_%$%loop125899126163%_ _%$%target125896126157%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont155387155388%_))))
                                            (_%__kont155387155388%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop125871126083%_
                           _%$%target125868126077%_
                           '()
                           '()
                           '())))))
                   (_%$%g125791126268%_
                    (lambda ()
                      (let ((_%$%e125859126047%_
                             (gx#syntax-e _%__stx155368155370%_)))
                        (let ((_%$%tl125861126054%_
                               (##cdr _%$%e125859126047%_))
                              (_%$%hd125860126051%_
                               (##car _%$%e125859126047%_)))
                          (if (gx#stx-pair? _%$%tl125861126054%_)
                              (let ((_%$%e125862126057%_
                                     (gx#syntax-e _%$%tl125861126054%_)))
                                (let ((_%$%tl125864126064%_
                                       (##cdr _%$%e125862126057%_))
                                      (_%$%hd125863126061%_
                                       (##car _%$%e125862126057%_)))
                                  (if (gx#stx-pair? _%$%tl125864126064%_)
                                      (let ((_%$%e125865126067%_
                                             (gx#syntax-e
                                              _%$%tl125864126064%_)))
                                        (let ((_%$%tl125867126074%_
                                               (##cdr _%$%e125865126067%_))
                                              (_%$%hd125866126071%_
                                               (##car _%$%e125865126067%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%hd125866126071%_)
                                              (let ((_%__splice155379155380%_
                                                     (gx#syntax-split-splice->vector
                                                      _%$%hd125866126071%_
                                                      '0)))
                                                (let ((_%$%tl125870126080%_
                                                       (##vector-ref
                                                        _%__splice155379155380%_
                                                        '1))
                                                      (_%$%target125868126077%_
                                                       (##vector-ref
                                                        _%__splice155379155380%_
                                                        '0)))
                                                  (if (gx#stx-null?
                                                       _%$%tl125870126080%_)
                                                      (_%__match155441155442%_
                                                       _%$%e125859126047%_
                                                       _%$%hd125860126051%_
                                                       _%$%tl125861126054%_
                                                       _%$%e125862126057%_
                                                       _%$%hd125863126061%_
                                                       _%$%tl125864126064%_
                                                       _%$%e125865126067%_
                                                       _%$%hd125866126071%_
                                                       _%$%tl125867126074%_
                                                       _%__splice155379155380%_
                                                       _%$%target125868126077%_
                                                       _%$%tl125870126080%_)
                                                      (_%__match155459155460%_
                                                       _%$%e125859126047%_
                                                       _%$%hd125860126051%_
                                                       _%$%tl125861126054%_
                                                       _%$%e125862126057%_
                                                       _%$%hd125863126061%_
                                                       _%$%tl125864126064%_
                                                       _%$%e125865126067%_
                                                       _%$%hd125866126071%_
                                                       _%$%tl125867126074%_))))
                                              (_%__match155459155460%_
                                               _%$%e125859126047%_
                                               _%$%hd125860126051%_
                                               _%$%tl125861126054%_
                                               _%$%e125862126057%_
                                               _%$%hd125863126061%_
                                               _%$%tl125864126064%_
                                               _%$%e125865126067%_
                                               _%$%hd125866126071%_
                                               _%$%tl125867126074%_))))
                                      (_%__kont155387155388%_))))
                              (_%__kont155387155388%_))))))
                   (_%__match155415155416%_
                    (lambda (_%$%e125802126275%_
                             _%$%hd125803126279%_
                             _%$%tl125804126282%_
                             _%$%e125805126285%_
                             _%$%hd125806126289%_
                             _%$%tl125807126292%_
                             _%$%e125808126295%_
                             _%$%hd125809126299%_
                             _%$%tl125810126302%_
                             _%__splice155373155374%_
                             _%$%target125811126305%_
                             _%$%tl125813126308%_)
                      (letrec ((_%$%loop125814126311%_
                                (lambda (_%$%hd125812126315%_
                                         _%$%contract125818126318%_
                                         _%$%init125819126319%_
                                         _%$%var125820126320%_)
                                  (if (gx#stx-pair? _%$%hd125812126315%_)
                                      (let ((_%$%e125815126322%_
                                             (gx#syntax-e
                                              _%$%hd125812126315%_)))
                                        (let ((_%$%lp-tl125817126329%_
                                               (##cdr _%$%e125815126322%_))
                                              (_%$%lp-hd125816126326%_
                                               (##car _%$%e125815126322%_)))
                                          (if (gx#stx-pair?
                                               _%$%lp-hd125816126326%_)
                                              (let ((_%$%e125824126332%_
                                                     (gx#syntax-e
                                                      _%$%lp-hd125816126326%_)))
                                                (let ((_%$%tl125826126339%_
                                                       (##cdr _%$%e125824126332%_))
                                                      (_%$%hd125825126336%_
                                                       (##car _%$%e125824126332%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl125826126339%_)
                                                      (let ((_%$%e125827126342%_
                                                             (gx#syntax-e
                                                              _%$%tl125826126339%_)))
                                                        (let ((_%$%tl125829126349%_
                                                               (##cdr _%$%e125827126342%_))
                                                              (_%$%hd125828126346%_
                                                               (##car _%$%e125827126342%_)))
                                                          (if (gx#stx-pair/null?
                                                               _%$%tl125829126349%_)
                                                              (let ((_g159825_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-split-splice _%$%tl125829126349%_ '0)))
                        (begin
                          (let ((_g159826_
                                 (if (##values? _g159825_)
                                     (##values-length _g159825_)
                                     1)))
                            (if (not (##fx= _g159826_ 2))
                                (error "Context expects 2 values" _g159826_)))
                          (let ((_%$%target125830126352%_
                                 (##values-ref _g159825_ 0))
                                (_%$%tl125832126355%_
                                 (##values-ref _g159825_ 1)))
                            (if (gx#stx-null? _%$%tl125832126355%_)
                                (letrec ((_%$%loop125833126358%_
                                          (lambda (_%$%hd125831126362%_
                                                   _%$%contract125837126365%_)
                                            (if (gx#stx-pair?
                                                 _%$%hd125831126362%_)
                                                (let ((_%$%e125834126367%_
                                                       (gx#syntax-e
                                                        _%$%hd125831126362%_)))
                                                  (let ((_%$%lp-hd125835126371%_
                                                         (##car _%$%e125834126367%_))
                                                        (_%$%lp-tl125836126374%_
                                                         (##cdr _%$%e125834126367%_)))
                                                    (let ((__tmp159827
                                                           (cons _%$%lp-hd125835126371%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%contract125837126365%_)))
              (declare (not safe))
              (_%$%loop125833126358%_ _%$%lp-tl125836126374%_ __tmp159827))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%contract125838126377%_
                                                       (reverse _%$%contract125837126365%_)))
                                                  (let ((__tmp159830
                                                         (cons _%$%contract125838126377%_
                                                               _%$%contract125818126318%_))
                                                        (__tmp159829
                                                         (cons _%$%hd125828126346%_
                                                               _%$%init125819126319%_))
                                                        (__tmp159828
                                                         (cons _%$%hd125825126336%_
                                                               _%$%var125820126320%_)))
                                                    (declare (not safe))
                                                    (_%$%loop125814126311%_
                                                     _%$%lp-tl125817126329%_
                                                     __tmp159830
                                                     __tmp159829
                                                     __tmp159828)))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop125833126358%_
                                     _%$%target125830126352%_
                                     '())))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g125791126268%_))))))
                      (_%__match155441155442%_
                       _%$%e125802126275%_
                       _%$%hd125803126279%_
                       _%$%tl125804126282%_
                       _%$%e125805126285%_
                       _%$%hd125806126289%_
                       _%$%tl125807126292%_
                       _%$%e125808126295%_
                       _%$%hd125809126299%_
                       _%$%tl125810126302%_
                       _%__splice155373155374%_
                       _%$%target125811126305%_
                       _%$%tl125813126308%_))))
              (_%__match155441155442%_
               _%$%e125802126275%_
               _%$%hd125803126279%_
               _%$%tl125804126282%_
               _%$%e125805126285%_
               _%$%hd125806126289%_
               _%$%tl125807126292%_
               _%$%e125808126295%_
               _%$%hd125809126299%_
               _%$%tl125810126302%_
               _%__splice155373155374%_
               _%$%target125811126305%_
               _%$%tl125813126308%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__match155441155442%_
                                               _%$%e125802126275%_
                                               _%$%hd125803126279%_
                                               _%$%tl125804126282%_
                                               _%$%e125805126285%_
                                               _%$%hd125806126289%_
                                               _%$%tl125807126292%_
                                               _%$%e125808126295%_
                                               _%$%hd125809126299%_
                                               _%$%tl125810126302%_
                                               _%__splice155373155374%_
                                               _%$%target125811126305%_
                                               _%$%tl125813126308%_))))
                                      (let ((_%$%var125823126383%_
                                             (reverse _%$%var125820126320%_))
                                            (_%$%init125822126382%_
                                             (reverse _%$%init125819126319%_))
                                            (_%$%contract125821126380%_
                                             (reverse _%$%contract125818126318%_)))
                                        (if (gx#stx-pair? _%$%tl125810126302%_)
                                            (let ((_%$%e125839126385%_
                                                   (gx#syntax-e
                                                    _%$%tl125810126302%_)))
                                              (let ((_%$%tl125841126392%_
                                                     (##cdr _%$%e125839126385%_))
                                                    (_%$%hd125840126389%_
                                                     (##car _%$%e125839126385%_)))
                                                (if (gx#identifier?
                                                     _%$%hd125840126389%_)
                                                    (if (gx#free-identifier=?
                                                         |gerbil/core/contract~TypedDefinitions[1]#_g159831_|
                                                         _%$%hd125840126389%_)
                                                        (if (gx#stx-pair?
                                                             _%$%tl125841126392%_)
                                                            (let ((_%$%e125842126395%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl125841126392%_)))
                      (let ((_%$%tl125844126402%_ (##cdr _%$%e125842126395%_))
                            (_%$%hd125843126399%_ (##car _%$%e125842126395%_)))
                        (if (gx#stx-pair/null? _%$%tl125844126402%_)
                            (let ((_%__splice155375155376%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl125844126402%_
                                    '0)))
                              (let ((_%$%tl125847126408%_
                                     (##vector-ref
                                      _%__splice155375155376%_
                                      '1))
                                    (_%$%target125845126405%_
                                     (##vector-ref
                                      _%__splice155375155376%_
                                      '0)))
                                (if (gx#stx-null? _%$%tl125847126408%_)
                                    (letrec ((_%$%loop125848126411%_
                                              (lambda (_%$%hd125846126415%_
                                                       _%$%body125852126418%_)
                                                (if (gx#stx-pair?
                                                     _%$%hd125846126415%_)
                                                    (let ((_%$%e125849126420%_
                                                           (gx#syntax-e
                                                            _%$%hd125846126415%_)))
                                                      (let ((_%$%lp-tl125851126427%_
                                                             (##cdr _%$%e125849126420%_))
                                                            (_%$%lp-hd125850126424%_
                                                             (##car _%$%e125849126420%_)))
                                                        (let ((__tmp159832
                                                               (cons _%$%lp-hd125850126424%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%body125852126418%_)))
                  (declare (not safe))
                  (_%$%loop125848126411%_
                   _%$%lp-tl125851126427%_
                   __tmp159832))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%body125853126430%_
                                                           (reverse _%$%body125852126418%_)))
                                                      (let ((_%$%g125796126433%_
                                                             _%$%body125853126430%_)
                                                            (_%$%g125797126435%_
                                                             _%$%hd125843126399%_)
                                                            (_%$%g125798126436%_
                                                             _%$%contract125821126380%_)
                                                            (_%$%g125799126437%_
                                                             _%$%init125822126382%_)
                                                            (_%$%g125800126438%_
                                                             _%$%var125823126383%_)
                                                            (_%$%g125801126439%_
                                                             _%$%hd125806126289%_))
                                                        (if (gx#identifier?
                                                             _%$%g125801126439%_)
                                                            (_%__kont155371155372%_
                                                             _%$%g125796126433%_
                                                             _%$%g125797126435%_
                                                             _%$%g125798126436%_
                                                             _%$%g125799126437%_
                                                             _%$%g125800126438%_
                                                             _%$%g125801126439%_)
                                                            (_%__match155441155442%_
                                                             _%$%e125802126275%_
                                                             _%$%hd125803126279%_
                                                             _%$%tl125804126282%_
                                                             _%$%e125805126285%_
                                                             _%$%hd125806126289%_
                                                             _%$%tl125807126292%_
                                                             _%$%e125808126295%_
                                                             _%$%hd125809126299%_
                                                             _%$%tl125810126302%_
                                                             _%__splice155373155374%_
                                                             _%$%target125811126305%_
                                                             _%$%tl125813126308%_))))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%loop125848126411%_
                                         _%$%target125845126405%_
                                         '())))
                                    (_%__match155441155442%_
                                     _%$%e125802126275%_
                                     _%$%hd125803126279%_
                                     _%$%tl125804126282%_
                                     _%$%e125805126285%_
                                     _%$%hd125806126289%_
                                     _%$%tl125807126292%_
                                     _%$%e125808126295%_
                                     _%$%hd125809126299%_
                                     _%$%tl125810126302%_
                                     _%__splice155373155374%_
                                     _%$%target125811126305%_
                                     _%$%tl125813126308%_))))
                            (_%__match155441155442%_
                             _%$%e125802126275%_
                             _%$%hd125803126279%_
                             _%$%tl125804126282%_
                             _%$%e125805126285%_
                             _%$%hd125806126289%_
                             _%$%tl125807126292%_
                             _%$%e125808126295%_
                             _%$%hd125809126299%_
                             _%$%tl125810126302%_
                             _%__splice155373155374%_
                             _%$%target125811126305%_
                             _%$%tl125813126308%_))))
                    (_%__match155441155442%_
                     _%$%e125802126275%_
                     _%$%hd125803126279%_
                     _%$%tl125804126282%_
                     _%$%e125805126285%_
                     _%$%hd125806126289%_
                     _%$%tl125807126292%_
                     _%$%e125808126295%_
                     _%$%hd125809126299%_
                     _%$%tl125810126302%_
                     _%__splice155373155374%_
                     _%$%target125811126305%_
                     _%$%tl125813126308%_))
                (_%__match155441155442%_
                 _%$%e125802126275%_
                 _%$%hd125803126279%_
                 _%$%tl125804126282%_
                 _%$%e125805126285%_
                 _%$%hd125806126289%_
                 _%$%tl125807126292%_
                 _%$%e125808126295%_
                 _%$%hd125809126299%_
                 _%$%tl125810126302%_
                 _%__splice155373155374%_
                 _%$%target125811126305%_
                 _%$%tl125813126308%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match155441155442%_
                                                     _%$%e125802126275%_
                                                     _%$%hd125803126279%_
                                                     _%$%tl125804126282%_
                                                     _%$%e125805126285%_
                                                     _%$%hd125806126289%_
                                                     _%$%tl125807126292%_
                                                     _%$%e125808126295%_
                                                     _%$%hd125809126299%_
                                                     _%$%tl125810126302%_
                                                     _%__splice155373155374%_
                                                     _%$%target125811126305%_
                                                     _%$%tl125813126308%_))))
                                            (_%__match155441155442%_
                                             _%$%e125802126275%_
                                             _%$%hd125803126279%_
                                             _%$%tl125804126282%_
                                             _%$%e125805126285%_
                                             _%$%hd125806126289%_
                                             _%$%tl125807126292%_
                                             _%$%e125808126295%_
                                             _%$%hd125809126299%_
                                             _%$%tl125810126302%_
                                             _%__splice155373155374%_
                                             _%$%target125811126305%_
                                             _%$%tl125813126308%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop125814126311%_
                           _%$%target125811126305%_
                           '()
                           '()
                           '()))))))
              (if (gx#stx-pair? _%__stx155368155370%_)
                  (let ((_%$%e125802126275%_
                         (gx#syntax-e _%__stx155368155370%_)))
                    (let ((_%$%tl125804126282%_ (##cdr _%$%e125802126275%_))
                          (_%$%hd125803126279%_ (##car _%$%e125802126275%_)))
                      (if (gx#stx-pair? _%$%tl125804126282%_)
                          (let ((_%$%e125805126285%_
                                 (gx#syntax-e _%$%tl125804126282%_)))
                            (let ((_%$%tl125807126292%_
                                   (##cdr _%$%e125805126285%_))
                                  (_%$%hd125806126289%_
                                   (##car _%$%e125805126285%_)))
                              (if (gx#stx-pair? _%$%tl125807126292%_)
                                  (let ((_%$%e125808126295%_
                                         (gx#syntax-e _%$%tl125807126292%_)))
                                    (let ((_%$%tl125810126302%_
                                           (##cdr _%$%e125808126295%_))
                                          (_%$%hd125809126299%_
                                           (##car _%$%e125808126295%_)))
                                      (if (gx#stx-pair/null?
                                           _%$%hd125809126299%_)
                                          (let ((_%__splice155373155374%_
                                                 (gx#syntax-split-splice->vector
                                                  _%$%hd125809126299%_
                                                  '0)))
                                            (let ((_%$%tl125813126308%_
                                                   (##vector-ref
                                                    _%__splice155373155374%_
                                                    '1))
                                                  (_%$%target125811126305%_
                                                   (##vector-ref
                                                    _%__splice155373155374%_
                                                    '0)))
                                              (if (gx#stx-null?
                                                   _%$%tl125813126308%_)
                                                  (_%__match155415155416%_
                                                   _%$%e125802126275%_
                                                   _%$%hd125803126279%_
                                                   _%$%tl125804126282%_
                                                   _%$%e125805126285%_
                                                   _%$%hd125806126289%_
                                                   _%$%tl125807126292%_
                                                   _%$%e125808126295%_
                                                   _%$%hd125809126299%_
                                                   _%$%tl125810126302%_
                                                   _%__splice155373155374%_
                                                   _%$%target125811126305%_
                                                   _%$%tl125813126308%_)
                                                  (_%__match155459155460%_
                                                   _%$%e125802126275%_
                                                   _%$%hd125803126279%_
                                                   _%$%tl125804126282%_
                                                   _%$%e125805126285%_
                                                   _%$%hd125806126289%_
                                                   _%$%tl125807126292%_
                                                   _%$%e125808126295%_
                                                   _%$%hd125809126299%_
                                                   _%$%tl125810126302%_))))
                                          (_%__match155459155460%_
                                           _%$%e125802126275%_
                                           _%$%hd125803126279%_
                                           _%$%tl125804126282%_
                                           _%$%e125805126285%_
                                           _%$%hd125806126289%_
                                           _%$%tl125807126292%_
                                           _%$%e125808126295%_
                                           _%$%hd125809126299%_
                                           _%$%tl125810126302%_))))
                                  (_%__kont155387155388%_))))
                          (_%__kont155387155388%_))))
                  (_%__kont155387155388%_)))))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#let*/c|
      (lambda (_%stx126821%_)
        (let* ((_%__stx155486155488%_ _%stx126821%_)
               (_%$%g126826126894%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx155486155488%_))))
          (let ((_%__kont155489155490%_
                 (lambda (_%$%g126828127142%_
                          _%$%g126829127144%_
                          _%$%g126830127145%_)
                   (|gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
                    _%stx126821%_
                    (gx#datum->syntax '#f 'let-values))))
                (_%__kont155493155494%_
                 (lambda (_%$%g126855127008%_
                          _%$%g126856127010%_
                          _%$%g126857127011%_
                          _%$%g126858127012%_)
                   (cons (gx#datum->syntax '#f 'let/c)
                         (cons (cons (cons _%$%g126858127012%_
                                           _%$%g126857127011%_)
                                     '())
                               (cons (cons (gx#datum->syntax '#f 'let*/c)
                                           (cons (foldr (lambda (_%$%g127040127045%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g127041127048%_)
                  (cons _%$%g127040127045%_ _%$%g127041127048%_))
                '()
                _%$%g126856127010%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (foldr (lambda (_%$%g127042127051%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g127043127054%_)
                  (cons _%$%g127042127051%_ _%$%g127043127054%_))
                '()
                _%$%g126855127008%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont155499155500%_
                 (lambda ()
                   (|gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
                    _%stx126821%_
                    (gx#datum->syntax '#f 'let-values)))))
            (let* ((_%__match155577155578%_
                    (lambda (_%$%e126859126912%_
                             _%$%hd126860126916%_
                             _%$%tl126861126919%_
                             _%$%e126862126922%_
                             _%$%hd126863126926%_
                             _%$%tl126864126929%_
                             _%$%e126865126932%_
                             _%$%hd126866126936%_
                             _%$%tl126867126939%_
                             _%$%e126868126942%_
                             _%$%hd126869126946%_
                             _%$%tl126870126949%_
                             _%__splice155495155496%_
                             _%$%target126871126952%_
                             _%$%tl126873126955%_)
                      (letrec ((_%$%loop126874126958%_
                                (lambda (_%$%hd126872126962%_
                                         _%$%more126878126965%_)
                                  (if (gx#stx-pair? _%$%hd126872126962%_)
                                      (let ((_%$%e126875126967%_
                                             (gx#syntax-e
                                              _%$%hd126872126962%_)))
                                        (let ((_%$%lp-tl126877126974%_
                                               (##cdr _%$%e126875126967%_))
                                              (_%$%lp-hd126876126971%_
                                               (##car _%$%e126875126967%_)))
                                          (let ((__tmp159833
                                                 (cons _%$%lp-hd126876126971%_
                                                       _%$%more126878126965%_)))
                                            (declare (not safe))
                                            (_%$%loop126874126958%_
                                             _%$%lp-tl126877126974%_
                                             __tmp159833))))
                                      (let ((_%$%more126879126977%_
                                             (reverse _%$%more126878126965%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl126864126929%_)
                                            (let ((_%__splice155497155498%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl126864126929%_
                                                    '0)))
                                              (let ((_%$%tl126882126983%_
                                                     (##vector-ref
                                                      _%__splice155497155498%_
                                                      '1))
                                                    (_%$%target126880126980%_
                                                     (##vector-ref
                                                      _%__splice155497155498%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl126882126983%_)
                                                    (letrec ((_%$%loop126883126986%_
                                                              (lambda (_%$%hd126881126990%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%body126887126993%_)
                        (if (gx#stx-pair? _%$%hd126881126990%_)
                            (let ((_%$%e126884126995%_
                                   (gx#syntax-e _%$%hd126881126990%_)))
                              (let ((_%$%lp-tl126886127002%_
                                     (##cdr _%$%e126884126995%_))
                                    (_%$%lp-hd126885126999%_
                                     (##car _%$%e126884126995%_)))
                                (let ((__tmp159834
                                       (cons _%$%lp-hd126885126999%_
                                             _%$%body126887126993%_)))
                                  (declare (not safe))
                                  (_%$%loop126883126986%_
                                   _%$%lp-tl126886127002%_
                                   __tmp159834))))
                            (let ((_%$%body126888127005%_
                                   (reverse _%$%body126887126993%_)))
                              (_%__kont155493155494%_
                               _%$%body126888127005%_
                               _%$%more126879126977%_
                               _%$%tl126870126949%_
                               _%$%hd126869126946%_))))))
              (let ()
                (declare (not safe))
                (_%$%loop126883126986%_ _%$%target126880126980%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont155499155500%_))))
                                            (_%__kont155499155500%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop126874126958%_
                           _%$%target126871126952%_
                           '())))))
                   (_%__match155569155570%_
                    (lambda (_%$%e126859126912%_
                             _%$%hd126860126916%_
                             _%$%tl126861126919%_
                             _%$%e126862126922%_
                             _%$%hd126863126926%_
                             _%$%tl126864126929%_
                             _%$%e126865126932%_
                             _%$%hd126866126936%_
                             _%$%tl126867126939%_
                             _%$%e126868126942%_
                             _%$%hd126869126946%_
                             _%$%tl126870126949%_)
                      (if (gx#stx-pair/null? _%$%tl126867126939%_)
                          (let ((_%__splice155495155496%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl126867126939%_
                                  '0)))
                            (let ((_%$%tl126873126955%_
                                   (##vector-ref _%__splice155495155496%_ '1))
                                  (_%$%target126871126952%_
                                   (##vector-ref _%__splice155495155496%_ '0)))
                              (if (gx#stx-null? _%$%tl126873126955%_)
                                  (_%__match155577155578%_
                                   _%$%e126859126912%_
                                   _%$%hd126860126916%_
                                   _%$%tl126861126919%_
                                   _%$%e126862126922%_
                                   _%$%hd126863126926%_
                                   _%$%tl126864126929%_
                                   _%$%e126865126932%_
                                   _%$%hd126866126936%_
                                   _%$%tl126867126939%_
                                   _%$%e126868126942%_
                                   _%$%hd126869126946%_
                                   _%$%tl126870126949%_
                                   _%__splice155495155496%_
                                   _%$%target126871126952%_
                                   _%$%tl126873126955%_)
                                  (_%__kont155499155500%_))))
                          (_%__kont155499155500%_))))
                   (_%__match155545155546%_
                    (lambda (_%$%e126831127064%_
                             _%$%hd126832127068%_
                             _%$%tl126833127071%_
                             _%$%e126834127074%_
                             _%$%hd126835127078%_
                             _%$%tl126836127081%_
                             _%$%e126837127084%_
                             _%$%hd126838127088%_
                             _%$%tl126839127091%_
                             _%$%e126840127094%_
                             _%$%hd126841127098%_
                             _%$%tl126842127101%_
                             _%$%e126843127104%_
                             _%$%hd126844127108%_
                             _%$%tl126845127111%_
                             _%__splice155491155492%_
                             _%$%target126846127114%_
                             _%$%tl126848127117%_)
                      (letrec ((_%$%loop126849127120%_
                                (lambda (_%$%hd126847127124%_
                                         _%$%body126853127127%_)
                                  (if (gx#stx-pair? _%$%hd126847127124%_)
                                      (let ((_%$%e126850127129%_
                                             (gx#syntax-e
                                              _%$%hd126847127124%_)))
                                        (let ((_%$%lp-tl126852127136%_
                                               (##cdr _%$%e126850127129%_))
                                              (_%$%lp-hd126851127133%_
                                               (##car _%$%e126850127129%_)))
                                          (let ((__tmp159835
                                                 (cons _%$%lp-hd126851127133%_
                                                       _%$%body126853127127%_)))
                                            (declare (not safe))
                                            (_%$%loop126849127120%_
                                             _%$%lp-tl126852127136%_
                                             __tmp159835))))
                                      (let ((_%$%body126854127139%_
                                             (reverse _%$%body126853127127%_)))
                                        (let ((_%$%g126828127142%_
                                               _%$%body126854127139%_)
                                              (_%$%g126829127144%_
                                               _%$%hd126844127108%_)
                                              (_%$%g126830127145%_
                                               _%$%tl126842127101%_))
                                          (if (gx#stx-andmap
                                               gx#identifier?
                                               _%$%g126830127145%_)
                                              (_%__kont155489155490%_
                                               _%$%g126828127142%_
                                               _%$%g126829127144%_
                                               _%$%g126830127145%_)
                                              (_%__match155569155570%_
                                               _%$%e126831127064%_
                                               _%$%hd126832127068%_
                                               _%$%tl126833127071%_
                                               _%$%e126834127074%_
                                               _%$%hd126835127078%_
                                               _%$%tl126836127081%_
                                               _%$%e126837127084%_
                                               _%$%hd126838127088%_
                                               _%$%tl126839127091%_
                                               _%$%e126840127094%_
                                               _%$%hd126841127098%_
                                               _%$%tl126842127101%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop126849127120%_
                           _%$%target126846127114%_
                           '()))))))
              (if (gx#stx-pair? _%__stx155486155488%_)
                  (let ((_%$%e126831127064%_
                         (gx#syntax-e _%__stx155486155488%_)))
                    (let ((_%$%tl126833127071%_ (##cdr _%$%e126831127064%_))
                          (_%$%hd126832127068%_ (##car _%$%e126831127064%_)))
                      (if (gx#stx-pair? _%$%tl126833127071%_)
                          (let ((_%$%e126834127074%_
                                 (gx#syntax-e _%$%tl126833127071%_)))
                            (let ((_%$%tl126836127081%_
                                   (##cdr _%$%e126834127074%_))
                                  (_%$%hd126835127078%_
                                   (##car _%$%e126834127074%_)))
                              (if (gx#stx-pair? _%$%hd126835127078%_)
                                  (let ((_%$%e126837127084%_
                                         (gx#syntax-e _%$%hd126835127078%_)))
                                    (let ((_%$%tl126839127091%_
                                           (##cdr _%$%e126837127084%_))
                                          (_%$%hd126838127088%_
                                           (##car _%$%e126837127084%_)))
                                      (if (gx#stx-pair? _%$%hd126838127088%_)
                                          (let ((_%$%e126840127094%_
                                                 (gx#syntax-e
                                                  _%$%hd126838127088%_)))
                                            (let ((_%$%tl126842127101%_
                                                   (##cdr _%$%e126840127094%_))
                                                  (_%$%hd126841127098%_
                                                   (##car _%$%e126840127094%_)))
                                              (if (gx#identifier?
                                                   _%$%hd126841127098%_)
                                                  (if (gx#free-identifier=?
                                                       |gerbil/core/contract~TypedDefinitions[1]#_g159836_|
                                                       _%$%hd126841127098%_)
                                                      (if (gx#stx-pair?
                                                           _%$%tl126839127091%_)
                                                          (let ((_%$%e126843127104%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl126839127091%_)))
                    (let ((_%$%tl126845127111%_ (##cdr _%$%e126843127104%_))
                          (_%$%hd126844127108%_ (##car _%$%e126843127104%_)))
                      (if (gx#stx-null? _%$%tl126845127111%_)
                          (if (gx#stx-pair/null? _%$%tl126836127081%_)
                              (let ((_%__splice155491155492%_
                                     (gx#syntax-split-splice->vector
                                      _%$%tl126836127081%_
                                      '0)))
                                (let ((_%$%tl126848127117%_
                                       (##vector-ref
                                        _%__splice155491155492%_
                                        '1))
                                      (_%$%target126846127114%_
                                       (##vector-ref
                                        _%__splice155491155492%_
                                        '0)))
                                  (if (gx#stx-null? _%$%tl126848127117%_)
                                      (_%__match155545155546%_
                                       _%$%e126831127064%_
                                       _%$%hd126832127068%_
                                       _%$%tl126833127071%_
                                       _%$%e126834127074%_
                                       _%$%hd126835127078%_
                                       _%$%tl126836127081%_
                                       _%$%e126837127084%_
                                       _%$%hd126838127088%_
                                       _%$%tl126839127091%_
                                       _%$%e126840127094%_
                                       _%$%hd126841127098%_
                                       _%$%tl126842127101%_
                                       _%$%e126843127104%_
                                       _%$%hd126844127108%_
                                       _%$%tl126845127111%_
                                       _%__splice155491155492%_
                                       _%$%target126846127114%_
                                       _%$%tl126848127117%_)
                                      (_%__match155569155570%_
                                       _%$%e126831127064%_
                                       _%$%hd126832127068%_
                                       _%$%tl126833127071%_
                                       _%$%e126834127074%_
                                       _%$%hd126835127078%_
                                       _%$%tl126836127081%_
                                       _%$%e126837127084%_
                                       _%$%hd126838127088%_
                                       _%$%tl126839127091%_
                                       _%$%e126840127094%_
                                       _%$%hd126841127098%_
                                       _%$%tl126842127101%_))))
                              (_%__match155569155570%_
                               _%$%e126831127064%_
                               _%$%hd126832127068%_
                               _%$%tl126833127071%_
                               _%$%e126834127074%_
                               _%$%hd126835127078%_
                               _%$%tl126836127081%_
                               _%$%e126837127084%_
                               _%$%hd126838127088%_
                               _%$%tl126839127091%_
                               _%$%e126840127094%_
                               _%$%hd126841127098%_
                               _%$%tl126842127101%_))
                          (_%__match155569155570%_
                           _%$%e126831127064%_
                           _%$%hd126832127068%_
                           _%$%tl126833127071%_
                           _%$%e126834127074%_
                           _%$%hd126835127078%_
                           _%$%tl126836127081%_
                           _%$%e126837127084%_
                           _%$%hd126838127088%_
                           _%$%tl126839127091%_
                           _%$%e126840127094%_
                           _%$%hd126841127098%_
                           _%$%tl126842127101%_))))
                  (_%__match155569155570%_
                   _%$%e126831127064%_
                   _%$%hd126832127068%_
                   _%$%tl126833127071%_
                   _%$%e126834127074%_
                   _%$%hd126835127078%_
                   _%$%tl126836127081%_
                   _%$%e126837127084%_
                   _%$%hd126838127088%_
                   _%$%tl126839127091%_
                   _%$%e126840127094%_
                   _%$%hd126841127098%_
                   _%$%tl126842127101%_))
              (_%__match155569155570%_
               _%$%e126831127064%_
               _%$%hd126832127068%_
               _%$%tl126833127071%_
               _%$%e126834127074%_
               _%$%hd126835127078%_
               _%$%tl126836127081%_
               _%$%e126837127084%_
               _%$%hd126838127088%_
               _%$%tl126839127091%_
               _%$%e126840127094%_
               _%$%hd126841127098%_
               _%$%tl126842127101%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match155569155570%_
                                                   _%$%e126831127064%_
                                                   _%$%hd126832127068%_
                                                   _%$%tl126833127071%_
                                                   _%$%e126834127074%_
                                                   _%$%hd126835127078%_
                                                   _%$%tl126836127081%_
                                                   _%$%e126837127084%_
                                                   _%$%hd126838127088%_
                                                   _%$%tl126839127091%_
                                                   _%$%e126840127094%_
                                                   _%$%hd126841127098%_
                                                   _%$%tl126842127101%_))))
                                          (_%__kont155499155500%_))))
                                  (_%__kont155499155500%_))))
                          (_%__kont155499155500%_))))
                  (_%__kont155499155500%_)))))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#letrec/c|
      (lambda (_%stx127176%_)
        (|gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
         _%stx127176%_
         (gx#datum->syntax '#f 'letrec-values))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#letrec*/c|
      (lambda (_%stx127179%_)
        (|gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
         _%stx127179%_
         (gx#datum->syntax '#f 'letrec*-values))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#cond/c|
      (lambda (_%$stx127182%_)
        (let* ((_%$%g127186127197%_
                (lambda (_%$%g127187127193%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g127187127193%_)))
               (_%$%g127185127226%_
                (lambda (_%$%g127187127201%_)
                  (if (gx#stx-pair? _%$%g127187127201%_)
                      (let ((_%$%e127189127204%_
                             (gx#syntax-e _%$%g127187127201%_)))
                        (let ((_%$%hd127190127208%_
                               (##car _%$%e127189127204%_))
                              (_%$%tl127191127211%_
                               (##cdr _%$%e127189127204%_)))
                          (cons (gx#datum->syntax '#f '~cond)
                                (cons (gx#datum->syntax '#f '~cond-receive/c)
                                      _%$%tl127191127211%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g127186127197%_ _%$%g127187127201%_))))))
          (declare (not safe))
          (_%$%g127185127226%_ _%$stx127182%_))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#alet/c|
      (lambda (_%$stx127230%_)
        (let* ((_%$%g127234127245%_
                (lambda (_%$%g127235127241%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g127235127241%_)))
               (_%$%g127233127274%_
                (lambda (_%$%g127235127249%_)
                  (if (gx#stx-pair? _%$%g127235127249%_)
                      (let ((_%$%e127237127252%_
                             (gx#syntax-e _%$%g127235127249%_)))
                        (let ((_%$%hd127238127256%_
                               (##car _%$%e127237127252%_))
                              (_%$%tl127239127259%_
                               (##cdr _%$%e127237127252%_)))
                          (cons (gx#datum->syntax '#f '~alet)
                                (cons (gx#datum->syntax '#f 'let/c)
                                      _%$%tl127239127259%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g127234127245%_ _%$%g127235127249%_))))))
          (declare (not safe))
          (_%$%g127233127274%_ _%$stx127230%_))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#alet*/c|
      (lambda (_%$stx127278%_)
        (let* ((_%$%g127282127293%_
                (lambda (_%$%g127283127289%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g127283127289%_)))
               (_%$%g127281127322%_
                (lambda (_%$%g127283127297%_)
                  (if (gx#stx-pair? _%$%g127283127297%_)
                      (let ((_%$%e127285127300%_
                             (gx#syntax-e _%$%g127283127297%_)))
                        (let ((_%$%hd127286127304%_
                               (##car _%$%e127285127300%_))
                              (_%$%tl127287127307%_
                               (##cdr _%$%e127285127300%_)))
                          (cons (gx#datum->syntax '#f '~alet*)
                                (cons (gx#datum->syntax '#f 'alet/c)
                                      _%$%tl127287127307%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g127282127293%_ _%$%g127283127297%_))))))
          (declare (not safe))
          (_%$%g127281127322%_ _%$stx127278%_))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#~cond-receive/c|
      (lambda (_%$stx127326%_)
        (let* ((_%__stx155580155582%_ _%$stx127326%_)
               (_%$%g127331127382%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx155580155582%_))))
          (let ((_%__kont155583155584%_
                 (lambda (_%$%g127333127538%_
                          _%$%g127334127540%_
                          _%$%g127335127541%_
                          _%$%g127336127542%_
                          _%$%g127337127543%_)
                   (cons (gx#datum->syntax '#f 'let/c)
                         (cons (cons (gx#datum->syntax '#f '$e)
                                     (cons _%$%g127337127543%_ '()))
                               (cons (cons (gx#datum->syntax '#f 'if)
                                           (cons (gx#datum->syntax '#f '$e)
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'let/c)
                                                             (cons (cons _%$%g127336127542%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 (cons (gx#datum->syntax '#f '$e) '()))
                           (cons _%$%g127335127541%_ _%$%g127334127540%_)))
               (cons _%$%g127333127538%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont155585155586%_
                 (lambda (_%$%g127362127429%_
                          _%$%g127363127431%_
                          _%$%g127364127432%_)
                   (cons (gx#datum->syntax '#f '~cond-receive)
                         (cons _%$%g127364127432%_
                               (cons _%$%g127363127431%_
                                     (cons _%$%g127362127429%_ '())))))))
            (let* ((_%__match155661155662%_
                    (lambda (_%$%e127365127389%_
                             _%$%hd127366127393%_
                             _%$%tl127367127396%_
                             _%$%e127368127399%_
                             _%$%hd127369127403%_
                             _%$%tl127370127406%_
                             _%$%e127371127409%_
                             _%$%hd127372127413%_
                             _%$%tl127373127416%_)
                      (if (gx#stx-pair? _%$%tl127373127416%_)
                          (let ((_%$%e127374127419%_
                                 (gx#syntax-e _%$%tl127373127416%_)))
                            (let ((_%$%tl127376127426%_
                                   (##cdr _%$%e127374127419%_))
                                  (_%$%hd127375127423%_
                                   (##car _%$%e127374127419%_)))
                              (if (gx#stx-null? _%$%tl127376127426%_)
                                  (_%__kont155585155586%_
                                   _%$%hd127375127423%_
                                   _%$%hd127372127413%_
                                   _%$%hd127369127403%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g127331127382%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g127331127382%_)))))
                   (_%__match155643155644%_
                    (lambda (_%$%e127338127458%_
                             _%$%hd127339127462%_
                             _%$%tl127340127465%_
                             _%$%e127341127468%_
                             _%$%hd127342127472%_
                             _%$%tl127343127475%_
                             _%$%e127344127478%_
                             _%$%hd127345127482%_
                             _%$%tl127346127485%_
                             _%$%e127347127488%_
                             _%$%hd127348127492%_
                             _%$%tl127349127495%_
                             _%$%e127350127498%_
                             _%$%hd127351127502%_
                             _%$%tl127352127505%_
                             _%$%e127353127508%_
                             _%$%hd127354127512%_
                             _%$%tl127355127515%_
                             _%$%e127356127518%_
                             _%$%hd127357127522%_
                             _%$%tl127358127525%_
                             _%$%e127359127528%_
                             _%$%hd127360127532%_
                             _%$%tl127361127535%_)
                      (let ((_%$%g127333127538%_ _%$%hd127360127532%_)
                            (_%$%g127334127540%_ _%$%tl127358127525%_)
                            (_%$%g127335127541%_ _%$%hd127357127522%_)
                            (_%$%g127336127542%_ _%$%hd127354127512%_)
                            (_%$%g127337127543%_ _%$%hd127342127472%_))
                        (if (and (gx#identifier? _%$%g127336127542%_)
                                 (not (and (gx#identifier? _%$%g127335127541%_)
                                           (gx#free-identifier=?
                                            _%$%g127335127541%_
                                            (gx#datum->syntax '#f '=>)))))
                            (_%__kont155583155584%_
                             _%$%g127333127538%_
                             _%$%g127334127540%_
                             _%$%g127335127541%_
                             _%$%g127336127542%_
                             _%$%g127337127543%_)
                            (_%__kont155585155586%_
                             _%$%hd127360127532%_
                             _%$%hd127345127482%_
                             _%$%hd127342127472%_))))))
              (if (gx#stx-pair? _%__stx155580155582%_)
                  (let ((_%$%e127338127458%_
                         (gx#syntax-e _%__stx155580155582%_)))
                    (let ((_%$%tl127340127465%_ (##cdr _%$%e127338127458%_))
                          (_%$%hd127339127462%_ (##car _%$%e127338127458%_)))
                      (if (gx#stx-pair? _%$%tl127340127465%_)
                          (let ((_%$%e127341127468%_
                                 (gx#syntax-e _%$%tl127340127465%_)))
                            (let ((_%$%tl127343127475%_
                                   (##cdr _%$%e127341127468%_))
                                  (_%$%hd127342127472%_
                                   (##car _%$%e127341127468%_)))
                              (if (gx#stx-pair? _%$%tl127343127475%_)
                                  (let ((_%$%e127344127478%_
                                         (gx#syntax-e _%$%tl127343127475%_)))
                                    (let ((_%$%tl127346127485%_
                                           (##cdr _%$%e127344127478%_))
                                          (_%$%hd127345127482%_
                                           (##car _%$%e127344127478%_)))
                                      (if (gx#stx-pair? _%$%hd127345127482%_)
                                          (let ((_%$%e127347127488%_
                                                 (gx#syntax-e
                                                  _%$%hd127345127482%_)))
                                            (let ((_%$%tl127349127495%_
                                                   (##cdr _%$%e127347127488%_))
                                                  (_%$%hd127348127492%_
                                                   (##car _%$%e127347127488%_)))
                                              (if (gx#identifier?
                                                   _%$%hd127348127492%_)
                                                  (if (gx#free-identifier=?
                                                       |gerbil/core/contract~TypedDefinitions[1]#_g159837_|
                                                       _%$%hd127348127492%_)
                                                      (if (gx#stx-pair?
                                                           _%$%tl127349127495%_)
                                                          (let ((_%$%e127350127498%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl127349127495%_)))
                    (let ((_%$%tl127352127505%_ (##cdr _%$%e127350127498%_))
                          (_%$%hd127351127502%_ (##car _%$%e127350127498%_)))
                      (if (gx#stx-pair? _%$%hd127351127502%_)
                          (let ((_%$%e127353127508%_
                                 (gx#syntax-e _%$%hd127351127502%_)))
                            (let ((_%$%tl127355127515%_
                                   (##cdr _%$%e127353127508%_))
                                  (_%$%hd127354127512%_
                                   (##car _%$%e127353127508%_)))
                              (if (gx#stx-null? _%$%tl127355127515%_)
                                  (if (gx#stx-pair? _%$%tl127352127505%_)
                                      (let ((_%$%e127356127518%_
                                             (gx#syntax-e
                                              _%$%tl127352127505%_)))
                                        (let ((_%$%tl127358127525%_
                                               (##cdr _%$%e127356127518%_))
                                              (_%$%hd127357127522%_
                                               (##car _%$%e127356127518%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl127346127485%_)
                                              (let ((_%$%e127359127528%_
                                                     (gx#syntax-e
                                                      _%$%tl127346127485%_)))
                                                (let ((_%$%tl127361127535%_
                                                       (##cdr _%$%e127359127528%_))
                                                      (_%$%hd127360127532%_
                                                       (##car _%$%e127359127528%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl127361127535%_)
                                                      (_%__match155643155644%_
                                                       _%$%e127338127458%_
                                                       _%$%hd127339127462%_
                                                       _%$%tl127340127465%_
                                                       _%$%e127341127468%_
                                                       _%$%hd127342127472%_
                                                       _%$%tl127343127475%_
                                                       _%$%e127344127478%_
                                                       _%$%hd127345127482%_
                                                       _%$%tl127346127485%_
                                                       _%$%e127347127488%_
                                                       _%$%hd127348127492%_
                                                       _%$%tl127349127495%_
                                                       _%$%e127350127498%_
                                                       _%$%hd127351127502%_
                                                       _%$%tl127352127505%_
                                                       _%$%e127353127508%_
                                                       _%$%hd127354127512%_
                                                       _%$%tl127355127515%_
                                                       _%$%e127356127518%_
                                                       _%$%hd127357127522%_
                                                       _%$%tl127358127525%_
                                                       _%$%e127359127528%_
                                                       _%$%hd127360127532%_
                                                       _%$%tl127361127535%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g127331127382%_)))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g127331127382%_)))))
                                      (_%__match155661155662%_
                                       _%$%e127338127458%_
                                       _%$%hd127339127462%_
                                       _%$%tl127340127465%_
                                       _%$%e127341127468%_
                                       _%$%hd127342127472%_
                                       _%$%tl127343127475%_
                                       _%$%e127344127478%_
                                       _%$%hd127345127482%_
                                       _%$%tl127346127485%_))
                                  (_%__match155661155662%_
                                   _%$%e127338127458%_
                                   _%$%hd127339127462%_
                                   _%$%tl127340127465%_
                                   _%$%e127341127468%_
                                   _%$%hd127342127472%_
                                   _%$%tl127343127475%_
                                   _%$%e127344127478%_
                                   _%$%hd127345127482%_
                                   _%$%tl127346127485%_))))
                          (_%__match155661155662%_
                           _%$%e127338127458%_
                           _%$%hd127339127462%_
                           _%$%tl127340127465%_
                           _%$%e127341127468%_
                           _%$%hd127342127472%_
                           _%$%tl127343127475%_
                           _%$%e127344127478%_
                           _%$%hd127345127482%_
                           _%$%tl127346127485%_))))
                  (_%__match155661155662%_
                   _%$%e127338127458%_
                   _%$%hd127339127462%_
                   _%$%tl127340127465%_
                   _%$%e127341127468%_
                   _%$%hd127342127472%_
                   _%$%tl127343127475%_
                   _%$%e127344127478%_
                   _%$%hd127345127482%_
                   _%$%tl127346127485%_))
              (_%__match155661155662%_
               _%$%e127338127458%_
               _%$%hd127339127462%_
               _%$%tl127340127465%_
               _%$%e127341127468%_
               _%$%hd127342127472%_
               _%$%tl127343127475%_
               _%$%e127344127478%_
               _%$%hd127345127482%_
               _%$%tl127346127485%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match155661155662%_
                                                   _%$%e127338127458%_
                                                   _%$%hd127339127462%_
                                                   _%$%tl127340127465%_
                                                   _%$%e127341127468%_
                                                   _%$%hd127342127472%_
                                                   _%$%tl127343127475%_
                                                   _%$%e127344127478%_
                                                   _%$%hd127345127482%_
                                                   _%$%tl127346127485%_))))
                                          (_%__match155661155662%_
                                           _%$%e127338127458%_
                                           _%$%hd127339127462%_
                                           _%$%tl127340127465%_
                                           _%$%e127341127468%_
                                           _%$%hd127342127472%_
                                           _%$%tl127343127475%_
                                           _%$%e127344127478%_
                                           _%$%hd127345127482%_
                                           _%$%tl127346127485%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g127331127382%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g127331127382%_)))))
                  (let () (declare (not safe)) (_%$%g127331127382%_))))))))))
