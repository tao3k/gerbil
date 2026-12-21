(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/contract~TypedDefinitions[1]#_g159981_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g159984_|
    (##structure
     gx#syntax-quote::t
     'quantified-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g159985_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g159988_|
    (##structure
     gx#syntax-quote::t
     'unchecked-quantified-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g159989_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g159993_|
    (##structure
     gx#syntax-quote::t
     '@method
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g159996_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g160004_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g160019_|
    (##structure
     gx#syntax-quote::t
     'quantified-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g160023_|
    (##structure
     gx#syntax-quote::t
     'values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g160029_|
    (##structure
     gx#syntax-quote::t
     'values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g160030_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g160060_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g160065_|
    (##structure
     gx#syntax-quote::t
     'values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g160066_|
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
      (lambda (_%stx122387%_)
        (letrec* ((_%make-lambda__145545145547%_
                   (lambda (_%signature123181%_
                            _%return123183%_
                            _%body123184%_
                            _%options123185%_)
                     (let ()
                       (declare (not safe))
                       (|gerbil/core/contract~Interface[1]#check-signature!__%|
                        '#f
                        absent-value
                        absent-value
                        _%stx122387%_
                        _%signature123181%_
                        _%return123183%_))
                     (let* ((_%$%g123187123232%_
                             (lambda (_%$%g123188123228%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g123188123228%_)))
                            (_%$%g123186123399%_
                             (lambda (_%$%g123188123236%_)
                               (if (gx#stx-pair? _%$%g123188123236%_)
                                   (let ((_%$%e123194123239%_
                                          (gx#syntax-e _%$%g123188123236%_)))
                                     (let ((_%$%hd123195123243%_
                                            (##car _%$%e123194123239%_))
                                           (_%$%tl123196123246%_
                                            (##cdr _%$%e123194123239%_)))
                                       (if (gx#stx-pair? _%$%tl123196123246%_)
                                           (let ((_%$%e123197123249%_
                                                  (gx#syntax-e
                                                   _%$%tl123196123246%_)))
                                             (let ((_%$%hd123198123253%_
                                                    (##car _%$%e123197123249%_))
                                                   (_%$%tl123199123256%_
                                                    (##cdr _%$%e123197123249%_)))
                                               (if (gx#stx-pair?
                                                    _%$%tl123199123256%_)
                                                   (let ((_%$%e123200123259%_
                                                          (gx#syntax-e
                                                           _%$%tl123199123256%_)))
                                                     (let ((_%$%hd123201123263%_
                                                            (##car _%$%e123200123259%_))
                                                           (_%$%tl123202123266%_
                                                            (##cdr _%$%e123200123259%_)))
                                                       (if (gx#stx-pair?
                                                            _%$%tl123202123266%_)
                                                           (let ((_%$%e123203123269%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%tl123202123266%_)))
                     (let ((_%$%hd123204123273%_ (##car _%$%e123203123269%_))
                           (_%$%tl123205123276%_ (##cdr _%$%e123203123269%_)))
                       (if (gx#stx-pair/null? _%$%hd123204123273%_)
                           (let ((_g159958_
                                  (gx#syntax-split-splice
                                   _%$%hd123204123273%_
                                   '0)))
                             (begin
                               (let ((_g159959_
                                      (if (##values? _g159958_)
                                          (##values-length _g159958_)
                                          1)))
                                 (if (not (##fx= _g159959_ 2))
                                     (error "Context expects 2 values"
                                            _g159959_)))
                               (let ((_%$%target123206123279%_
                                      (##values-ref _g159958_ 0))
                                     (_%$%tl123208123282%_
                                      (##values-ref _g159958_ 1)))
                                 (if (gx#stx-null? _%$%tl123208123282%_)
                                     (letrec ((_%$%loop123209123285%_
                                               (lambda (_%$%hd123207123289%_
                                                        _%$%option123213123292%_)
                                                 (if (gx#stx-pair?
                                                      _%$%hd123207123289%_)
                                                     (let ((_%$%e123210123294%_
                                                            (gx#syntax-e
                                                             _%$%hd123207123289%_)))
                                                       (let ((_%$%lp-hd123211123298%_
                                                              (##car _%$%e123210123294%_))
                                                             (_%$%lp-tl123212123301%_
                                                              (##cdr _%$%e123210123294%_)))
                                                         (let ((__tmp159960
                                                                (cons _%$%lp-hd123211123298%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%option123213123292%_)))
                   (declare (not safe))
                   (_%$%loop123209123285%_
                    _%$%lp-tl123212123301%_
                    __tmp159960))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((_%$%option123214123304%_
                                                            (reverse _%$%option123213123292%_)))
                                                       (if (gx#stx-pair?
                                                            _%$%tl123205123276%_)
                                                           (let ((_%$%e123215123307%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%tl123205123276%_)))
                     (let ((_%$%hd123216123311%_ (##car _%$%e123215123307%_))
                           (_%$%tl123217123314%_ (##cdr _%$%e123215123307%_)))
                       (if (gx#stx-pair/null? _%$%hd123216123311%_)
                           (let ((_g159961_
                                  (gx#syntax-split-splice
                                   _%$%hd123216123311%_
                                   '0)))
                             (begin
                               (let ((_g159962_
                                      (if (##values? _g159961_)
                                          (##values-length _g159961_)
                                          1)))
                                 (if (not (##fx= _g159962_ 2))
                                     (error "Context expects 2 values"
                                            _g159962_)))
                               (let ((_%$%target123218123317%_
                                      (##values-ref _g159961_ 0))
                                     (_%$%tl123220123320%_
                                      (##values-ref _g159961_ 1)))
                                 (if (gx#stx-null? _%$%tl123220123320%_)
                                     (letrec ((_%$%loop123221123323%_
                                               (lambda (_%$%hd123219123327%_
                                                        _%$%body123225123330%_)
                                                 (if (gx#stx-pair?
                                                      _%$%hd123219123327%_)
                                                     (let ((_%$%e123222123332%_
                                                            (gx#syntax-e
                                                             _%$%hd123219123327%_)))
                                                       (let ((_%$%lp-hd123223123336%_
                                                              (##car _%$%e123222123332%_))
                                                             (_%$%lp-tl123224123339%_
                                                              (##cdr _%$%e123222123332%_)))
                                                         (let ((__tmp159963
                                                                (cons _%$%lp-hd123223123336%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%body123225123330%_)))
                   (declare (not safe))
                   (_%$%loop123221123323%_
                    _%$%lp-tl123224123339%_
                    __tmp159963))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((_%$%body123226123342%_
                                                            (reverse _%$%body123225123330%_)))
                                                       (if (gx#stx-null?
                                                            _%$%tl123217123314%_)
                                                           (gx#stx-wrap-source
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'lambda)
                          (cons _%$%hd123195123243%_
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             'with-procedure-signature)
                                            (cons (cons _%$%hd123198123253%_
                                                        (cons _%$%hd123201123263%_
                                                              '()))
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'with-procedure-contract)
                                                              (foldr (lambda (_%$%g123382123387%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      _%$%g123383123390%_)
                               (cons _%$%g123382123387%_ _%$%g123383123390%_))
                             (cons _%$%hd123198123253%_
                                   (foldr (lambda (_%$%g123384123393%_
                                                   _%$%g123385123396%_)
                                            (cons _%$%g123384123393%_
                                                  _%$%g123385123396%_))
                                          '()
                                          _%$%body123226123342%_))
                             _%$%option123214123304%_))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '())))
                    (gx#stx-source _%stx122387%_))
                   (let ()
                     (declare (not safe))
                     (_%$%g123187123232%_ _%$%g123188123236%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (let ()
                                         (declare (not safe))
                                         (_%$%loop123221123323%_
                                          _%$%target123218123317%_
                                          '())))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g123187123232%_
                                        _%$%g123188123236%_))))))
                           (let ()
                             (declare (not safe))
                             (_%$%g123187123232%_ _%$%g123188123236%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g123187123232%_ _%$%g123188123236%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (let ()
                                         (declare (not safe))
                                         (_%$%loop123209123285%_
                                          _%$%target123206123279%_
                                          '())))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g123187123232%_
                                        _%$%g123188123236%_))))))
                           (let ()
                             (declare (not safe))
                             (_%$%g123187123232%_ _%$%g123188123236%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g123187123232%_ _%$%g123188123236%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g123187123232%_
                                                      _%$%g123188123236%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g123187123232%_
                                              _%$%g123188123236%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g123187123232%_
                                      _%$%g123188123236%_)))))
                            (__tmp159964
                             (list (let ((__tmp159965
                                          (gx#stx-pair? _%options123185%_)))
                                     (declare (not safe))
                                     (|gerbil/core/contract~Interface[1]#signature-arguments-in__%|
                                      _%signature123181%_
                                      __tmp159965))
                                   _%signature123181%_
                                   _%return123183%_
                                   _%options123185%_
                                   _%body123184%_)))
                       (declare (not safe))
                       (_%$%g123186123399%_ __tmp159964))))
                  (_%make-lambda__0__145548145549%_
                   (lambda (_%signature123407%_
                            _%return123409%_
                            _%body123410%_)
                     (let ((_%options123412%_ '()))
                       (declare (not safe))
                       (_%make-lambda__145545145547%_
                        _%signature123407%_
                        _%return123409%_
                        _%body123410%_
                        _%options123412%_))))
                  (_%make-lambda122390%_
                   (lambda (_g159966_
                            _g159967_
                            _g159968_
                            #!optional
                            (_g159969_ '#!missing-argument))
                     (cond ((##eq? _g159969_ '#!missing-argument)
                            ((lambda (_%signature123407%_
                                      _%return123409%_
                                      _%body123410%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-lambda__0__145548145549%_
                                  _%signature123407%_
                                  _%return123409%_
                                  _%body123410%_)))
                             _g159966_
                             _g159967_
                             _g159968_))
                           (else
                            ((lambda (_%signature123415%_
                                      _%return123417%_
                                      _%body123418%_
                                      _%options123419%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-lambda__145545145547%_
                                  _%signature123415%_
                                  _%return123417%_
                                  _%body123418%_
                                  _%options123419%_)))
                             _g159966_
                             _g159967_
                             _g159968_
                             _g159969_))))))
          (let* ((_%__stx154835154837%_ _%stx122387%_)
                 (_%$%g122398122540%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx154835154837%_))))
            (let ((_%__kont154838154839%_
                   (lambda (_%$%g122400123141%_
                            _%$%g122401123143%_
                            _%$%g122402123144%_)
                     (let ((__tmp159971
                            (foldr (lambda (_%$%g123167123170%_
                                            _%$%g123168123173%_)
                                     (cons _%$%g123167123170%_
                                           _%$%g123168123173%_))
                                   '()
                                   _%$%g122400123141%_))
                           (__tmp159970
                            (cons (gx#datum->syntax
                                   '#f
                                   'unchecked-quantified-entry)
                                  '())))
                       (declare (not safe))
                       (_%make-lambda__145545145547%_
                        _%$%g122402123144%_
                        _%$%g122401123143%_
                        __tmp159971
                        __tmp159970))))
                  (_%__kont154842154843%_
                   (lambda (_%$%g122427123027%_ _%$%g122428123029%_)
                     (let ((__tmp159973
                            (foldr (lambda (_%$%g123047123050%_
                                            _%$%g123048123053%_)
                                     (cons _%$%g123047123050%_
                                           _%$%g123048123053%_))
                                   '()
                                   _%$%g122427123027%_))
                           (__tmp159972
                            (cons (gx#datum->syntax
                                   '#f
                                   'unchecked-quantified-entry)
                                  '())))
                       (declare (not safe))
                       (_%make-lambda__145545145547%_
                        _%$%g122428123029%_
                        '#f
                        __tmp159973
                        __tmp159972))))
                  (_%__kont154846154847%_
                   (lambda (_%$%g122447122927%_
                            _%$%g122448122929%_
                            _%$%g122449122930%_)
                     (let ((__tmp159975
                            (foldr (lambda (_%$%g122953122956%_
                                            _%$%g122954122959%_)
                                     (cons _%$%g122953122956%_
                                           _%$%g122954122959%_))
                                   '()
                                   _%$%g122447122927%_))
                           (__tmp159974
                            (cons (gx#datum->syntax '#f 'quantified-entry)
                                  '())))
                       (declare (not safe))
                       (_%make-lambda__145545145547%_
                        _%$%g122449122930%_
                        _%$%g122448122929%_
                        __tmp159975
                        __tmp159974))))
                  (_%__kont154850154851%_
                   (lambda (_%$%g122474122813%_ _%$%g122475122815%_)
                     (let ((__tmp159977
                            (foldr (lambda (_%$%g122833122836%_
                                            _%$%g122834122839%_)
                                     (cons _%$%g122833122836%_
                                           _%$%g122834122839%_))
                                   '()
                                   _%$%g122474122813%_))
                           (__tmp159976
                            (cons (gx#datum->syntax '#f 'quantified-entry)
                                  '())))
                       (declare (not safe))
                       (_%make-lambda__145545145547%_
                        _%$%g122475122815%_
                        '#f
                        __tmp159977
                        __tmp159976))))
                  (_%__kont154854154855%_
                   (lambda (_%$%g122494122707%_
                            _%$%g122495122709%_
                            _%$%g122496122710%_)
                     (if (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                          _%$%g122496122710%_)
                         (let ((__tmp159978
                                (foldr (lambda (_%$%g122731122734%_
                                                _%$%g122732122737%_)
                                         (cons _%$%g122731122734%_
                                               _%$%g122732122737%_))
                                       '()
                                       _%$%g122494122707%_)))
                           (declare (not safe))
                           (_%make-lambda__0__145548145549%_
                            _%$%g122496122710%_
                            _%$%g122495122709%_
                            __tmp159978))
                         (cons (gx#datum->syntax '#f 'lambda)
                               (cons _%$%g122496122710%_
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'with-procedure-signature)
                                                 (cons (cons '#f
                                                             (cons _%$%g122495122709%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               (foldr (lambda (_%$%g122739122742%_ _%$%g122740122745%_)
                        (cons _%$%g122739122742%_ _%$%g122740122745%_))
                      '()
                      _%$%g122494122707%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '()))))))
                  (_%__kont154858154859%_
                   (lambda (_%$%g122518122595%_ _%$%g122519122597%_)
                     (if (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                          _%$%g122519122597%_)
                         (cons (gx#datum->syntax '#f 'lambda/c)
                               (cons _%$%g122519122597%_
                                     (cons (gx#datum->syntax '#f '=>)
                                           (cons '#f
                                                 (foldr (lambda (_%$%g122615122618%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g122616122621%_)
                  (cons _%$%g122615122618%_ _%$%g122616122621%_))
                '()
                _%$%g122518122595%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         (cons (gx#datum->syntax '#f 'lambda)
                               (cons _%$%g122519122597%_
                                     (foldr (lambda (_%$%g122623122626%_
                                                     _%$%g122624122629%_)
                                              (cons _%$%g122623122626%_
                                                    _%$%g122624122629%_))
                                            '()
                                            _%$%g122518122595%_)))))))
              (let* ((_%__match155070155071%_
                      (lambda (_%$%e122520122547%_
                               _%$%hd122521122551%_
                               _%$%tl122522122554%_
                               _%$%e122523122557%_
                               _%$%hd122524122561%_
                               _%$%tl122525122564%_
                               _%__splice154860154861%_
                               _%$%target122526122567%_
                               _%$%tl122528122570%_)
                        (letrec ((_%$%loop122529122573%_
                                  (lambda (_%$%hd122527122577%_
                                           _%$%body122533122580%_)
                                    (if (gx#stx-pair? _%$%hd122527122577%_)
                                        (let ((_%$%e122530122582%_
                                               (gx#syntax-e
                                                _%$%hd122527122577%_)))
                                          (let ((_%$%lp-tl122532122589%_
                                                 (##cdr _%$%e122530122582%_))
                                                (_%$%lp-hd122531122586%_
                                                 (##car _%$%e122530122582%_)))
                                            (let ((__tmp159979
                                                   (cons _%$%lp-hd122531122586%_
                                                         _%$%body122533122580%_)))
                                              (declare (not safe))
                                              (_%$%loop122529122573%_
                                               _%$%lp-tl122532122589%_
                                               __tmp159979))))
                                        (let ((_%$%body122534122592%_
                                               (reverse _%$%body122533122580%_)))
                                          (_%__kont154858154859%_
                                           _%$%body122534122592%_
                                           _%$%hd122524122561%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop122529122573%_
                             _%$%target122526122567%_
                             '())))))
                     (_%__match155062155063%_
                      (lambda (_%$%e122520122547%_
                               _%$%hd122521122551%_
                               _%$%tl122522122554%_
                               _%$%e122523122557%_
                               _%$%hd122524122561%_
                               _%$%tl122525122564%_)
                        (if (gx#stx-pair/null? _%$%tl122525122564%_)
                            (let ((_%__splice154860154861%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl122525122564%_
                                    '0)))
                              (let ((_%$%tl122528122570%_
                                     (##vector-ref
                                      _%__splice154860154861%_
                                      '1))
                                    (_%$%target122526122567%_
                                     (##vector-ref
                                      _%__splice154860154861%_
                                      '0)))
                                (if (gx#stx-null? _%$%tl122528122570%_)
                                    (_%__match155070155071%_
                                     _%$%e122520122547%_
                                     _%$%hd122521122551%_
                                     _%$%tl122522122554%_
                                     _%$%e122523122557%_
                                     _%$%hd122524122561%_
                                     _%$%tl122525122564%_
                                     _%__splice154860154861%_
                                     _%$%target122526122567%_
                                     _%$%tl122528122570%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g122398122540%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g122398122540%_)))))
                     (_%__match155050155051%_
                      (lambda (_%$%e122497122639%_
                               _%$%hd122498122643%_
                               _%$%tl122499122646%_
                               _%$%e122500122649%_
                               _%$%hd122501122653%_
                               _%$%tl122502122656%_
                               _%$%e122503122659%_
                               _%$%hd122504122663%_
                               _%$%tl122505122666%_
                               _%$%e122506122669%_
                               _%$%hd122507122673%_
                               _%$%tl122508122676%_
                               _%__splice154856154857%_
                               _%$%target122509122679%_
                               _%$%tl122511122682%_)
                        (letrec ((_%$%loop122512122685%_
                                  (lambda (_%$%hd122510122689%_
                                           _%$%body122516122692%_)
                                    (if (gx#stx-pair? _%$%hd122510122689%_)
                                        (let ((_%$%e122513122694%_
                                               (gx#syntax-e
                                                _%$%hd122510122689%_)))
                                          (let ((_%$%lp-tl122515122701%_
                                                 (##cdr _%$%e122513122694%_))
                                                (_%$%lp-hd122514122698%_
                                                 (##car _%$%e122513122694%_)))
                                            (let ((__tmp159980
                                                   (cons _%$%lp-hd122514122698%_
                                                         _%$%body122516122692%_)))
                                              (declare (not safe))
                                              (_%$%loop122512122685%_
                                               _%$%lp-tl122515122701%_
                                               __tmp159980))))
                                        (let ((_%$%body122517122704%_
                                               (reverse _%$%body122516122692%_)))
                                          (_%__kont154854154855%_
                                           _%$%body122517122704%_
                                           _%$%hd122507122673%_
                                           _%$%hd122501122653%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop122512122685%_
                             _%$%target122509122679%_
                             '())))))
                     (_%__match155032155033%_
                      (lambda (_%$%e122497122639%_
                               _%$%hd122498122643%_
                               _%$%tl122499122646%_
                               _%$%e122500122649%_
                               _%$%hd122501122653%_
                               _%$%tl122502122656%_
                               _%$%e122503122659%_
                               _%$%hd122504122663%_
                               _%$%tl122505122666%_)
                        (if (gx#identifier? _%$%hd122504122663%_)
                            (if (gx#free-identifier=?
                                 |gerbil/core/contract~TypedDefinitions[1]#_g159981_|
                                 _%$%hd122504122663%_)
                                (if (gx#stx-pair? _%$%tl122505122666%_)
                                    (let ((_%$%e122506122669%_
                                           (gx#syntax-e _%$%tl122505122666%_)))
                                      (let ((_%$%tl122508122676%_
                                             (##cdr _%$%e122506122669%_))
                                            (_%$%hd122507122673%_
                                             (##car _%$%e122506122669%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl122508122676%_)
                                            (let ((_%__splice154856154857%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl122508122676%_
                                                    '0)))
                                              (let ((_%$%tl122511122682%_
                                                     (##vector-ref
                                                      _%__splice154856154857%_
                                                      '1))
                                                    (_%$%target122509122679%_
                                                     (##vector-ref
                                                      _%__splice154856154857%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl122511122682%_)
                                                    (_%__match155050155051%_
                                                     _%$%e122497122639%_
                                                     _%$%hd122498122643%_
                                                     _%$%tl122499122646%_
                                                     _%$%e122500122649%_
                                                     _%$%hd122501122653%_
                                                     _%$%tl122502122656%_
                                                     _%$%e122503122659%_
                                                     _%$%hd122504122663%_
                                                     _%$%tl122505122666%_
                                                     _%$%e122506122669%_
                                                     _%$%hd122507122673%_
                                                     _%$%tl122508122676%_
                                                     _%__splice154856154857%_
                                                     _%$%target122509122679%_
                                                     _%$%tl122511122682%_)
                                                    (_%__match155062155063%_
                                                     _%$%e122497122639%_
                                                     _%$%hd122498122643%_
                                                     _%$%tl122499122646%_
                                                     _%$%e122500122649%_
                                                     _%$%hd122501122653%_
                                                     _%$%tl122502122656%_))))
                                            (_%__match155062155063%_
                                             _%$%e122497122639%_
                                             _%$%hd122498122643%_
                                             _%$%tl122499122646%_
                                             _%$%e122500122649%_
                                             _%$%hd122501122653%_
                                             _%$%tl122502122656%_))))
                                    (_%__match155062155063%_
                                     _%$%e122497122639%_
                                     _%$%hd122498122643%_
                                     _%$%tl122499122646%_
                                     _%$%e122500122649%_
                                     _%$%hd122501122653%_
                                     _%$%tl122502122656%_))
                                (_%__match155062155063%_
                                 _%$%e122497122639%_
                                 _%$%hd122498122643%_
                                 _%$%tl122499122646%_
                                 _%$%e122500122649%_
                                 _%$%hd122501122653%_
                                 _%$%tl122502122656%_))
                            (_%__match155062155063%_
                             _%$%e122497122639%_
                             _%$%hd122498122643%_
                             _%$%tl122499122646%_
                             _%$%e122500122649%_
                             _%$%hd122501122653%_
                             _%$%tl122502122656%_))))
                     (_%__match155026155027%_
                      (lambda (_%$%e122497122639%_
                               _%$%hd122498122643%_
                               _%$%tl122499122646%_
                               _%$%e122500122649%_
                               _%$%hd122501122653%_
                               _%$%tl122502122656%_)
                        (if (gx#stx-pair? _%$%tl122502122656%_)
                            (let ((_%$%e122503122659%_
                                   (gx#syntax-e _%$%tl122502122656%_)))
                              (let ((_%$%tl122505122666%_
                                     (##cdr _%$%e122503122659%_))
                                    (_%$%hd122504122663%_
                                     (##car _%$%e122503122659%_)))
                                (if (gx#identifier? _%$%hd122504122663%_)
                                    (if (gx#free-identifier=?
                                         |gerbil/core/contract~TypedDefinitions[1]#_g159981_|
                                         _%$%hd122504122663%_)
                                        (if (gx#stx-pair? _%$%tl122505122666%_)
                                            (let ((_%$%e122506122669%_
                                                   (gx#syntax-e
                                                    _%$%tl122505122666%_)))
                                              (let ((_%$%tl122508122676%_
                                                     (##cdr _%$%e122506122669%_))
                                                    (_%$%hd122507122673%_
                                                     (##car _%$%e122506122669%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl122508122676%_)
                                                    (let ((_%__splice154856154857%_
                                                           (gx#syntax-split-splice->vector
                                                            _%$%tl122508122676%_
                                                            '0)))
                                                      (let ((_%$%tl122511122682%_
                                                             (##vector-ref
                                                              _%__splice154856154857%_
                                                              '1))
                                                            (_%$%target122509122679%_
                                                             (##vector-ref
                                                              _%__splice154856154857%_
                                                              '0)))
                                                        (if (gx#stx-null?
                                                             _%$%tl122511122682%_)
                                                            (_%__match155050155051%_
                                                             _%$%e122497122639%_
                                                             _%$%hd122498122643%_
                                                             _%$%tl122499122646%_
                                                             _%$%e122500122649%_
                                                             _%$%hd122501122653%_
                                                             _%$%tl122502122656%_
                                                             _%$%e122503122659%_
                                                             _%$%hd122504122663%_
                                                             _%$%tl122505122666%_
                                                             _%$%e122506122669%_
                                                             _%$%hd122507122673%_
                                                             _%$%tl122508122676%_
                                                             _%__splice154856154857%_
                                                             _%$%target122509122679%_
                                                             _%$%tl122511122682%_)
                                                            (_%__match155062155063%_
                                                             _%$%e122497122639%_
                                                             _%$%hd122498122643%_
                                                             _%$%tl122499122646%_
                                                             _%$%e122500122649%_
                                                             _%$%hd122501122653%_
                                                             _%$%tl122502122656%_))))
                                                    (_%__match155062155063%_
                                                     _%$%e122497122639%_
                                                     _%$%hd122498122643%_
                                                     _%$%tl122499122646%_
                                                     _%$%e122500122649%_
                                                     _%$%hd122501122653%_
                                                     _%$%tl122502122656%_))))
                                            (_%__match155062155063%_
                                             _%$%e122497122639%_
                                             _%$%hd122498122643%_
                                             _%$%tl122499122646%_
                                             _%$%e122500122649%_
                                             _%$%hd122501122653%_
                                             _%$%tl122502122656%_))
                                        (_%__match155062155063%_
                                         _%$%e122497122639%_
                                         _%$%hd122498122643%_
                                         _%$%tl122499122646%_
                                         _%$%e122500122649%_
                                         _%$%hd122501122653%_
                                         _%$%tl122502122656%_))
                                    (_%__match155062155063%_
                                     _%$%e122497122639%_
                                     _%$%hd122498122643%_
                                     _%$%tl122499122646%_
                                     _%$%e122500122649%_
                                     _%$%hd122501122653%_
                                     _%$%tl122502122656%_))))
                            (_%__match155062155063%_
                             _%$%e122497122639%_
                             _%$%hd122498122643%_
                             _%$%tl122499122646%_
                             _%$%e122500122649%_
                             _%$%hd122501122653%_
                             _%$%tl122502122656%_))))
                     (_%__match155014155015%_
                      (lambda (_%$%e122476122755%_
                               _%$%hd122477122759%_
                               _%$%tl122478122762%_
                               _%$%e122479122765%_
                               _%$%hd122480122769%_
                               _%$%tl122481122772%_
                               _%$%e122482122775%_
                               _%$%hd122483122779%_
                               _%$%tl122484122782%_
                               _%__splice154852154853%_
                               _%$%target122485122785%_
                               _%$%tl122487122788%_)
                        (letrec ((_%$%loop122488122791%_
                                  (lambda (_%$%hd122486122795%_
                                           _%$%body122492122798%_)
                                    (if (gx#stx-pair? _%$%hd122486122795%_)
                                        (let ((_%$%e122489122800%_
                                               (gx#syntax-e
                                                _%$%hd122486122795%_)))
                                          (let ((_%$%lp-tl122491122807%_
                                                 (##cdr _%$%e122489122800%_))
                                                (_%$%lp-hd122490122804%_
                                                 (##car _%$%e122489122800%_)))
                                            (let ((__tmp159982
                                                   (cons _%$%lp-hd122490122804%_
                                                         _%$%body122492122798%_)))
                                              (declare (not safe))
                                              (_%$%loop122488122791%_
                                               _%$%lp-tl122491122807%_
                                               __tmp159982))))
                                        (let ((_%$%body122493122810%_
                                               (reverse _%$%body122492122798%_)))
                                          (_%__kont154850154851%_
                                           _%$%body122493122810%_
                                           _%$%hd122483122779%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop122488122791%_
                             _%$%target122485122785%_
                             '())))))
                     (_%__match155006155007%_
                      (lambda (_%$%e122476122755%_
                               _%$%hd122477122759%_
                               _%$%tl122478122762%_
                               _%$%e122479122765%_
                               _%$%hd122480122769%_
                               _%$%tl122481122772%_
                               _%$%e122482122775%_
                               _%$%hd122483122779%_
                               _%$%tl122484122782%_)
                        (if (gx#stx-pair/null? _%$%tl122484122782%_)
                            (let ((_%__splice154852154853%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl122484122782%_
                                    '0)))
                              (let ((_%$%tl122487122788%_
                                     (##vector-ref
                                      _%__splice154852154853%_
                                      '1))
                                    (_%$%target122485122785%_
                                     (##vector-ref
                                      _%__splice154852154853%_
                                      '0)))
                                (if (gx#stx-null? _%$%tl122487122788%_)
                                    (_%__match155014155015%_
                                     _%$%e122476122755%_
                                     _%$%hd122477122759%_
                                     _%$%tl122478122762%_
                                     _%$%e122479122765%_
                                     _%$%hd122480122769%_
                                     _%$%tl122481122772%_
                                     _%$%e122482122775%_
                                     _%$%hd122483122779%_
                                     _%$%tl122484122782%_
                                     _%__splice154852154853%_
                                     _%$%target122485122785%_
                                     _%$%tl122487122788%_)
                                    (_%__match155032155033%_
                                     _%$%e122476122755%_
                                     _%$%hd122477122759%_
                                     _%$%tl122478122762%_
                                     _%$%e122479122765%_
                                     _%$%hd122480122769%_
                                     _%$%tl122481122772%_
                                     _%$%e122482122775%_
                                     _%$%hd122483122779%_
                                     _%$%tl122484122782%_))))
                            (_%__match155032155033%_
                             _%$%e122476122755%_
                             _%$%hd122477122759%_
                             _%$%tl122478122762%_
                             _%$%e122479122765%_
                             _%$%hd122480122769%_
                             _%$%tl122481122772%_
                             _%$%e122482122775%_
                             _%$%hd122483122779%_
                             _%$%tl122484122782%_))))
                     (_%__match154984154985%_
                      (lambda (_%$%e122450122849%_
                               _%$%hd122451122853%_
                               _%$%tl122452122856%_
                               _%$%e122453122859%_
                               _%$%hd122454122863%_
                               _%$%tl122455122866%_
                               _%$%e122456122869%_
                               _%$%hd122457122873%_
                               _%$%tl122458122876%_
                               _%$%e122459122879%_
                               _%$%hd122460122883%_
                               _%$%tl122461122886%_
                               _%$%e122462122889%_
                               _%$%hd122463122893%_
                               _%$%tl122464122896%_
                               _%__splice154848154849%_
                               _%$%target122465122899%_
                               _%$%tl122467122902%_)
                        (letrec ((_%$%loop122468122905%_
                                  (lambda (_%$%hd122466122909%_
                                           _%$%body122472122912%_)
                                    (if (gx#stx-pair? _%$%hd122466122909%_)
                                        (let ((_%$%e122469122914%_
                                               (gx#syntax-e
                                                _%$%hd122466122909%_)))
                                          (let ((_%$%lp-tl122471122921%_
                                                 (##cdr _%$%e122469122914%_))
                                                (_%$%lp-hd122470122918%_
                                                 (##car _%$%e122469122914%_)))
                                            (let ((__tmp159983
                                                   (cons _%$%lp-hd122470122918%_
                                                         _%$%body122472122912%_)))
                                              (declare (not safe))
                                              (_%$%loop122468122905%_
                                               _%$%lp-tl122471122921%_
                                               __tmp159983))))
                                        (let ((_%$%body122473122924%_
                                               (reverse _%$%body122472122912%_)))
                                          (_%__kont154846154847%_
                                           _%$%body122473122924%_
                                           _%$%hd122463122893%_
                                           _%$%hd122457122873%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop122468122905%_
                             _%$%target122465122899%_
                             '())))))
                     (_%__match154952154953%_
                      (lambda (_%$%e122450122849%_
                               _%$%hd122451122853%_
                               _%$%tl122452122856%_
                               _%$%e122453122859%_
                               _%$%hd122454122863%_
                               _%$%tl122455122866%_)
                        (if (gx#free-identifier=?
                             |gerbil/core/contract~TypedDefinitions[1]#_g159984_|
                             _%$%hd122454122863%_)
                            (if (gx#stx-pair? _%$%tl122455122866%_)
                                (let ((_%$%e122456122869%_
                                       (gx#syntax-e _%$%tl122455122866%_)))
                                  (let ((_%$%tl122458122876%_
                                         (##cdr _%$%e122456122869%_))
                                        (_%$%hd122457122873%_
                                         (##car _%$%e122456122869%_)))
                                    (if (gx#stx-pair? _%$%tl122458122876%_)
                                        (let ((_%$%e122459122879%_
                                               (gx#syntax-e
                                                _%$%tl122458122876%_)))
                                          (let ((_%$%tl122461122886%_
                                                 (##cdr _%$%e122459122879%_))
                                                (_%$%hd122460122883%_
                                                 (##car _%$%e122459122879%_)))
                                            (if (gx#identifier?
                                                 _%$%hd122460122883%_)
                                                (if (gx#free-identifier=?
                                                     |gerbil/core/contract~TypedDefinitions[1]#_g159985_|
                                                     _%$%hd122460122883%_)
                                                    (if (gx#stx-pair?
                                                         _%$%tl122461122886%_)
                                                        (let ((_%$%e122462122889%_
                                                               (gx#syntax-e
                                                                _%$%tl122461122886%_)))
                                                          (let ((_%$%tl122464122896%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%e122462122889%_))
                        (_%$%hd122463122893%_ (##car _%$%e122462122889%_)))
                    (if (gx#stx-pair/null? _%$%tl122464122896%_)
                        (let ((_%__splice154848154849%_
                               (gx#syntax-split-splice->vector
                                _%$%tl122464122896%_
                                '0)))
                          (let ((_%$%tl122467122902%_
                                 (##vector-ref _%__splice154848154849%_ '1))
                                (_%$%target122465122899%_
                                 (##vector-ref _%__splice154848154849%_ '0)))
                            (if (gx#stx-null? _%$%tl122467122902%_)
                                (_%__match154984154985%_
                                 _%$%e122450122849%_
                                 _%$%hd122451122853%_
                                 _%$%tl122452122856%_
                                 _%$%e122453122859%_
                                 _%$%hd122454122863%_
                                 _%$%tl122455122866%_
                                 _%$%e122456122869%_
                                 _%$%hd122457122873%_
                                 _%$%tl122458122876%_
                                 _%$%e122459122879%_
                                 _%$%hd122460122883%_
                                 _%$%tl122461122886%_
                                 _%$%e122462122889%_
                                 _%$%hd122463122893%_
                                 _%$%tl122464122896%_
                                 _%__splice154848154849%_
                                 _%$%target122465122899%_
                                 _%$%tl122467122902%_)
                                (_%__match155006155007%_
                                 _%$%e122450122849%_
                                 _%$%hd122451122853%_
                                 _%$%tl122452122856%_
                                 _%$%e122453122859%_
                                 _%$%hd122454122863%_
                                 _%$%tl122455122866%_
                                 _%$%e122456122869%_
                                 _%$%hd122457122873%_
                                 _%$%tl122458122876%_))))
                        (_%__match155006155007%_
                         _%$%e122450122849%_
                         _%$%hd122451122853%_
                         _%$%tl122452122856%_
                         _%$%e122453122859%_
                         _%$%hd122454122863%_
                         _%$%tl122455122866%_
                         _%$%e122456122869%_
                         _%$%hd122457122873%_
                         _%$%tl122458122876%_))))
                (_%__match155006155007%_
                 _%$%e122450122849%_
                 _%$%hd122451122853%_
                 _%$%tl122452122856%_
                 _%$%e122453122859%_
                 _%$%hd122454122863%_
                 _%$%tl122455122866%_
                 _%$%e122456122869%_
                 _%$%hd122457122873%_
                 _%$%tl122458122876%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match155006155007%_
                                                     _%$%e122450122849%_
                                                     _%$%hd122451122853%_
                                                     _%$%tl122452122856%_
                                                     _%$%e122453122859%_
                                                     _%$%hd122454122863%_
                                                     _%$%tl122455122866%_
                                                     _%$%e122456122869%_
                                                     _%$%hd122457122873%_
                                                     _%$%tl122458122876%_))
                                                (_%__match155006155007%_
                                                 _%$%e122450122849%_
                                                 _%$%hd122451122853%_
                                                 _%$%tl122452122856%_
                                                 _%$%e122453122859%_
                                                 _%$%hd122454122863%_
                                                 _%$%tl122455122866%_
                                                 _%$%e122456122869%_
                                                 _%$%hd122457122873%_
                                                 _%$%tl122458122876%_))))
                                        (_%__match155006155007%_
                                         _%$%e122450122849%_
                                         _%$%hd122451122853%_
                                         _%$%tl122452122856%_
                                         _%$%e122453122859%_
                                         _%$%hd122454122863%_
                                         _%$%tl122455122866%_
                                         _%$%e122456122869%_
                                         _%$%hd122457122873%_
                                         _%$%tl122458122876%_))))
                                (_%__match155062155063%_
                                 _%$%e122450122849%_
                                 _%$%hd122451122853%_
                                 _%$%tl122452122856%_
                                 _%$%e122453122859%_
                                 _%$%hd122454122863%_
                                 _%$%tl122455122866%_))
                            (_%__match155026155027%_
                             _%$%e122450122849%_
                             _%$%hd122451122853%_
                             _%$%tl122452122856%_
                             _%$%e122453122859%_
                             _%$%hd122454122863%_
                             _%$%tl122455122866%_))))
                     (_%__match154938154939%_
                      (lambda (_%$%e122429122969%_
                               _%$%hd122430122973%_
                               _%$%tl122431122976%_
                               _%$%e122432122979%_
                               _%$%hd122433122983%_
                               _%$%tl122434122986%_
                               _%$%e122435122989%_
                               _%$%hd122436122993%_
                               _%$%tl122437122996%_
                               _%__splice154844154845%_
                               _%$%target122438122999%_
                               _%$%tl122440123002%_)
                        (letrec ((_%$%loop122441123005%_
                                  (lambda (_%$%hd122439123009%_
                                           _%$%body122445123012%_)
                                    (if (gx#stx-pair? _%$%hd122439123009%_)
                                        (let ((_%$%e122442123014%_
                                               (gx#syntax-e
                                                _%$%hd122439123009%_)))
                                          (let ((_%$%lp-tl122444123021%_
                                                 (##cdr _%$%e122442123014%_))
                                                (_%$%lp-hd122443123018%_
                                                 (##car _%$%e122442123014%_)))
                                            (let ((__tmp159986
                                                   (cons _%$%lp-hd122443123018%_
                                                         _%$%body122445123012%_)))
                                              (declare (not safe))
                                              (_%$%loop122441123005%_
                                               _%$%lp-tl122444123021%_
                                               __tmp159986))))
                                        (let ((_%$%body122446123024%_
                                               (reverse _%$%body122445123012%_)))
                                          (_%__kont154842154843%_
                                           _%$%body122446123024%_
                                           _%$%hd122436122993%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop122441123005%_
                             _%$%target122438122999%_
                             '())))))
                     (_%__match154930154931%_
                      (lambda (_%$%e122429122969%_
                               _%$%hd122430122973%_
                               _%$%tl122431122976%_
                               _%$%e122432122979%_
                               _%$%hd122433122983%_
                               _%$%tl122434122986%_
                               _%$%e122435122989%_
                               _%$%hd122436122993%_
                               _%$%tl122437122996%_)
                        (if (gx#stx-pair/null? _%$%tl122437122996%_)
                            (let ((_%__splice154844154845%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl122437122996%_
                                    '0)))
                              (let ((_%$%tl122440123002%_
                                     (##vector-ref
                                      _%__splice154844154845%_
                                      '1))
                                    (_%$%target122438122999%_
                                     (##vector-ref
                                      _%__splice154844154845%_
                                      '0)))
                                (if (gx#stx-null? _%$%tl122440123002%_)
                                    (_%__match154938154939%_
                                     _%$%e122429122969%_
                                     _%$%hd122430122973%_
                                     _%$%tl122431122976%_
                                     _%$%e122432122979%_
                                     _%$%hd122433122983%_
                                     _%$%tl122434122986%_
                                     _%$%e122435122989%_
                                     _%$%hd122436122993%_
                                     _%$%tl122437122996%_
                                     _%__splice154844154845%_
                                     _%$%target122438122999%_
                                     _%$%tl122440123002%_)
                                    (_%__match155032155033%_
                                     _%$%e122429122969%_
                                     _%$%hd122430122973%_
                                     _%$%tl122431122976%_
                                     _%$%e122432122979%_
                                     _%$%hd122433122983%_
                                     _%$%tl122434122986%_
                                     _%$%e122435122989%_
                                     _%$%hd122436122993%_
                                     _%$%tl122437122996%_))))
                            (_%__match155032155033%_
                             _%$%e122429122969%_
                             _%$%hd122430122973%_
                             _%$%tl122431122976%_
                             _%$%e122432122979%_
                             _%$%hd122433122983%_
                             _%$%tl122434122986%_
                             _%$%e122435122989%_
                             _%$%hd122436122993%_
                             _%$%tl122437122996%_))))
                     (_%__match154908154909%_
                      (lambda (_%$%e122403123063%_
                               _%$%hd122404123067%_
                               _%$%tl122405123070%_
                               _%$%e122406123073%_
                               _%$%hd122407123077%_
                               _%$%tl122408123080%_
                               _%$%e122409123083%_
                               _%$%hd122410123087%_
                               _%$%tl122411123090%_
                               _%$%e122412123093%_
                               _%$%hd122413123097%_
                               _%$%tl122414123100%_
                               _%$%e122415123103%_
                               _%$%hd122416123107%_
                               _%$%tl122417123110%_
                               _%__splice154840154841%_
                               _%$%target122418123113%_
                               _%$%tl122420123116%_)
                        (letrec ((_%$%loop122421123119%_
                                  (lambda (_%$%hd122419123123%_
                                           _%$%body122425123126%_)
                                    (if (gx#stx-pair? _%$%hd122419123123%_)
                                        (let ((_%$%e122422123128%_
                                               (gx#syntax-e
                                                _%$%hd122419123123%_)))
                                          (let ((_%$%lp-tl122424123135%_
                                                 (##cdr _%$%e122422123128%_))
                                                (_%$%lp-hd122423123132%_
                                                 (##car _%$%e122422123128%_)))
                                            (let ((__tmp159987
                                                   (cons _%$%lp-hd122423123132%_
                                                         _%$%body122425123126%_)))
                                              (declare (not safe))
                                              (_%$%loop122421123119%_
                                               _%$%lp-tl122424123135%_
                                               __tmp159987))))
                                        (let ((_%$%body122426123138%_
                                               (reverse _%$%body122425123126%_)))
                                          (_%__kont154838154839%_
                                           _%$%body122426123138%_
                                           _%$%hd122416123107%_
                                           _%$%hd122410123087%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop122421123119%_
                             _%$%target122418123113%_
                             '()))))))
                (if (gx#stx-pair? _%__stx154835154837%_)
                    (let ((_%$%e122403123063%_
                           (gx#syntax-e _%__stx154835154837%_)))
                      (let ((_%$%tl122405123070%_ (##cdr _%$%e122403123063%_))
                            (_%$%hd122404123067%_ (##car _%$%e122403123063%_)))
                        (if (gx#stx-pair? _%$%tl122405123070%_)
                            (let ((_%$%e122406123073%_
                                   (gx#syntax-e _%$%tl122405123070%_)))
                              (let ((_%$%tl122408123080%_
                                     (##cdr _%$%e122406123073%_))
                                    (_%$%hd122407123077%_
                                     (##car _%$%e122406123073%_)))
                                (if (gx#identifier? _%$%hd122407123077%_)
                                    (if (gx#free-identifier=?
                                         |gerbil/core/contract~TypedDefinitions[1]#_g159988_|
                                         _%$%hd122407123077%_)
                                        (if (gx#stx-pair? _%$%tl122408123080%_)
                                            (let ((_%$%e122409123083%_
                                                   (gx#syntax-e
                                                    _%$%tl122408123080%_)))
                                              (let ((_%$%tl122411123090%_
                                                     (##cdr _%$%e122409123083%_))
                                                    (_%$%hd122410123087%_
                                                     (##car _%$%e122409123083%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl122411123090%_)
                                                    (let ((_%$%e122412123093%_
                                                           (gx#syntax-e
                                                            _%$%tl122411123090%_)))
                                                      (let ((_%$%tl122414123100%_
                                                             (##cdr _%$%e122412123093%_))
                                                            (_%$%hd122413123097%_
                                                             (##car _%$%e122412123093%_)))
                                                        (if (gx#identifier?
                                                             _%$%hd122413123097%_)
                                                            (if (gx#free-identifier=?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         |gerbil/core/contract~TypedDefinitions[1]#_g159989_|
                         _%$%hd122413123097%_)
                        (if (gx#stx-pair? _%$%tl122414123100%_)
                            (let ((_%$%e122415123103%_
                                   (gx#syntax-e _%$%tl122414123100%_)))
                              (let ((_%$%tl122417123110%_
                                     (##cdr _%$%e122415123103%_))
                                    (_%$%hd122416123107%_
                                     (##car _%$%e122415123103%_)))
                                (if (gx#stx-pair/null? _%$%tl122417123110%_)
                                    (let ((_%__splice154840154841%_
                                           (gx#syntax-split-splice->vector
                                            _%$%tl122417123110%_
                                            '0)))
                                      (let ((_%$%tl122420123116%_
                                             (##vector-ref
                                              _%__splice154840154841%_
                                              '1))
                                            (_%$%target122418123113%_
                                             (##vector-ref
                                              _%__splice154840154841%_
                                              '0)))
                                        (if (gx#stx-null? _%$%tl122420123116%_)
                                            (_%__match154908154909%_
                                             _%$%e122403123063%_
                                             _%$%hd122404123067%_
                                             _%$%tl122405123070%_
                                             _%$%e122406123073%_
                                             _%$%hd122407123077%_
                                             _%$%tl122408123080%_
                                             _%$%e122409123083%_
                                             _%$%hd122410123087%_
                                             _%$%tl122411123090%_
                                             _%$%e122412123093%_
                                             _%$%hd122413123097%_
                                             _%$%tl122414123100%_
                                             _%$%e122415123103%_
                                             _%$%hd122416123107%_
                                             _%$%tl122417123110%_
                                             _%__splice154840154841%_
                                             _%$%target122418123113%_
                                             _%$%tl122420123116%_)
                                            (_%__match154930154931%_
                                             _%$%e122403123063%_
                                             _%$%hd122404123067%_
                                             _%$%tl122405123070%_
                                             _%$%e122406123073%_
                                             _%$%hd122407123077%_
                                             _%$%tl122408123080%_
                                             _%$%e122409123083%_
                                             _%$%hd122410123087%_
                                             _%$%tl122411123090%_))))
                                    (_%__match154930154931%_
                                     _%$%e122403123063%_
                                     _%$%hd122404123067%_
                                     _%$%tl122405123070%_
                                     _%$%e122406123073%_
                                     _%$%hd122407123077%_
                                     _%$%tl122408123080%_
                                     _%$%e122409123083%_
                                     _%$%hd122410123087%_
                                     _%$%tl122411123090%_))))
                            (_%__match154930154931%_
                             _%$%e122403123063%_
                             _%$%hd122404123067%_
                             _%$%tl122405123070%_
                             _%$%e122406123073%_
                             _%$%hd122407123077%_
                             _%$%tl122408123080%_
                             _%$%e122409123083%_
                             _%$%hd122410123087%_
                             _%$%tl122411123090%_))
                        (_%__match154930154931%_
                         _%$%e122403123063%_
                         _%$%hd122404123067%_
                         _%$%tl122405123070%_
                         _%$%e122406123073%_
                         _%$%hd122407123077%_
                         _%$%tl122408123080%_
                         _%$%e122409123083%_
                         _%$%hd122410123087%_
                         _%$%tl122411123090%_))
                    (_%__match154930154931%_
                     _%$%e122403123063%_
                     _%$%hd122404123067%_
                     _%$%tl122405123070%_
                     _%$%e122406123073%_
                     _%$%hd122407123077%_
                     _%$%tl122408123080%_
                     _%$%e122409123083%_
                     _%$%hd122410123087%_
                     _%$%tl122411123090%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match154930154931%_
                                                     _%$%e122403123063%_
                                                     _%$%hd122404123067%_
                                                     _%$%tl122405123070%_
                                                     _%$%e122406123073%_
                                                     _%$%hd122407123077%_
                                                     _%$%tl122408123080%_
                                                     _%$%e122409123083%_
                                                     _%$%hd122410123087%_
                                                     _%$%tl122411123090%_))))
                                            (_%__match155062155063%_
                                             _%$%e122403123063%_
                                             _%$%hd122404123067%_
                                             _%$%tl122405123070%_
                                             _%$%e122406123073%_
                                             _%$%hd122407123077%_
                                             _%$%tl122408123080%_))
                                        (_%__match154952154953%_
                                         _%$%e122403123063%_
                                         _%$%hd122404123067%_
                                         _%$%tl122405123070%_
                                         _%$%e122406123073%_
                                         _%$%hd122407123077%_
                                         _%$%tl122408123080%_))
                                    (_%__match155026155027%_
                                     _%$%e122403123063%_
                                     _%$%hd122404123067%_
                                     _%$%tl122405123070%_
                                     _%$%e122406123073%_
                                     _%$%hd122407123077%_
                                     _%$%tl122408123080%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g122398122540%_)))))
                    (let () (declare (not safe)) (_%$%g122398122540%_)))))))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#def*/c|
      (lambda (_%$stx123431%_)
        (let* ((_%__stx155073155075%_ _%$stx123431%_)
               (_%$%g123436123493%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx155073155075%_))))
          (let ((_%__kont155076155077%_
                 (lambda (_%$%g123438123679%_
                          _%$%g123439123681%_
                          _%$%g123440123682%_)
                   (cons (gx#datum->syntax '#f 'def/c)
                         (cons (cons (gx#datum->syntax '#f '@method)
                                     (foldr (lambda (_%$%g123707123712%_
                                                     _%$%g123708123715%_)
                                              (cons _%$%g123707123712%_
                                                    _%$%g123708123715%_))
                                            '()
                                            _%$%g123440123682%_))
                               (cons _%$%g123439123681%_
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'case-lambda/c)
                                                 (foldr (lambda (_%$%g123709123718%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g123710123721%_)
                  (cons _%$%g123709123718%_ _%$%g123710123721%_))
                '()
                _%$%g123438123679%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '()))))))
                (_%__kont155082155083%_
                 (lambda (_%$%g123471123548%_ _%$%g123472123550%_)
                   (cons (gx#datum->syntax '#f 'def/c)
                         (cons _%$%g123472123550%_
                               (cons (cons (gx#datum->syntax
                                            '#f
                                            'case-lambda/c)
                                           (foldr (lambda (_%$%g123567123570%_
                                                           _%$%g123568123573%_)
                                                    (cons _%$%g123567123570%_
                                                          _%$%g123568123573%_))
                                                  '()
                                                  _%$%g123471123548%_))
                                     '()))))))
            (let* ((_%__match155136155137%_
                    (lambda (_%$%e123473123500%_
                             _%$%hd123474123504%_
                             _%$%tl123475123507%_
                             _%$%e123476123510%_
                             _%$%hd123477123514%_
                             _%$%tl123478123517%_
                             _%__splice155084155085%_
                             _%$%target123479123520%_
                             _%$%tl123481123523%_)
                      (letrec ((_%$%loop123482123526%_
                                (lambda (_%$%hd123480123530%_
                                         _%$%clause123486123533%_)
                                  (if (gx#stx-pair? _%$%hd123480123530%_)
                                      (let ((_%$%e123483123535%_
                                             (gx#syntax-e
                                              _%$%hd123480123530%_)))
                                        (let ((_%$%lp-tl123485123542%_
                                               (##cdr _%$%e123483123535%_))
                                              (_%$%lp-hd123484123539%_
                                               (##car _%$%e123483123535%_)))
                                          (let ((__tmp159990
                                                 (cons _%$%lp-hd123484123539%_
                                                       _%$%clause123486123533%_)))
                                            (declare (not safe))
                                            (_%$%loop123482123526%_
                                             _%$%lp-tl123485123542%_
                                             __tmp159990))))
                                      (let ((_%$%clause123487123545%_
                                             (reverse _%$%clause123486123533%_)))
                                        (_%__kont155082155083%_
                                         _%$%clause123487123545%_
                                         _%$%hd123477123514%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop123482123526%_
                           _%$%target123479123520%_
                           '())))))
                   (_%__match155128155129%_
                    (lambda (_%$%e123473123500%_
                             _%$%hd123474123504%_
                             _%$%tl123475123507%_
                             _%$%e123476123510%_
                             _%$%hd123477123514%_
                             _%$%tl123478123517%_)
                      (if (gx#stx-pair/null? _%$%tl123478123517%_)
                          (let ((_%__splice155084155085%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl123478123517%_
                                  '0)))
                            (let ((_%$%tl123481123523%_
                                   (##vector-ref _%__splice155084155085%_ '1))
                                  (_%$%target123479123520%_
                                   (##vector-ref _%__splice155084155085%_ '0)))
                              (if (gx#stx-null? _%$%tl123481123523%_)
                                  (_%__match155136155137%_
                                   _%$%e123473123500%_
                                   _%$%hd123474123504%_
                                   _%$%tl123475123507%_
                                   _%$%e123476123510%_
                                   _%$%hd123477123514%_
                                   _%$%tl123478123517%_
                                   _%__splice155084155085%_
                                   _%$%target123479123520%_
                                   _%$%tl123481123523%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g123436123493%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g123436123493%_)))))
                   (_%__match155116155117%_
                    (lambda (_%$%e123441123583%_
                             _%$%hd123442123587%_
                             _%$%tl123443123590%_
                             _%$%e123444123593%_
                             _%$%hd123445123597%_
                             _%$%tl123446123600%_
                             _%$%e123447123603%_
                             _%$%hd123448123607%_
                             _%$%tl123449123610%_
                             _%__splice155078155079%_
                             _%$%target123450123613%_
                             _%$%tl123452123616%_)
                      (letrec ((_%$%loop123453123619%_
                                (lambda (_%$%hd123451123623%_
                                         _%$%param123457123626%_)
                                  (if (gx#stx-pair? _%$%hd123451123623%_)
                                      (let ((_%$%e123454123628%_
                                             (gx#syntax-e
                                              _%$%hd123451123623%_)))
                                        (let ((_%$%lp-tl123456123635%_
                                               (##cdr _%$%e123454123628%_))
                                              (_%$%lp-hd123455123632%_
                                               (##car _%$%e123454123628%_)))
                                          (let ((__tmp159991
                                                 (cons _%$%lp-hd123455123632%_
                                                       _%$%param123457123626%_)))
                                            (declare (not safe))
                                            (_%$%loop123453123619%_
                                             _%$%lp-tl123456123635%_
                                             __tmp159991))))
                                      (let ((_%$%param123458123638%_
                                             (reverse _%$%param123457123626%_)))
                                        (if (gx#stx-pair? _%$%tl123446123600%_)
                                            (let ((_%$%e123459123641%_
                                                   (gx#syntax-e
                                                    _%$%tl123446123600%_)))
                                              (let ((_%$%tl123461123648%_
                                                     (##cdr _%$%e123459123641%_))
                                                    (_%$%hd123460123645%_
                                                     (##car _%$%e123459123641%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl123461123648%_)
                                                    (let ((_%__splice155080155081%_
                                                           (gx#syntax-split-splice->vector
                                                            _%$%tl123461123648%_
                                                            '0)))
                                                      (let ((_%$%tl123464123654%_
                                                             (##vector-ref
                                                              _%__splice155080155081%_
                                                              '1))
                                                            (_%$%target123462123651%_
                                                             (##vector-ref
                                                              _%__splice155080155081%_
                                                              '0)))
                                                        (if (gx#stx-null?
                                                             _%$%tl123464123654%_)
                                                            (letrec ((_%$%loop123465123657%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (lambda (_%$%hd123463123661%_
                                       _%$%clause123469123664%_)
                                (if (gx#stx-pair? _%$%hd123463123661%_)
                                    (let ((_%$%e123466123666%_
                                           (gx#syntax-e _%$%hd123463123661%_)))
                                      (let ((_%$%lp-tl123468123673%_
                                             (##cdr _%$%e123466123666%_))
                                            (_%$%lp-hd123467123670%_
                                             (##car _%$%e123466123666%_)))
                                        (let ((__tmp159992
                                               (cons _%$%lp-hd123467123670%_
                                                     _%$%clause123469123664%_)))
                                          (declare (not safe))
                                          (_%$%loop123465123657%_
                                           _%$%lp-tl123468123673%_
                                           __tmp159992))))
                                    (let ((_%$%clause123470123676%_
                                           (reverse _%$%clause123469123664%_)))
                                      (_%__kont155076155077%_
                                       _%$%clause123470123676%_
                                       _%$%hd123460123645%_
                                       _%$%param123458123638%_))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop123465123657%_ _%$%target123462123651%_ '())))
                    (_%__match155128155129%_
                     _%$%e123441123583%_
                     _%$%hd123442123587%_
                     _%$%tl123443123590%_
                     _%$%e123444123593%_
                     _%$%hd123445123597%_
                     _%$%tl123446123600%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match155128155129%_
                                                     _%$%e123441123583%_
                                                     _%$%hd123442123587%_
                                                     _%$%tl123443123590%_
                                                     _%$%e123444123593%_
                                                     _%$%hd123445123597%_
                                                     _%$%tl123446123600%_))))
                                            (_%__match155128155129%_
                                             _%$%e123441123583%_
                                             _%$%hd123442123587%_
                                             _%$%tl123443123590%_
                                             _%$%e123444123593%_
                                             _%$%hd123445123597%_
                                             _%$%tl123446123600%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop123453123619%_
                           _%$%target123450123613%_
                           '()))))))
              (if (gx#stx-pair? _%__stx155073155075%_)
                  (let ((_%$%e123441123583%_
                         (gx#syntax-e _%__stx155073155075%_)))
                    (let ((_%$%tl123443123590%_ (##cdr _%$%e123441123583%_))
                          (_%$%hd123442123587%_ (##car _%$%e123441123583%_)))
                      (if (gx#stx-pair? _%$%tl123443123590%_)
                          (let ((_%$%e123444123593%_
                                 (gx#syntax-e _%$%tl123443123590%_)))
                            (let ((_%$%tl123446123600%_
                                   (##cdr _%$%e123444123593%_))
                                  (_%$%hd123445123597%_
                                   (##car _%$%e123444123593%_)))
                              (if (gx#stx-pair? _%$%hd123445123597%_)
                                  (let ((_%$%e123447123603%_
                                         (gx#syntax-e _%$%hd123445123597%_)))
                                    (let ((_%$%tl123449123610%_
                                           (##cdr _%$%e123447123603%_))
                                          (_%$%hd123448123607%_
                                           (##car _%$%e123447123603%_)))
                                      (if (gx#identifier? _%$%hd123448123607%_)
                                          (if (gx#free-identifier=?
                                               |gerbil/core/contract~TypedDefinitions[1]#_g159993_|
                                               _%$%hd123448123607%_)
                                              (if (gx#stx-pair/null?
                                                   _%$%tl123449123610%_)
                                                  (let ((_%__splice155078155079%_
                                                         (gx#syntax-split-splice->vector
                                                          _%$%tl123449123610%_
                                                          '0)))
                                                    (let ((_%$%tl123452123616%_
                                                           (##vector-ref
                                                            _%__splice155078155079%_
                                                            '1))
                                                          (_%$%target123450123613%_
                                                           (##vector-ref
                                                            _%__splice155078155079%_
                                                            '0)))
                                                      (if (gx#stx-null?
                                                           _%$%tl123452123616%_)
                                                          (_%__match155116155117%_
                                                           _%$%e123441123583%_
                                                           _%$%hd123442123587%_
                                                           _%$%tl123443123590%_
                                                           _%$%e123444123593%_
                                                           _%$%hd123445123597%_
                                                           _%$%tl123446123600%_
                                                           _%$%e123447123603%_
                                                           _%$%hd123448123607%_
                                                           _%$%tl123449123610%_
                                                           _%__splice155078155079%_
                                                           _%$%target123450123613%_
                                                           _%$%tl123452123616%_)
                                                          (_%__match155128155129%_
                                                           _%$%e123441123583%_
                                                           _%$%hd123442123587%_
                                                           _%$%tl123443123590%_
                                                           _%$%e123444123593%_
                                                           _%$%hd123445123597%_
                                                           _%$%tl123446123600%_))))
                                                  (_%__match155128155129%_
                                                   _%$%e123441123583%_
                                                   _%$%hd123442123587%_
                                                   _%$%tl123443123590%_
                                                   _%$%e123444123593%_
                                                   _%$%hd123445123597%_
                                                   _%$%tl123446123600%_))
                                              (_%__match155128155129%_
                                               _%$%e123441123583%_
                                               _%$%hd123442123587%_
                                               _%$%tl123443123590%_
                                               _%$%e123444123593%_
                                               _%$%hd123445123597%_
                                               _%$%tl123446123600%_))
                                          (_%__match155128155129%_
                                           _%$%e123441123583%_
                                           _%$%hd123442123587%_
                                           _%$%tl123443123590%_
                                           _%$%e123444123593%_
                                           _%$%hd123445123597%_
                                           _%$%tl123446123600%_))))
                                  (_%__match155128155129%_
                                   _%$%e123441123583%_
                                   _%$%hd123442123587%_
                                   _%$%tl123443123590%_
                                   _%$%e123444123593%_
                                   _%$%hd123445123597%_
                                   _%$%tl123446123600%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g123436123493%_)))))
                  (let () (declare (not safe)) (_%$%g123436123493%_))))))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#case-lambda/c|
      (lambda (_%stx123731%_)
        (letrec* ((_%is-clause-signature?123734%_
                   (lambda (_%clause124538%_)
                     (let* ((_%__stx155139155141%_ _%clause124538%_)
                            (_%$%g124542124584%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx155139155141%_))))
                       (let ((_%__kont155142155143%_
                              (lambda (_%$%g124544124712%_
                                       _%$%g124545124714%_
                                       _%$%g124546124715%_)
                                '#t))
                             (_%__kont155146155147%_
                              (lambda (_%$%g124565124629%_ _%$%g124566124631%_)
                                (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                                 _%$%g124566124631%_))))
                         (let* ((_%__match155194155195%_
                                 (lambda (_%$%e124567124591%_
                                          _%$%hd124568124595%_
                                          _%$%tl124569124598%_
                                          _%__splice155148155149%_
                                          _%$%target124570124601%_
                                          _%$%tl124572124604%_)
                                   (letrec ((_%$%loop124573124607%_
                                             (lambda (_%$%hd124571124611%_
                                                      _%$%body124577124614%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd124571124611%_)
                                                   (let ((_%$%e124574124616%_
                                                          (gx#syntax-e
                                                           _%$%hd124571124611%_)))
                                                     (let ((_%$%lp-tl124576124623%_
                                                            (##cdr _%$%e124574124616%_))
                                                           (_%$%lp-hd124575124620%_
                                                            (##car _%$%e124574124616%_)))
                                                       (let ((__tmp159994
                                                              (cons _%$%lp-hd124575124620%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%body124577124614%_)))
                 (declare (not safe))
                 (_%$%loop124573124607%_
                  _%$%lp-tl124576124623%_
                  __tmp159994))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%body124578124626%_
                                                          (reverse _%$%body124577124614%_)))
                                                     (_%__kont155146155147%_
                                                      _%$%body124578124626%_
                                                      _%$%hd124568124595%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop124573124607%_
                                        _%$%target124570124601%_
                                        '())))))
                                (_%__match155186155187%_
                                 (lambda (_%$%e124567124591%_
                                          _%$%hd124568124595%_
                                          _%$%tl124569124598%_)
                                   (if (gx#stx-pair/null? _%$%tl124569124598%_)
                                       (let ((_%__splice155148155149%_
                                              (gx#syntax-split-splice->vector
                                               _%$%tl124569124598%_
                                               '0)))
                                         (let ((_%$%tl124572124604%_
                                                (##vector-ref
                                                 _%__splice155148155149%_
                                                 '1))
                                               (_%$%target124570124601%_
                                                (##vector-ref
                                                 _%__splice155148155149%_
                                                 '0)))
                                           (if (gx#stx-null?
                                                _%$%tl124572124604%_)
                                               (_%__match155194155195%_
                                                _%$%e124567124591%_
                                                _%$%hd124568124595%_
                                                _%$%tl124569124598%_
                                                _%__splice155148155149%_
                                                _%$%target124570124601%_
                                                _%$%tl124572124604%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g124542124584%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g124542124584%_)))))
                                (_%__match155180155181%_
                                 (lambda (_%$%e124547124654%_
                                          _%$%hd124548124658%_
                                          _%$%tl124549124661%_
                                          _%$%e124550124664%_
                                          _%$%hd124551124668%_
                                          _%$%tl124552124671%_
                                          _%$%e124553124674%_
                                          _%$%hd124554124678%_
                                          _%$%tl124555124681%_
                                          _%__splice155144155145%_
                                          _%$%target124556124684%_
                                          _%$%tl124558124687%_)
                                   (letrec ((_%$%loop124559124690%_
                                             (lambda (_%$%hd124557124694%_
                                                      _%$%body124563124697%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd124557124694%_)
                                                   (let ((_%$%e124560124699%_
                                                          (gx#syntax-e
                                                           _%$%hd124557124694%_)))
                                                     (let ((_%$%lp-tl124562124706%_
                                                            (##cdr _%$%e124560124699%_))
                                                           (_%$%lp-hd124561124703%_
                                                            (##car _%$%e124560124699%_)))
                                                       (let ((__tmp159995
                                                              (cons _%$%lp-hd124561124703%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%body124563124697%_)))
                 (declare (not safe))
                 (_%$%loop124559124690%_
                  _%$%lp-tl124562124706%_
                  __tmp159995))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%body124564124709%_
                                                          (reverse _%$%body124563124697%_)))
                                                     (_%__kont155142155143%_
                                                      _%$%body124564124709%_
                                                      _%$%hd124554124678%_
                                                      _%$%hd124548124658%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop124559124690%_
                                        _%$%target124556124684%_
                                        '()))))))
                           (if (gx#stx-pair? _%__stx155139155141%_)
                               (let ((_%$%e124547124654%_
                                      (gx#syntax-e _%__stx155139155141%_)))
                                 (let ((_%$%tl124549124661%_
                                        (##cdr _%$%e124547124654%_))
                                       (_%$%hd124548124658%_
                                        (##car _%$%e124547124654%_)))
                                   (if (gx#stx-pair? _%$%tl124549124661%_)
                                       (let ((_%$%e124550124664%_
                                              (gx#syntax-e
                                               _%$%tl124549124661%_)))
                                         (let ((_%$%tl124552124671%_
                                                (##cdr _%$%e124550124664%_))
                                               (_%$%hd124551124668%_
                                                (##car _%$%e124550124664%_)))
                                           (if (gx#identifier?
                                                _%$%hd124551124668%_)
                                               (if (gx#free-identifier=?
                                                    |gerbil/core/contract~TypedDefinitions[1]#_g159996_|
                                                    _%$%hd124551124668%_)
                                                   (if (gx#stx-pair?
                                                        _%$%tl124552124671%_)
                                                       (let ((_%$%e124553124674%_
                                                              (gx#syntax-e
                                                               _%$%tl124552124671%_)))
                                                         (let ((_%$%tl124555124681%_
                                                                (##cdr _%$%e124553124674%_))
                                                               (_%$%hd124554124678%_
                                                                (##car _%$%e124553124674%_)))
                                                           (if (gx#stx-pair/null?
                                                                _%$%tl124555124681%_)
                                                               (let ((_%__splice155144155145%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-split-splice->vector
                               _%$%tl124555124681%_
                               '0)))
                         (let ((_%$%tl124558124687%_
                                (##vector-ref _%__splice155144155145%_ '1))
                               (_%$%target124556124684%_
                                (##vector-ref _%__splice155144155145%_ '0)))
                           (if (gx#stx-null? _%$%tl124558124687%_)
                               (_%__match155180155181%_
                                _%$%e124547124654%_
                                _%$%hd124548124658%_
                                _%$%tl124549124661%_
                                _%$%e124550124664%_
                                _%$%hd124551124668%_
                                _%$%tl124552124671%_
                                _%$%e124553124674%_
                                _%$%hd124554124678%_
                                _%$%tl124555124681%_
                                _%__splice155144155145%_
                                _%$%target124556124684%_
                                _%$%tl124558124687%_)
                               (_%__match155186155187%_
                                _%$%e124547124654%_
                                _%$%hd124548124658%_
                                _%$%tl124549124661%_))))
                       (_%__match155186155187%_
                        _%$%e124547124654%_
                        _%$%hd124548124658%_
                        _%$%tl124549124661%_))))
               (_%__match155186155187%_
                _%$%e124547124654%_
                _%$%hd124548124658%_
                _%$%tl124549124661%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__match155186155187%_
                                                    _%$%e124547124654%_
                                                    _%$%hd124548124658%_
                                                    _%$%tl124549124661%_))
                                               (_%__match155186155187%_
                                                _%$%e124547124654%_
                                                _%$%hd124548124658%_
                                                _%$%tl124549124661%_))))
                                       (_%__match155186155187%_
                                        _%$%e124547124654%_
                                        _%$%hd124548124658%_
                                        _%$%tl124549124661%_))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g124542124584%_))))))))
                  (_%clause-e__145551145553%_
                   (lambda (_%clause124185%_ _%options124187%_)
                     (let* ((_%__stx155197155199%_ _%clause124185%_)
                            (_%$%g124190124232%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx155197155199%_))))
                       (let ((_%__kont155200155201%_
                              (lambda (_%$%g124192124368%_
                                       _%$%g124193124370%_
                                       _%$%g124194124371%_)
                                (if (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                                     _%$%g124194124371%_)
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (|gerbil/core/contract~Interface[1]#check-signature!__%|
                                         '#f
                                         '#f
                                         '#f
                                         _%stx123731%_
                                         _%$%g124194124371%_
                                         _%$%g124193124370%_))
                                      (let* ((_%$%g124391124415%_
                                              (lambda (_%$%g124392124411%_)
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g124392124411%_)))
                                             (_%$%g124390124508%_
                                              (lambda (_%$%g124392124419%_)
                                                (if (gx#stx-pair?
                                                     _%$%g124392124419%_)
                                                    (let ((_%$%e124395124422%_
                                                           (gx#syntax-e
                                                            _%$%g124392124419%_)))
                                                      (let ((_%$%hd124396124426%_
                                                             (##car _%$%e124395124422%_))
                                                            (_%$%tl124397124429%_
                                                             (##cdr _%$%e124395124422%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl124397124429%_)
                                                            (let ((_%$%e124398124432%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl124397124429%_)))
                      (let ((_%$%hd124399124436%_ (##car _%$%e124398124432%_))
                            (_%$%tl124400124439%_ (##cdr _%$%e124398124432%_)))
                        (if (gx#stx-pair/null? _%$%hd124399124436%_)
                            (let ((_g159997_
                                   (gx#syntax-split-splice
                                    _%$%hd124399124436%_
                                    '0)))
                              (begin
                                (let ((_g159998_
                                       (if (##values? _g159997_)
                                           (##values-length _g159997_)
                                           1)))
                                  (if (not (##fx= _g159998_ 2))
                                      (error "Context expects 2 values"
                                             _g159998_)))
                                (let ((_%$%target124401124442%_
                                       (##values-ref _g159997_ 0))
                                      (_%$%tl124403124445%_
                                       (##values-ref _g159997_ 1)))
                                  (if (gx#stx-null? _%$%tl124403124445%_)
                                      (letrec ((_%$%loop124404124448%_
                                                (lambda (_%$%hd124402124452%_
                                                         _%$%option124408124455%_)
                                                  (if (gx#stx-pair?
                                                       _%$%hd124402124452%_)
                                                      (let ((_%$%e124405124457%_
                                                             (gx#syntax-e
                                                              _%$%hd124402124452%_)))
                                                        (let ((_%$%lp-hd124406124461%_
                                                               (##car _%$%e124405124457%_))
                                                              (_%$%lp-tl124407124464%_
                                                               (##cdr _%$%e124405124457%_)))
                                                          (let ((__tmp159999
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd124406124461%_
                               _%$%option124408124455%_)))
                    (declare (not safe))
                    (_%$%loop124404124448%_
                     _%$%lp-tl124407124464%_
                     __tmp159999))))
              (let ((_%$%option124409124467%_
                     (reverse _%$%option124408124455%_)))
                (if (gx#stx-null? _%$%tl124400124439%_)
                    (cons _%$%hd124396124426%_
                          (cons (cons (gx#datum->syntax
                                       '#f
                                       'with-procedure-signature)
                                      (cons (cons _%$%g124194124371%_
                                                  (cons _%$%g124193124370%_
                                                        '()))
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'with-procedure-contract)
                                                        (foldr (lambda (_%$%g124491124496%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g124492124499%_)
                         (cons _%$%g124491124496%_ _%$%g124492124499%_))
                       (cons _%$%g124194124371%_
                             (foldr (lambda (_%$%g124493124502%_
                                             _%$%g124494124505%_)
                                      (cons _%$%g124493124502%_
                                            _%$%g124494124505%_))
                                    '()
                                    _%$%g124192124368%_))
                       _%$%option124409124467%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                '()))
                    (let ()
                      (declare (not safe))
                      (_%$%g124391124415%_ _%$%g124392124419%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop124404124448%_
                                           _%$%target124401124442%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g124391124415%_
                                         _%$%g124392124419%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g124391124415%_ _%$%g124392124419%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g124391124415%_ _%$%g124392124419%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g124391124415%_
                                                       _%$%g124392124419%_)))))
                                             (__tmp160000
                                              (list (let ()
                                                      (declare (not safe))
                                                      (|gerbil/core/contract~Interface[1]#signature-arguments-in__0|
                                                       _%$%g124194124371%_))
                                                    _%options124187%_)))
                                        (declare (not safe))
                                        (_%$%g124390124508%_ __tmp160000)))
                                    (cons _%$%g124194124371%_
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'with-procedure-signature)
                                                      (cons (cons '#f
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%g124193124370%_ '()))
                    (foldr (lambda (_%$%g124511124514%_ _%$%g124512124517%_)
                             (cons _%$%g124511124514%_ _%$%g124512124517%_))
                           '()
                           _%$%g124192124368%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '())))))
                             (_%__kont155204155205%_
                              (lambda (_%$%g124213124277%_ _%$%g124214124279%_)
                                (if (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                                     _%$%g124214124279%_)
                                    (let ((__tmp160001
                                           (cons _%$%g124214124279%_
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        '=>)
                                                       (cons '#f
                                                             (foldr (lambda (_%$%g124294124297%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%$%g124295124300%_)
                              (cons _%$%g124294124297%_ _%$%g124295124300%_))
                            '()
                            _%$%g124213124277%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (declare (not safe))
                                      (_%clause-e__145551145553%_
                                       __tmp160001
                                       _%options124187%_))
                                    _%clause124185%_))))
                         (let* ((_%__match155252155253%_
                                 (lambda (_%$%e124215124239%_
                                          _%$%hd124216124243%_
                                          _%$%tl124217124246%_
                                          _%__splice155206155207%_
                                          _%$%target124218124249%_
                                          _%$%tl124220124252%_)
                                   (letrec ((_%$%loop124221124255%_
                                             (lambda (_%$%hd124219124259%_
                                                      _%$%body124225124262%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd124219124259%_)
                                                   (let ((_%$%e124222124264%_
                                                          (gx#syntax-e
                                                           _%$%hd124219124259%_)))
                                                     (let ((_%$%lp-tl124224124271%_
                                                            (##cdr _%$%e124222124264%_))
                                                           (_%$%lp-hd124223124268%_
                                                            (##car _%$%e124222124264%_)))
                                                       (let ((__tmp160002
                                                              (cons _%$%lp-hd124223124268%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%body124225124262%_)))
                 (declare (not safe))
                 (_%$%loop124221124255%_
                  _%$%lp-tl124224124271%_
                  __tmp160002))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%body124226124274%_
                                                          (reverse _%$%body124225124262%_)))
                                                     (_%__kont155204155205%_
                                                      _%$%body124226124274%_
                                                      _%$%hd124216124243%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop124221124255%_
                                        _%$%target124218124249%_
                                        '())))))
                                (_%__match155244155245%_
                                 (lambda (_%$%e124215124239%_
                                          _%$%hd124216124243%_
                                          _%$%tl124217124246%_)
                                   (if (gx#stx-pair/null? _%$%tl124217124246%_)
                                       (let ((_%__splice155206155207%_
                                              (gx#syntax-split-splice->vector
                                               _%$%tl124217124246%_
                                               '0)))
                                         (let ((_%$%tl124220124252%_
                                                (##vector-ref
                                                 _%__splice155206155207%_
                                                 '1))
                                               (_%$%target124218124249%_
                                                (##vector-ref
                                                 _%__splice155206155207%_
                                                 '0)))
                                           (if (gx#stx-null?
                                                _%$%tl124220124252%_)
                                               (_%__match155252155253%_
                                                _%$%e124215124239%_
                                                _%$%hd124216124243%_
                                                _%$%tl124217124246%_
                                                _%__splice155206155207%_
                                                _%$%target124218124249%_
                                                _%$%tl124220124252%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g124190124232%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g124190124232%_)))))
                                (_%__match155238155239%_
                                 (lambda (_%$%e124195124310%_
                                          _%$%hd124196124314%_
                                          _%$%tl124197124317%_
                                          _%$%e124198124320%_
                                          _%$%hd124199124324%_
                                          _%$%tl124200124327%_
                                          _%$%e124201124330%_
                                          _%$%hd124202124334%_
                                          _%$%tl124203124337%_
                                          _%__splice155202155203%_
                                          _%$%target124204124340%_
                                          _%$%tl124206124343%_)
                                   (letrec ((_%$%loop124207124346%_
                                             (lambda (_%$%hd124205124350%_
                                                      _%$%body124211124353%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd124205124350%_)
                                                   (let ((_%$%e124208124355%_
                                                          (gx#syntax-e
                                                           _%$%hd124205124350%_)))
                                                     (let ((_%$%lp-tl124210124362%_
                                                            (##cdr _%$%e124208124355%_))
                                                           (_%$%lp-hd124209124359%_
                                                            (##car _%$%e124208124355%_)))
                                                       (let ((__tmp160003
                                                              (cons _%$%lp-hd124209124359%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%body124211124353%_)))
                 (declare (not safe))
                 (_%$%loop124207124346%_
                  _%$%lp-tl124210124362%_
                  __tmp160003))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%body124212124365%_
                                                          (reverse _%$%body124211124353%_)))
                                                     (_%__kont155200155201%_
                                                      _%$%body124212124365%_
                                                      _%$%hd124202124334%_
                                                      _%$%hd124196124314%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop124207124346%_
                                        _%$%target124204124340%_
                                        '()))))))
                           (if (gx#stx-pair? _%__stx155197155199%_)
                               (let ((_%$%e124195124310%_
                                      (gx#syntax-e _%__stx155197155199%_)))
                                 (let ((_%$%tl124197124317%_
                                        (##cdr _%$%e124195124310%_))
                                       (_%$%hd124196124314%_
                                        (##car _%$%e124195124310%_)))
                                   (if (gx#stx-pair? _%$%tl124197124317%_)
                                       (let ((_%$%e124198124320%_
                                              (gx#syntax-e
                                               _%$%tl124197124317%_)))
                                         (let ((_%$%tl124200124327%_
                                                (##cdr _%$%e124198124320%_))
                                               (_%$%hd124199124324%_
                                                (##car _%$%e124198124320%_)))
                                           (if (gx#identifier?
                                                _%$%hd124199124324%_)
                                               (if (gx#free-identifier=?
                                                    |gerbil/core/contract~TypedDefinitions[1]#_g160004_|
                                                    _%$%hd124199124324%_)
                                                   (if (gx#stx-pair?
                                                        _%$%tl124200124327%_)
                                                       (let ((_%$%e124201124330%_
                                                              (gx#syntax-e
                                                               _%$%tl124200124327%_)))
                                                         (let ((_%$%tl124203124337%_
                                                                (##cdr _%$%e124201124330%_))
                                                               (_%$%hd124202124334%_
                                                                (##car _%$%e124201124330%_)))
                                                           (if (gx#stx-pair/null?
                                                                _%$%tl124203124337%_)
                                                               (let ((_%__splice155202155203%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-split-splice->vector
                               _%$%tl124203124337%_
                               '0)))
                         (let ((_%$%tl124206124343%_
                                (##vector-ref _%__splice155202155203%_ '1))
                               (_%$%target124204124340%_
                                (##vector-ref _%__splice155202155203%_ '0)))
                           (if (gx#stx-null? _%$%tl124206124343%_)
                               (_%__match155238155239%_
                                _%$%e124195124310%_
                                _%$%hd124196124314%_
                                _%$%tl124197124317%_
                                _%$%e124198124320%_
                                _%$%hd124199124324%_
                                _%$%tl124200124327%_
                                _%$%e124201124330%_
                                _%$%hd124202124334%_
                                _%$%tl124203124337%_
                                _%__splice155202155203%_
                                _%$%target124204124340%_
                                _%$%tl124206124343%_)
                               (_%__match155244155245%_
                                _%$%e124195124310%_
                                _%$%hd124196124314%_
                                _%$%tl124197124317%_))))
                       (_%__match155244155245%_
                        _%$%e124195124310%_
                        _%$%hd124196124314%_
                        _%$%tl124197124317%_))))
               (_%__match155244155245%_
                _%$%e124195124310%_
                _%$%hd124196124314%_
                _%$%tl124197124317%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__match155244155245%_
                                                    _%$%e124195124310%_
                                                    _%$%hd124196124314%_
                                                    _%$%tl124197124317%_))
                                               (_%__match155244155245%_
                                                _%$%e124195124310%_
                                                _%$%hd124196124314%_
                                                _%$%tl124197124317%_))))
                                       (_%__match155244155245%_
                                        _%$%e124195124310%_
                                        _%$%hd124196124314%_
                                        _%$%tl124197124317%_))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g124190124232%_))))))))
                  (_%clause-e__0__145554145555%_
                   (lambda (_%clause124528%_)
                     (let ((_%options124531%_ '()))
                       (declare (not safe))
                       (_%clause-e__145551145553%_
                        _%clause124528%_
                        _%options124531%_))))
                  (_%clause-e123736%_
                   (lambda (_g160005_
                            #!optional
                            (_g160006_ '#!missing-argument))
                     (cond ((##eq? _g160006_ '#!missing-argument)
                            ((lambda (_%clause124528%_)
                               (let ()
                                 (declare (not safe))
                                 (_%clause-e__0__145554145555%_
                                  _%clause124528%_)))
                             _g160005_))
                           (else
                            ((lambda (_%clause124534%_ _%options124536%_)
                               (let ()
                                 (declare (not safe))
                                 (_%clause-e__145551145553%_
                                  _%clause124534%_
                                  _%options124536%_)))
                             _g160005_
                             _g160006_))))))
          (let* ((_%__stx155255155257%_ _%stx123731%_)
                 (_%$%g123740123789%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx155255155257%_))))
            (let ((_%__kont155258155259%_
                   (lambda (_%$%g123742124070%_)
                     (let* ((_%$%g124087124104%_
                             (lambda (_%$%g124088124100%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g124088124100%_)))
                            (_%$%g124086124163%_
                             (lambda (_%$%g124088124108%_)
                               (if (gx#stx-pair/null? _%$%g124088124108%_)
                                   (let ((_g160007_
                                          (gx#syntax-split-splice
                                           _%$%g124088124108%_
                                           '0)))
                                     (begin
                                       (let ((_g160008_
                                              (if (##values? _g160007_)
                                                  (##values-length _g160007_)
                                                  1)))
                                         (if (not (##fx= _g160008_ 2))
                                             (error "Context expects 2 values"
                                                    _g160008_)))
                                       (let ((_%$%target124090124111%_
                                              (##values-ref _g160007_ 0))
                                             (_%$%tl124092124114%_
                                              (##values-ref _g160007_ 1)))
                                         (if (gx#stx-null?
                                              _%$%tl124092124114%_)
                                             (letrec ((_%$%loop124093124117%_
                                                       (lambda (_%$%hd124091124121%_
                                                                _%$%clause124097124124%_)
                                                         (if (gx#stx-pair?
                                                              _%$%hd124091124121%_)
                                                             (let ((_%$%e124094124126%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%hd124091124121%_)))
                       (let ((_%$%lp-hd124095124130%_
                              (##car _%$%e124094124126%_))
                             (_%$%lp-tl124096124133%_
                              (##cdr _%$%e124094124126%_)))
                         (let ((__tmp160009
                                (cons _%$%lp-hd124095124130%_
                                      _%$%clause124097124124%_)))
                           (declare (not safe))
                           (_%$%loop124093124117%_
                            _%$%lp-tl124096124133%_
                            __tmp160009))))
                     (let ((_%$%clause124098124136%_
                            (reverse _%$%clause124097124124%_)))
                       (cons (gx#datum->syntax '#f 'case-lambda)
                             (foldr (lambda (_%$%g124154124157%_
                                             _%$%g124155124160%_)
                                      (cons _%$%g124154124157%_
                                            _%$%g124155124160%_))
                                    '()
                                    _%$%clause124098124136%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop124093124117%_
                                                  _%$%target124090124111%_
                                                  '())))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g124087124104%_
                                                _%$%g124088124108%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g124087124104%_
                                      _%$%g124088124108%_)))))
                            (__tmp160010
                             (gx#stx-map
                              (lambda (_%$%g124166124168%_)
                                (let ((__tmp160011
                                       (cons (gx#datum->syntax
                                              '#f
                                              'quantified-entry)
                                             '())))
                                  (declare (not safe))
                                  (_%clause-e__145551145553%_
                                   _%$%g124166124168%_
                                   __tmp160011)))
                              (foldr (lambda (_%$%g124171124174%_
                                              _%$%g124172124177%_)
                                       (cons _%$%g124171124174%_
                                             _%$%g124172124177%_))
                                     '()
                                     _%$%g123742124070%_))))
                       (declare (not safe))
                       (_%$%g124086124163%_ __tmp160010))))
                  (_%__kont155262155263%_
                   (lambda (_%$%g123758123904%_)
                     (let* ((_%$%g123927123944%_
                             (lambda (_%$%g123928123940%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g123928123940%_)))
                            (_%$%g123926124003%_
                             (lambda (_%$%g123928123948%_)
                               (if (gx#stx-pair/null? _%$%g123928123948%_)
                                   (let ((_g160012_
                                          (gx#syntax-split-splice
                                           _%$%g123928123948%_
                                           '0)))
                                     (begin
                                       (let ((_g160013_
                                              (if (##values? _g160012_)
                                                  (##values-length _g160012_)
                                                  1)))
                                         (if (not (##fx= _g160013_ 2))
                                             (error "Context expects 2 values"
                                                    _g160013_)))
                                       (let ((_%$%target123930123951%_
                                              (##values-ref _g160012_ 0))
                                             (_%$%tl123932123954%_
                                              (##values-ref _g160012_ 1)))
                                         (if (gx#stx-null?
                                              _%$%tl123932123954%_)
                                             (letrec ((_%$%loop123933123957%_
                                                       (lambda (_%$%hd123931123961%_
                                                                _%$%clause123937123964%_)
                                                         (if (gx#stx-pair?
                                                              _%$%hd123931123961%_)
                                                             (let ((_%$%e123934123966%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%hd123931123961%_)))
                       (let ((_%$%lp-hd123935123970%_
                              (##car _%$%e123934123966%_))
                             (_%$%lp-tl123936123973%_
                              (##cdr _%$%e123934123966%_)))
                         (let ((__tmp160014
                                (cons _%$%lp-hd123935123970%_
                                      _%$%clause123937123964%_)))
                           (declare (not safe))
                           (_%$%loop123933123957%_
                            _%$%lp-tl123936123973%_
                            __tmp160014))))
                     (let ((_%$%clause123938123976%_
                            (reverse _%$%clause123937123964%_)))
                       (cons (gx#datum->syntax '#f 'case-lambda)
                             (foldr (lambda (_%$%g123994123997%_
                                             _%$%g123995124000%_)
                                      (cons _%$%g123994123997%_
                                            _%$%g123995124000%_))
                                    '()
                                    _%$%clause123938123976%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop123933123957%_
                                                  _%$%target123930123951%_
                                                  '())))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g123927123944%_
                                                _%$%g123928123948%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g123927123944%_
                                      _%$%g123928123948%_)))))
                            (__tmp160015
                             (map _%clause-e123736%_
                                  (foldr (lambda (_%$%g124006124009%_
                                                  _%$%g124007124012%_)
                                           (cons _%$%g124006124009%_
                                                 _%$%g124007124012%_))
                                         '()
                                         _%$%g123758123904%_))))
                       (declare (not safe))
                       (_%$%g123926124003%_ __tmp160015))))
                  (_%__kont155266155267%_
                   (lambda (_%$%g123771123834%_)
                     (cons (gx#datum->syntax '#f 'case-lambda)
                           (foldr (lambda (_%$%g123850123853%_
                                           _%$%g123851123856%_)
                                    (cons _%$%g123850123853%_
                                          _%$%g123851123856%_))
                                  '()
                                  _%$%g123771123834%_)))))
              (let* ((_%__match155322155323%_
                      (lambda (_%$%e123772123796%_
                               _%$%hd123773123800%_
                               _%$%tl123774123803%_
                               _%__splice155268155269%_
                               _%$%target123775123806%_
                               _%$%tl123777123809%_)
                        (letrec ((_%$%loop123778123812%_
                                  (lambda (_%$%hd123776123816%_
                                           _%$%clause123782123819%_)
                                    (if (gx#stx-pair? _%$%hd123776123816%_)
                                        (let ((_%$%e123779123821%_
                                               (gx#syntax-e
                                                _%$%hd123776123816%_)))
                                          (let ((_%$%lp-tl123781123828%_
                                                 (##cdr _%$%e123779123821%_))
                                                (_%$%lp-hd123780123825%_
                                                 (##car _%$%e123779123821%_)))
                                            (let ((__tmp160016
                                                   (cons _%$%lp-hd123780123825%_
                                                         _%$%clause123782123819%_)))
                                              (declare (not safe))
                                              (_%$%loop123778123812%_
                                               _%$%lp-tl123781123828%_
                                               __tmp160016))))
                                        (let ((_%$%clause123783123831%_
                                               (reverse _%$%clause123782123819%_)))
                                          (_%__kont155266155267%_
                                           _%$%clause123783123831%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop123778123812%_
                             _%$%target123775123806%_
                             '())))))
                     (_%__match155308155309%_
                      (lambda (_%$%e123759123866%_
                               _%$%hd123760123870%_
                               _%$%tl123761123873%_
                               _%__splice155264155265%_
                               _%$%target123762123876%_
                               _%$%tl123764123879%_)
                        (letrec ((_%$%loop123765123882%_
                                  (lambda (_%$%hd123763123886%_
                                           _%$%clause123769123889%_)
                                    (if (gx#stx-pair? _%$%hd123763123886%_)
                                        (let ((_%$%e123766123891%_
                                               (gx#syntax-e
                                                _%$%hd123763123886%_)))
                                          (let ((_%$%lp-tl123768123898%_
                                                 (##cdr _%$%e123766123891%_))
                                                (_%$%lp-hd123767123895%_
                                                 (##car _%$%e123766123891%_)))
                                            (let ((__tmp160017
                                                   (cons _%$%lp-hd123767123895%_
                                                         _%$%clause123769123889%_)))
                                              (declare (not safe))
                                              (_%$%loop123765123882%_
                                               _%$%lp-tl123768123898%_
                                               __tmp160017))))
                                        (let* ((_%$%clause123770123901%_
                                                (reverse _%$%clause123769123889%_))
                                               (_%$%g123758123904%_
                                                _%$%clause123770123901%_))
                                          (if (ormap _%is-clause-signature?123734%_
                                                     (foldr (lambda (_%$%g123918123921%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g123919123924%_)
                      (cons _%$%g123918123921%_ _%$%g123919123924%_))
                    '()
                    _%$%g123758123904%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont155262155263%_
                                               _%$%g123758123904%_)
                                              (_%__match155322155323%_
                                               _%$%e123759123866%_
                                               _%$%hd123760123870%_
                                               _%$%tl123761123873%_
                                               _%__splice155264155265%_
                                               _%$%target123762123876%_
                                               _%$%tl123764123879%_)))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop123765123882%_
                             _%$%target123762123876%_
                             '())))))
                     (_%__match155300155301%_
                      (lambda (_%$%e123759123866%_
                               _%$%hd123760123870%_
                               _%$%tl123761123873%_)
                        (if (gx#stx-pair/null? _%$%tl123761123873%_)
                            (let ((_%__splice155264155265%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl123761123873%_
                                    '0)))
                              (let ((_%$%tl123764123879%_
                                     (##vector-ref
                                      _%__splice155264155265%_
                                      '1))
                                    (_%$%target123762123876%_
                                     (##vector-ref
                                      _%__splice155264155265%_
                                      '0)))
                                (if (gx#stx-null? _%$%tl123764123879%_)
                                    (_%__match155308155309%_
                                     _%$%e123759123866%_
                                     _%$%hd123760123870%_
                                     _%$%tl123761123873%_
                                     _%__splice155264155265%_
                                     _%$%target123762123876%_
                                     _%$%tl123764123879%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g123740123789%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g123740123789%_)))))
                     (_%__match155294155295%_
                      (lambda (_%$%e123743124022%_
                               _%$%hd123744124026%_
                               _%$%tl123745124029%_
                               _%$%e123746124032%_
                               _%$%hd123747124036%_
                               _%$%tl123748124039%_
                               _%__splice155260155261%_
                               _%$%target123749124042%_
                               _%$%tl123751124045%_)
                        (letrec ((_%$%loop123752124048%_
                                  (lambda (_%$%hd123750124052%_
                                           _%$%clause123756124055%_)
                                    (if (gx#stx-pair? _%$%hd123750124052%_)
                                        (let ((_%$%e123753124057%_
                                               (gx#syntax-e
                                                _%$%hd123750124052%_)))
                                          (let ((_%$%lp-tl123755124064%_
                                                 (##cdr _%$%e123753124057%_))
                                                (_%$%lp-hd123754124061%_
                                                 (##car _%$%e123753124057%_)))
                                            (let ((__tmp160018
                                                   (cons _%$%lp-hd123754124061%_
                                                         _%$%clause123756124055%_)))
                                              (declare (not safe))
                                              (_%$%loop123752124048%_
                                               _%$%lp-tl123755124064%_
                                               __tmp160018))))
                                        (let ((_%$%clause123757124067%_
                                               (reverse _%$%clause123756124055%_)))
                                          (_%__kont155258155259%_
                                           _%$%clause123757124067%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop123752124048%_
                             _%$%target123749124042%_
                             '()))))))
                (if (gx#stx-pair? _%__stx155255155257%_)
                    (let ((_%$%e123743124022%_
                           (gx#syntax-e _%__stx155255155257%_)))
                      (let ((_%$%tl123745124029%_ (##cdr _%$%e123743124022%_))
                            (_%$%hd123744124026%_ (##car _%$%e123743124022%_)))
                        (if (gx#stx-pair? _%$%tl123745124029%_)
                            (let ((_%$%e123746124032%_
                                   (gx#syntax-e _%$%tl123745124029%_)))
                              (let ((_%$%tl123748124039%_
                                     (##cdr _%$%e123746124032%_))
                                    (_%$%hd123747124036%_
                                     (##car _%$%e123746124032%_)))
                                (if (gx#identifier? _%$%hd123747124036%_)
                                    (if (gx#free-identifier=?
                                         |gerbil/core/contract~TypedDefinitions[1]#_g160019_|
                                         _%$%hd123747124036%_)
                                        (if (gx#stx-pair/null?
                                             _%$%tl123748124039%_)
                                            (let ((_%__splice155260155261%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl123748124039%_
                                                    '0)))
                                              (let ((_%$%tl123751124045%_
                                                     (##vector-ref
                                                      _%__splice155260155261%_
                                                      '1))
                                                    (_%$%target123749124042%_
                                                     (##vector-ref
                                                      _%__splice155260155261%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl123751124045%_)
                                                    (_%__match155294155295%_
                                                     _%$%e123743124022%_
                                                     _%$%hd123744124026%_
                                                     _%$%tl123745124029%_
                                                     _%$%e123746124032%_
                                                     _%$%hd123747124036%_
                                                     _%$%tl123748124039%_
                                                     _%__splice155260155261%_
                                                     _%$%target123749124042%_
                                                     _%$%tl123751124045%_)
                                                    (_%__match155300155301%_
                                                     _%$%e123743124022%_
                                                     _%$%hd123744124026%_
                                                     _%$%tl123745124029%_))))
                                            (_%__match155300155301%_
                                             _%$%e123743124022%_
                                             _%$%hd123744124026%_
                                             _%$%tl123745124029%_))
                                        (_%__match155300155301%_
                                         _%$%e123743124022%_
                                         _%$%hd123744124026%_
                                         _%$%tl123745124029%_))
                                    (_%__match155300155301%_
                                     _%$%e123743124022%_
                                     _%$%hd123744124026%_
                                     _%$%tl123745124029%_))))
                            (_%__match155300155301%_
                             _%$%e123743124022%_
                             _%$%hd123744124026%_
                             _%$%tl123745124029%_))))
                    (let () (declare (not safe)) (_%$%g123740123789%_)))))))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#@method|
      (lambda (_%stx124751%_)
        (let* ((_%__stx155325155327%_ _%stx124751%_)
               (_%$%g124755124800%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx155325155327%_))))
          (let ((_%__kont155328155329%_
                 (lambda (_%$%g124757124952%_ _%$%g124758124954%_)
                   (let* ((_%str124971%_
                           (symbol->string (gx#stx-e _%$%g124758124954%_)))
                          (_%ix124974%_ (string-rindex _%str124971%_ '#\.))
                          (_%$%g124979124994%_
                           (lambda (_%$%g124980124990%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g124980124990%_)))
                          (_%$%g124978125050%_
                           (lambda (_%$%g124980124998%_)
                             (if (gx#stx-pair? _%$%g124980124998%_)
                                 (let ((_%$%e124983125001%_
                                        (gx#syntax-e _%$%g124980124998%_)))
                                   (let ((_%$%hd124984125005%_
                                          (##car _%$%e124983125001%_))
                                         (_%$%tl124985125008%_
                                          (##cdr _%$%e124983125001%_)))
                                     (if (gx#stx-pair? _%$%tl124985125008%_)
                                         (let ((_%$%e124986125011%_
                                                (gx#syntax-e
                                                 _%$%tl124985125008%_)))
                                           (let ((_%$%hd124987125015%_
                                                  (##car _%$%e124986125011%_))
                                                 (_%$%tl124988125018%_
                                                  (##cdr _%$%e124986125011%_)))
                                             (if (gx#stx-null?
                                                  _%$%tl124988125018%_)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'call-method)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '%%ref-dotted)
                           (cons _%$%hd124984125005%_ '()))
                     (cons (cons (gx#datum->syntax '#f 'quote)
                                 (cons _%$%hd124987125015%_ '()))
                           (foldr (lambda (_%$%g125041125044%_
                                           _%$%g125042125047%_)
                                    (cons _%$%g125041125044%_
                                          _%$%g125042125047%_))
                                  '()
                                  _%$%g124757124952%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g124979124994%_
                                                    _%$%g124980124998%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g124979124994%_
                                            _%$%g124980124998%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g124979124994%_
                                    _%$%g124980124998%_)))))
                          (__tmp160020
                           (list (gx#stx-identifier
                                  _%$%g124758124954%_
                                  (substring _%str124971%_ '0 _%ix124974%_))
                                 (##string->symbol
                                  (substring
                                   _%str124971%_
                                   (fx1+ _%ix124974%_)
                                   (##string-length _%str124971%_))))))
                     (declare (not safe))
                     (_%$%g124978125050%_ __tmp160020))))
                (_%__kont155332155333%_
                 (lambda (_%$%g124774124865%_
                          _%$%g124775124867%_
                          _%$%g124776124868%_)
                   (cons (gx#datum->syntax '#f 'call-method)
                         (cons _%$%g124775124867%_
                               (cons (cons (gx#datum->syntax '#f 'quote)
                                           (cons _%$%g124776124868%_ '()))
                                     (foldr (lambda (_%$%g124888124891%_
                                                     _%$%g124889124894%_)
                                              (cons _%$%g124888124891%_
                                                    _%$%g124889124894%_))
                                            '()
                                            _%$%g124774124865%_)))))))
            (let* ((_%__match155382155383%_
                    (lambda (_%$%e124777124807%_
                             _%$%hd124778124811%_
                             _%$%tl124779124814%_
                             _%$%e124780124817%_
                             _%$%hd124781124821%_
                             _%$%tl124782124824%_
                             _%$%e124783124827%_
                             _%$%hd124784124831%_
                             _%$%tl124785124834%_
                             _%__splice155334155335%_
                             _%$%target124786124837%_
                             _%$%tl124788124840%_)
                      (letrec ((_%$%loop124789124843%_
                                (lambda (_%$%hd124787124847%_
                                         _%$%arg124793124850%_)
                                  (if (gx#stx-pair? _%$%hd124787124847%_)
                                      (let ((_%$%e124790124852%_
                                             (gx#syntax-e
                                              _%$%hd124787124847%_)))
                                        (let ((_%$%lp-tl124792124859%_
                                               (##cdr _%$%e124790124852%_))
                                              (_%$%lp-hd124791124856%_
                                               (##car _%$%e124790124852%_)))
                                          (let ((__tmp160021
                                                 (cons _%$%lp-hd124791124856%_
                                                       _%$%arg124793124850%_)))
                                            (declare (not safe))
                                            (_%$%loop124789124843%_
                                             _%$%lp-tl124792124859%_
                                             __tmp160021))))
                                      (let ((_%$%arg124794124862%_
                                             (reverse _%$%arg124793124850%_)))
                                        (let ((_%$%g124774124865%_
                                               _%$%arg124794124862%_)
                                              (_%$%g124775124867%_
                                               _%$%hd124784124831%_)
                                              (_%$%g124776124868%_
                                               _%$%hd124781124821%_))
                                          (if (gx#identifier?
                                               _%$%g124776124868%_)
                                              (_%__kont155332155333%_
                                               _%$%g124774124865%_
                                               _%$%g124775124867%_
                                               _%$%g124776124868%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g124755124800%_)))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop124789124843%_
                           _%$%target124786124837%_
                           '())))))
                   (_%__match155368155369%_
                    (lambda (_%$%e124777124807%_
                             _%$%hd124778124811%_
                             _%$%tl124779124814%_
                             _%$%e124780124817%_
                             _%$%hd124781124821%_
                             _%$%tl124782124824%_)
                      (if (gx#stx-pair? _%$%tl124782124824%_)
                          (let ((_%$%e124783124827%_
                                 (gx#syntax-e _%$%tl124782124824%_)))
                            (let ((_%$%tl124785124834%_
                                   (##cdr _%$%e124783124827%_))
                                  (_%$%hd124784124831%_
                                   (##car _%$%e124783124827%_)))
                              (if (gx#stx-pair/null? _%$%tl124785124834%_)
                                  (let ((_%__splice155334155335%_
                                         (gx#syntax-split-splice->vector
                                          _%$%tl124785124834%_
                                          '0)))
                                    (let ((_%$%tl124788124840%_
                                           (##vector-ref
                                            _%__splice155334155335%_
                                            '1))
                                          (_%$%target124786124837%_
                                           (##vector-ref
                                            _%__splice155334155335%_
                                            '0)))
                                      (if (gx#stx-null? _%$%tl124788124840%_)
                                          (_%__match155382155383%_
                                           _%$%e124777124807%_
                                           _%$%hd124778124811%_
                                           _%$%tl124779124814%_
                                           _%$%e124780124817%_
                                           _%$%hd124781124821%_
                                           _%$%tl124782124824%_
                                           _%$%e124783124827%_
                                           _%$%hd124784124831%_
                                           _%$%tl124785124834%_
                                           _%__splice155334155335%_
                                           _%$%target124786124837%_
                                           _%$%tl124788124840%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g124755124800%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g124755124800%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g124755124800%_)))))
                   (_%__match155356155357%_
                    (lambda (_%$%e124759124904%_
                             _%$%hd124760124908%_
                             _%$%tl124761124911%_
                             _%$%e124762124914%_
                             _%$%hd124763124918%_
                             _%$%tl124764124921%_
                             _%__splice155330155331%_
                             _%$%target124765124924%_
                             _%$%tl124767124927%_)
                      (letrec ((_%$%loop124768124930%_
                                (lambda (_%$%hd124766124934%_
                                         _%$%arg124772124937%_)
                                  (if (gx#stx-pair? _%$%hd124766124934%_)
                                      (let ((_%$%e124769124939%_
                                             (gx#syntax-e
                                              _%$%hd124766124934%_)))
                                        (let ((_%$%lp-tl124771124946%_
                                               (##cdr _%$%e124769124939%_))
                                              (_%$%lp-hd124770124943%_
                                               (##car _%$%e124769124939%_)))
                                          (let ((__tmp160022
                                                 (cons _%$%lp-hd124770124943%_
                                                       _%$%arg124772124937%_)))
                                            (declare (not safe))
                                            (_%$%loop124768124930%_
                                             _%$%lp-tl124771124946%_
                                             __tmp160022))))
                                      (let ((_%$%arg124773124949%_
                                             (reverse _%$%arg124772124937%_)))
                                        (let ((_%$%g124757124952%_
                                               _%$%arg124773124949%_)
                                              (_%$%g124758124954%_
                                               _%$%hd124763124918%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (|gerbil/core/contract~Using[1]#dotted-identifier?|
                                                 _%$%g124758124954%_))
                                              (_%__kont155328155329%_
                                               _%$%g124757124952%_
                                               _%$%g124758124954%_)
                                              (_%__match155368155369%_
                                               _%$%e124759124904%_
                                               _%$%hd124760124908%_
                                               _%$%tl124761124911%_
                                               _%$%e124762124914%_
                                               _%$%hd124763124918%_
                                               _%$%tl124764124921%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop124768124930%_
                           _%$%target124765124924%_
                           '()))))))
              (if (gx#stx-pair? _%__stx155325155327%_)
                  (let ((_%$%e124759124904%_
                         (gx#syntax-e _%__stx155325155327%_)))
                    (let ((_%$%tl124761124911%_ (##cdr _%$%e124759124904%_))
                          (_%$%hd124760124908%_ (##car _%$%e124759124904%_)))
                      (if (gx#stx-pair? _%$%tl124761124911%_)
                          (let ((_%$%e124762124914%_
                                 (gx#syntax-e _%$%tl124761124911%_)))
                            (let ((_%$%tl124764124921%_
                                   (##cdr _%$%e124762124914%_))
                                  (_%$%hd124763124918%_
                                   (##car _%$%e124762124914%_)))
                              (if (gx#stx-pair/null? _%$%tl124764124921%_)
                                  (let ((_%__splice155330155331%_
                                         (gx#syntax-split-splice->vector
                                          _%$%tl124764124921%_
                                          '0)))
                                    (let ((_%$%tl124767124927%_
                                           (##vector-ref
                                            _%__splice155330155331%_
                                            '1))
                                          (_%$%target124765124924%_
                                           (##vector-ref
                                            _%__splice155330155331%_
                                            '0)))
                                      (if (gx#stx-null? _%$%tl124767124927%_)
                                          (_%__match155356155357%_
                                           _%$%e124759124904%_
                                           _%$%hd124760124908%_
                                           _%$%tl124761124911%_
                                           _%$%e124762124914%_
                                           _%$%hd124763124918%_
                                           _%$%tl124764124921%_
                                           _%__splice155330155331%_
                                           _%$%target124765124924%_
                                           _%$%tl124767124927%_)
                                          (_%__match155368155369%_
                                           _%$%e124759124904%_
                                           _%$%hd124760124908%_
                                           _%$%tl124761124911%_
                                           _%$%e124762124914%_
                                           _%$%hd124763124918%_
                                           _%$%tl124764124921%_))))
                                  (_%__match155368155369%_
                                   _%$%e124759124904%_
                                   _%$%hd124760124908%_
                                   _%$%tl124761124911%_
                                   _%$%e124762124914%_
                                   _%$%hd124763124918%_
                                   _%$%tl124764124921%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g124755124800%_)))))
                  (let () (declare (not safe)) (_%$%g124755124800%_))))))))
    (define |gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
      (lambda (_%stx125060%_ _%form125062%_)
        (letrec ((_%head?125064%_
                  (lambda (_%hd125955%_)
                    (let* ((_%__stx155385155387%_ _%hd125955%_)
                           (_%$%g125959125970%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx155385155387%_))))
                      (let ((_%__kont155388155389%_
                             (lambda (_%$%g125961125998%_)
                               (gx#stx-andmap
                                gx#identifier?
                                _%$%g125961125998%_)))
                            (_%__kont155390155391%_
                             (lambda () (gx#identifier? _%hd125955%_))))
                        (if (gx#stx-pair? _%__stx155385155387%_)
                            (let ((_%$%e125962125988%_
                                   (gx#syntax-e _%__stx155385155387%_)))
                              (let ((_%$%tl125964125995%_
                                     (##cdr _%$%e125962125988%_))
                                    (_%$%hd125963125992%_
                                     (##car _%$%e125962125988%_)))
                                (if (gx#identifier? _%$%hd125963125992%_)
                                    (if (gx#free-identifier=?
                                         |gerbil/core/contract~TypedDefinitions[1]#_g160023_|
                                         _%$%hd125963125992%_)
                                        (_%__kont155388155389%_
                                         _%$%tl125964125995%_)
                                        (_%__kont155390155391%_))
                                    (_%__kont155390155391%_))))
                            (_%__kont155390155391%_))))))
                 (_%declared-binding125066%_
                  (lambda (_%clause125747%_
                           _%id125749%_
                           _%expr125750%_
                           _%contract125751%_
                           _%properties125752%_)
                    (let* ((_%$%g125754125773%_
                            (lambda (_%$%g125755125769%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g125755125769%_)))
                           (_%$%g125753125951%_
                            (lambda (_%$%g125755125777%_)
                              (if (gx#stx-pair? _%$%g125755125777%_)
                                  (let ((_%$%e125759125780%_
                                         (gx#syntax-e _%$%g125755125777%_)))
                                    (let ((_%$%hd125760125784%_
                                           (##car _%$%e125759125780%_))
                                          (_%$%tl125761125787%_
                                           (##cdr _%$%e125759125780%_)))
                                      (if (gx#stx-pair? _%$%tl125761125787%_)
                                          (let ((_%$%e125762125790%_
                                                 (gx#syntax-e
                                                  _%$%tl125761125787%_)))
                                            (let ((_%$%hd125763125794%_
                                                   (##car _%$%e125762125790%_))
                                                  (_%$%tl125764125797%_
                                                   (##cdr _%$%e125762125790%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl125764125797%_)
                                                  (let ((_%$%e125765125800%_
                                                         (gx#syntax-e
                                                          _%$%tl125764125797%_)))
                                                    (let ((_%$%hd125766125804%_
                                                           (##car _%$%e125765125800%_))
                                                          (_%$%tl125767125807%_
                                                           (##cdr _%$%e125765125800%_)))
                                                      (if (gx#stx-null?
                                                           _%$%tl125767125807%_)
                                                          (let* ((_%__stx155405155407%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (|gerbil/core/contract~TypeCast[1]#normalized-formal-contract|
                             _%contract125751%_)))
                         (_%$%g125834125849%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx155405155407%_))))
                    (let ((_%__kont155408155409%_
                           (lambda ()
                             (cons (cons _%$%hd125760125784%_ '())
                                   (cons _%$%hd125763125794%_
                                         _%$%hd125766125804%_))))
                          (_%__kont155410155411%_
                           (lambda (_%$%g125836125887%_ _%$%g125837125889%_)
                             (let* ((_%$%g125905125913%_
                                     (lambda (_%$%g125906125909%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g125906125909%_)))
                                    (_%$%g125904125932%_
                                     (lambda (_%$%g125906125917%_)
                                       (cons (cons _%$%hd125760125784%_ '())
                                             (cons (cons _%$%g125837125889%_
                                                         (cons _%$%hd125763125794%_
                                                               (cons _%$%g125906125917%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (cons 'type:
                                                         (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '#f
                              'quote)
                             (cons _%$%g125906125917%_ '()))
                       _%$%hd125766125804%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (__tmp160024
                                     (let ()
                                       (declare (not safe))
                                       (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                        _%stx125060%_
                                        _%$%g125836125887%_))))
                               (declare (not safe))
                               (_%$%g125904125932%_ __tmp160024))))
                          (_%__kont155412155413%_
                           (lambda ()
                             (gx#raise-syntax-error
                              '#f
                              '"Expected : Type or :- Type after the binding expression or predicate"
                              _%stx125060%_
                              _%clause125747%_))))
                      (let* ((_%__match155430155431%_
                              (lambda (_%$%e125838125867%_
                                       _%$%hd125839125871%_
                                       _%$%tl125840125874%_
                                       _%$%e125841125877%_
                                       _%$%hd125842125881%_
                                       _%$%tl125843125884%_)
                                (let ((_%$%g125836125887%_
                                       _%$%hd125842125881%_)
                                      (_%$%g125837125889%_
                                       _%$%hd125839125871%_))
                                  (if (and (gx#identifier? _%$%g125837125889%_)
                                           (member _%$%g125837125889%_
                                                   '(: :-)
                                                   gx#free-identifier=?))
                                      (let ()
                                        (declare (not safe))
                                        (_%__kont155410155411%_
                                         _%$%g125836125887%_
                                         _%$%g125837125889%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%__kont155412155413%_))))))
                             (_%$%g125832125936%_
                              (lambda ()
                                (if (gx#stx-pair? _%__stx155405155407%_)
                                    (let ((_%$%e125838125867%_
                                           (gx#syntax-e
                                            _%__stx155405155407%_)))
                                      (let ((_%$%tl125840125874%_
                                             (##cdr _%$%e125838125867%_))
                                            (_%$%hd125839125871%_
                                             (##car _%$%e125838125867%_)))
                                        (if (gx#stx-pair? _%$%tl125840125874%_)
                                            (let ((_%$%e125841125877%_
                                                   (gx#syntax-e
                                                    _%$%tl125840125874%_)))
                                              (let ((_%$%tl125843125884%_
                                                     (##cdr _%$%e125841125877%_))
                                                    (_%$%hd125842125881%_
                                                     (##car _%$%e125841125877%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl125843125884%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%__match155430155431%_
                                                       _%$%e125838125867%_
                                                       _%$%hd125839125871%_
                                                       _%$%tl125840125874%_
                                                       _%$%e125841125877%_
                                                       _%$%hd125842125881%_
                                                       _%$%tl125843125884%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%__kont155412155413%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%__kont155412155413%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%__kont155412155413%_))))))
                        (if (gx#stx-null? _%__stx155405155407%_)
                            (let ()
                              (declare (not safe))
                              (_%__kont155408155409%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g125832125936%_))))))
                  (let ()
                    (declare (not safe))
                    (_%$%g125754125773%_ _%$%g125755125777%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g125754125773%_
                                                     _%$%g125755125777%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g125754125773%_
                                             _%$%g125755125777%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g125754125773%_
                                     _%$%g125755125777%_)))))
                           (__tmp160025
                            (list _%id125749%_
                                  _%expr125750%_
                                  _%properties125752%_)))
                      (declare (not safe))
                      (_%$%g125753125951%_ __tmp160025))))
                 (_%add-binding125067%_
                  (lambda (_%clause125395%_ _%rest125397%_)
                    (let* ((_%__stx155433155435%_ _%clause125395%_)
                           (_%$%g125403125454%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx155433155435%_))))
                      (let ((_%__kont155436155437%_
                             (lambda (_%$%g125405125689%_
                                      _%$%g125406125691%_
                                      _%$%g125407125692%_
                                      _%$%g125408125693%_)
                               (let* ((_%$%g125712125720%_
                                       (lambda (_%$%g125713125716%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g125713125716%_)))
                                      (_%$%g125711125739%_
                                       (lambda (_%$%g125713125724%_)
                                         (cons (cons (cons _%$%g125713125724%_
                                                           '())
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'lambda)
                         (cons (cons (gx#datum->syntax '#f 'value) '())
                               (cons (cons (gx#datum->syntax '#f ':~)
                                           (cons (gx#datum->syntax '#f 'value)
                                                 (cons _%$%g125406125691%_
                                                       '())))
                                     '())))
                   '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (cons (let ((__tmp160027
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           ':~)
                          (cons _%$%g125407125692%_
                                (cons _%$%g125406125691%_ '()))))
                   (__tmp160026
                    (cons 'check-assignment:
                          (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                      (cons _%$%g125713125724%_ '()))
                                '()))))
               (declare (not safe))
               (_%declared-binding125066%_
                _%clause125395%_
                _%$%g125408125693%_
                __tmp160027
                _%$%g125405125689%_
                __tmp160026))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%rest125397%_))))
                                      (__tmp160028
                                       (gx#genident _%$%g125408125693%_)))
                                 (declare (not safe))
                                 (_%$%g125711125739%_ __tmp160028))))
                            (_%__kont155438155439%_
                             (lambda (_%$%g125421125625%_ _%$%g125422125627%_)
                               (cons (cons _%$%g125422125627%_
                                           (cons _%$%g125421125625%_ '()))
                                     _%rest125397%_)))
                            (_%__kont155440155441%_
                             (lambda (_%$%g125432125538%_ _%$%g125433125540%_)
                               (let ((_%type125553%_
                                      (if (memq (gx#stx-e _%form125062%_)
                                                '(letrec-values letrec*-values))
                                          '#f
                                          (let ()
                                            (declare (not safe))
                                            (|gerbil/core/contract~Using[1]#shallow-type|
                                             _%$%g125432125538%_)))))
                                 (if _%type125553%_
                                     (let* ((_%$%g125556125564%_
                                             (lambda (_%$%g125557125560%_)
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g125557125560%_)))
                                            (_%$%g125555125584%_
                                             (lambda (_%$%g125557125568%_)
                                               (cons (cons (cons _%$%g125433125540%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())
                   (cons _%$%g125432125538%_
                         (cons 'inferred-type:
                               (cons (cons (gx#datum->syntax '#f 'quote)
                                           (cons _%$%g125557125568%_ '()))
                                     '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%rest125397%_))))
                                       (declare (not safe))
                                       (_%$%g125555125584%_ _%type125553%_))
                                     (cons (cons (cons _%$%g125433125540%_ '())
                                                 (cons _%$%g125432125538%_
                                                       '()))
                                           _%rest125397%_)))))
                            (_%__kont155442155443%_
                             (lambda (_%$%g125440125492%_
                                      _%$%g125441125494%_
                                      _%$%g125442125495%_)
                               (cons (let ()
                                       (declare (not safe))
                                       (_%declared-binding125066%_
                                        _%clause125395%_
                                        _%$%g125442125495%_
                                        _%$%g125441125494%_
                                        _%$%g125440125492%_
                                        '()))
                                     _%rest125397%_)))
                            (_%__kont155444155445%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Expected a name and initializer, optionally followed by a contract, or a values binding"
                                _%stx125060%_
                                _%clause125395%_))))
                        (let* ((_%__match155524155525%_
                                (lambda (_%$%e125443125472%_
                                         _%$%hd125444125476%_
                                         _%$%tl125445125479%_
                                         _%$%e125446125482%_
                                         _%$%hd125447125486%_
                                         _%$%tl125448125489%_)
                                  (let ((_%$%g125440125492%_
                                         _%$%tl125448125489%_)
                                        (_%$%g125441125494%_
                                         _%$%hd125447125486%_)
                                        (_%$%g125442125495%_
                                         _%$%hd125444125476%_))
                                    (if (gx#identifier? _%$%g125442125495%_)
                                        (_%__kont155442155443%_
                                         _%$%g125440125492%_
                                         _%$%g125441125494%_
                                         _%$%g125442125495%_)
                                        (_%__kont155444155445%_)))))
                               (_%__match155512155513%_
                                (lambda (_%$%e125434125518%_
                                         _%$%hd125435125522%_
                                         _%$%tl125436125525%_
                                         _%$%e125437125528%_
                                         _%$%hd125438125532%_
                                         _%$%tl125439125535%_)
                                  (let ((_%$%g125432125538%_
                                         _%$%hd125438125532%_)
                                        (_%$%g125433125540%_
                                         _%$%hd125435125522%_))
                                    (if (gx#identifier? _%$%g125433125540%_)
                                        (_%__kont155440155441%_
                                         _%$%g125432125538%_
                                         _%$%g125433125540%_)
                                        (_%__match155524155525%_
                                         _%$%e125434125518%_
                                         _%$%hd125435125522%_
                                         _%$%tl125436125525%_
                                         _%$%e125437125528%_
                                         _%$%hd125438125532%_
                                         _%$%tl125439125535%_)))))
                               (_%__match155504155505%_
                                (lambda (_%$%e125434125518%_
                                         _%$%hd125435125522%_
                                         _%$%tl125436125525%_)
                                  (if (gx#stx-pair? _%$%tl125436125525%_)
                                      (let ((_%$%e125437125528%_
                                             (gx#syntax-e
                                              _%$%tl125436125525%_)))
                                        (let ((_%$%tl125439125535%_
                                               (##cdr _%$%e125437125528%_))
                                              (_%$%hd125438125532%_
                                               (##car _%$%e125437125528%_)))
                                          (if (gx#stx-null?
                                               _%$%tl125439125535%_)
                                              (_%__match155512155513%_
                                               _%$%e125434125518%_
                                               _%$%hd125435125522%_
                                               _%$%tl125436125525%_
                                               _%$%e125437125528%_
                                               _%$%hd125438125532%_
                                               _%$%tl125439125535%_)
                                              (_%__match155524155525%_
                                               _%$%e125434125518%_
                                               _%$%hd125435125522%_
                                               _%$%tl125436125525%_
                                               _%$%e125437125528%_
                                               _%$%hd125438125532%_
                                               _%$%tl125439125535%_))))
                                      (_%__kont155444155445%_))))
                               (_%__match155498155499%_
                                (lambda (_%$%e125423125595%_
                                         _%$%hd125424125599%_
                                         _%$%tl125425125602%_
                                         _%$%e125426125605%_
                                         _%$%hd125427125609%_
                                         _%$%tl125428125612%_
                                         _%$%e125429125615%_
                                         _%$%hd125430125619%_
                                         _%$%tl125431125622%_)
                                  (let ((_%$%g125421125625%_
                                         _%$%hd125430125619%_)
                                        (_%$%g125422125627%_
                                         _%$%tl125428125612%_))
                                    (if (gx#stx-andmap
                                         gx#identifier?
                                         _%$%g125422125627%_)
                                        (_%__kont155438155439%_
                                         _%$%g125421125625%_
                                         _%$%g125422125627%_)
                                        (_%__match155512155513%_
                                         _%$%e125423125595%_
                                         _%$%hd125424125599%_
                                         _%$%tl125425125602%_
                                         _%$%e125429125615%_
                                         _%$%hd125430125619%_
                                         _%$%tl125431125622%_)))))
                               (_%__match155480155481%_
                                (lambda (_%$%e125423125595%_
                                         _%$%hd125424125599%_
                                         _%$%tl125425125602%_)
                                  (if (gx#stx-pair? _%$%hd125424125599%_)
                                      (let ((_%$%e125426125605%_
                                             (gx#syntax-e
                                              _%$%hd125424125599%_)))
                                        (let ((_%$%tl125428125612%_
                                               (##cdr _%$%e125426125605%_))
                                              (_%$%hd125427125609%_
                                               (##car _%$%e125426125605%_)))
                                          (if (gx#identifier?
                                               _%$%hd125427125609%_)
                                              (if (gx#free-identifier=?
                                                   |gerbil/core/contract~TypedDefinitions[1]#_g160029_|
                                                   _%$%hd125427125609%_)
                                                  (if (gx#stx-pair?
                                                       _%$%tl125425125602%_)
                                                      (let ((_%$%e125429125615%_
                                                             (gx#syntax-e
                                                              _%$%tl125425125602%_)))
                                                        (let ((_%$%tl125431125622%_
                                                               (##cdr _%$%e125429125615%_))
                                                              (_%$%hd125430125619%_
                                                               (##car _%$%e125429125615%_)))
                                                          (if (gx#stx-null?
                                                               _%$%tl125431125622%_)
                                                              (_%__match155498155499%_
                                                               _%$%e125423125595%_
                                                               _%$%hd125424125599%_
                                                               _%$%tl125425125602%_
                                                               _%$%e125426125605%_
                                                               _%$%hd125427125609%_
                                                               _%$%tl125428125612%_
                                                               _%$%e125429125615%_
                                                               _%$%hd125430125619%_
                                                               _%$%tl125431125622%_)
                                                              (_%__match155524155525%_
                                                               _%$%e125423125595%_
                                                               _%$%hd125424125599%_
                                                               _%$%tl125425125602%_
                                                               _%$%e125429125615%_
                                                               _%$%hd125430125619%_
                                                               _%$%tl125431125622%_))))
                                                      (_%__kont155444155445%_))
                                                  (_%__match155504155505%_
                                                   _%$%e125423125595%_
                                                   _%$%hd125424125599%_
                                                   _%$%tl125425125602%_))
                                              (_%__match155504155505%_
                                               _%$%e125423125595%_
                                               _%$%hd125424125599%_
                                               _%$%tl125425125602%_))))
                                      (_%__match155504155505%_
                                       _%$%e125423125595%_
                                       _%$%hd125424125599%_
                                       _%$%tl125425125602%_))))
                               (_%__match155474155475%_
                                (lambda (_%$%e125409125649%_
                                         _%$%hd125410125653%_
                                         _%$%tl125411125656%_
                                         _%$%e125412125659%_
                                         _%$%hd125413125663%_
                                         _%$%tl125414125666%_
                                         _%$%e125415125669%_
                                         _%$%hd125416125673%_
                                         _%$%tl125417125676%_
                                         _%$%e125418125679%_
                                         _%$%hd125419125683%_
                                         _%$%tl125420125686%_)
                                  (let ((_%$%g125405125689%_
                                         _%$%tl125420125686%_)
                                        (_%$%g125406125691%_
                                         _%$%hd125419125683%_)
                                        (_%$%g125407125692%_
                                         _%$%hd125413125663%_)
                                        (_%$%g125408125693%_
                                         _%$%hd125410125653%_))
                                    (if (gx#identifier? _%$%g125408125693%_)
                                        (_%__kont155436155437%_
                                         _%$%g125405125689%_
                                         _%$%g125406125691%_
                                         _%$%g125407125692%_
                                         _%$%g125408125693%_)
                                        (_%__match155480155481%_
                                         _%$%e125409125649%_
                                         _%$%hd125410125653%_
                                         _%$%tl125411125656%_))))))
                          (if (gx#stx-pair? _%__stx155433155435%_)
                              (let ((_%$%e125409125649%_
                                     (gx#syntax-e _%__stx155433155435%_)))
                                (let ((_%$%tl125411125656%_
                                       (##cdr _%$%e125409125649%_))
                                      (_%$%hd125410125653%_
                                       (##car _%$%e125409125649%_)))
                                  (if (gx#stx-pair? _%$%tl125411125656%_)
                                      (let ((_%$%e125412125659%_
                                             (gx#syntax-e
                                              _%$%tl125411125656%_)))
                                        (let ((_%$%tl125414125666%_
                                               (##cdr _%$%e125412125659%_))
                                              (_%$%hd125413125663%_
                                               (##car _%$%e125412125659%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl125414125666%_)
                                              (let ((_%$%e125415125669%_
                                                     (gx#syntax-e
                                                      _%$%tl125414125666%_)))
                                                (let ((_%$%tl125417125676%_
                                                       (##cdr _%$%e125415125669%_))
                                                      (_%$%hd125416125673%_
                                                       (##car _%$%e125415125669%_)))
                                                  (if (gx#identifier?
                                                       _%$%hd125416125673%_)
                                                      (if (gx#free-identifier=?
                                                           |gerbil/core/contract~TypedDefinitions[1]#_g160030_|
                                                           _%$%hd125416125673%_)
                                                          (if (gx#stx-pair?
                                                               _%$%tl125417125676%_)
                                                              (let ((_%$%e125418125679%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl125417125676%_)))
                        (let ((_%$%tl125420125686%_
                               (##cdr _%$%e125418125679%_))
                              (_%$%hd125419125683%_
                               (##car _%$%e125418125679%_)))
                          (_%__match155474155475%_
                           _%$%e125409125649%_
                           _%$%hd125410125653%_
                           _%$%tl125411125656%_
                           _%$%e125412125659%_
                           _%$%hd125413125663%_
                           _%$%tl125414125666%_
                           _%$%e125415125669%_
                           _%$%hd125416125673%_
                           _%$%tl125417125676%_
                           _%$%e125418125679%_
                           _%$%hd125419125683%_
                           _%$%tl125420125686%_)))
                      (_%__match155480155481%_
                       _%$%e125409125649%_
                       _%$%hd125410125653%_
                       _%$%tl125411125656%_))
                  (_%__match155480155481%_
                   _%$%e125409125649%_
                   _%$%hd125410125653%_
                   _%$%tl125411125656%_))
              (_%__match155480155481%_
               _%$%e125409125649%_
               _%$%hd125410125653%_
               _%$%tl125411125656%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__match155480155481%_
                                               _%$%e125409125649%_
                                               _%$%hd125410125653%_
                                               _%$%tl125411125656%_))))
                                      (_%__match155480155481%_
                                       _%$%e125409125649%_
                                       _%$%hd125410125653%_
                                       _%$%tl125411125656%_))))
                              (_%__kont155444155445%_))))))))
          (let* ((_%$%g125069125097%_
                  (lambda (_%$%g125070125093%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g125070125093%_)))
                 (_%$%g125068125391%_
                  (lambda (_%$%g125070125101%_)
                    (if (gx#stx-pair? _%$%g125070125101%_)
                        (let ((_%$%e125074125104%_
                               (gx#syntax-e _%$%g125070125101%_)))
                          (let ((_%$%hd125075125108%_
                                 (##car _%$%e125074125104%_))
                                (_%$%tl125076125111%_
                                 (##cdr _%$%e125074125104%_)))
                            (if (gx#stx-pair? _%$%tl125076125111%_)
                                (let ((_%$%e125077125114%_
                                       (gx#syntax-e _%$%tl125076125111%_)))
                                  (let ((_%$%hd125078125118%_
                                         (##car _%$%e125077125114%_))
                                        (_%$%tl125079125121%_
                                         (##cdr _%$%e125077125114%_)))
                                    (if (gx#stx-pair? _%$%tl125079125121%_)
                                        (let ((_%$%e125080125124%_
                                               (gx#syntax-e
                                                _%$%tl125079125121%_)))
                                          (let ((_%$%hd125081125128%_
                                                 (##car _%$%e125080125124%_))
                                                (_%$%tl125082125131%_
                                                 (##cdr _%$%e125080125124%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%tl125082125131%_)
                                                (let ((_g160031_
                                                       (gx#syntax-split-splice
                                                        _%$%tl125082125131%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g160032_
                                                           (if (##values?
                                                                _g160031_)
                                                               (##values-length
                                                                _g160031_)
                                                               1)))
                                                      (if (not (##fx= _g160032_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g160032_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target125083125134%_
                                                           (##values-ref
                                                            _g160031_
                                                            0))
                                                          (_%$%tl125085125137%_
                                                           (##values-ref
                                                            _g160031_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl125085125137%_)
                                                          (letrec ((_%$%loop125086125140%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd125084125144%_
                                     _%$%rest125090125147%_)
                              (if (gx#stx-pair? _%$%hd125084125144%_)
                                  (let ((_%$%e125087125149%_
                                         (gx#syntax-e _%$%hd125084125144%_)))
                                    (let ((_%$%lp-hd125088125153%_
                                           (##car _%$%e125087125149%_))
                                          (_%$%lp-tl125089125156%_
                                           (##cdr _%$%e125087125149%_)))
                                      (let ((__tmp160033
                                             (cons _%$%lp-hd125088125153%_
                                                   _%$%rest125090125147%_)))
                                        (declare (not safe))
                                        (_%$%loop125086125140%_
                                         _%$%lp-tl125089125156%_
                                         __tmp160033))))
                                  (let* ((_%$%rest125091125159%_
                                          (reverse _%$%rest125090125147%_))
                                         (_%$%g125187125211%_
                                          (lambda (_%$%g125188125207%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g125188125207%_)))
                                         (_%$%g125186125304%_
                                          (lambda (_%$%g125188125215%_)
                                            (if (gx#stx-pair?
                                                 _%$%g125188125215%_)
                                                (let ((_%$%e125191125218%_
                                                       (gx#syntax-e
                                                        _%$%g125188125215%_)))
                                                  (let ((_%$%hd125192125222%_
                                                         (##car _%$%e125191125218%_))
                                                        (_%$%tl125193125225%_
                                                         (##cdr _%$%e125191125218%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl125193125225%_)
                                                        (let ((_%$%e125194125228%_
                                                               (gx#syntax-e
                                                                _%$%tl125193125225%_)))
                                                          (let ((_%$%hd125195125232%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e125194125228%_))
                        (_%$%tl125196125235%_ (##cdr _%$%e125194125228%_)))
                    (if (gx#stx-pair/null? _%$%hd125195125232%_)
                        (let ((_g160034_
                               (gx#syntax-split-splice
                                _%$%hd125195125232%_
                                '0)))
                          (begin
                            (let ((_g160035_
                                   (if (##values? _g160034_)
                                       (##values-length _g160034_)
                                       1)))
                              (if (not (##fx= _g160035_ 2))
                                  (error "Context expects 2 values"
                                         _g160035_)))
                            (let ((_%$%target125197125238%_
                                   (##values-ref _g160034_ 0))
                                  (_%$%tl125199125241%_
                                   (##values-ref _g160034_ 1)))
                              (if (gx#stx-null? _%$%tl125199125241%_)
                                  (letrec ((_%$%loop125200125244%_
                                            (lambda (_%$%hd125198125248%_
                                                     _%$%clause125204125251%_)
                                              (if (gx#stx-pair?
                                                   _%$%hd125198125248%_)
                                                  (let ((_%$%e125201125253%_
                                                         (gx#syntax-e
                                                          _%$%hd125198125248%_)))
                                                    (let ((_%$%lp-hd125202125257%_
                                                           (##car _%$%e125201125253%_))
                                                          (_%$%lp-tl125203125260%_
                                                           (##cdr _%$%e125201125253%_)))
                                                      (let ((__tmp160036
                                                             (cons _%$%lp-hd125202125257%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clause125204125251%_)))
                (declare (not safe))
                (_%$%loop125200125244%_ _%$%lp-tl125203125260%_ __tmp160036))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%clause125205125263%_
                                                         (reverse _%$%clause125204125251%_)))
                                                    (if (gx#stx-null?
                                                         _%$%tl125196125235%_)
                                                        (cons _%$%hd125192125222%_
                                                              (cons (foldr (lambda (_%$%g125287125292%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                            _%$%g125288125295%_)
                                     (cons _%$%g125287125292%_
                                           _%$%g125288125295%_))
                                   '()
                                   _%$%clause125205125263%_)
                            (cons _%$%hd125081125128%_
                                  (foldr (lambda (_%$%g125289125298%_
                                                  _%$%g125290125301%_)
                                           (cons _%$%g125289125298%_
                                                 _%$%g125290125301%_))
                                         '()
                                         _%$%rest125091125159%_))))
                (let ()
                  (declare (not safe))
                  (_%$%g125187125211%_ _%$%g125188125215%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%loop125200125244%_
                                       _%$%target125197125238%_
                                       '())))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g125187125211%_
                                     _%$%g125188125215%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%g125187125211%_ _%$%g125188125215%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g125187125211%_ _%$%g125188125215%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g125187125211%_
                                                   _%$%g125188125215%_)))))
                                         (__tmp160037
                                          (list _%form125062%_
                                                (let* ((_%__stx155527155529%_
                                                        _%$%hd125078125118%_)
                                                       (_%$%g125309125326%_
                                                        (lambda ()
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%__stx155527155529%_))))
                                                  (let ((_%__kont155530155531%_
                                                         (lambda (_%$%g125311125370%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g125312125372%_
                          _%$%g125313125373%_)
                   (let ()
                     (declare (not safe))
                     (_%add-binding125067%_ _%$%hd125078125118%_ '()))))
                (_%__kont155532155533%_
                 (lambda (_%$%g125320125333%_)
                   (gx#stx-foldr
                    _%add-binding125067%_
                    '()
                    _%$%g125320125333%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let* ((_%$%g125308125343%_
                                                            (lambda ()
                                                              (let ((_%$%g125320125333%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%__stx155527155529%_))
                        (if (gx#stx-list? _%$%g125320125333%_)
                            (let ()
                              (declare (not safe))
                              (_%__kont155532155533%_ _%$%g125320125333%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g125309125326%_))))))
                   (_%__match155546155547%_
                    (lambda (_%$%e125314125350%_
                             _%$%hd125315125354%_
                             _%$%tl125316125357%_
                             _%$%e125317125360%_
                             _%$%hd125318125364%_
                             _%$%tl125319125367%_)
                      (let ((_%$%g125311125370%_ _%$%tl125319125367%_)
                            (_%$%g125312125372%_ _%$%hd125318125364%_)
                            (_%$%g125313125373%_ _%$%hd125315125354%_))
                        (if (let ()
                              (declare (not safe))
                              (_%head?125064%_ _%$%g125313125373%_))
                            (let ()
                              (declare (not safe))
                              (_%__kont155530155531%_
                               _%$%g125311125370%_
                               _%$%g125312125372%_
                               _%$%g125313125373%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g125308125343%_)))))))
              (if (gx#stx-pair? _%__stx155527155529%_)
                  (let ((_%$%e125314125350%_
                         (gx#syntax-e _%__stx155527155529%_)))
                    (let ((_%$%tl125316125357%_ (##cdr _%$%e125314125350%_))
                          (_%$%hd125315125354%_ (##car _%$%e125314125350%_)))
                      (if (gx#stx-pair? _%$%tl125316125357%_)
                          (let ((_%$%e125317125360%_
                                 (gx#syntax-e _%$%tl125316125357%_)))
                            (let ((_%$%tl125319125367%_
                                   (##cdr _%$%e125317125360%_))
                                  (_%$%hd125318125364%_
                                   (##car _%$%e125317125360%_)))
                              (let ()
                                (declare (not safe))
                                (_%__match155546155547%_
                                 _%$%e125314125350%_
                                 _%$%hd125315125354%_
                                 _%$%tl125316125357%_
                                 _%$%e125317125360%_
                                 _%$%hd125318125364%_
                                 _%$%tl125319125367%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g125308125343%_)))))
                  (let () (declare (not safe)) (_%$%g125308125343%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (declare (not safe))
                                    (_%$%g125186125304%_ __tmp160037))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop125086125140%_ _%$%target125083125134%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g125069125097%_ _%$%g125070125101%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g125069125097%_
                                                   _%$%g125070125101%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g125069125097%_
                                           _%$%g125070125101%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g125069125097%_ _%$%g125070125101%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g125069125097%_ _%$%g125070125101%_))))))
            (declare (not safe))
            (_%$%g125068125391%_ _%stx125060%_)))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#let/c|
      (lambda (_%stx126017%_)
        (let* ((_%__stx155597155599%_ _%stx126017%_)
               (_%$%g126023126160%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx155597155599%_))))
          (let ((_%__kont155600155601%_
                 (lambda (_%$%g126025126662%_
                          _%$%g126026126664%_
                          _%$%g126027126665%_
                          _%$%g126028126666%_
                          _%$%g126029126667%_
                          _%$%g126030126668%_)
                   (let* ((_%$%g126699126707%_
                           (lambda (_%$%g126700126703%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g126700126703%_)))
                          (_%$%g126698126734%_
                           (lambda (_%$%g126700126711%_)
                             (cons (gx#datum->syntax '#f 'begin-annotation)
                                   (cons (gx#datum->syntax '#f '@loop)
                                         (cons (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'letrec)
                                                           (cons (cons (cons _%$%g126030126668%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     (cons _%$%g126700126711%_ '()))
                               '())
                         (cons _%$%g126030126668%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (foldr (lambda (_%$%g126725126728%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g126726126731%_)
                      (cons _%$%g126725126728%_ _%$%g126726126731%_))
                    '()
                    _%$%g126028126666%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '())))))
                          (__tmp160038
                           (let _%loop126738%_ ((_%rest126741%_
                                                 (begin
                                                   (gx#syntax-check-splice-targets
                                                    _%$%g126027126665%_
                                                    _%$%g126029126667%_)
                                                   (foldr (lambda (_%$%g127017127023%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g127018127026%_
                           _%$%g127019127028%_)
                    (cons (cons _%$%g127018127026%_
                                (foldr (lambda (_%$%g127020127031%_
                                                _%$%g127021127034%_)
                                         (cons _%$%g127020127031%_
                                               _%$%g127021127034%_))
                                       '()
                                       _%$%g127017127023%_))
                          _%$%g127019127028%_))
                  '()
                  _%$%g126027126665%_
                  _%$%g126029126667%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%formals126743%_ '()))
                             (let* ((_%__stx155549155551%_ _%rest126741%_)
                                    (_%$%g126747126781%_
                                     (lambda ()
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%__stx155549155551%_))))
                               (let ((_%__kont155552155553%_
                                      (lambda (_%$%g126749126999%_
                                               _%$%g126750127001%_)
                                        (let ((__tmp160039
                                               (cons _%$%g126750127001%_
                                                     _%formals126743%_)))
                                          (declare (not safe))
                                          (_%loop126738%_
                                           _%$%g126749126999%_
                                           __tmp160039))))
                                     (_%__kont155554155555%_
                                      (lambda (_%$%g126757126943%_
                                               _%$%g126758126945%_
                                               _%$%g126759126946%_)
                                        (let ((__tmp160040
                                               (cons (cons _%$%g126759126946%_
                                                           (foldr (lambda (_%$%g126963126966%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%$%g126964126969%_)
                            (cons _%$%g126963126966%_ _%$%g126964126969%_))
                          '()
                          _%$%g126758126945%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%formals126743%_)))
                                          (declare (not safe))
                                          (_%loop126738%_
                                           _%$%g126757126943%_
                                           __tmp160040))))
                                     (_%__kont155558155559%_
                                      (lambda (_%$%g126775126788%_)
                                        (let* ((_%$%g126800126817%_
                                                (lambda (_%$%g126801126813%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g126801126813%_)))
                                               (_%$%g126799126884%_
                                                (lambda (_%$%g126801126821%_)
                                                  (if (gx#stx-pair/null?
                                                       _%$%g126801126821%_)
                                                      (let ((_g160041_
                                                             (gx#syntax-split-splice
                                                              _%$%g126801126821%_
                                                              '0)))
                                                        (begin
                                                          (let ((_g160042_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (if (##values? _g160041_)
                             (##values-length _g160041_)
                             1)))
                    (if (not (##fx= _g160042_ 2))
                        (error "Context expects 2 values" _g160042_)))
                  (let ((_%$%target126803126824%_ (##values-ref _g160041_ 0))
                        (_%$%tl126805126827%_ (##values-ref _g160041_ 1)))
                    (if (gx#stx-null? _%$%tl126805126827%_)
                        (letrec ((_%$%loop126806126830%_
                                  (lambda (_%$%hd126804126834%_
                                           _%$%formal126810126837%_)
                                    (if (gx#stx-pair? _%$%hd126804126834%_)
                                        (let ((_%$%e126807126839%_
                                               (gx#syntax-e
                                                _%$%hd126804126834%_)))
                                          (let ((_%$%lp-hd126808126843%_
                                                 (##car _%$%e126807126839%_))
                                                (_%$%lp-tl126809126846%_
                                                 (##cdr _%$%e126807126839%_)))
                                            (let ((__tmp160043
                                                   (cons _%$%lp-hd126808126843%_
                                                         _%$%formal126810126837%_)))
                                              (declare (not safe))
                                              (_%$%loop126806126830%_
                                               _%$%lp-tl126809126846%_
                                               __tmp160043))))
                                        (let ((_%$%formal126811126849%_
                                               (reverse _%$%formal126810126837%_)))
                                          (gx#stx-wrap-source
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  'lambda/c)
                                                 (cons (foldr (lambda (_%$%g126867126872%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g126868126875%_)
                        (cons _%$%g126867126872%_ _%$%g126868126875%_))
                      _%$%g126775126788%_
                      _%$%formal126811126849%_)
               (cons (gx#datum->syntax '#f '=>)
                     (cons _%$%g126026126664%_
                           (foldr (lambda (_%$%g126869126878%_
                                           _%$%g126870126881%_)
                                    (cons _%$%g126869126878%_
                                          _%$%g126870126881%_))
                                  '()
                                  _%$%g126025126662%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (gx#stx-source _%stx126017%_)))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop126806126830%_
                             _%$%target126803126824%_
                             '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g126800126817%_ _%$%g126801126821%_))))))
              (let ()
                (declare (not safe))
                (_%$%g126800126817%_ _%$%g126801126821%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (__tmp160044
                                                (reverse! _%formals126743%_)))
                                          (declare (not safe))
                                          (_%$%g126799126884%_ __tmp160044)))))
                                 (let* ((_%__match155594155595%_
                                         (lambda (_%$%e126760126895%_
                                                  _%$%hd126761126899%_
                                                  _%$%tl126762126902%_
                                                  _%$%e126763126905%_
                                                  _%$%hd126764126909%_
                                                  _%$%tl126765126912%_
                                                  _%__splice155556155557%_
                                                  _%$%target126766126915%_
                                                  _%$%tl126768126918%_)
                                           (letrec ((_%$%loop126769126921%_
                                                     (lambda (_%$%hd126767126925%_
                                                              _%$%contract126773126928%_)
                                                       (if (gx#stx-pair?
                                                            _%$%hd126767126925%_)
                                                           (let ((_%$%e126770126930%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%hd126767126925%_)))
                     (let ((_%$%lp-tl126772126937%_
                            (##cdr _%$%e126770126930%_))
                           (_%$%lp-hd126771126934%_
                            (##car _%$%e126770126930%_)))
                       (let ((__tmp160045
                              (cons _%$%lp-hd126771126934%_
                                    _%$%contract126773126928%_)))
                         (declare (not safe))
                         (_%$%loop126769126921%_
                          _%$%lp-tl126772126937%_
                          __tmp160045))))
                   (let ((_%$%contract126774126940%_
                          (reverse _%$%contract126773126928%_)))
                     (_%__kont155554155555%_
                      _%$%tl126762126902%_
                      _%$%contract126774126940%_
                      _%$%hd126764126909%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%$%loop126769126921%_
                                                _%$%target126766126915%_
                                                '())))))
                                        (_%__match155586155587%_
                                         (lambda (_%$%e126760126895%_
                                                  _%$%hd126761126899%_
                                                  _%$%tl126762126902%_
                                                  _%$%e126763126905%_
                                                  _%$%hd126764126909%_
                                                  _%$%tl126765126912%_)
                                           (if (gx#stx-pair/null?
                                                _%$%tl126765126912%_)
                                               (let ((_%__splice155556155557%_
                                                      (gx#syntax-split-splice->vector
                                                       _%$%tl126765126912%_
                                                       '0)))
                                                 (let ((_%$%tl126768126918%_
                                                        (##vector-ref
                                                         _%__splice155556155557%_
                                                         '1))
                                                       (_%$%target126766126915%_
                                                        (##vector-ref
                                                         _%__splice155556155557%_
                                                         '0)))
                                                   (if (gx#stx-null?
                                                        _%$%tl126768126918%_)
                                                       (_%__match155594155595%_
                                                        _%$%e126760126895%_
                                                        _%$%hd126761126899%_
                                                        _%$%tl126762126902%_
                                                        _%$%e126763126905%_
                                                        _%$%hd126764126909%_
                                                        _%$%tl126765126912%_
                                                        _%__splice155556155557%_
                                                        _%$%target126766126915%_
                                                        _%$%tl126768126918%_)
                                                       (_%__kont155558155559%_
                                                        _%__stx155549155551%_))))
                                               (_%__kont155558155559%_
                                                _%__stx155549155551%_))))
                                        (_%__match155574155575%_
                                         (lambda (_%$%e126751126979%_
                                                  _%$%hd126752126983%_
                                                  _%$%tl126753126986%_
                                                  _%$%e126754126989%_
                                                  _%$%hd126755126993%_
                                                  _%$%tl126756126996%_)
                                           (let ((_%$%g126749126999%_
                                                  _%$%tl126753126986%_)
                                                 (_%$%g126750127001%_
                                                  _%$%hd126755126993%_))
                                             (if (gx#identifier?
                                                  _%$%g126750127001%_)
                                                 (_%__kont155552155553%_
                                                  _%$%g126749126999%_
                                                  _%$%g126750127001%_)
                                                 (_%__match155586155587%_
                                                  _%$%e126751126979%_
                                                  _%$%hd126752126983%_
                                                  _%$%tl126753126986%_
                                                  _%$%e126754126989%_
                                                  _%$%hd126755126993%_
                                                  _%$%tl126756126996%_))))))
                                   (if (gx#stx-pair? _%__stx155549155551%_)
                                       (let ((_%$%e126751126979%_
                                              (gx#syntax-e
                                               _%__stx155549155551%_)))
                                         (let ((_%$%tl126753126986%_
                                                (##cdr _%$%e126751126979%_))
                                               (_%$%hd126752126983%_
                                                (##car _%$%e126751126979%_)))
                                           (if (gx#stx-pair?
                                                _%$%hd126752126983%_)
                                               (let ((_%$%e126754126989%_
                                                      (gx#syntax-e
                                                       _%$%hd126752126983%_)))
                                                 (let ((_%$%tl126756126996%_
                                                        (##cdr _%$%e126754126989%_))
                                                       (_%$%hd126755126993%_
                                                        (##car _%$%e126754126989%_)))
                                                   (if (gx#stx-null?
                                                        _%$%tl126756126996%_)
                                                       (_%__match155574155575%_
                                                        _%$%e126751126979%_
                                                        _%$%hd126752126983%_
                                                        _%$%tl126753126986%_
                                                        _%$%e126754126989%_
                                                        _%$%hd126755126993%_
                                                        _%$%tl126756126996%_)
                                                       (_%__match155586155587%_
                                                        _%$%e126751126979%_
                                                        _%$%hd126752126983%_
                                                        _%$%tl126753126986%_
                                                        _%$%e126754126989%_
                                                        _%$%hd126755126993%_
                                                        _%$%tl126756126996%_))))
                                               (_%__kont155558155559%_
                                                _%__stx155549155551%_))))
                                       (_%__kont155558155559%_
                                        _%__stx155549155551%_))))))))
                     (declare (not safe))
                     (_%$%g126698126734%_ __tmp160038))))
                (_%__kont155606155607%_
                 (lambda (_%$%g126083126414%_
                          _%$%g126084126416%_
                          _%$%g126085126417%_
                          _%$%g126086126418%_
                          _%$%g126087126419%_)
                   (cons (gx#datum->syntax '#f 'let/c)
                         (cons _%$%g126087126419%_
                               (cons (begin
                                       (gx#syntax-check-splice-targets
                                        _%$%g126084126416%_
                                        _%$%g126085126417%_
                                        _%$%g126086126418%_)
                                       (foldr (lambda (_%$%g126466126475%_
                                                       _%$%g126467126478%_
                                                       _%$%g126468126480%_
                                                       _%$%g126469126482%_)
                                                (cons (cons _%$%g126468126480%_
                                                            (cons _%$%g126467126478%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (foldr (lambda (_%$%g126470126485%_
                                          _%$%g126471126488%_)
                                   (cons _%$%g126470126485%_
                                         _%$%g126471126488%_))
                                 '()
                                 _%$%g126466126475%_)))
              _%$%g126469126482%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()
                                              _%$%g126084126416%_
                                              _%$%g126085126417%_
                                              _%$%g126086126418%_))
                                     (cons (gx#datum->syntax '#f '=>)
                                           (cons '#f
                                                 (foldr (lambda (_%$%g126472126491%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g126473126494%_)
                  (cons _%$%g126472126491%_ _%$%g126473126494%_))
                '()
                _%$%g126083126414%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                (_%__kont155612155613%_
                 (lambda (_%$%g126134126236%_
                          _%$%g126135126238%_
                          _%$%g126136126239%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons _%$%g126136126239%_
                               (cons _%$%g126135126238%_
                                     (foldr (lambda (_%$%g126260126263%_
                                                     _%$%g126261126266%_)
                                              (cons _%$%g126260126263%_
                                                    _%$%g126261126266%_))
                                            '()
                                            _%$%g126134126236%_))))))
                (_%__kont155616155617%_
                 (lambda ()
                   (|gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
                    _%stx126017%_
                    (gx#datum->syntax '#f 'let-values)))))
            (let* ((_%__match155696155697%_
                    (lambda (_%$%e126137126178%_
                             _%$%hd126138126182%_
                             _%$%tl126139126185%_
                             _%$%e126140126188%_
                             _%$%hd126141126192%_
                             _%$%tl126142126195%_
                             _%$%e126143126198%_
                             _%$%hd126144126202%_
                             _%$%tl126145126205%_
                             _%__splice155614155615%_
                             _%$%target126146126208%_
                             _%$%tl126148126211%_)
                      (letrec ((_%$%loop126149126214%_
                                (lambda (_%$%hd126147126218%_
                                         _%$%body126153126221%_)
                                  (if (gx#stx-pair? _%$%hd126147126218%_)
                                      (let ((_%$%e126150126223%_
                                             (gx#syntax-e
                                              _%$%hd126147126218%_)))
                                        (let ((_%$%lp-tl126152126230%_
                                               (##cdr _%$%e126150126223%_))
                                              (_%$%lp-hd126151126227%_
                                               (##car _%$%e126150126223%_)))
                                          (let ((__tmp160046
                                                 (cons _%$%lp-hd126151126227%_
                                                       _%$%body126153126221%_)))
                                            (declare (not safe))
                                            (_%$%loop126149126214%_
                                             _%$%lp-tl126152126230%_
                                             __tmp160046))))
                                      (let ((_%$%body126154126233%_
                                             (reverse _%$%body126153126221%_)))
                                        (let ((_%$%g126134126236%_
                                               _%$%body126154126233%_)
                                              (_%$%g126135126238%_
                                               _%$%hd126144126202%_)
                                              (_%$%g126136126239%_
                                               _%$%hd126141126192%_))
                                          (if (gx#identifier?
                                               _%$%g126136126239%_)
                                              (_%__kont155612155613%_
                                               _%$%g126134126236%_
                                               _%$%g126135126238%_
                                               _%$%g126136126239%_)
                                              (_%__kont155616155617%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop126149126214%_
                           _%$%target126146126208%_
                           '())))))
                   (_%__match155688155689%_
                    (lambda (_%$%e126137126178%_
                             _%$%hd126138126182%_
                             _%$%tl126139126185%_
                             _%$%e126140126188%_
                             _%$%hd126141126192%_
                             _%$%tl126142126195%_
                             _%$%e126143126198%_
                             _%$%hd126144126202%_
                             _%$%tl126145126205%_)
                      (if (gx#stx-pair/null? _%$%tl126145126205%_)
                          (let ((_%__splice155614155615%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl126145126205%_
                                  '0)))
                            (let ((_%$%tl126148126211%_
                                   (##vector-ref _%__splice155614155615%_ '1))
                                  (_%$%target126146126208%_
                                   (##vector-ref _%__splice155614155615%_ '0)))
                              (if (gx#stx-null? _%$%tl126148126211%_)
                                  (_%__match155696155697%_
                                   _%$%e126137126178%_
                                   _%$%hd126138126182%_
                                   _%$%tl126139126185%_
                                   _%$%e126140126188%_
                                   _%$%hd126141126192%_
                                   _%$%tl126142126195%_
                                   _%$%e126143126198%_
                                   _%$%hd126144126202%_
                                   _%$%tl126145126205%_
                                   _%__splice155614155615%_
                                   _%$%target126146126208%_
                                   _%$%tl126148126211%_)
                                  (_%__kont155616155617%_))))
                          (_%__kont155616155617%_))))
                   (_%$%g126021126269%_
                    (lambda ()
                      (let ((_%$%e126137126178%_
                             (gx#syntax-e _%__stx155597155599%_)))
                        (let ((_%$%tl126139126185%_
                               (##cdr _%$%e126137126178%_))
                              (_%$%hd126138126182%_
                               (##car _%$%e126137126178%_)))
                          (if (gx#stx-pair? _%$%tl126139126185%_)
                              (let ((_%$%e126140126188%_
                                     (gx#syntax-e _%$%tl126139126185%_)))
                                (let ((_%$%tl126142126195%_
                                       (##cdr _%$%e126140126188%_))
                                      (_%$%hd126141126192%_
                                       (##car _%$%e126140126188%_)))
                                  (if (gx#stx-pair? _%$%tl126142126195%_)
                                      (let ((_%$%e126143126198%_
                                             (gx#syntax-e
                                              _%$%tl126142126195%_)))
                                        (let ((_%$%tl126145126205%_
                                               (##cdr _%$%e126143126198%_))
                                              (_%$%hd126144126202%_
                                               (##car _%$%e126143126198%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl126145126205%_)
                                              (let ((_%__splice155614155615%_
                                                     (gx#syntax-split-splice->vector
                                                      _%$%tl126145126205%_
                                                      '0)))
                                                (let ((_%$%tl126148126211%_
                                                       (##vector-ref
                                                        _%__splice155614155615%_
                                                        '1))
                                                      (_%$%target126146126208%_
                                                       (##vector-ref
                                                        _%__splice155614155615%_
                                                        '0)))
                                                  (if (gx#stx-null?
                                                       _%$%tl126148126211%_)
                                                      (_%__match155696155697%_
                                                       _%$%e126137126178%_
                                                       _%$%hd126138126182%_
                                                       _%$%tl126139126185%_
                                                       _%$%e126140126188%_
                                                       _%$%hd126141126192%_
                                                       _%$%tl126142126195%_
                                                       _%$%e126143126198%_
                                                       _%$%hd126144126202%_
                                                       _%$%tl126145126205%_
                                                       _%__splice155614155615%_
                                                       _%$%target126146126208%_
                                                       _%$%tl126148126211%_)
                                                      (_%__kont155616155617%_))))
                                              (_%__kont155616155617%_))))
                                      (_%__kont155616155617%_))))
                              (_%__kont155616155617%_))))))
                   (_%__match155670155671%_
                    (lambda (_%$%e126088126276%_
                             _%$%hd126089126280%_
                             _%$%tl126090126283%_
                             _%$%e126091126286%_
                             _%$%hd126092126290%_
                             _%$%tl126093126293%_
                             _%$%e126094126296%_
                             _%$%hd126095126300%_
                             _%$%tl126096126303%_
                             _%__splice155608155609%_
                             _%$%target126097126306%_
                             _%$%tl126099126309%_)
                      (letrec ((_%$%loop126100126312%_
                                (lambda (_%$%hd126098126316%_
                                         _%$%contract126104126319%_
                                         _%$%init126105126320%_
                                         _%$%var126106126321%_)
                                  (if (gx#stx-pair? _%$%hd126098126316%_)
                                      (let ((_%$%e126101126323%_
                                             (gx#syntax-e
                                              _%$%hd126098126316%_)))
                                        (let ((_%$%lp-tl126103126330%_
                                               (##cdr _%$%e126101126323%_))
                                              (_%$%lp-hd126102126327%_
                                               (##car _%$%e126101126323%_)))
                                          (if (gx#stx-pair?
                                               _%$%lp-hd126102126327%_)
                                              (let ((_%$%e126110126333%_
                                                     (gx#syntax-e
                                                      _%$%lp-hd126102126327%_)))
                                                (let ((_%$%tl126112126340%_
                                                       (##cdr _%$%e126110126333%_))
                                                      (_%$%hd126111126337%_
                                                       (##car _%$%e126110126333%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl126112126340%_)
                                                      (let ((_%$%e126113126343%_
                                                             (gx#syntax-e
                                                              _%$%tl126112126340%_)))
                                                        (let ((_%$%tl126115126350%_
                                                               (##cdr _%$%e126113126343%_))
                                                              (_%$%hd126114126347%_
                                                               (##car _%$%e126113126343%_)))
                                                          (if (gx#stx-pair/null?
                                                               _%$%tl126115126350%_)
                                                              (let ((_g160047_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-split-splice _%$%tl126115126350%_ '0)))
                        (begin
                          (let ((_g160048_
                                 (if (##values? _g160047_)
                                     (##values-length _g160047_)
                                     1)))
                            (if (not (##fx= _g160048_ 2))
                                (error "Context expects 2 values" _g160048_)))
                          (let ((_%$%target126116126353%_
                                 (##values-ref _g160047_ 0))
                                (_%$%tl126118126356%_
                                 (##values-ref _g160047_ 1)))
                            (if (gx#stx-null? _%$%tl126118126356%_)
                                (letrec ((_%$%loop126119126359%_
                                          (lambda (_%$%hd126117126363%_
                                                   _%$%contract126123126366%_)
                                            (if (gx#stx-pair?
                                                 _%$%hd126117126363%_)
                                                (let ((_%$%e126120126368%_
                                                       (gx#syntax-e
                                                        _%$%hd126117126363%_)))
                                                  (let ((_%$%lp-hd126121126372%_
                                                         (##car _%$%e126120126368%_))
                                                        (_%$%lp-tl126122126375%_
                                                         (##cdr _%$%e126120126368%_)))
                                                    (let ((__tmp160049
                                                           (cons _%$%lp-hd126121126372%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%contract126123126366%_)))
              (declare (not safe))
              (_%$%loop126119126359%_ _%$%lp-tl126122126375%_ __tmp160049))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%contract126124126378%_
                                                       (reverse _%$%contract126123126366%_)))
                                                  (let ((__tmp160052
                                                         (cons _%$%contract126124126378%_
                                                               _%$%contract126104126319%_))
                                                        (__tmp160051
                                                         (cons _%$%hd126114126347%_
                                                               _%$%init126105126320%_))
                                                        (__tmp160050
                                                         (cons _%$%hd126111126337%_
                                                               _%$%var126106126321%_)))
                                                    (declare (not safe))
                                                    (_%$%loop126100126312%_
                                                     _%$%lp-tl126103126330%_
                                                     __tmp160052
                                                     __tmp160051
                                                     __tmp160050)))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop126119126359%_
                                     _%$%target126116126353%_
                                     '())))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g126021126269%_))))))
                      (_%__match155688155689%_
                       _%$%e126088126276%_
                       _%$%hd126089126280%_
                       _%$%tl126090126283%_
                       _%$%e126091126286%_
                       _%$%hd126092126290%_
                       _%$%tl126093126293%_
                       _%$%e126094126296%_
                       _%$%hd126095126300%_
                       _%$%tl126096126303%_))))
              (_%__match155688155689%_
               _%$%e126088126276%_
               _%$%hd126089126280%_
               _%$%tl126090126283%_
               _%$%e126091126286%_
               _%$%hd126092126290%_
               _%$%tl126093126293%_
               _%$%e126094126296%_
               _%$%hd126095126300%_
               _%$%tl126096126303%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__match155688155689%_
                                               _%$%e126088126276%_
                                               _%$%hd126089126280%_
                                               _%$%tl126090126283%_
                                               _%$%e126091126286%_
                                               _%$%hd126092126290%_
                                               _%$%tl126093126293%_
                                               _%$%e126094126296%_
                                               _%$%hd126095126300%_
                                               _%$%tl126096126303%_))))
                                      (let ((_%$%var126109126384%_
                                             (reverse _%$%var126106126321%_))
                                            (_%$%init126108126383%_
                                             (reverse _%$%init126105126320%_))
                                            (_%$%contract126107126381%_
                                             (reverse _%$%contract126104126319%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl126096126303%_)
                                            (let ((_%__splice155610155611%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl126096126303%_
                                                    '0)))
                                              (let ((_%$%tl126127126389%_
                                                     (##vector-ref
                                                      _%__splice155610155611%_
                                                      '1))
                                                    (_%$%target126125126386%_
                                                     (##vector-ref
                                                      _%__splice155610155611%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl126127126389%_)
                                                    (letrec ((_%$%loop126128126392%_
                                                              (lambda (_%$%hd126126126396%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%body126132126399%_)
                        (if (gx#stx-pair? _%$%hd126126126396%_)
                            (let ((_%$%e126129126401%_
                                   (gx#syntax-e _%$%hd126126126396%_)))
                              (let ((_%$%lp-tl126131126408%_
                                     (##cdr _%$%e126129126401%_))
                                    (_%$%lp-hd126130126405%_
                                     (##car _%$%e126129126401%_)))
                                (let ((__tmp160053
                                       (cons _%$%lp-hd126130126405%_
                                             _%$%body126132126399%_)))
                                  (declare (not safe))
                                  (_%$%loop126128126392%_
                                   _%$%lp-tl126131126408%_
                                   __tmp160053))))
                            (let ((_%$%body126133126411%_
                                   (reverse _%$%body126132126399%_)))
                              (let ((_%$%g126083126414%_
                                     _%$%body126133126411%_)
                                    (_%$%g126084126416%_
                                     _%$%contract126107126381%_)
                                    (_%$%g126085126417%_
                                     _%$%init126108126383%_)
                                    (_%$%g126086126418%_ _%$%var126109126384%_)
                                    (_%$%g126087126419%_ _%$%hd126092126290%_))
                                (if (and (gx#identifier? _%$%g126087126419%_)
                                         (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                                          (begin
                                            (gx#syntax-check-splice-targets
                                             _%$%g126084126416%_
                                             _%$%g126085126417%_
                                             _%$%g126086126418%_)
                                            (foldr (lambda (_%$%g126444126451%_
                                                            _%$%g126445126454%_
                                                            _%$%g126446126456%_
                                                            _%$%g126447126458%_)
                                                     (cons (cons _%$%g126446126456%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g126445126454%_
                               (foldr (lambda (_%$%g126448126461%_
                                               _%$%g126449126464%_)
                                        (cons _%$%g126448126461%_
                                              _%$%g126449126464%_))
                                      '()
                                      _%$%g126444126451%_)))
                   _%$%g126447126458%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '()
                                                   _%$%g126084126416%_
                                                   _%$%g126085126417%_
                                                   _%$%g126086126418%_))))
                                    (_%__kont155606155607%_
                                     _%$%g126083126414%_
                                     _%$%g126084126416%_
                                     _%$%g126085126417%_
                                     _%$%g126086126418%_
                                     _%$%g126087126419%_)
                                    (_%__match155696155697%_
                                     _%$%e126088126276%_
                                     _%$%hd126089126280%_
                                     _%$%tl126090126283%_
                                     _%$%e126091126286%_
                                     _%$%hd126092126290%_
                                     _%$%tl126093126293%_
                                     _%$%e126094126296%_
                                     _%$%hd126095126300%_
                                     _%$%tl126096126303%_
                                     _%__splice155610155611%_
                                     _%$%target126125126386%_
                                     _%$%tl126127126389%_))))))))
              (let ()
                (declare (not safe))
                (_%$%loop126128126392%_ _%$%target126125126386%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont155616155617%_))))
                                            (_%__kont155616155617%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop126100126312%_
                           _%$%target126097126306%_
                           '()
                           '()
                           '())))))
                   (_%$%g126020126497%_
                    (lambda ()
                      (let ((_%$%e126088126276%_
                             (gx#syntax-e _%__stx155597155599%_)))
                        (let ((_%$%tl126090126283%_
                               (##cdr _%$%e126088126276%_))
                              (_%$%hd126089126280%_
                               (##car _%$%e126088126276%_)))
                          (if (gx#stx-pair? _%$%tl126090126283%_)
                              (let ((_%$%e126091126286%_
                                     (gx#syntax-e _%$%tl126090126283%_)))
                                (let ((_%$%tl126093126293%_
                                       (##cdr _%$%e126091126286%_))
                                      (_%$%hd126092126290%_
                                       (##car _%$%e126091126286%_)))
                                  (if (gx#stx-pair? _%$%tl126093126293%_)
                                      (let ((_%$%e126094126296%_
                                             (gx#syntax-e
                                              _%$%tl126093126293%_)))
                                        (let ((_%$%tl126096126303%_
                                               (##cdr _%$%e126094126296%_))
                                              (_%$%hd126095126300%_
                                               (##car _%$%e126094126296%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%hd126095126300%_)
                                              (let ((_%__splice155608155609%_
                                                     (gx#syntax-split-splice->vector
                                                      _%$%hd126095126300%_
                                                      '0)))
                                                (let ((_%$%tl126099126309%_
                                                       (##vector-ref
                                                        _%__splice155608155609%_
                                                        '1))
                                                      (_%$%target126097126306%_
                                                       (##vector-ref
                                                        _%__splice155608155609%_
                                                        '0)))
                                                  (if (gx#stx-null?
                                                       _%$%tl126099126309%_)
                                                      (_%__match155670155671%_
                                                       _%$%e126088126276%_
                                                       _%$%hd126089126280%_
                                                       _%$%tl126090126283%_
                                                       _%$%e126091126286%_
                                                       _%$%hd126092126290%_
                                                       _%$%tl126093126293%_
                                                       _%$%e126094126296%_
                                                       _%$%hd126095126300%_
                                                       _%$%tl126096126303%_
                                                       _%__splice155608155609%_
                                                       _%$%target126097126306%_
                                                       _%$%tl126099126309%_)
                                                      (_%__match155688155689%_
                                                       _%$%e126088126276%_
                                                       _%$%hd126089126280%_
                                                       _%$%tl126090126283%_
                                                       _%$%e126091126286%_
                                                       _%$%hd126092126290%_
                                                       _%$%tl126093126293%_
                                                       _%$%e126094126296%_
                                                       _%$%hd126095126300%_
                                                       _%$%tl126096126303%_))))
                                              (_%__match155688155689%_
                                               _%$%e126088126276%_
                                               _%$%hd126089126280%_
                                               _%$%tl126090126283%_
                                               _%$%e126091126286%_
                                               _%$%hd126092126290%_
                                               _%$%tl126093126293%_
                                               _%$%e126094126296%_
                                               _%$%hd126095126300%_
                                               _%$%tl126096126303%_))))
                                      (_%__kont155616155617%_))))
                              (_%__kont155616155617%_))))))
                   (_%__match155644155645%_
                    (lambda (_%$%e126031126504%_
                             _%$%hd126032126508%_
                             _%$%tl126033126511%_
                             _%$%e126034126514%_
                             _%$%hd126035126518%_
                             _%$%tl126036126521%_
                             _%$%e126037126524%_
                             _%$%hd126038126528%_
                             _%$%tl126039126531%_
                             _%__splice155602155603%_
                             _%$%target126040126534%_
                             _%$%tl126042126537%_)
                      (letrec ((_%$%loop126043126540%_
                                (lambda (_%$%hd126041126544%_
                                         _%$%contract126047126547%_
                                         _%$%init126048126548%_
                                         _%$%var126049126549%_)
                                  (if (gx#stx-pair? _%$%hd126041126544%_)
                                      (let ((_%$%e126044126551%_
                                             (gx#syntax-e
                                              _%$%hd126041126544%_)))
                                        (let ((_%$%lp-tl126046126558%_
                                               (##cdr _%$%e126044126551%_))
                                              (_%$%lp-hd126045126555%_
                                               (##car _%$%e126044126551%_)))
                                          (if (gx#stx-pair?
                                               _%$%lp-hd126045126555%_)
                                              (let ((_%$%e126053126561%_
                                                     (gx#syntax-e
                                                      _%$%lp-hd126045126555%_)))
                                                (let ((_%$%tl126055126568%_
                                                       (##cdr _%$%e126053126561%_))
                                                      (_%$%hd126054126565%_
                                                       (##car _%$%e126053126561%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl126055126568%_)
                                                      (let ((_%$%e126056126571%_
                                                             (gx#syntax-e
                                                              _%$%tl126055126568%_)))
                                                        (let ((_%$%tl126058126578%_
                                                               (##cdr _%$%e126056126571%_))
                                                              (_%$%hd126057126575%_
                                                               (##car _%$%e126056126571%_)))
                                                          (if (gx#stx-pair/null?
                                                               _%$%tl126058126578%_)
                                                              (let ((_g160054_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-split-splice _%$%tl126058126578%_ '0)))
                        (begin
                          (let ((_g160055_
                                 (if (##values? _g160054_)
                                     (##values-length _g160054_)
                                     1)))
                            (if (not (##fx= _g160055_ 2))
                                (error "Context expects 2 values" _g160055_)))
                          (let ((_%$%target126059126581%_
                                 (##values-ref _g160054_ 0))
                                (_%$%tl126061126584%_
                                 (##values-ref _g160054_ 1)))
                            (if (gx#stx-null? _%$%tl126061126584%_)
                                (letrec ((_%$%loop126062126587%_
                                          (lambda (_%$%hd126060126591%_
                                                   _%$%contract126066126594%_)
                                            (if (gx#stx-pair?
                                                 _%$%hd126060126591%_)
                                                (let ((_%$%e126063126596%_
                                                       (gx#syntax-e
                                                        _%$%hd126060126591%_)))
                                                  (let ((_%$%lp-hd126064126600%_
                                                         (##car _%$%e126063126596%_))
                                                        (_%$%lp-tl126065126603%_
                                                         (##cdr _%$%e126063126596%_)))
                                                    (let ((__tmp160056
                                                           (cons _%$%lp-hd126064126600%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%contract126066126594%_)))
              (declare (not safe))
              (_%$%loop126062126587%_ _%$%lp-tl126065126603%_ __tmp160056))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%contract126067126606%_
                                                       (reverse _%$%contract126066126594%_)))
                                                  (let ((__tmp160059
                                                         (cons _%$%contract126067126606%_
                                                               _%$%contract126047126547%_))
                                                        (__tmp160058
                                                         (cons _%$%hd126057126575%_
                                                               _%$%init126048126548%_))
                                                        (__tmp160057
                                                         (cons _%$%hd126054126565%_
                                                               _%$%var126049126549%_)))
                                                    (declare (not safe))
                                                    (_%$%loop126043126540%_
                                                     _%$%lp-tl126046126558%_
                                                     __tmp160059
                                                     __tmp160058
                                                     __tmp160057)))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop126062126587%_
                                     _%$%target126059126581%_
                                     '())))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g126020126497%_))))))
                      (_%__match155670155671%_
                       _%$%e126031126504%_
                       _%$%hd126032126508%_
                       _%$%tl126033126511%_
                       _%$%e126034126514%_
                       _%$%hd126035126518%_
                       _%$%tl126036126521%_
                       _%$%e126037126524%_
                       _%$%hd126038126528%_
                       _%$%tl126039126531%_
                       _%__splice155602155603%_
                       _%$%target126040126534%_
                       _%$%tl126042126537%_))))
              (_%__match155670155671%_
               _%$%e126031126504%_
               _%$%hd126032126508%_
               _%$%tl126033126511%_
               _%$%e126034126514%_
               _%$%hd126035126518%_
               _%$%tl126036126521%_
               _%$%e126037126524%_
               _%$%hd126038126528%_
               _%$%tl126039126531%_
               _%__splice155602155603%_
               _%$%target126040126534%_
               _%$%tl126042126537%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__match155670155671%_
                                               _%$%e126031126504%_
                                               _%$%hd126032126508%_
                                               _%$%tl126033126511%_
                                               _%$%e126034126514%_
                                               _%$%hd126035126518%_
                                               _%$%tl126036126521%_
                                               _%$%e126037126524%_
                                               _%$%hd126038126528%_
                                               _%$%tl126039126531%_
                                               _%__splice155602155603%_
                                               _%$%target126040126534%_
                                               _%$%tl126042126537%_))))
                                      (let ((_%$%var126052126612%_
                                             (reverse _%$%var126049126549%_))
                                            (_%$%init126051126611%_
                                             (reverse _%$%init126048126548%_))
                                            (_%$%contract126050126609%_
                                             (reverse _%$%contract126047126547%_)))
                                        (if (gx#stx-pair? _%$%tl126039126531%_)
                                            (let ((_%$%e126068126614%_
                                                   (gx#syntax-e
                                                    _%$%tl126039126531%_)))
                                              (let ((_%$%tl126070126621%_
                                                     (##cdr _%$%e126068126614%_))
                                                    (_%$%hd126069126618%_
                                                     (##car _%$%e126068126614%_)))
                                                (if (gx#identifier?
                                                     _%$%hd126069126618%_)
                                                    (if (gx#free-identifier=?
                                                         |gerbil/core/contract~TypedDefinitions[1]#_g160060_|
                                                         _%$%hd126069126618%_)
                                                        (if (gx#stx-pair?
                                                             _%$%tl126070126621%_)
                                                            (let ((_%$%e126071126624%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl126070126621%_)))
                      (let ((_%$%tl126073126631%_ (##cdr _%$%e126071126624%_))
                            (_%$%hd126072126628%_ (##car _%$%e126071126624%_)))
                        (if (gx#stx-pair/null? _%$%tl126073126631%_)
                            (let ((_%__splice155604155605%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl126073126631%_
                                    '0)))
                              (let ((_%$%tl126076126637%_
                                     (##vector-ref
                                      _%__splice155604155605%_
                                      '1))
                                    (_%$%target126074126634%_
                                     (##vector-ref
                                      _%__splice155604155605%_
                                      '0)))
                                (if (gx#stx-null? _%$%tl126076126637%_)
                                    (letrec ((_%$%loop126077126640%_
                                              (lambda (_%$%hd126075126644%_
                                                       _%$%body126081126647%_)
                                                (if (gx#stx-pair?
                                                     _%$%hd126075126644%_)
                                                    (let ((_%$%e126078126649%_
                                                           (gx#syntax-e
                                                            _%$%hd126075126644%_)))
                                                      (let ((_%$%lp-tl126080126656%_
                                                             (##cdr _%$%e126078126649%_))
                                                            (_%$%lp-hd126079126653%_
                                                             (##car _%$%e126078126649%_)))
                                                        (let ((__tmp160061
                                                               (cons _%$%lp-hd126079126653%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%body126081126647%_)))
                  (declare (not safe))
                  (_%$%loop126077126640%_
                   _%$%lp-tl126080126656%_
                   __tmp160061))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%body126082126659%_
                                                           (reverse _%$%body126081126647%_)))
                                                      (let ((_%$%g126025126662%_
                                                             _%$%body126082126659%_)
                                                            (_%$%g126026126664%_
                                                             _%$%hd126072126628%_)
                                                            (_%$%g126027126665%_
                                                             _%$%contract126050126609%_)
                                                            (_%$%g126028126666%_
                                                             _%$%init126051126611%_)
                                                            (_%$%g126029126667%_
                                                             _%$%var126052126612%_)
                                                            (_%$%g126030126668%_
                                                             _%$%hd126035126518%_))
                                                        (if (gx#identifier?
                                                             _%$%g126030126668%_)
                                                            (_%__kont155600155601%_
                                                             _%$%g126025126662%_
                                                             _%$%g126026126664%_
                                                             _%$%g126027126665%_
                                                             _%$%g126028126666%_
                                                             _%$%g126029126667%_
                                                             _%$%g126030126668%_)
                                                            (_%__match155670155671%_
                                                             _%$%e126031126504%_
                                                             _%$%hd126032126508%_
                                                             _%$%tl126033126511%_
                                                             _%$%e126034126514%_
                                                             _%$%hd126035126518%_
                                                             _%$%tl126036126521%_
                                                             _%$%e126037126524%_
                                                             _%$%hd126038126528%_
                                                             _%$%tl126039126531%_
                                                             _%__splice155602155603%_
                                                             _%$%target126040126534%_
                                                             _%$%tl126042126537%_))))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%loop126077126640%_
                                         _%$%target126074126634%_
                                         '())))
                                    (_%__match155670155671%_
                                     _%$%e126031126504%_
                                     _%$%hd126032126508%_
                                     _%$%tl126033126511%_
                                     _%$%e126034126514%_
                                     _%$%hd126035126518%_
                                     _%$%tl126036126521%_
                                     _%$%e126037126524%_
                                     _%$%hd126038126528%_
                                     _%$%tl126039126531%_
                                     _%__splice155602155603%_
                                     _%$%target126040126534%_
                                     _%$%tl126042126537%_))))
                            (_%__match155670155671%_
                             _%$%e126031126504%_
                             _%$%hd126032126508%_
                             _%$%tl126033126511%_
                             _%$%e126034126514%_
                             _%$%hd126035126518%_
                             _%$%tl126036126521%_
                             _%$%e126037126524%_
                             _%$%hd126038126528%_
                             _%$%tl126039126531%_
                             _%__splice155602155603%_
                             _%$%target126040126534%_
                             _%$%tl126042126537%_))))
                    (_%__match155670155671%_
                     _%$%e126031126504%_
                     _%$%hd126032126508%_
                     _%$%tl126033126511%_
                     _%$%e126034126514%_
                     _%$%hd126035126518%_
                     _%$%tl126036126521%_
                     _%$%e126037126524%_
                     _%$%hd126038126528%_
                     _%$%tl126039126531%_
                     _%__splice155602155603%_
                     _%$%target126040126534%_
                     _%$%tl126042126537%_))
                (_%__match155670155671%_
                 _%$%e126031126504%_
                 _%$%hd126032126508%_
                 _%$%tl126033126511%_
                 _%$%e126034126514%_
                 _%$%hd126035126518%_
                 _%$%tl126036126521%_
                 _%$%e126037126524%_
                 _%$%hd126038126528%_
                 _%$%tl126039126531%_
                 _%__splice155602155603%_
                 _%$%target126040126534%_
                 _%$%tl126042126537%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match155670155671%_
                                                     _%$%e126031126504%_
                                                     _%$%hd126032126508%_
                                                     _%$%tl126033126511%_
                                                     _%$%e126034126514%_
                                                     _%$%hd126035126518%_
                                                     _%$%tl126036126521%_
                                                     _%$%e126037126524%_
                                                     _%$%hd126038126528%_
                                                     _%$%tl126039126531%_
                                                     _%__splice155602155603%_
                                                     _%$%target126040126534%_
                                                     _%$%tl126042126537%_))))
                                            (_%__match155670155671%_
                                             _%$%e126031126504%_
                                             _%$%hd126032126508%_
                                             _%$%tl126033126511%_
                                             _%$%e126034126514%_
                                             _%$%hd126035126518%_
                                             _%$%tl126036126521%_
                                             _%$%e126037126524%_
                                             _%$%hd126038126528%_
                                             _%$%tl126039126531%_
                                             _%__splice155602155603%_
                                             _%$%target126040126534%_
                                             _%$%tl126042126537%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop126043126540%_
                           _%$%target126040126534%_
                           '()
                           '()
                           '()))))))
              (if (gx#stx-pair? _%__stx155597155599%_)
                  (let ((_%$%e126031126504%_
                         (gx#syntax-e _%__stx155597155599%_)))
                    (let ((_%$%tl126033126511%_ (##cdr _%$%e126031126504%_))
                          (_%$%hd126032126508%_ (##car _%$%e126031126504%_)))
                      (if (gx#stx-pair? _%$%tl126033126511%_)
                          (let ((_%$%e126034126514%_
                                 (gx#syntax-e _%$%tl126033126511%_)))
                            (let ((_%$%tl126036126521%_
                                   (##cdr _%$%e126034126514%_))
                                  (_%$%hd126035126518%_
                                   (##car _%$%e126034126514%_)))
                              (if (gx#stx-pair? _%$%tl126036126521%_)
                                  (let ((_%$%e126037126524%_
                                         (gx#syntax-e _%$%tl126036126521%_)))
                                    (let ((_%$%tl126039126531%_
                                           (##cdr _%$%e126037126524%_))
                                          (_%$%hd126038126528%_
                                           (##car _%$%e126037126524%_)))
                                      (if (gx#stx-pair/null?
                                           _%$%hd126038126528%_)
                                          (let ((_%__splice155602155603%_
                                                 (gx#syntax-split-splice->vector
                                                  _%$%hd126038126528%_
                                                  '0)))
                                            (let ((_%$%tl126042126537%_
                                                   (##vector-ref
                                                    _%__splice155602155603%_
                                                    '1))
                                                  (_%$%target126040126534%_
                                                   (##vector-ref
                                                    _%__splice155602155603%_
                                                    '0)))
                                              (if (gx#stx-null?
                                                   _%$%tl126042126537%_)
                                                  (_%__match155644155645%_
                                                   _%$%e126031126504%_
                                                   _%$%hd126032126508%_
                                                   _%$%tl126033126511%_
                                                   _%$%e126034126514%_
                                                   _%$%hd126035126518%_
                                                   _%$%tl126036126521%_
                                                   _%$%e126037126524%_
                                                   _%$%hd126038126528%_
                                                   _%$%tl126039126531%_
                                                   _%__splice155602155603%_
                                                   _%$%target126040126534%_
                                                   _%$%tl126042126537%_)
                                                  (_%__match155688155689%_
                                                   _%$%e126031126504%_
                                                   _%$%hd126032126508%_
                                                   _%$%tl126033126511%_
                                                   _%$%e126034126514%_
                                                   _%$%hd126035126518%_
                                                   _%$%tl126036126521%_
                                                   _%$%e126037126524%_
                                                   _%$%hd126038126528%_
                                                   _%$%tl126039126531%_))))
                                          (_%__match155688155689%_
                                           _%$%e126031126504%_
                                           _%$%hd126032126508%_
                                           _%$%tl126033126511%_
                                           _%$%e126034126514%_
                                           _%$%hd126035126518%_
                                           _%$%tl126036126521%_
                                           _%$%e126037126524%_
                                           _%$%hd126038126528%_
                                           _%$%tl126039126531%_))))
                                  (_%__kont155616155617%_))))
                          (_%__kont155616155617%_))))
                  (_%__kont155616155617%_)))))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#let*/c|
      (lambda (_%stx127050%_)
        (let* ((_%__stx155715155717%_ _%stx127050%_)
               (_%$%g127055127123%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx155715155717%_))))
          (let ((_%__kont155718155719%_
                 (lambda (_%$%g127057127371%_
                          _%$%g127058127373%_
                          _%$%g127059127374%_)
                   (|gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
                    _%stx127050%_
                    (gx#datum->syntax '#f 'let-values))))
                (_%__kont155722155723%_
                 (lambda (_%$%g127084127237%_
                          _%$%g127085127239%_
                          _%$%g127086127240%_
                          _%$%g127087127241%_)
                   (cons (gx#datum->syntax '#f 'let/c)
                         (cons (cons (cons _%$%g127087127241%_
                                           _%$%g127086127240%_)
                                     '())
                               (cons (cons (gx#datum->syntax '#f 'let*/c)
                                           (cons (foldr (lambda (_%$%g127269127274%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g127270127277%_)
                  (cons _%$%g127269127274%_ _%$%g127270127277%_))
                '()
                _%$%g127085127239%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (foldr (lambda (_%$%g127271127280%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g127272127283%_)
                  (cons _%$%g127271127280%_ _%$%g127272127283%_))
                '()
                _%$%g127084127237%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont155728155729%_
                 (lambda ()
                   (|gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
                    _%stx127050%_
                    (gx#datum->syntax '#f 'let-values)))))
            (let* ((_%__match155806155807%_
                    (lambda (_%$%e127088127141%_
                             _%$%hd127089127145%_
                             _%$%tl127090127148%_
                             _%$%e127091127151%_
                             _%$%hd127092127155%_
                             _%$%tl127093127158%_
                             _%$%e127094127161%_
                             _%$%hd127095127165%_
                             _%$%tl127096127168%_
                             _%$%e127097127171%_
                             _%$%hd127098127175%_
                             _%$%tl127099127178%_
                             _%__splice155724155725%_
                             _%$%target127100127181%_
                             _%$%tl127102127184%_)
                      (letrec ((_%$%loop127103127187%_
                                (lambda (_%$%hd127101127191%_
                                         _%$%more127107127194%_)
                                  (if (gx#stx-pair? _%$%hd127101127191%_)
                                      (let ((_%$%e127104127196%_
                                             (gx#syntax-e
                                              _%$%hd127101127191%_)))
                                        (let ((_%$%lp-tl127106127203%_
                                               (##cdr _%$%e127104127196%_))
                                              (_%$%lp-hd127105127200%_
                                               (##car _%$%e127104127196%_)))
                                          (let ((__tmp160062
                                                 (cons _%$%lp-hd127105127200%_
                                                       _%$%more127107127194%_)))
                                            (declare (not safe))
                                            (_%$%loop127103127187%_
                                             _%$%lp-tl127106127203%_
                                             __tmp160062))))
                                      (let ((_%$%more127108127206%_
                                             (reverse _%$%more127107127194%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl127093127158%_)
                                            (let ((_%__splice155726155727%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl127093127158%_
                                                    '0)))
                                              (let ((_%$%tl127111127212%_
                                                     (##vector-ref
                                                      _%__splice155726155727%_
                                                      '1))
                                                    (_%$%target127109127209%_
                                                     (##vector-ref
                                                      _%__splice155726155727%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl127111127212%_)
                                                    (letrec ((_%$%loop127112127215%_
                                                              (lambda (_%$%hd127110127219%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%body127116127222%_)
                        (if (gx#stx-pair? _%$%hd127110127219%_)
                            (let ((_%$%e127113127224%_
                                   (gx#syntax-e _%$%hd127110127219%_)))
                              (let ((_%$%lp-tl127115127231%_
                                     (##cdr _%$%e127113127224%_))
                                    (_%$%lp-hd127114127228%_
                                     (##car _%$%e127113127224%_)))
                                (let ((__tmp160063
                                       (cons _%$%lp-hd127114127228%_
                                             _%$%body127116127222%_)))
                                  (declare (not safe))
                                  (_%$%loop127112127215%_
                                   _%$%lp-tl127115127231%_
                                   __tmp160063))))
                            (let ((_%$%body127117127234%_
                                   (reverse _%$%body127116127222%_)))
                              (_%__kont155722155723%_
                               _%$%body127117127234%_
                               _%$%more127108127206%_
                               _%$%tl127099127178%_
                               _%$%hd127098127175%_))))))
              (let ()
                (declare (not safe))
                (_%$%loop127112127215%_ _%$%target127109127209%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont155728155729%_))))
                                            (_%__kont155728155729%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop127103127187%_
                           _%$%target127100127181%_
                           '())))))
                   (_%__match155798155799%_
                    (lambda (_%$%e127088127141%_
                             _%$%hd127089127145%_
                             _%$%tl127090127148%_
                             _%$%e127091127151%_
                             _%$%hd127092127155%_
                             _%$%tl127093127158%_
                             _%$%e127094127161%_
                             _%$%hd127095127165%_
                             _%$%tl127096127168%_
                             _%$%e127097127171%_
                             _%$%hd127098127175%_
                             _%$%tl127099127178%_)
                      (if (gx#stx-pair/null? _%$%tl127096127168%_)
                          (let ((_%__splice155724155725%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl127096127168%_
                                  '0)))
                            (let ((_%$%tl127102127184%_
                                   (##vector-ref _%__splice155724155725%_ '1))
                                  (_%$%target127100127181%_
                                   (##vector-ref _%__splice155724155725%_ '0)))
                              (if (gx#stx-null? _%$%tl127102127184%_)
                                  (_%__match155806155807%_
                                   _%$%e127088127141%_
                                   _%$%hd127089127145%_
                                   _%$%tl127090127148%_
                                   _%$%e127091127151%_
                                   _%$%hd127092127155%_
                                   _%$%tl127093127158%_
                                   _%$%e127094127161%_
                                   _%$%hd127095127165%_
                                   _%$%tl127096127168%_
                                   _%$%e127097127171%_
                                   _%$%hd127098127175%_
                                   _%$%tl127099127178%_
                                   _%__splice155724155725%_
                                   _%$%target127100127181%_
                                   _%$%tl127102127184%_)
                                  (_%__kont155728155729%_))))
                          (_%__kont155728155729%_))))
                   (_%__match155774155775%_
                    (lambda (_%$%e127060127293%_
                             _%$%hd127061127297%_
                             _%$%tl127062127300%_
                             _%$%e127063127303%_
                             _%$%hd127064127307%_
                             _%$%tl127065127310%_
                             _%$%e127066127313%_
                             _%$%hd127067127317%_
                             _%$%tl127068127320%_
                             _%$%e127069127323%_
                             _%$%hd127070127327%_
                             _%$%tl127071127330%_
                             _%$%e127072127333%_
                             _%$%hd127073127337%_
                             _%$%tl127074127340%_
                             _%__splice155720155721%_
                             _%$%target127075127343%_
                             _%$%tl127077127346%_)
                      (letrec ((_%$%loop127078127349%_
                                (lambda (_%$%hd127076127353%_
                                         _%$%body127082127356%_)
                                  (if (gx#stx-pair? _%$%hd127076127353%_)
                                      (let ((_%$%e127079127358%_
                                             (gx#syntax-e
                                              _%$%hd127076127353%_)))
                                        (let ((_%$%lp-tl127081127365%_
                                               (##cdr _%$%e127079127358%_))
                                              (_%$%lp-hd127080127362%_
                                               (##car _%$%e127079127358%_)))
                                          (let ((__tmp160064
                                                 (cons _%$%lp-hd127080127362%_
                                                       _%$%body127082127356%_)))
                                            (declare (not safe))
                                            (_%$%loop127078127349%_
                                             _%$%lp-tl127081127365%_
                                             __tmp160064))))
                                      (let ((_%$%body127083127368%_
                                             (reverse _%$%body127082127356%_)))
                                        (let ((_%$%g127057127371%_
                                               _%$%body127083127368%_)
                                              (_%$%g127058127373%_
                                               _%$%hd127073127337%_)
                                              (_%$%g127059127374%_
                                               _%$%tl127071127330%_))
                                          (if (gx#stx-andmap
                                               gx#identifier?
                                               _%$%g127059127374%_)
                                              (_%__kont155718155719%_
                                               _%$%g127057127371%_
                                               _%$%g127058127373%_
                                               _%$%g127059127374%_)
                                              (_%__match155798155799%_
                                               _%$%e127060127293%_
                                               _%$%hd127061127297%_
                                               _%$%tl127062127300%_
                                               _%$%e127063127303%_
                                               _%$%hd127064127307%_
                                               _%$%tl127065127310%_
                                               _%$%e127066127313%_
                                               _%$%hd127067127317%_
                                               _%$%tl127068127320%_
                                               _%$%e127069127323%_
                                               _%$%hd127070127327%_
                                               _%$%tl127071127330%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop127078127349%_
                           _%$%target127075127343%_
                           '()))))))
              (if (gx#stx-pair? _%__stx155715155717%_)
                  (let ((_%$%e127060127293%_
                         (gx#syntax-e _%__stx155715155717%_)))
                    (let ((_%$%tl127062127300%_ (##cdr _%$%e127060127293%_))
                          (_%$%hd127061127297%_ (##car _%$%e127060127293%_)))
                      (if (gx#stx-pair? _%$%tl127062127300%_)
                          (let ((_%$%e127063127303%_
                                 (gx#syntax-e _%$%tl127062127300%_)))
                            (let ((_%$%tl127065127310%_
                                   (##cdr _%$%e127063127303%_))
                                  (_%$%hd127064127307%_
                                   (##car _%$%e127063127303%_)))
                              (if (gx#stx-pair? _%$%hd127064127307%_)
                                  (let ((_%$%e127066127313%_
                                         (gx#syntax-e _%$%hd127064127307%_)))
                                    (let ((_%$%tl127068127320%_
                                           (##cdr _%$%e127066127313%_))
                                          (_%$%hd127067127317%_
                                           (##car _%$%e127066127313%_)))
                                      (if (gx#stx-pair? _%$%hd127067127317%_)
                                          (let ((_%$%e127069127323%_
                                                 (gx#syntax-e
                                                  _%$%hd127067127317%_)))
                                            (let ((_%$%tl127071127330%_
                                                   (##cdr _%$%e127069127323%_))
                                                  (_%$%hd127070127327%_
                                                   (##car _%$%e127069127323%_)))
                                              (if (gx#identifier?
                                                   _%$%hd127070127327%_)
                                                  (if (gx#free-identifier=?
                                                       |gerbil/core/contract~TypedDefinitions[1]#_g160065_|
                                                       _%$%hd127070127327%_)
                                                      (if (gx#stx-pair?
                                                           _%$%tl127068127320%_)
                                                          (let ((_%$%e127072127333%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl127068127320%_)))
                    (let ((_%$%tl127074127340%_ (##cdr _%$%e127072127333%_))
                          (_%$%hd127073127337%_ (##car _%$%e127072127333%_)))
                      (if (gx#stx-null? _%$%tl127074127340%_)
                          (if (gx#stx-pair/null? _%$%tl127065127310%_)
                              (let ((_%__splice155720155721%_
                                     (gx#syntax-split-splice->vector
                                      _%$%tl127065127310%_
                                      '0)))
                                (let ((_%$%tl127077127346%_
                                       (##vector-ref
                                        _%__splice155720155721%_
                                        '1))
                                      (_%$%target127075127343%_
                                       (##vector-ref
                                        _%__splice155720155721%_
                                        '0)))
                                  (if (gx#stx-null? _%$%tl127077127346%_)
                                      (_%__match155774155775%_
                                       _%$%e127060127293%_
                                       _%$%hd127061127297%_
                                       _%$%tl127062127300%_
                                       _%$%e127063127303%_
                                       _%$%hd127064127307%_
                                       _%$%tl127065127310%_
                                       _%$%e127066127313%_
                                       _%$%hd127067127317%_
                                       _%$%tl127068127320%_
                                       _%$%e127069127323%_
                                       _%$%hd127070127327%_
                                       _%$%tl127071127330%_
                                       _%$%e127072127333%_
                                       _%$%hd127073127337%_
                                       _%$%tl127074127340%_
                                       _%__splice155720155721%_
                                       _%$%target127075127343%_
                                       _%$%tl127077127346%_)
                                      (_%__match155798155799%_
                                       _%$%e127060127293%_
                                       _%$%hd127061127297%_
                                       _%$%tl127062127300%_
                                       _%$%e127063127303%_
                                       _%$%hd127064127307%_
                                       _%$%tl127065127310%_
                                       _%$%e127066127313%_
                                       _%$%hd127067127317%_
                                       _%$%tl127068127320%_
                                       _%$%e127069127323%_
                                       _%$%hd127070127327%_
                                       _%$%tl127071127330%_))))
                              (_%__match155798155799%_
                               _%$%e127060127293%_
                               _%$%hd127061127297%_
                               _%$%tl127062127300%_
                               _%$%e127063127303%_
                               _%$%hd127064127307%_
                               _%$%tl127065127310%_
                               _%$%e127066127313%_
                               _%$%hd127067127317%_
                               _%$%tl127068127320%_
                               _%$%e127069127323%_
                               _%$%hd127070127327%_
                               _%$%tl127071127330%_))
                          (_%__match155798155799%_
                           _%$%e127060127293%_
                           _%$%hd127061127297%_
                           _%$%tl127062127300%_
                           _%$%e127063127303%_
                           _%$%hd127064127307%_
                           _%$%tl127065127310%_
                           _%$%e127066127313%_
                           _%$%hd127067127317%_
                           _%$%tl127068127320%_
                           _%$%e127069127323%_
                           _%$%hd127070127327%_
                           _%$%tl127071127330%_))))
                  (_%__match155798155799%_
                   _%$%e127060127293%_
                   _%$%hd127061127297%_
                   _%$%tl127062127300%_
                   _%$%e127063127303%_
                   _%$%hd127064127307%_
                   _%$%tl127065127310%_
                   _%$%e127066127313%_
                   _%$%hd127067127317%_
                   _%$%tl127068127320%_
                   _%$%e127069127323%_
                   _%$%hd127070127327%_
                   _%$%tl127071127330%_))
              (_%__match155798155799%_
               _%$%e127060127293%_
               _%$%hd127061127297%_
               _%$%tl127062127300%_
               _%$%e127063127303%_
               _%$%hd127064127307%_
               _%$%tl127065127310%_
               _%$%e127066127313%_
               _%$%hd127067127317%_
               _%$%tl127068127320%_
               _%$%e127069127323%_
               _%$%hd127070127327%_
               _%$%tl127071127330%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match155798155799%_
                                                   _%$%e127060127293%_
                                                   _%$%hd127061127297%_
                                                   _%$%tl127062127300%_
                                                   _%$%e127063127303%_
                                                   _%$%hd127064127307%_
                                                   _%$%tl127065127310%_
                                                   _%$%e127066127313%_
                                                   _%$%hd127067127317%_
                                                   _%$%tl127068127320%_
                                                   _%$%e127069127323%_
                                                   _%$%hd127070127327%_
                                                   _%$%tl127071127330%_))))
                                          (_%__kont155728155729%_))))
                                  (_%__kont155728155729%_))))
                          (_%__kont155728155729%_))))
                  (_%__kont155728155729%_)))))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#letrec/c|
      (lambda (_%stx127405%_)
        (|gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
         _%stx127405%_
         (gx#datum->syntax '#f 'letrec-values))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#letrec*/c|
      (lambda (_%stx127408%_)
        (|gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
         _%stx127408%_
         (gx#datum->syntax '#f 'letrec*-values))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#cond/c|
      (lambda (_%$stx127411%_)
        (let* ((_%$%g127415127426%_
                (lambda (_%$%g127416127422%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g127416127422%_)))
               (_%$%g127414127455%_
                (lambda (_%$%g127416127430%_)
                  (if (gx#stx-pair? _%$%g127416127430%_)
                      (let ((_%$%e127418127433%_
                             (gx#syntax-e _%$%g127416127430%_)))
                        (let ((_%$%hd127419127437%_
                               (##car _%$%e127418127433%_))
                              (_%$%tl127420127440%_
                               (##cdr _%$%e127418127433%_)))
                          (cons (gx#datum->syntax '#f '~cond)
                                (cons (gx#datum->syntax '#f '~cond-receive/c)
                                      _%$%tl127420127440%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g127415127426%_ _%$%g127416127430%_))))))
          (declare (not safe))
          (_%$%g127414127455%_ _%$stx127411%_))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#alet/c|
      (lambda (_%$stx127459%_)
        (let* ((_%$%g127463127474%_
                (lambda (_%$%g127464127470%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g127464127470%_)))
               (_%$%g127462127503%_
                (lambda (_%$%g127464127478%_)
                  (if (gx#stx-pair? _%$%g127464127478%_)
                      (let ((_%$%e127466127481%_
                             (gx#syntax-e _%$%g127464127478%_)))
                        (let ((_%$%hd127467127485%_
                               (##car _%$%e127466127481%_))
                              (_%$%tl127468127488%_
                               (##cdr _%$%e127466127481%_)))
                          (cons (gx#datum->syntax '#f '~alet)
                                (cons (gx#datum->syntax '#f 'let/c)
                                      _%$%tl127468127488%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g127463127474%_ _%$%g127464127478%_))))))
          (declare (not safe))
          (_%$%g127462127503%_ _%$stx127459%_))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#alet*/c|
      (lambda (_%$stx127507%_)
        (let* ((_%$%g127511127522%_
                (lambda (_%$%g127512127518%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g127512127518%_)))
               (_%$%g127510127551%_
                (lambda (_%$%g127512127526%_)
                  (if (gx#stx-pair? _%$%g127512127526%_)
                      (let ((_%$%e127514127529%_
                             (gx#syntax-e _%$%g127512127526%_)))
                        (let ((_%$%hd127515127533%_
                               (##car _%$%e127514127529%_))
                              (_%$%tl127516127536%_
                               (##cdr _%$%e127514127529%_)))
                          (cons (gx#datum->syntax '#f '~alet*)
                                (cons (gx#datum->syntax '#f 'alet/c)
                                      _%$%tl127516127536%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g127511127522%_ _%$%g127512127526%_))))))
          (declare (not safe))
          (_%$%g127510127551%_ _%$stx127507%_))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#~cond-receive/c|
      (lambda (_%$stx127555%_)
        (let* ((_%__stx155809155811%_ _%$stx127555%_)
               (_%$%g127560127611%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx155809155811%_))))
          (let ((_%__kont155812155813%_
                 (lambda (_%$%g127562127767%_
                          _%$%g127563127769%_
                          _%$%g127564127770%_
                          _%$%g127565127771%_
                          _%$%g127566127772%_)
                   (cons (gx#datum->syntax '#f 'let/c)
                         (cons (cons (gx#datum->syntax '#f '$e)
                                     (cons _%$%g127566127772%_ '()))
                               (cons (cons (gx#datum->syntax '#f 'if)
                                           (cons (gx#datum->syntax '#f '$e)
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'let/c)
                                                             (cons (cons _%$%g127565127771%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 (cons (gx#datum->syntax '#f '$e) '()))
                           (cons _%$%g127564127770%_ _%$%g127563127769%_)))
               (cons _%$%g127562127767%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont155814155815%_
                 (lambda (_%$%g127591127658%_
                          _%$%g127592127660%_
                          _%$%g127593127661%_)
                   (cons (gx#datum->syntax '#f '~cond-receive)
                         (cons _%$%g127593127661%_
                               (cons _%$%g127592127660%_
                                     (cons _%$%g127591127658%_ '())))))))
            (let* ((_%__match155890155891%_
                    (lambda (_%$%e127594127618%_
                             _%$%hd127595127622%_
                             _%$%tl127596127625%_
                             _%$%e127597127628%_
                             _%$%hd127598127632%_
                             _%$%tl127599127635%_
                             _%$%e127600127638%_
                             _%$%hd127601127642%_
                             _%$%tl127602127645%_)
                      (if (gx#stx-pair? _%$%tl127602127645%_)
                          (let ((_%$%e127603127648%_
                                 (gx#syntax-e _%$%tl127602127645%_)))
                            (let ((_%$%tl127605127655%_
                                   (##cdr _%$%e127603127648%_))
                                  (_%$%hd127604127652%_
                                   (##car _%$%e127603127648%_)))
                              (if (gx#stx-null? _%$%tl127605127655%_)
                                  (_%__kont155814155815%_
                                   _%$%hd127604127652%_
                                   _%$%hd127601127642%_
                                   _%$%hd127598127632%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g127560127611%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g127560127611%_)))))
                   (_%__match155872155873%_
                    (lambda (_%$%e127567127687%_
                             _%$%hd127568127691%_
                             _%$%tl127569127694%_
                             _%$%e127570127697%_
                             _%$%hd127571127701%_
                             _%$%tl127572127704%_
                             _%$%e127573127707%_
                             _%$%hd127574127711%_
                             _%$%tl127575127714%_
                             _%$%e127576127717%_
                             _%$%hd127577127721%_
                             _%$%tl127578127724%_
                             _%$%e127579127727%_
                             _%$%hd127580127731%_
                             _%$%tl127581127734%_
                             _%$%e127582127737%_
                             _%$%hd127583127741%_
                             _%$%tl127584127744%_
                             _%$%e127585127747%_
                             _%$%hd127586127751%_
                             _%$%tl127587127754%_
                             _%$%e127588127757%_
                             _%$%hd127589127761%_
                             _%$%tl127590127764%_)
                      (let ((_%$%g127562127767%_ _%$%hd127589127761%_)
                            (_%$%g127563127769%_ _%$%tl127587127754%_)
                            (_%$%g127564127770%_ _%$%hd127586127751%_)
                            (_%$%g127565127771%_ _%$%hd127583127741%_)
                            (_%$%g127566127772%_ _%$%hd127571127701%_))
                        (if (and (gx#identifier? _%$%g127565127771%_)
                                 (not (and (gx#identifier? _%$%g127564127770%_)
                                           (gx#free-identifier=?
                                            _%$%g127564127770%_
                                            (gx#datum->syntax '#f '=>)))))
                            (_%__kont155812155813%_
                             _%$%g127562127767%_
                             _%$%g127563127769%_
                             _%$%g127564127770%_
                             _%$%g127565127771%_
                             _%$%g127566127772%_)
                            (_%__kont155814155815%_
                             _%$%hd127589127761%_
                             _%$%hd127574127711%_
                             _%$%hd127571127701%_))))))
              (if (gx#stx-pair? _%__stx155809155811%_)
                  (let ((_%$%e127567127687%_
                         (gx#syntax-e _%__stx155809155811%_)))
                    (let ((_%$%tl127569127694%_ (##cdr _%$%e127567127687%_))
                          (_%$%hd127568127691%_ (##car _%$%e127567127687%_)))
                      (if (gx#stx-pair? _%$%tl127569127694%_)
                          (let ((_%$%e127570127697%_
                                 (gx#syntax-e _%$%tl127569127694%_)))
                            (let ((_%$%tl127572127704%_
                                   (##cdr _%$%e127570127697%_))
                                  (_%$%hd127571127701%_
                                   (##car _%$%e127570127697%_)))
                              (if (gx#stx-pair? _%$%tl127572127704%_)
                                  (let ((_%$%e127573127707%_
                                         (gx#syntax-e _%$%tl127572127704%_)))
                                    (let ((_%$%tl127575127714%_
                                           (##cdr _%$%e127573127707%_))
                                          (_%$%hd127574127711%_
                                           (##car _%$%e127573127707%_)))
                                      (if (gx#stx-pair? _%$%hd127574127711%_)
                                          (let ((_%$%e127576127717%_
                                                 (gx#syntax-e
                                                  _%$%hd127574127711%_)))
                                            (let ((_%$%tl127578127724%_
                                                   (##cdr _%$%e127576127717%_))
                                                  (_%$%hd127577127721%_
                                                   (##car _%$%e127576127717%_)))
                                              (if (gx#identifier?
                                                   _%$%hd127577127721%_)
                                                  (if (gx#free-identifier=?
                                                       |gerbil/core/contract~TypedDefinitions[1]#_g160066_|
                                                       _%$%hd127577127721%_)
                                                      (if (gx#stx-pair?
                                                           _%$%tl127578127724%_)
                                                          (let ((_%$%e127579127727%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl127578127724%_)))
                    (let ((_%$%tl127581127734%_ (##cdr _%$%e127579127727%_))
                          (_%$%hd127580127731%_ (##car _%$%e127579127727%_)))
                      (if (gx#stx-pair? _%$%hd127580127731%_)
                          (let ((_%$%e127582127737%_
                                 (gx#syntax-e _%$%hd127580127731%_)))
                            (let ((_%$%tl127584127744%_
                                   (##cdr _%$%e127582127737%_))
                                  (_%$%hd127583127741%_
                                   (##car _%$%e127582127737%_)))
                              (if (gx#stx-null? _%$%tl127584127744%_)
                                  (if (gx#stx-pair? _%$%tl127581127734%_)
                                      (let ((_%$%e127585127747%_
                                             (gx#syntax-e
                                              _%$%tl127581127734%_)))
                                        (let ((_%$%tl127587127754%_
                                               (##cdr _%$%e127585127747%_))
                                              (_%$%hd127586127751%_
                                               (##car _%$%e127585127747%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl127575127714%_)
                                              (let ((_%$%e127588127757%_
                                                     (gx#syntax-e
                                                      _%$%tl127575127714%_)))
                                                (let ((_%$%tl127590127764%_
                                                       (##cdr _%$%e127588127757%_))
                                                      (_%$%hd127589127761%_
                                                       (##car _%$%e127588127757%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl127590127764%_)
                                                      (_%__match155872155873%_
                                                       _%$%e127567127687%_
                                                       _%$%hd127568127691%_
                                                       _%$%tl127569127694%_
                                                       _%$%e127570127697%_
                                                       _%$%hd127571127701%_
                                                       _%$%tl127572127704%_
                                                       _%$%e127573127707%_
                                                       _%$%hd127574127711%_
                                                       _%$%tl127575127714%_
                                                       _%$%e127576127717%_
                                                       _%$%hd127577127721%_
                                                       _%$%tl127578127724%_
                                                       _%$%e127579127727%_
                                                       _%$%hd127580127731%_
                                                       _%$%tl127581127734%_
                                                       _%$%e127582127737%_
                                                       _%$%hd127583127741%_
                                                       _%$%tl127584127744%_
                                                       _%$%e127585127747%_
                                                       _%$%hd127586127751%_
                                                       _%$%tl127587127754%_
                                                       _%$%e127588127757%_
                                                       _%$%hd127589127761%_
                                                       _%$%tl127590127764%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g127560127611%_)))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g127560127611%_)))))
                                      (_%__match155890155891%_
                                       _%$%e127567127687%_
                                       _%$%hd127568127691%_
                                       _%$%tl127569127694%_
                                       _%$%e127570127697%_
                                       _%$%hd127571127701%_
                                       _%$%tl127572127704%_
                                       _%$%e127573127707%_
                                       _%$%hd127574127711%_
                                       _%$%tl127575127714%_))
                                  (_%__match155890155891%_
                                   _%$%e127567127687%_
                                   _%$%hd127568127691%_
                                   _%$%tl127569127694%_
                                   _%$%e127570127697%_
                                   _%$%hd127571127701%_
                                   _%$%tl127572127704%_
                                   _%$%e127573127707%_
                                   _%$%hd127574127711%_
                                   _%$%tl127575127714%_))))
                          (_%__match155890155891%_
                           _%$%e127567127687%_
                           _%$%hd127568127691%_
                           _%$%tl127569127694%_
                           _%$%e127570127697%_
                           _%$%hd127571127701%_
                           _%$%tl127572127704%_
                           _%$%e127573127707%_
                           _%$%hd127574127711%_
                           _%$%tl127575127714%_))))
                  (_%__match155890155891%_
                   _%$%e127567127687%_
                   _%$%hd127568127691%_
                   _%$%tl127569127694%_
                   _%$%e127570127697%_
                   _%$%hd127571127701%_
                   _%$%tl127572127704%_
                   _%$%e127573127707%_
                   _%$%hd127574127711%_
                   _%$%tl127575127714%_))
              (_%__match155890155891%_
               _%$%e127567127687%_
               _%$%hd127568127691%_
               _%$%tl127569127694%_
               _%$%e127570127697%_
               _%$%hd127571127701%_
               _%$%tl127572127704%_
               _%$%e127573127707%_
               _%$%hd127574127711%_
               _%$%tl127575127714%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match155890155891%_
                                                   _%$%e127567127687%_
                                                   _%$%hd127568127691%_
                                                   _%$%tl127569127694%_
                                                   _%$%e127570127697%_
                                                   _%$%hd127571127701%_
                                                   _%$%tl127572127704%_
                                                   _%$%e127573127707%_
                                                   _%$%hd127574127711%_
                                                   _%$%tl127575127714%_))))
                                          (_%__match155890155891%_
                                           _%$%e127567127687%_
                                           _%$%hd127568127691%_
                                           _%$%tl127569127694%_
                                           _%$%e127570127697%_
                                           _%$%hd127571127701%_
                                           _%$%tl127572127704%_
                                           _%$%e127573127707%_
                                           _%$%hd127574127711%_
                                           _%$%tl127575127714%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g127560127611%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g127560127611%_)))))
                  (let () (declare (not safe)) (_%$%g127560127611%_))))))))))
