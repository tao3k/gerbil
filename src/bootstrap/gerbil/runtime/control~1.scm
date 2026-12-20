(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g186828_|
    (gx#core-deserialize-mark
     '(0
       ($%arg185750 . _%$%arg185750185969%_)
       ($%arg185747 . _%$%arg185747186048%_)
       ($%arg185749 . _%$%arg185749185971%_)
       ($%arg185744 . _%$%arg185744186093%_)
       ($%extra185807 . _%$%extra185807185928%_)
       (actuals . _%actuals185865%_)
       ($%arg185745 . _%$%arg185745186052%_)
       ($%extra185808 . _%$%extra185808185942%_)
       (ref . _%ref185836%_)
       (extra . _%extra185967%_)
       ($%arg185746 . _%$%arg185746186050%_)
       ($%arg185748 . _%$%arg185748185973%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g186829_|
    (##structure
     gx#syntax-quote::t
     'call-case-procedure
     #f
     (gx#current-expander-context)
     (list |[1]#_g186828_|)
     #f))
  (define |[1]#_g186831_|
    (##structure
     gx#syntax-quote::t
     'call-case-procedure
     #f
     (gx#current-expander-context)
     (list |[1]#_g186828_|)
     #f))
  (begin
    (define |[:0:]#@make-promise|
      (let ((__tmp186815 (gx#datum->syntax '#f 'make-promise))
            (__tmp186814 (gx#datum->syntax '#f '__make-promise))
            (__tmp186813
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
            (__tmp186812 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp186815
         __tmp186814
         __tmp186813
         __tmp186812)))
    (define |[:0:]#@make-atomic-promise|
      (let ((__tmp186819 (gx#datum->syntax '#f 'make-atomic-promise))
            (__tmp186818 (gx#datum->syntax '#f '__make-atomic-promise))
            (__tmp186817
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
            (__tmp186816 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp186819
         __tmp186818
         __tmp186817
         __tmp186816)))
    (define |[:0:]#@call-with-parameters__case0|
      (let ((__tmp186823 (gx#datum->syntax '#f 'call-with-parameters__case0))
            (__tmp186822 (gx#datum->syntax '#f '__call-with-parameters__case0))
            (__tmp186821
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
            (__tmp186820 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp186823
         __tmp186822
         __tmp186821
         __tmp186820)))
    (define |[:0:]#@call-with-parameters__case1|
      (let ((__tmp186827 (gx#datum->syntax '#f 'call-with-parameters__case1))
            (__tmp186826 (gx#datum->syntax '#f '__call-with-parameters__case1))
            (__tmp186825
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
            (__tmp186824 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp186827
         __tmp186826
         __tmp186825
         __tmp186824)))
    (define |[:0:]#@call-with-parameters|
      (lambda (_%$stx185752%_)
        (let* ((_%__stx186713186715%_ _%$stx185752%_)
               (_%$%g185760185819%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx186713186715%_))))
          (let ((_%__kont186716186717%_
                 (lambda (_%$%g185762186081%_)
                   (cons (gx#datum->syntax '#f 'call-with-parameters__case0)
                         (cons _%$%g185762186081%_ '()))))
                (_%__kont186718186719%_
                 (lambda (_%$%g185769186030%_
                          _%$%g185770186032%_
                          _%$%g185771186033%_)
                   (cons (gx#datum->syntax '#f 'call-with-parameters__case1)
                         (cons _%$%g185771186033%_
                               (cons _%$%g185770186032%_
                                     (cons _%$%g185769186030%_ '()))))))
                (_%__kont186720186721%_
                 (lambda (_%$%g185784185944%_
                          _%$%g185785185946%_
                          _%$%g185786185947%_
                          _%$%g185787185948%_)
                   (cons (gx#datum->syntax
                          |[1]#_g186829_|
                          'call-case-procedure
                          '#f
                          '#f)
                         (cons (gx#datum->syntax '#f 'call-with-parameters)
                               (cons _%$%g185787185948%_
                                     (cons _%$%g185786185947%_
                                           (cons _%$%g185785185946%_
                                                 (let ((__tmp186830
                                                        (lambda (_%$%g185974185977%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g185975185980%_)
                  (cons _%$%g185974185977%_ _%$%g185975185980%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (foldr__0
                                                    __tmp186830
                                                    '()
                                                    _%$%g185784185944%_)))))))))
                (_%__kont186724186725%_
                 (lambda (_%$%g185809185855%_)
                   (cons (gx#datum->syntax
                          |[1]#_g186831_|
                          'call-case-procedure
                          '#f
                          '#f)
                         (cons (gx#datum->syntax '#f 'call-with-parameters)
                               _%$%g185809185855%_))))
                (_%__kont186726186727%_
                 (lambda (_%$%g185813185826%_)
                   (gx#datum->syntax '#f 'call-with-parameters))))
            (let* ((_%$%g185759185838%_
                    (lambda ()
                      (let ((_%$%g185813185826%_ _%__stx186713186715%_))
                        (if (gx#identifier? _%$%g185813185826%_)
                            (_%__kont186726186727%_ _%$%g185813185826%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g185760185819%_))))))
                   (_%__match186800186801%_
                    (lambda (_%$%e185788185874%_
                             _%$%hd185789185878%_
                             _%$%tl185790185881%_
                             _%$%e185791185884%_
                             _%$%hd185792185888%_
                             _%$%tl185793185891%_
                             _%$%e185794185894%_
                             _%$%hd185795185898%_
                             _%$%tl185796185901%_
                             _%$%e185797185904%_
                             _%$%hd185798185908%_
                             _%$%tl185799185911%_
                             _%__splice186722186723%_
                             _%$%target185800185914%_
                             _%$%tl185802185917%_)
                      (letrec ((_%$%loop185803185920%_
                                (lambda (_%$%hd185801185924%_
                                         _%$%extra185807185927%_)
                                  (if (gx#stx-pair? _%$%hd185801185924%_)
                                      (let ((_%$%e185804185930%_
                                             (gx#syntax-e
                                              _%$%hd185801185924%_)))
                                        (let ((_%$%lp-tl185806185937%_
                                               (##cdr _%$%e185804185930%_))
                                              (_%$%lp-hd185805185934%_
                                               (##car _%$%e185804185930%_)))
                                          (let ((__tmp186832
                                                 (cons _%$%lp-hd185805185934%_
                                                       _%$%extra185807185927%_)))
                                            (declare (not safe))
                                            (_%$%loop185803185920%_
                                             _%$%lp-tl185806185937%_
                                             __tmp186832))))
                                      (let ((_%$%extra185808185940%_
                                             (reverse _%$%extra185807185927%_)))
                                        (_%__kont186720186721%_
                                         _%$%extra185808185940%_
                                         _%$%hd185798185908%_
                                         _%$%hd185795185898%_
                                         _%$%hd185792185888%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop185803185920%_
                           _%$%target185800185914%_
                           '())))))
                   (_%__match186792186793%_
                    (lambda (_%$%e185788185874%_
                             _%$%hd185789185878%_
                             _%$%tl185790185881%_
                             _%$%e185791185884%_
                             _%$%hd185792185888%_
                             _%$%tl185793185891%_
                             _%$%e185794185894%_
                             _%$%hd185795185898%_
                             _%$%tl185796185901%_
                             _%$%e185797185904%_
                             _%$%hd185798185908%_
                             _%$%tl185799185911%_)
                      (if (gx#stx-pair/null? _%$%tl185799185911%_)
                          (let ((_%__splice186722186723%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl185799185911%_
                                  '0)))
                            (let ((_%$%tl185802185917%_
                                   (##vector-ref _%__splice186722186723%_ '1))
                                  (_%$%target185800185914%_
                                   (##vector-ref _%__splice186722186723%_ '0)))
                              (if (gx#stx-null? _%$%tl185802185917%_)
                                  (_%__match186800186801%_
                                   _%$%e185788185874%_
                                   _%$%hd185789185878%_
                                   _%$%tl185790185881%_
                                   _%$%e185791185884%_
                                   _%$%hd185792185888%_
                                   _%$%tl185793185891%_
                                   _%$%e185794185894%_
                                   _%$%hd185795185898%_
                                   _%$%tl185796185901%_
                                   _%$%e185797185904%_
                                   _%$%hd185798185908%_
                                   _%$%tl185799185911%_
                                   _%__splice186722186723%_
                                   _%$%target185800185914%_
                                   _%$%tl185802185917%_)
                                  (_%__kont186724186725%_
                                   _%$%tl185790185881%_))))
                          (_%__kont186724186725%_ _%$%tl185790185881%_))))
                   (_%__match186754186755%_
                    (lambda (_%$%e185772185990%_
                             _%$%hd185773185994%_
                             _%$%tl185774185997%_
                             _%$%e185775186000%_
                             _%$%hd185776186004%_
                             _%$%tl185777186007%_)
                      (if (gx#stx-pair? _%$%tl185777186007%_)
                          (let ((_%$%e185778186010%_
                                 (gx#syntax-e _%$%tl185777186007%_)))
                            (let ((_%$%tl185780186017%_
                                   (##cdr _%$%e185778186010%_))
                                  (_%$%hd185779186014%_
                                   (##car _%$%e185778186010%_)))
                              (if (gx#stx-pair? _%$%tl185780186017%_)
                                  (let ((_%$%e185781186020%_
                                         (gx#syntax-e _%$%tl185780186017%_)))
                                    (let ((_%$%tl185783186027%_
                                           (##cdr _%$%e185781186020%_))
                                          (_%$%hd185782186024%_
                                           (##car _%$%e185781186020%_)))
                                      (if (gx#stx-null? _%$%tl185783186027%_)
                                          (_%__kont186718186719%_
                                           _%$%hd185782186024%_
                                           _%$%hd185779186014%_
                                           _%$%hd185776186004%_)
                                          (_%__match186792186793%_
                                           _%$%e185772185990%_
                                           _%$%hd185773185994%_
                                           _%$%tl185774185997%_
                                           _%$%e185775186000%_
                                           _%$%hd185776186004%_
                                           _%$%tl185777186007%_
                                           _%$%e185778186010%_
                                           _%$%hd185779186014%_
                                           _%$%tl185780186017%_
                                           _%$%e185781186020%_
                                           _%$%hd185782186024%_
                                           _%$%tl185783186027%_))))
                                  (_%__kont186724186725%_
                                   _%$%tl185774185997%_))))
                          (_%__kont186724186725%_ _%$%tl185774185997%_)))))
              (if (gx#stx-pair? _%__stx186713186715%_)
                  (let ((_%$%e185763186061%_
                         (gx#syntax-e _%__stx186713186715%_)))
                    (let ((_%$%tl185765186068%_ (##cdr _%$%e185763186061%_))
                          (_%$%hd185764186065%_ (##car _%$%e185763186061%_)))
                      (if (gx#stx-pair? _%$%tl185765186068%_)
                          (let ((_%$%e185766186071%_
                                 (gx#syntax-e _%$%tl185765186068%_)))
                            (let ((_%$%tl185768186078%_
                                   (##cdr _%$%e185766186071%_))
                                  (_%$%hd185767186075%_
                                   (##car _%$%e185766186071%_)))
                              (if (gx#stx-null? _%$%tl185768186078%_)
                                  (_%__kont186716186717%_ _%$%hd185767186075%_)
                                  (_%__match186754186755%_
                                   _%$%e185763186061%_
                                   _%$%hd185764186065%_
                                   _%$%tl185765186068%_
                                   _%$%e185766186071%_
                                   _%$%hd185767186075%_
                                   _%$%tl185768186078%_))))
                          (_%__kont186724186725%_ _%$%tl185765186068%_))))
                  (let () (declare (not safe)) (_%$%g185759185838%_))))))))
    (define |[:0:]#@with-unwind-protect|
      (let ((__tmp186836 (gx#datum->syntax '#f 'with-unwind-protect))
            (__tmp186835 (gx#datum->syntax '#f '__with-unwind-protect))
            (__tmp186834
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
            (__tmp186833 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp186836
         __tmp186835
         __tmp186834
         __tmp186833)))
    (define |[:0:]#@with-unwind-protect!|
      (let ((__tmp186840 (gx#datum->syntax '#f 'with-unwind-protect!))
            (__tmp186839 (gx#datum->syntax '#f '__with-unwind-protect!))
            (__tmp186838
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
            (__tmp186837 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp186840
         __tmp186839
         __tmp186838
         __tmp186837)))))
