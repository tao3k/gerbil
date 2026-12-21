(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g187071_|
    (gx#core-deserialize-mark
     '(0
       ($%arg185990 . _%$%arg185990186291%_)
       ($%arg185989 . _%$%arg185989186293%_)
       (actuals . _%actuals186108%_)
       ($%extra186051 . _%$%extra186051186185%_)
       (ref . _%ref186079%_)
       ($%arg185993 . _%$%arg185993186212%_)
       ($%arg185988 . _%$%arg185988186295%_)
       ($%arg185987 . _%$%arg185987186336%_)
       ($%extra186050 . _%$%extra186050186171%_)
       ($%arg185992 . _%$%arg185992186214%_)
       (extra . _%extra186210%_)
       ($%arg185991 . _%$%arg185991186216%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g187072_|
    (##structure
     gx#syntax-quote::t
     'call-case-procedure
     #f
     (gx#current-expander-context)
     (list |[1]#_g187071_|)
     #f))
  (define |[1]#_g187074_|
    (##structure
     gx#syntax-quote::t
     'call-case-procedure
     #f
     (gx#current-expander-context)
     (list |[1]#_g187071_|)
     #f))
  (begin
    (define |[:0:]#@make-promise|
      (let ((__tmp187058 (gx#datum->syntax '#f 'make-promise))
            (__tmp187057 (gx#datum->syntax '#f '__make-promise))
            (__tmp187056
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'Fn)
                                           (cons '()
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'R)
                                                       '())))
                                     '())))
                   '()))
            (__tmp187055 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp187058
         __tmp187057
         __tmp187056
         __tmp187055)))
    (define |[:0:]#@make-atomic-promise|
      (let ((__tmp187062 (gx#datum->syntax '#f 'make-atomic-promise))
            (__tmp187061 (gx#datum->syntax '#f '__make-atomic-promise))
            (__tmp187060
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'Fn)
                                           (cons '()
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'R)
                                                       '())))
                                     '())))
                   '()))
            (__tmp187059 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp187062
         __tmp187061
         __tmp187060
         __tmp187059)))
    (define |[:0:]#@call-with-parameters__case0|
      (let ((__tmp187066 (gx#datum->syntax '#f 'call-with-parameters__case0))
            (__tmp187065 (gx#datum->syntax '#f '__call-with-parameters__case0))
            (__tmp187064
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'Fn)
                                           (cons '()
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'R)
                                                       '())))
                                     '())))
                   '()))
            (__tmp187063 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp187066
         __tmp187065
         __tmp187064
         __tmp187063)))
    (define |[:0:]#@call-with-parameters__case1|
      (let ((__tmp187070 (gx#datum->syntax '#f 'call-with-parameters__case1))
            (__tmp187069 (gx#datum->syntax '#f '__call-with-parameters__case1))
            (__tmp187068
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'Fn)
                                           (cons '()
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'R)
                                                       '())))
                                     '())))
                   (cons (gx#datum->syntax '#f 'param)
                         (cons (gx#datum->syntax '#f 'val) '()))))
            (__tmp187067 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp187070
         __tmp187069
         __tmp187068
         __tmp187067)))
    (define |[:0:]#@call-with-parameters|
      (lambda (_%$stx185995%_)
        (let* ((_%__stx186956186958%_ _%$stx185995%_)
               (_%$%g186003186062%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx186956186958%_))))
          (let ((_%__kont186959186960%_
                 (lambda (_%$%g186005186324%_)
                   (cons (gx#datum->syntax '#f 'call-with-parameters__case0)
                         (cons _%$%g186005186324%_ '()))))
                (_%__kont186961186962%_
                 (lambda (_%$%g186012186273%_
                          _%$%g186013186275%_
                          _%$%g186014186276%_)
                   (cons (gx#datum->syntax '#f 'call-with-parameters__case1)
                         (cons _%$%g186014186276%_
                               (cons _%$%g186013186275%_
                                     (cons _%$%g186012186273%_ '()))))))
                (_%__kont186963186964%_
                 (lambda (_%$%g186027186187%_
                          _%$%g186028186189%_
                          _%$%g186029186190%_
                          _%$%g186030186191%_)
                   (cons (gx#datum->syntax
                          |[1]#_g187072_|
                          'call-case-procedure
                          '#f
                          '#f)
                         (cons (gx#datum->syntax '#f 'call-with-parameters)
                               (cons _%$%g186030186191%_
                                     (cons _%$%g186029186190%_
                                           (cons _%$%g186028186189%_
                                                 (let ((__tmp187073
                                                        (lambda (_%$%g186217186220%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g186218186223%_)
                  (cons _%$%g186217186220%_ _%$%g186218186223%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (foldr__0
                                                    __tmp187073
                                                    '()
                                                    _%$%g186027186187%_)))))))))
                (_%__kont186967186968%_
                 (lambda (_%$%g186052186098%_)
                   (cons (gx#datum->syntax
                          |[1]#_g187074_|
                          'call-case-procedure
                          '#f
                          '#f)
                         (cons (gx#datum->syntax '#f 'call-with-parameters)
                               _%$%g186052186098%_))))
                (_%__kont186969186970%_
                 (lambda (_%$%g186056186069%_)
                   (gx#datum->syntax '#f 'call-with-parameters))))
            (let* ((_%$%g186002186081%_
                    (lambda ()
                      (let ((_%$%g186056186069%_ _%__stx186956186958%_))
                        (if (gx#identifier? _%$%g186056186069%_)
                            (_%__kont186969186970%_ _%$%g186056186069%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g186003186062%_))))))
                   (_%__match187043187044%_
                    (lambda (_%$%e186031186117%_
                             _%$%hd186032186121%_
                             _%$%tl186033186124%_
                             _%$%e186034186127%_
                             _%$%hd186035186131%_
                             _%$%tl186036186134%_
                             _%$%e186037186137%_
                             _%$%hd186038186141%_
                             _%$%tl186039186144%_
                             _%$%e186040186147%_
                             _%$%hd186041186151%_
                             _%$%tl186042186154%_
                             _%__splice186965186966%_
                             _%$%target186043186157%_
                             _%$%tl186045186160%_)
                      (letrec ((_%$%loop186046186163%_
                                (lambda (_%$%hd186044186167%_
                                         _%$%extra186050186170%_)
                                  (if (gx#stx-pair? _%$%hd186044186167%_)
                                      (let ((_%$%e186047186173%_
                                             (gx#syntax-e
                                              _%$%hd186044186167%_)))
                                        (let ((_%$%lp-tl186049186180%_
                                               (##cdr _%$%e186047186173%_))
                                              (_%$%lp-hd186048186177%_
                                               (##car _%$%e186047186173%_)))
                                          (let ((__tmp187075
                                                 (cons _%$%lp-hd186048186177%_
                                                       _%$%extra186050186170%_)))
                                            (declare (not safe))
                                            (_%$%loop186046186163%_
                                             _%$%lp-tl186049186180%_
                                             __tmp187075))))
                                      (let ((_%$%extra186051186183%_
                                             (reverse _%$%extra186050186170%_)))
                                        (_%__kont186963186964%_
                                         _%$%extra186051186183%_
                                         _%$%hd186041186151%_
                                         _%$%hd186038186141%_
                                         _%$%hd186035186131%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop186046186163%_
                           _%$%target186043186157%_
                           '())))))
                   (_%__match187035187036%_
                    (lambda (_%$%e186031186117%_
                             _%$%hd186032186121%_
                             _%$%tl186033186124%_
                             _%$%e186034186127%_
                             _%$%hd186035186131%_
                             _%$%tl186036186134%_
                             _%$%e186037186137%_
                             _%$%hd186038186141%_
                             _%$%tl186039186144%_
                             _%$%e186040186147%_
                             _%$%hd186041186151%_
                             _%$%tl186042186154%_)
                      (if (gx#stx-pair/null? _%$%tl186042186154%_)
                          (let ((_%__splice186965186966%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl186042186154%_
                                  '0)))
                            (let ((_%$%tl186045186160%_
                                   (##vector-ref _%__splice186965186966%_ '1))
                                  (_%$%target186043186157%_
                                   (##vector-ref _%__splice186965186966%_ '0)))
                              (if (gx#stx-null? _%$%tl186045186160%_)
                                  (_%__match187043187044%_
                                   _%$%e186031186117%_
                                   _%$%hd186032186121%_
                                   _%$%tl186033186124%_
                                   _%$%e186034186127%_
                                   _%$%hd186035186131%_
                                   _%$%tl186036186134%_
                                   _%$%e186037186137%_
                                   _%$%hd186038186141%_
                                   _%$%tl186039186144%_
                                   _%$%e186040186147%_
                                   _%$%hd186041186151%_
                                   _%$%tl186042186154%_
                                   _%__splice186965186966%_
                                   _%$%target186043186157%_
                                   _%$%tl186045186160%_)
                                  (_%__kont186967186968%_
                                   _%$%tl186033186124%_))))
                          (_%__kont186967186968%_ _%$%tl186033186124%_))))
                   (_%__match186997186998%_
                    (lambda (_%$%e186015186233%_
                             _%$%hd186016186237%_
                             _%$%tl186017186240%_
                             _%$%e186018186243%_
                             _%$%hd186019186247%_
                             _%$%tl186020186250%_)
                      (if (gx#stx-pair? _%$%tl186020186250%_)
                          (let ((_%$%e186021186253%_
                                 (gx#syntax-e _%$%tl186020186250%_)))
                            (let ((_%$%tl186023186260%_
                                   (##cdr _%$%e186021186253%_))
                                  (_%$%hd186022186257%_
                                   (##car _%$%e186021186253%_)))
                              (if (gx#stx-pair? _%$%tl186023186260%_)
                                  (let ((_%$%e186024186263%_
                                         (gx#syntax-e _%$%tl186023186260%_)))
                                    (let ((_%$%tl186026186270%_
                                           (##cdr _%$%e186024186263%_))
                                          (_%$%hd186025186267%_
                                           (##car _%$%e186024186263%_)))
                                      (if (gx#stx-null? _%$%tl186026186270%_)
                                          (_%__kont186961186962%_
                                           _%$%hd186025186267%_
                                           _%$%hd186022186257%_
                                           _%$%hd186019186247%_)
                                          (_%__match187035187036%_
                                           _%$%e186015186233%_
                                           _%$%hd186016186237%_
                                           _%$%tl186017186240%_
                                           _%$%e186018186243%_
                                           _%$%hd186019186247%_
                                           _%$%tl186020186250%_
                                           _%$%e186021186253%_
                                           _%$%hd186022186257%_
                                           _%$%tl186023186260%_
                                           _%$%e186024186263%_
                                           _%$%hd186025186267%_
                                           _%$%tl186026186270%_))))
                                  (_%__kont186967186968%_
                                   _%$%tl186017186240%_))))
                          (_%__kont186967186968%_ _%$%tl186017186240%_)))))
              (if (gx#stx-pair? _%__stx186956186958%_)
                  (let ((_%$%e186006186304%_
                         (gx#syntax-e _%__stx186956186958%_)))
                    (let ((_%$%tl186008186311%_ (##cdr _%$%e186006186304%_))
                          (_%$%hd186007186308%_ (##car _%$%e186006186304%_)))
                      (if (gx#stx-pair? _%$%tl186008186311%_)
                          (let ((_%$%e186009186314%_
                                 (gx#syntax-e _%$%tl186008186311%_)))
                            (let ((_%$%tl186011186321%_
                                   (##cdr _%$%e186009186314%_))
                                  (_%$%hd186010186318%_
                                   (##car _%$%e186009186314%_)))
                              (if (gx#stx-null? _%$%tl186011186321%_)
                                  (_%__kont186959186960%_ _%$%hd186010186318%_)
                                  (_%__match186997186998%_
                                   _%$%e186006186304%_
                                   _%$%hd186007186308%_
                                   _%$%tl186008186311%_
                                   _%$%e186009186314%_
                                   _%$%hd186010186318%_
                                   _%$%tl186011186321%_))))
                          (_%__kont186967186968%_ _%$%tl186008186311%_))))
                  (let () (declare (not safe)) (_%$%g186002186081%_))))))))
    (define |[:0:]#@with-unwind-protect|
      (let ((__tmp187079 (gx#datum->syntax '#f 'with-unwind-protect))
            (__tmp187078 (gx#datum->syntax '#f '__with-unwind-protect))
            (__tmp187077
             (cons (cons (gx#datum->syntax '#f 'K)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'Fn)
                                           (cons '()
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'R)
                                                       '())))
                                     '())))
                   (cons (cons (gx#datum->syntax '#f 'fini)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (cons (gx#datum->syntax '#f 'Fn)
                                                 (cons '()
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':t)
                                                             '())))
                                           '())))
                         '())))
            (__tmp187076 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp187079
         __tmp187078
         __tmp187077
         __tmp187076)))
    (define |[:0:]#@with-unwind-protect!|
      (let ((__tmp187083 (gx#datum->syntax '#f 'with-unwind-protect!))
            (__tmp187082 (gx#datum->syntax '#f '__with-unwind-protect!))
            (__tmp187081
             (cons (cons (gx#datum->syntax '#f 'K)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'Fn)
                                           (cons '()
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'R)
                                                       '())))
                                     '())))
                   (cons (cons (gx#datum->syntax '#f 'fini)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (cons (gx#datum->syntax '#f 'Fn)
                                                 (cons '()
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':t)
                                                             '())))
                                           '())))
                         '())))
            (__tmp187080 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp187083
         __tmp187082
         __tmp187081
         __tmp187080)))))
