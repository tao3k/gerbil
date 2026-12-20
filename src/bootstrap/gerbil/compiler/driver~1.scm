(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g466261_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466262_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466263_|
    (##structure
     gx#syntax-quote::t
     'make-ModuleDependencies
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466264_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466265_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466266_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies-imports
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466267_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466268_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies-imports-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466269_|
    (##structure
     gx#syntax-quote::t
     '&ModuleDependencies-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466270_|
    (##structure
     gx#syntax-quote::t
     '&ModuleDependencies-imports
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466271_|
    (##structure
     gx#syntax-quote::t
     '&ModuleDependencies-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466272_|
    (##structure
     gx#syntax-quote::t
     '&ModuleDependencies-imports-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466273_|
    (##structure
     gx#syntax-quote::t
     ':symbol
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466274_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gxc[:0:]#with-driver-mutex|
      (lambda (_%$stx461774%_)
        (let* ((_%$%g461778461792%_
                (lambda (_%$%g461779461788%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g461779461788%_))))
               (_%$%g461777461834%_
                (lambda (_%$%g461779461796%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g461779461796%_))
                      (let ((_%$%e461781461799%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g461779461796%_))))
                        (let ((_%$%hd461782461803%_
                               (##car _%$%e461781461799%_))
                              (_%$%tl461783461806%_
                               (##cdr _%$%e461781461799%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl461783461806%_))
                              (let ((_%$%e461784461809%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl461783461806%_))))
                                (let ((_%$%hd461785461813%_
                                       (##car _%$%e461784461809%_))
                                      (_%$%tl461786461816%_
                                       (##cdr _%$%e461784461809%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl461786461816%_))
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
                      (cons '() (cons _%$%hd461785461813%_ '())))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g461778461792%_
                                         _%$%g461779461796%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g461778461792%_ _%$%g461779461796%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g461778461792%_ _%$%g461779461796%_))))))
          (declare (not safe))
          (_%$%g461777461834%_ _%$stx461774%_))))
    (define |gxc[:0:]#ModuleDependencies|
      (let ((__obj466020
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
         __obj466020
         'gxc#ModuleDependencies::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj466020 'ModuleDependencies '3 '#f '#f)
        (##unchecked-structure-set! __obj466020 |gxc[1]#_g466261_| '5 '#f '#f)
        (##unchecked-structure-set! __obj466020 '(id imports) '7 '#f '#f)
        (##unchecked-structure-set! __obj466020 '(id imports) '9 '#f '#f)
        (##unchecked-structure-set! __obj466020 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj466020 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj466020 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj466020 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj466020 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj466020 |gxc[1]#_g466262_| '4 '#f '#f)
        (##unchecked-structure-set! __obj466020 |gxc[1]#_g466263_| '15 '#f '#f)
        (##unchecked-structure-set! __obj466020 |gxc[1]#_g466264_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj466020
         (cons (cons 'id |gxc[1]#_g466265_|)
               (cons (cons 'imports |gxc[1]#_g466266_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj466020
         (cons (cons 'id |gxc[1]#_g466267_|)
               (cons (cons 'imports |gxc[1]#_g466268_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj466020
         (cons (cons 'id |gxc[1]#_g466269_|)
               (cons (cons 'imports |gxc[1]#_g466270_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj466020
         (cons (cons 'id |gxc[1]#_g466271_|)
               (cons (cons 'imports |gxc[1]#_g466272_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj466020
         (cons (cons 'id |gxc[1]#_g466273_|)
               (cons (cons 'imports |gxc[1]#_g466274_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set! __obj466020 '() '23 '#f '#f)
        (##unchecked-structure-set! __obj466020 '() '22 '#f '#f)
        __obj466020))
    (define |gxc[:0:]#@module-file-id|
      (let ((__tmp466277
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-file-id)))
            (__tmp466276
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-file-id)))
            (__tmp466275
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
         __tmp466277
         __tmp466276
         __tmp466275)))
    (define |gxc[:0:]#@module-source-file?|
      (let ((__tmp466280
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-source-file?)))
            (__tmp466279
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-source-file?)))
            (__tmp466278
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
         __tmp466280
         __tmp466279
         __tmp466278)))
    (define |gxc[:0:]#@module-source-changed?|
      (let ((__tmp466283
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-source-changed?)))
            (__tmp466282
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-source-changed?)))
            (__tmp466281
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
         __tmp466283
         __tmp466282
         __tmp466281)))
    (define |gxc[:0:]#@module-stale-source|
      (let ((__tmp466286
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-stale-source)))
            (__tmp466285
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-stale-source)))
            (__tmp466284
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
         __tmp466286
         __tmp466285
         __tmp466284)))
    (define |gxc[:0:]#@module-build-dependencies|
      (let ((__tmp466289
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-build-dependencies)))
            (__tmp466288
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-build-dependencies)))
            (__tmp466287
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
         __tmp466289
         __tmp466288
         __tmp466287)))
    (define |gxc[:0:]#@module-dependencies->datum|
      (let ((__tmp466292
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-dependencies->datum)))
            (__tmp466291
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-dependencies->datum)))
            (__tmp466290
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
         __tmp466292
         __tmp466291
         __tmp466290)))
    (define |gxc[:0:]#@compile-dependency-graph|
      (let ((__tmp466295
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'compile-dependency-graph)))
            (__tmp466294
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__compile-dependency-graph)))
            (__tmp466293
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
         __tmp466295
         __tmp466294
         __tmp466293)))
    (define |gxc[:0:]#@compile-module-source|
      (let ((__tmp466298
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'compile-module-source)))
            (__tmp466297
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__compile-module-source)))
            (__tmp466296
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
         __tmp466298
         __tmp466297
         __tmp466296)))
    (define |gxc[:0:]#@module-link-options|
      (let ((__tmp466301
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-link-options)))
            (__tmp466300
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-link-options)))
            (__tmp466299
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
         __tmp466301
         __tmp466300
         __tmp466299)))
    (define |gxc[:0:]#@compile-ssxi-code|
      (let ((__tmp466304
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'compile-ssxi-code)))
            (__tmp466303
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__compile-ssxi-code)))
            (__tmp466302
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
         __tmp466304
         __tmp466303
         __tmp466302)))))
