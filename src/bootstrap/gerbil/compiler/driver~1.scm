(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g466605_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466606_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466607_|
    (##structure
     gx#syntax-quote::t
     'make-ModuleDependencies
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466608_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466609_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466610_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies-imports
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466611_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466612_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies-imports-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466613_|
    (##structure
     gx#syntax-quote::t
     '&ModuleDependencies-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466614_|
    (##structure
     gx#syntax-quote::t
     '&ModuleDependencies-imports
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466615_|
    (##structure
     gx#syntax-quote::t
     '&ModuleDependencies-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466616_|
    (##structure
     gx#syntax-quote::t
     '&ModuleDependencies-imports-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466617_|
    (##structure
     gx#syntax-quote::t
     ':symbol
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466618_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gxc[:0:]#with-driver-mutex|
      (lambda (_%$stx462118%_)
        (let* ((_%$%g462122462136%_
                (lambda (_%$%g462123462132%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g462123462132%_))))
               (_%$%g462121462178%_
                (lambda (_%$%g462123462140%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g462123462140%_))
                      (let ((_%$%e462125462143%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g462123462140%_))))
                        (let ((_%$%hd462126462147%_
                               (##car _%$%e462125462143%_))
                              (_%$%tl462127462150%_
                               (##cdr _%$%e462125462143%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl462127462150%_))
                              (let ((_%$%e462128462153%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl462127462150%_))))
                                (let ((_%$%hd462129462157%_
                                       (##car _%$%e462128462153%_))
                                      (_%$%tl462130462160%_
                                       (##cdr _%$%e462128462153%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl462130462160%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'with-lock))
                                            (cons (let ()
                                                    (declare (not safe))
                                                    (gx#datum->syntax__0
                                                     '#f
                                                     '+driver-mutex+))
                                                  (cons (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'lambda))
                      (cons '() (cons _%$%hd462129462157%_ '())))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g462122462136%_
                                         _%$%g462123462140%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g462122462136%_ _%$%g462123462140%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g462122462136%_ _%$%g462123462140%_))))))
          (declare (not safe))
          (_%$%g462121462178%_ _%$stx462118%_))))
    (define |gxc[:0:]#ModuleDependencies|
      (let ((__obj466364
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set!
         __obj466364
         'gxc#ModuleDependencies::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj466364 'ModuleDependencies '3 '#f '#f)
        (##unchecked-structure-set! __obj466364 |gxc[1]#_g466605_| '5 '#f '#f)
        (##unchecked-structure-set! __obj466364 '(id imports) '7 '#f '#f)
        (##unchecked-structure-set! __obj466364 '(id imports) '9 '#f '#f)
        (##unchecked-structure-set! __obj466364 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj466364 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj466364 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj466364 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj466364 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj466364 |gxc[1]#_g466606_| '4 '#f '#f)
        (##unchecked-structure-set! __obj466364 |gxc[1]#_g466607_| '15 '#f '#f)
        (##unchecked-structure-set! __obj466364 |gxc[1]#_g466608_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj466364
         (cons (cons 'id |gxc[1]#_g466609_|)
               (cons (cons 'imports |gxc[1]#_g466610_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj466364
         (cons (cons 'id |gxc[1]#_g466611_|)
               (cons (cons 'imports |gxc[1]#_g466612_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj466364
         (cons (cons 'id |gxc[1]#_g466613_|)
               (cons (cons 'imports |gxc[1]#_g466614_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj466364
         (cons (cons 'id |gxc[1]#_g466615_|)
               (cons (cons 'imports |gxc[1]#_g466616_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj466364
         (cons (cons 'id |gxc[1]#_g466617_|)
               (cons (cons 'imports |gxc[1]#_g466618_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set! __obj466364 '() '23 '#f '#f)
        (##unchecked-structure-set! __obj466364 '() '22 '#f '#f)
        __obj466364))
    (define |gxc[:0:]#@module-file-id|
      (let ((__tmp466621
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-file-id)))
            (__tmp466620
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-file-id)))
            (__tmp466619
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'id))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':symbol))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466621
         __tmp466620
         __tmp466619)))
    (define |gxc[:0:]#@module-source-file?|
      (let ((__tmp466624
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-source-file?)))
            (__tmp466623
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-source-file?)))
            (__tmp466622
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'path))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':string))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466624
         __tmp466623
         __tmp466622)))
    (define |gxc[:0:]#@module-source-changed?|
      (let ((__tmp466627
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-source-changed?)))
            (__tmp466626
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-source-changed?)))
            (__tmp466625
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'ctx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'file))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':string))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466627
         __tmp466626
         __tmp466625)))
    (define |gxc[:0:]#@module-stale-source|
      (let ((__tmp466630
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-stale-source)))
            (__tmp466629
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-stale-source)))
            (__tmp466628
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'ctx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'path))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':string))
                                           '())))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'checked))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'import-source))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466630
         __tmp466629
         __tmp466628)))
    (define |gxc[:0:]#@module-build-dependencies|
      (let ((__tmp466633
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-build-dependencies)))
            (__tmp466632
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-build-dependencies)))
            (__tmp466631
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'path))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':string))
                                     '())))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'checked))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'HashTable))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':=))
                                                 (cons (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'make-hash-table-eq))
                     '())
               '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466633
         __tmp466632
         __tmp466631)))
    (define |gxc[:0:]#@module-dependencies->datum|
      (let ((__tmp466636
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-dependencies->datum)))
            (__tmp466635
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-dependencies->datum)))
            (__tmp466634
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'dependencies))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'ModuleDependencies))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466636
         __tmp466635
         __tmp466634)))
    (define |gxc[:0:]#@compile-dependency-graph|
      (let ((__tmp466639
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'compile-dependency-graph)))
            (__tmp466638
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__compile-dependency-graph)))
            (__tmp466637
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'paths))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'List))
                                     '())))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'opts))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f '@list))
                                           '())
                                     '()))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466639
         __tmp466638
         __tmp466637)))
    (define |gxc[:0:]#@compile-module-source|
      (let ((__tmp466642
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'compile-module-source)))
            (__tmp466641
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__compile-module-source)))
            (__tmp466640
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'srcpath))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':string))
                                     '())))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'opts))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f '@list))
                                           '())
                                     '()))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466642
         __tmp466641
         __tmp466640)))
    (define |gxc[:0:]#@module-link-options|
      (let ((__tmp466645
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-link-options)))
            (__tmp466644
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-link-options)))
            (__tmp466643
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'modules))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'List))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466645
         __tmp466644
         __tmp466643)))
    (define |gxc[:0:]#@compile-ssxi-code|
      (let ((__tmp466648
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'compile-ssxi-code)))
            (__tmp466647
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__compile-ssxi-code)))
            (__tmp466646
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'ctx))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'module-context))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'records))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466648
         __tmp466647
         __tmp466646)))))
