(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g467415_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g467416_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g467417_|
    (##structure
     gx#syntax-quote::t
     'make-ModuleDependencies
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g467418_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g467419_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g467420_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies-imports
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g467421_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g467422_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies-imports-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g467423_|
    (##structure
     gx#syntax-quote::t
     '&ModuleDependencies-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g467424_|
    (##structure
     gx#syntax-quote::t
     '&ModuleDependencies-imports
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g467425_|
    (##structure
     gx#syntax-quote::t
     '&ModuleDependencies-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g467426_|
    (##structure
     gx#syntax-quote::t
     '&ModuleDependencies-imports-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g467427_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g467428_|
    (##structure
     gx#syntax-quote::t
     ':symbol
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gxc[:0:]#with-driver-mutex|
      (lambda (_%$stx462911%_)
        (let* ((_%$%g462915462929%_
                (lambda (_%$%g462916462925%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g462916462925%_))))
               (_%$%g462914462971%_
                (lambda (_%$%g462916462933%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g462916462933%_))
                      (let ((_%$%e462918462936%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g462916462933%_))))
                        (let ((_%$%hd462919462940%_
                               (##car _%$%e462918462936%_))
                              (_%$%tl462920462943%_
                               (##cdr _%$%e462918462936%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl462920462943%_))
                              (let ((_%$%e462921462946%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl462920462943%_))))
                                (let ((_%$%hd462922462950%_
                                       (##car _%$%e462921462946%_))
                                      (_%$%tl462923462953%_
                                       (##cdr _%$%e462921462946%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl462923462953%_))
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
                      (cons '() (cons _%$%hd462922462950%_ '())))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g462915462929%_
                                         _%$%g462916462933%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g462915462929%_ _%$%g462916462933%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g462915462929%_ _%$%g462916462933%_))))))
          (declare (not safe))
          (_%$%g462914462971%_ _%$stx462911%_))))
    (define |gxc[:0:]#ModuleDependencies|
      (let ((__obj467168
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
         __obj467168
         'gxc#ModuleDependencies::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj467168 'ModuleDependencies '3 '#f '#f)
        (##unchecked-structure-set! __obj467168 |gxc[1]#_g467415_| '5 '#f '#f)
        (##unchecked-structure-set! __obj467168 '(id imports) '7 '#f '#f)
        (##unchecked-structure-set! __obj467168 '(id imports) '9 '#f '#f)
        (##unchecked-structure-set! __obj467168 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj467168 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj467168 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj467168 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj467168 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj467168 |gxc[1]#_g467416_| '4 '#f '#f)
        (##unchecked-structure-set! __obj467168 |gxc[1]#_g467417_| '15 '#f '#f)
        (##unchecked-structure-set! __obj467168 |gxc[1]#_g467418_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj467168
         (cons (cons 'id |gxc[1]#_g467419_|)
               (cons (cons 'imports |gxc[1]#_g467420_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467168
         (cons (cons 'id |gxc[1]#_g467421_|)
               (cons (cons 'imports |gxc[1]#_g467422_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467168
         (cons (cons 'id |gxc[1]#_g467423_|)
               (cons (cons 'imports |gxc[1]#_g467424_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467168
         (cons (cons 'id |gxc[1]#_g467425_|)
               (cons (cons 'imports |gxc[1]#_g467426_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj467168
         (cons (cons 'imports |gxc[1]#_g467427_|)
               (cons (cons 'id |gxc[1]#_g467428_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set! __obj467168 '() '23 '#f '#f)
        (##unchecked-structure-set! __obj467168 '() '22 '#f '#f)
        __obj467168))
    (define |gxc[:0:]#@module-file-id|
      (let ((__tmp467431
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-file-id)))
            (__tmp467430
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-file-id)))
            (__tmp467429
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
         __tmp467431
         __tmp467430
         __tmp467429)))
    (define |gxc[:0:]#@module-source-file?|
      (let ((__tmp467434
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-source-file?)))
            (__tmp467433
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-source-file?)))
            (__tmp467432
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
         __tmp467434
         __tmp467433
         __tmp467432)))
    (define |gxc[:0:]#@module-source-changed?|
      (let ((__tmp467437
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-source-changed?)))
            (__tmp467436
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-source-changed?)))
            (__tmp467435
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
         __tmp467437
         __tmp467436
         __tmp467435)))
    (define |gxc[:0:]#@module-stale-source|
      (let ((__tmp467440
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-stale-source)))
            (__tmp467439
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-stale-source)))
            (__tmp467438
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
         __tmp467440
         __tmp467439
         __tmp467438)))
    (define |gxc[:0:]#@module-build-dependencies|
      (let ((__tmp467443
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-build-dependencies)))
            (__tmp467442
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-build-dependencies)))
            (__tmp467441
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
         __tmp467443
         __tmp467442
         __tmp467441)))
    (define |gxc[:0:]#@module-dependencies->datum|
      (let ((__tmp467446
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-dependencies->datum)))
            (__tmp467445
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-dependencies->datum)))
            (__tmp467444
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
         __tmp467446
         __tmp467445
         __tmp467444)))
    (define |gxc[:0:]#@compile-dependency-graph|
      (let ((__tmp467449
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'compile-dependency-graph)))
            (__tmp467448
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__compile-dependency-graph)))
            (__tmp467447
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
         __tmp467449
         __tmp467448
         __tmp467447)))
    (define |gxc[:0:]#@compile-module-source|
      (let ((__tmp467452
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'compile-module-source)))
            (__tmp467451
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__compile-module-source)))
            (__tmp467450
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
         __tmp467452
         __tmp467451
         __tmp467450)))
    (define |gxc[:0:]#@module-link-options|
      (let ((__tmp467455
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-link-options)))
            (__tmp467454
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-link-options)))
            (__tmp467453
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
         __tmp467455
         __tmp467454
         __tmp467453)))
    (define |gxc[:0:]#@compile-ssxi-code|
      (let ((__tmp467458
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'compile-ssxi-code)))
            (__tmp467457
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__compile-ssxi-code)))
            (__tmp467456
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
         __tmp467458
         __tmp467457
         __tmp467456)))))
