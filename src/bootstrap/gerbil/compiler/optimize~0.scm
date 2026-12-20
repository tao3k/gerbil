(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#optimizer-info-init!
    (lambda ()
      (if (let () (declare (not safe)) (gxc#current-compile-optimizer-info))
          '#!void
          (let ((__tmp461957
                 (let ((__obj461924
                        (##structure
                         gxc#optimizer-info::t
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
                   (let ()
                     (##fast-call gxc#optimizer-info:::init! __obj461924))
                   __obj461924)))
            (declare (not safe))
            (gxc#current-compile-optimizer-info __tmp461957)))))
  (define gxc#optimize!__%
    (lambda (_%ctx461054%_ _%rewrite?461055%_ _%method-modules461056%_)
      (let ((__tmp461959
             (lambda ()
               (gxc#optimizer-load-builtin-ssxi _%ctx461054%_)
               (gxc#optimizer-load-ssxi-deps _%ctx461054%_)
               (let* ((_%h461066%_
                       (##structure-ref
                        (let ()
                          (declare (not safe))
                          (gxc#current-compile-optimizer-info))
                        '3
                        gxc#optimizer-info::t
                        '#f))
                      (_%key461069%_
                       (##structure-ref
                        _%ctx461054%_
                        '1
                        gx#expander-context::t
                        '#f))
                      (_%value461072%_ '#t)
                      (_%key461094%_
                       (let ((_%owner461086%_ _%h461066%_)
                             (_%candidate461088%_ _%key461069%_))
                         _%candidate461088%_))
                      (_%value461104%_
                       (let ((_%owner461096%_ _%h461066%_)
                             (_%candidate461098%_ _%value461072%_))
                         _%candidate461098%_)))
                 (##fast-call
                  __hash-put!
                  _%h461066%_
                  _%key461094%_
                  _%value461104%_))
               (let* ((_%source461106%_
                       (##structure-ref
                        _%ctx461054%_
                        '11
                        gx#module-context::t
                        '#f))
                      (_%sources461108%_
                       (let () (declare (not safe)) (make-hash-table-eq)))
                      (_%methods461110%_ '())
                      (_%code461194%_
                       (gxc#check-source__%
                        _%source461106%_
                        _%rewrite?461055%_
                        _%sources461108%_
                        (lambda (_%decl461112%_)
                          (if (and _%method-modules461056%_
                                   (fxzero? (let ()
                                              (declare (not safe))
                                              (gx#current-expander-phi))))
                              (let* ((_%h461123%_ _%method-modules461056%_)
                                     (_%key461126%_
                                      (let ()
                                        (declare (not safe))
                                        (gx#current-expander-context)))
                                     (_%value461129%_ '#t))
                                (if (##structure-instance-of?
                                     _%h461123%_
                                     'Table::template::t)
                                    (let* ((_%key461151%_
                                            (let ((_%owner461143%_ _%h461123%_)
                                                  (_%candidate461145%_
                                                   _%key461126%_))
                                              ((let* ((_%obj461148%_
                                                       _%owner461143%_)
                                                      (__method461925
                                                       (let ()
                                                         (##fast-call
                                                          method-ref
                                                          _%obj461148%_
                                                          '|[:0:]#Table::check-argument-0|))))
                                                 (if __method461925
                                                     (let ()
                                                       (declare (not safe))
                                                       (__method461925
                                                        _%obj461148%_))
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (error '"Missing method"
                                                                _%obj461148%_
                                                                '|[:0:]#Table::check-argument-0|))
                                                       '#!void)))
                                               _%candidate461145%_)))
                                           (_%value461161%_
                                            (let ((_%owner461153%_ _%h461123%_)
                                                  (_%candidate461155%_
                                                   _%value461129%_))
                                              ((let* ((_%obj461158%_
                                                       _%owner461153%_)
                                                      (__method461926
                                                       (let ()
                                                         (##fast-call
                                                          method-ref
                                                          _%obj461158%_
                                                          '|[:0:]#Table::check-argument-1|))))
                                                 (if __method461926
                                                     (let ()
                                                       (declare (not safe))
                                                       (__method461926
                                                        _%obj461158%_))
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (error '"Missing method"
                                                                _%obj461158%_
                                                                '|[:0:]#Table::check-argument-1|))
                                                       '#!void)))
                                               _%candidate461155%_))))
                                      (##fast-call
                                       __hash-put!
                                       _%h461123%_
                                       _%key461151%_
                                       _%value461161%_))
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         'gerbil/compiler/optimize
                                         'contract:
                                         '(Table::template? h)
                                         'value:
                                         _%h461123%_))
                                      '#!void)))
                              '#!void)
                          (if (let* ((_%h461168%_ _%sources461108%_)
                                     (_%key461171%_ (cadr _%decl461112%_))
                                     (_%key461192%_
                                      (let ((_%owner461184%_ _%h461168%_)
                                            (_%candidate461186%_
                                             _%key461171%_))
                                        _%candidate461186%_)))
                                (##fast-call
                                 __hash-get
                                 _%h461168%_
                                 _%key461192%_))
                              '#!void
                              (set! _%methods461110%_
                                    (cons _%decl461112%_
                                          _%methods461110%_)))))))
                 (if _%rewrite?461055%_
                     (##structure-set!
                      _%ctx461054%_
                      (gxc#optimize-checked-source__%
                       _%code461194%_
                       _%sources461108%_)
                      '11
                      gx#module-context::t
                      '#f)
                     (let ()
                       (##structure-set!
                        _%ctx461054%_
                        _%code461194%_
                        '11
                        gx#module-context::t
                        '#f)
                       (let ()
                         (##fast-call
                          gxc#apply-collect-top-level-declarations
                          _%code461194%_))))
                 (reverse _%methods461110%_))))
            (__tmp461958 (let () (declare (not safe)) (make-hash-table-eq))))
        (##fast-call
         call-with-parameters__1
         __tmp461959
         gxc#current-compile-local-type
         __tmp461958))))
  (define gxc#optimize!__0
    (lambda (_%ctx461202%_)
      (let* ((_%rewrite?461204%_ '#t) (_%method-modules461206%_ '#f))
        (gxc#optimize!__%
         _%ctx461202%_
         _%rewrite?461204%_
         _%method-modules461206%_))))
  (define gxc#optimize!__1
    (lambda (_%ctx461208%_ _%rewrite?461209%_)
      (let ((_%method-modules461211%_ '#f))
        (gxc#optimize!__%
         _%ctx461208%_
         _%rewrite?461209%_
         _%method-modules461211%_))))
  (define gxc#optimize!
    (lambda (_g461960_
             #!optional
             (_g461961_ '#!missing-argument)
             (_g461962_ '#!missing-argument))
      (cond ((##eq? _g461961_ '#!missing-argument)
             (gxc#optimize!__0 _g461960_))
            ((##eq? _g461962_ '#!missing-argument)
             (gxc#optimize!__1 _g461960_ _g461961_))
            (else (gxc#optimize!__% _g461960_ _g461961_ _g461962_)))))
  (define gxc#builtin-ssxi-path
    (lambda ()
      (path-expand
       '"builtin.ssxi"
       (path-directory
        (let ()
          (##fast-call
           gx#core-resolve-library-module-path
           ':gerbil/compiler))))))
  (define gxc#optimizer-load-builtin-ssxi
    (lambda (_%ctx460888%_)
      (letrec ((_%load-it!460890%_
                (lambda (_%id460900%_)
                  (if (let* ((_%h460910%_
                              (##structure-ref
                               (let ()
                                 (declare (not safe))
                                 (gxc#current-compile-optimizer-info))
                               '3
                               gxc#optimizer-info::t
                               '#f))
                             (_%key460913%_ _%id460900%_)
                             (_%key460934%_
                              (let ((_%owner460926%_ _%h460910%_)
                                    (_%candidate460928%_ _%key460913%_))
                                _%candidate460928%_)))
                        (##fast-call __hash-get _%h460910%_ _%key460934%_))
                      '#!void
                      (begin
                        (if (eq? _%id460900%_ 'gerbil/builtin)
                            (let* ((_%path460936%_ (gxc#builtin-ssxi-path))
                                   (_%id460939%_ _%id460900%_)
                                   (_%path460943%_ _%path460936%_)
                                   (_%id460949%_ _%id460939%_))
                              (gxc#__read-ssxi! _%path460943%_ _%id460949%_))
                            (let ((_%provider460987%_
                                   (let ((_%$e460984%_
                                          (let* ((_%h460958%_
                                                  gx#__module-registry)
                                                 (_%key460961%_ _%id460900%_)
                                                 (_%key460982%_
                                                  (let ((_%owner460974%_
                                                         _%h460958%_)
                                                        (_%candidate460976%_
                                                         _%key460961%_))
                                                    _%candidate460976%_)))
                                            (##fast-call
                                             __hash-get
                                             _%h460958%_
                                             _%key460982%_))))
                                     (if _%$e460984%_
                                         _%$e460984%_
                                         (let ((__tmp461963
                                                (let ()
                                                  (declare (not safe))
                                                  (make-symbol__1
                                                   '":"
                                                   _%id460900%_))))
                                           (##fast-call
                                            gx#core-resolve-library-module-path
                                            __tmp461963))))))
                              (if (##structure-instance-of?
                                   _%provider460987%_
                                   'gx#module-context::t)
                                  (gxc#optimizer-import-ssxi
                                   _%provider460987%_)
                                  (let* ((_%provider460989%_
                                          _%provider460987%_)
                                         (_%id460992%_ _%id460900%_)
                                         (_%provider460996%_
                                          _%provider460989%_)
                                         (_%id461003%_ _%id460992%_))
                                    (gxc#__load-adjacent-ssxi!
                                     _%provider460996%_
                                     _%id461003%_)))))
                        (let* ((_%h461012%_
                                (##structure-ref
                                 (let ()
                                   (declare (not safe))
                                   (gxc#current-compile-optimizer-info))
                                 '3
                                 gxc#optimizer-info::t
                                 '#f))
                               (_%key461015%_ _%id460900%_)
                               (_%value461018%_ '#t)
                               (_%key461040%_
                                (let ((_%owner461032%_ _%h461012%_)
                                      (_%candidate461034%_ _%key461015%_))
                                  _%candidate461034%_))
                               (_%value461050%_
                                (let ((_%owner461042%_ _%h461012%_)
                                      (_%candidate461044%_ _%value461018%_))
                                  _%candidate461044%_)))
                          (##fast-call
                           __hash-put!
                           _%h461012%_
                           _%key461040%_
                           _%value461050%_)))))))
        (let* ((_%modid460892%_
                (##structure-ref _%ctx460888%_ '1 gx#expander-context::t '#f))
               (_%modid-str460894%_ (symbol->string _%modid460892%_)))
          (if (or (##string-prefix? '"gerbil/runtime" _%modid-str460894%_)
                  (##string-prefix? '"gerbil/core" _%modid-str460894%_))
              (for-each _%load-it!460890%_ '(gerbil/builtin))
              (for-each
               _%load-it!460890%_
               '(gerbil/builtin
                 gerbil/runtime/gambit
                 gerbil/runtime/util
                 gerbil/runtime/table
                 gerbil/runtime/control
                 gerbil/runtime/system
                 gerbil/runtime/c3
                 gerbil/runtime/mop
                 gerbil/runtime/mop-system-classes
                 gerbil/runtime/error
                 gerbil/runtime/interface
                 gerbil/runtime/hash
                 gerbil/runtime/thread
                 gerbil/runtime/readtable
                 gerbil/runtime/repl
                 gerbil/runtime/loader
                 gerbil/runtime/init
                 gerbil/runtime)))))))
  (define gxc#optimizer-load-ssxi-deps
    (lambda (_%ctx460695%_)
      (letrec* ((_%loaded460697%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '3
                  gxc#optimizer-info::t
                  '#f))
                (_%seen460700%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%visit-file460701%_
                 (lambda (_%mod460877%_)
                   (let ((_%$%prelude460878460880%_
                          (let ()
                            (##fast-call
                             gx#core-context-prelude__%
                             _%mod460877%_))))
                     (if _%$%prelude460878460880%_
                         (let ((_%prelude460882%_ _%$%prelude460878460880%_))
                           (declare (not safe))
                           (_%load-context460702%_ _%prelude460882%_))
                         '#f))
                   (let _%walk460884%_ ((_%mod460886%_ _%mod460877%_))
                     (for-each
                      _%visit-import460703%_
                      (##structure-ref
                       _%mod460886%_
                       '8
                       gx#module-context::t
                       '#f))
                     (for-each
                      _%walk460884%_
                      (##structure-ref
                       _%mod460886%_
                       '12
                       gx#module-context::t
                       '#f)))))
                (_%load-context460702%_
                 (lambda (_%mod460760%_)
                   (if (or (let* ((_%h460768%_ _%loaded460697%_)
                                  (_%key460771%_
                                   (##structure-ref
                                    _%mod460760%_
                                    '1
                                    gx#expander-context::t
                                    '#f))
                                  (_%key460792%_
                                   (let ((_%owner460784%_ _%h460768%_)
                                         (_%candidate460786%_ _%key460771%_))
                                     _%candidate460786%_)))
                             (##fast-call
                              __hash-get
                              _%h460768%_
                              _%key460792%_))
                           (let* ((_%h460803%_ _%seen460700%_)
                                  (_%key460806%_ _%mod460760%_)
                                  (_%key460827%_
                                   (let ((_%owner460819%_ _%h460803%_)
                                         (_%candidate460821%_ _%key460806%_))
                                     _%candidate460821%_)))
                             (##fast-call
                              __hash-get
                              _%h460803%_
                              _%key460827%_)))
                       '#!void
                       (begin
                         (let* ((_%h460834%_ _%seen460700%_)
                                (_%key460837%_ _%mod460760%_)
                                (_%value460840%_ '#t)
                                (_%key460862%_
                                 (let ((_%owner460854%_ _%h460834%_)
                                       (_%candidate460856%_ _%key460837%_))
                                   _%candidate460856%_))
                                (_%value460872%_
                                 (let ((_%owner460864%_ _%h460834%_)
                                       (_%candidate460866%_ _%value460840%_))
                                   _%candidate460866%_)))
                           (##fast-call
                            __hash-put!
                            _%h460834%_
                            _%key460862%_
                            _%value460872%_))
                         (if (##structure-instance-of?
                              _%mod460760%_
                              'gx#prelude-context::t)
                             (let ()
                               (for-each
                                _%visit-import460703%_
                                (##unchecked-structure-ref
                                 _%mod460760%_
                                 '7
                                 '#f
                                 '#f))
                               (gxc#optimizer-load-ssxi _%mod460760%_))
                             (if (##structure-instance-of?
                                  (##structure-ref
                                   _%mod460760%_
                                   '3
                                   gx#phi-context::t
                                   '#f)
                                  'gx#module-context::t)
                                 (let ((__tmp461964
                                        (##structure-ref
                                         _%mod460760%_
                                         '3
                                         gx#phi-context::t
                                         '#f)))
                                   (declare (not safe))
                                   (_%load-context460702%_ __tmp461964))
                                 (let ()
                                   (let ()
                                     (declare (not safe))
                                     (_%visit-file460701%_ _%mod460760%_))
                                   (gxc#optimizer-load-ssxi
                                    _%mod460760%_))))))))
                (_%visit-import460703%_
                 (lambda (_%in460750%_)
                   (if (or (##structure-instance-of?
                            _%in460750%_
                            'gx#module-context::t)
                           (##structure-instance-of?
                            _%in460750%_
                            'gx#prelude-context::t))
                       (let ()
                         (declare (not safe))
                         (_%load-context460702%_ _%in460750%_))
                       (if (##structure-direct-instance-of?
                            _%in460750%_
                            'gx#module-import::t)
                           (let ((__tmp461965
                                  (##unchecked-structure-ref
                                   _%in460750%_
                                   '1
                                   '#f
                                   '#f)))
                             (declare (not safe))
                             (_%visit-import460703%_ __tmp461965))
                           (if (##structure-direct-instance-of?
                                _%in460750%_
                                'gx#module-export::t)
                               (let ((__tmp461966
                                      (##unchecked-structure-ref
                                       _%in460750%_
                                       '1
                                       '#f
                                       '#f)))
                                 (declare (not safe))
                                 (_%visit-import460703%_ __tmp461966))
                               (if (##structure-direct-instance-of?
                                    _%in460750%_
                                    'gx#import-set::t)
                                   (let ((__tmp461967
                                          (##unchecked-structure-ref
                                           _%in460750%_
                                           '1
                                           '#f
                                           '#f)))
                                     (declare (not safe))
                                     (_%visit-import460703%_ __tmp461967))
                                   (let ()
                                     (declare (not safe))
                                     (error '"Unexpected module import"
                                            _%in460750%_)))))))))
        (let* ((_%h460710%_ _%seen460700%_)
               (_%key460713%_ _%ctx460695%_)
               (_%value460716%_ '#t)
               (_%key460738%_
                (let ((_%owner460730%_ _%h460710%_)
                      (_%candidate460732%_ _%key460713%_))
                  _%candidate460732%_))
               (_%value460748%_
                (let ((_%owner460740%_ _%h460710%_)
                      (_%candidate460742%_ _%value460716%_))
                  _%candidate460742%_)))
          (##fast-call __hash-put! _%h460710%_ _%key460738%_ _%value460748%_))
        (let () (declare (not safe)) (_%visit-file460701%_ _%ctx460695%_)))))
  (define gxc#optimizer-load-ssxi
    (lambda (_%ctx460590%_)
      (if (and (##structure-instance-of? _%ctx460590%_ 'gx#module-context::t)
               (list? (##unchecked-structure-ref _%ctx460590%_ '7 '#f '#f)))
          '#!void
          (let* ((_%ht460592%_
                  (##structure-ref
                   (let ()
                     (declare (not safe))
                     (gxc#current-compile-optimizer-info))
                   '3
                   gxc#optimizer-info::t
                   '#f))
                 (_%id460596%_
                  (##structure-ref
                   _%ctx460590%_
                   '1
                   gx#expander-context::t
                   '#f))
                 (_%mod460630%_
                  (let* ((_%h460604%_ _%ht460592%_)
                         (_%key460607%_ _%id460596%_)
                         (_%key460628%_
                          (let ((_%owner460620%_ _%h460604%_)
                                (_%candidate460622%_ _%key460607%_))
                            _%candidate460622%_)))
                    (##fast-call __hash-get _%h460604%_ _%key460628%_)))
                 (_%$e460634%_ _%mod460630%_))
            (if _%$e460634%_
                _%$e460634%_
                (let* ((_%mod460637%_
                        (gxc#optimizer-import-ssxi _%ctx460590%_))
                       (_%val460642%_
                        (let ((_%$e460639%_ _%mod460637%_))
                          (if _%$e460639%_ _%$e460639%_ '#!void))))
                  (let* ((_%h460655%_ _%ht460592%_)
                         (_%key460658%_ _%id460596%_)
                         (_%value460661%_ _%val460642%_)
                         (_%key460683%_
                          (let ((_%owner460675%_ _%h460655%_)
                                (_%candidate460677%_ _%key460658%_))
                            _%candidate460677%_))
                         (_%value460693%_
                          (let ((_%owner460685%_ _%h460655%_)
                                (_%candidate460687%_ _%value460661%_))
                            _%candidate460687%_)))
                    (##fast-call
                     __hash-put!
                     _%h460655%_
                     _%key460683%_
                     _%value460693%_))
                  _%val460642%_))))))
  (define gxc#compiled-ssxi-sources
    (let ()
      (##fast-call
       make-hash-table__%
       '#f
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value
       '#t)))
  (define gxc#optimizer-import-ssxi
    (lambda (_%ctx460512%_)
      (let ((_%$%path460513460515%_
             (if (##structure-instance-of? _%ctx460512%_ 'gx#module-context::t)
                 (##unchecked-structure-ref _%ctx460512%_ '7 '#f '#f)
                 (##structure-ref
                  _%ctx460512%_
                  '6
                  gx#prelude-context::t
                  '#f))))
        (if _%$%path460513460515%_
            (let ((_%path460517%_ _%$%path460513460515%_))
              (if (string? _%path460517%_)
                  (if (and (##structure-instance-of?
                            _%ctx460512%_
                            'gx#module-context::t)
                           (not (equal? (path-extension _%path460517%_)
                                        '".ssi")))
                      (let ((_%sidecar460519%_
                             (path-expand
                              (##string-append
                               (let ()
                                 (##fast-call
                                  gxc#compile-module-output-base
                                  _%ctx460512%_))
                               '".ssxi"))))
                        (if (##file-exists? _%sidecar460519%_)
                            (if (eq? _%ctx460512%_
                                     (let* ((_%h460530%_
                                             gxc#compiled-ssxi-sources)
                                            (_%key460533%_ _%sidecar460519%_)
                                            (_%key460554%_
                                             (let ((_%owner460546%_
                                                    _%h460530%_)
                                                   (_%candidate460548%_
                                                    _%key460533%_))
                                               _%candidate460548%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h460530%_
                                        _%key460554%_)))
                                (let* ((_%path460556%_ _%sidecar460519%_)
                                       (_%id460559%_
                                        (##unchecked-structure-ref
                                         _%ctx460512%_
                                         '1
                                         '#f
                                         '#f))
                                       (_%path460563%_ _%path460556%_)
                                       (_%id460569%_ _%id460559%_))
                                  (gxc#__read-ssxi!
                                   _%path460563%_
                                   _%id460569%_))
                                (if (let ()
                                      (declare (not safe))
                                      (gxc#current-compile-optimize))
                                    (if (eq? (let ()
                                               (declare (not safe))
                                               (gx#current-compilation-target))
                                             'C)
                                        (gxc#import-source-fixed-entries!
                                         _%ctx460512%_
                                         _%sidecar460519%_)
                                        '#f)
                                    '#f))
                            '#f))
                      (let* ((_%provider460573%_ _%path460517%_)
                             (_%id460576%_
                              (##structure-ref
                               _%ctx460512%_
                               '1
                               gx#expander-context::t
                               '#f))
                             (_%provider460580%_ _%provider460573%_)
                             (_%id460586%_ _%id460576%_))
                        (gxc#__load-adjacent-ssxi!
                         _%provider460580%_
                         _%id460586%_)))
                  '#f))
            '#f))))
  (define gxc#import-source-fixed-entries!
    (lambda (_%ctx460223%_ _%path460224%_)
      (letrec* ((_%entries460226%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '8
                  gxc#optimizer-info::t
                  '#f))
                (_%arities460229%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%read-arities460230%_
                 (lambda (_%port460395%_)
                   (if (equal? (read _%port460395%_)
                               (cons 'gerbil-ssxi
                                     (cons '1
                                           (cons (##structure-ref
                                                  _%ctx460223%_
                                                  '1
                                                  gx#expander-context::t
                                                  '#f)
                                                 '()))))
                       (let _%loop460397%_ ()
                         (let ((_%record460400%_ (read _%port460395%_)))
                           (if (eof-object? _%record460400%_)
                               '#!void
                               (begin
                                 (let* ((_%$%record460401460416%_
                                         _%record460400%_)
                                        (_%$%E460404460420%_
                                         (lambda ()
                                           (let ()
                                             (declare (not safe))
                                             (error '"No clause matching"
                                                    _%$%record460401460416%_
                                                    '(['declare-type
                                                       name
                                                       _
                                                       arity])
                                                    '(_)))
                                           '#!void)))
                                   (let ((_%$%K460406460487%_
                                          (lambda (_%arity460431%_
                                                   _%name460432%_)
                                            (let* ((_%h460447%_
                                                    _%arities460229%_)
                                                   (_%key460450%_
                                                    _%name460432%_)
                                                   (_%value460453%_
                                                    _%arity460431%_)
                                                   (_%key460475%_
                                                    (let ((_%owner460467%_
                                                           _%h460447%_)
                                                          (_%candidate460469%_
                                                           _%key460450%_))
                                                      _%candidate460469%_))
                                                   (_%value460485%_
                                                    (let ((_%owner460477%_
                                                           _%h460447%_)
                                                          (_%candidate460479%_
                                                           _%value460453%_))
                                                      _%candidate460479%_)))
                                              (##fast-call
                                               __hash-put!
                                               _%h460447%_
                                               _%key460475%_
                                               _%value460485%_))))
                                         (_%$%K460405460425%_
                                          (lambda () '#!void)))
                                     (if (pair? _%$%record460401460416%_)
                                         (let ((_%$%tl460408460492%_
                                                (##cdr _%$%record460401460416%_))
                                               (_%$%hd460407460490%_
                                                (##car _%$%record460401460416%_)))
                                           (if (##eq? _%$%hd460407460490%_
                                                      'declare-type)
                                               (if (pair? _%$%tl460408460492%_)
                                                   (let ((_%$%tl460410460497%_
                                                          (##cdr _%$%tl460408460492%_))
                                                         (_%$%hd460409460495%_
                                                          (##car _%$%tl460408460492%_)))
                                                     (if (pair? _%$%tl460410460497%_)
                                                         (let ((_%$%tl460412460502%_
                                                                (##cdr _%$%tl460410460497%_)))
                                                           (if (pair? _%$%tl460412460502%_)
                                                               (let ((_%$%tl460414460507%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##cdr _%$%tl460412460502%_))
                             (_%$%hd460413460505%_
                              (##car _%$%tl460412460502%_)))
                         (if (null? _%$%tl460414460507%_)
                             (let ((_%name460500%_ _%$%hd460409460495%_)
                                   (_%arity460510%_ _%$%hd460413460505%_))
                               (let ()
                                 (declare (not safe))
                                 (_%$%K460406460487%_
                                  _%arity460510%_
                                  _%name460500%_)))
                             '#!void))
                       '#!void))
                 '#!void))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#!void)
                                               '#!void))
                                         '#!void)))
                                 (let ()
                                   (declare (not safe))
                                   (_%loop460397%_))))))
                       '#!void)))
                (_%visit460231%_
                 (lambda (_%hd460254%_ _%rhs460255%_)
                   (let* ((_%__stx461250461251%_ _%hd460254%_)
                          (_%$%g460258460268%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx461250461251%_)))))
                     (let ((_%__kont461252461253%_
                            (lambda (_%$%g460260460288%_)
                              (if (and (fxzero? (let ()
                                                  (declare (not safe))
                                                  (gx#current-expander-phi)))
                                       (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%g460260460288%_)))
                                  (let ((_%$%name460298460300%_
                                         (let ()
                                           (##fast-call
                                            gxc#identifier-symbol
                                            _%$%g460260460288%_))))
                                    (if _%$%name460298460300%_
                                        (let* ((_%name460302%_
                                                _%$%name460298460300%_)
                                               (_%$%arity460303460339%_
                                                (let* ((_%h460313%_
                                                        _%arities460229%_)
                                                       (_%key460316%_
                                                        _%name460302%_)
                                                       (_%key460337%_
                                                        (let ((_%owner460329%_
                                                               _%h460313%_)
                                                              (_%candidate460331%_
                                                               _%key460316%_))
                                                          _%candidate460331%_)))
                                                  (##fast-call
                                                   __hash-get
                                                   _%h460313%_
                                                   _%key460337%_))))
                                          (if _%$%arity460303460339%_
                                              (let ((_%arity460341%_
                                                     _%$%arity460303460339%_))
                                                (if (eqv? _%arity460341%_
                                                          (gxc#fixed-entry-arity
                                                           _%$%g460260460288%_
                                                           _%rhs460255%_))
                                                    (let* ((_%h460352%_
                                                            _%entries460226%_)
                                                           (_%key460355%_
                                                            _%name460302%_)
                                                           (_%value460358%_
                                                            _%arity460341%_)
                                                           (_%key460380%_
                                                            (let ((_%owner460372%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%h460352%_)
                          (_%candidate460374%_ _%key460355%_))
                      _%candidate460374%_))
                   (_%value460390%_
                    (let ((_%owner460382%_ _%h460352%_)
                          (_%candidate460384%_ _%value460358%_))
                      _%candidate460384%_)))
              (##fast-call
               __hash-put!
               _%h460352%_
               _%key460380%_
               _%value460390%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#!void))
                                              '#f))
                                        '#f))
                                  '#!void)))
                           (_%__kont461254461255%_ (lambda () '#!void)))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%__stx461250461251%_))
                           (let ((_%$%e460261460280%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%__stx461250461251%_))))
                             (let ((_%$%tl460263460285%_
                                    (##cdr _%$%e460261460280%_))
                                   (_%$%hd460262460283%_
                                    (##car _%$%e460261460280%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl460263460285%_))
                                   (_%__kont461252461253%_
                                    _%$%hd460262460283%_)
                                   (_%__kont461254461255%_))))
                           (_%__kont461254461255%_)))))))
        (##call-with-input-file _%path460224%_ _%read-arities460230%_)
        (if (##fxpositive?
             (let () (##fast-call hash-length _%arities460229%_)))
            (let ((__tmp461968
                   (lambda ()
                     (let ((__tmp461969
                            (lambda ()
                              (let* ((_%stx460235%_
                                      (##structure-ref
                                       _%ctx460223%_
                                       '11
                                       gx#module-context::t
                                       '#f))
                                     (_%visit460238%_ _%visit460231%_)
                                     (_%visit460245%_
                                      (let ((_%val460242%_ _%visit460238%_))
                                        _%val460242%_)))
                                (##fast-call
                                 gxc#__apply-module-proof-definitions__%
                                 '#f
                                 _%visit460245%_
                                 _%stx460235%_))
                              '#t)))
                       (##fast-call
                        call-with-parameters__1
                        __tmp461969
                        gx#current-expander-phi
                        '0)))))
              (##fast-call
               call-with-parameters__1
               __tmp461968
               gx#current-expander-context
               _%ctx460223%_))
            '#f))))
  (define gxc#__load-adjacent-ssxi!
    (lambda (_%provider460177%_ _%id460178%_)
      (let* ((_%provider460187%_ _%provider460177%_)
             (_%id460192%_ _%id460178%_))
        (if (equal? (path-extension _%provider460187%_) '".ssi")
            (let ((_%path460202%_
                   (##string-append
                    (path-strip-extension _%provider460187%_)
                    '".ssxi")))
              (if (##file-exists? _%path460202%_)
                  '#!void
                  (let ()
                    (declare (not safe))
                    (gxc#raise-compile-error
                     '"Missing SSXI, rebuild the provider"
                     _%provider460187%_
                     _%id460192%_
                     _%path460202%_)))
              (let* ((_%path460204%_ _%path460202%_)
                     (_%id460207%_ _%id460192%_)
                     (_%path460211%_ _%path460204%_)
                     (_%id460219%_ _%id460207%_))
                (gxc#__read-ssxi! _%path460211%_ _%id460219%_)))
            '#f))))
  (define gxc#load-adjacent-ssxi!
    (lambda (_%provider460152%_ _%id460153%_)
      (let* ((_%provider460162%_ _%provider460152%_)
             (_%id460167%_ _%id460153%_))
        (gxc#__load-adjacent-ssxi! _%provider460162%_ _%id460167%_))))
  (define gxc#__read-ssxi!
    (lambda (_%path458953%_ _%id458954%_)
      (let* ((_%path458963%_ _%path458953%_) (_%id458968%_ _%id458954%_))
        (letrec ((_%decode458978%_
                  (lambda (_%type459551%_)
                    (letrec ((_%procedure459553%_
                              (lambda (_%make460067%_ _%args460068%_)
                                (let* ((_%$%args460069460088%_ _%args460068%_)
                                       (_%$%E460072460092%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (error '"No clause matching"
                                                   _%$%args460069460088%_
                                                   '([arity
                                                      dispatch
                                                      signature:
                                                      sig])
                                                   '([arity dispatch])))
                                          '#!void)))
                                  (let ((_%$%K460078460123%_
                                         (lambda (_%sig460119%_
                                                  _%dispatch460120%_
                                                  _%arity460121%_)
                                           (_%make460067%_
                                            _%arity460121%_
                                            _%dispatch460120%_
                                            'signature:
                                            (let ((_g461927_
                                                   gxc#make-!signature)
                                                  (_g461928_ _%sig460119%_))
                                              (if (list? _g461928_)
                                                  (##apply _g461927_ _g461928_)
                                                  (apply _g461927_
                                                         _g461928_))))))
                                        (_%$%K460073460099%_
                                         (lambda (_%dispatch460096%_
                                                  _%arity460097%_)
                                           (_%make460067%_
                                            _%arity460097%_
                                            _%dispatch460096%_))))
                                    (let* ((_%__match461300461301%_
                                            (lambda (_%$%hd460074460102%_
                                                     _%$%tl460075460104%_
                                                     _%$%hd460076460109%_
                                                     _%$%tl460077460111%_)
                                              (let ((_%arity460107%_
                                                     _%$%hd460074460102%_)
                                                    (_%dispatch460114%_
                                                     _%$%hd460076460109%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%E460072460092%_)))))
                                           (_%__match461294461295%_
                                            (lambda (_%$%hd460074460102%_
                                                     _%$%tl460075460104%_)
                                              (let ((_%arity460107%_
                                                     _%$%hd460074460102%_))
                                                (declare (not safe))
                                                (_%$%E460072460092%_)))))
                                      (if (pair? _%$%args460069460088%_)
                                          (let ((_%$%tl460080460128%_
                                                 (##cdr _%$%args460069460088%_))
                                                (_%$%hd460079460126%_
                                                 (##car _%$%args460069460088%_)))
                                            (if (pair? _%$%tl460080460128%_)
                                                (let ((_%$%tl460082460135%_
                                                       (##cdr _%$%tl460080460128%_))
                                                      (_%$%hd460081460133%_
                                                       (##car _%$%tl460080460128%_)))
                                                  (if (pair? _%$%tl460082460135%_)
                                                      (let ((_%$%tl460084460142%_
                                                             (##cdr _%$%tl460082460135%_))
                                                            (_%$%hd460083460140%_
                                                             (##car _%$%tl460082460135%_)))
                                                        (if (##eq? _%$%hd460083460140%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           'signature:)
                    (if (pair? _%$%tl460084460142%_)
                        (let ((_%$%tl460086460147%_
                               (##cdr _%$%tl460084460142%_))
                              (_%$%hd460085460145%_
                               (##car _%$%tl460084460142%_)))
                          (if (null? _%$%tl460086460147%_)
                              (let ((_%arity460131%_ _%$%hd460079460126%_)
                                    (_%dispatch460138%_ _%$%hd460081460133%_)
                                    (_%sig460150%_ _%$%hd460085460145%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K460078460123%_
                                   _%sig460150%_
                                   _%dispatch460138%_
                                   _%arity460131%_)))
                              (_%__match461300461301%_
                               _%$%hd460079460126%_
                               _%$%tl460080460128%_
                               _%$%hd460081460133%_
                               _%$%tl460082460135%_)))
                        (_%__match461300461301%_
                         _%$%hd460079460126%_
                         _%$%tl460080460128%_
                         _%$%hd460081460133%_
                         _%$%tl460082460135%_))
                    (_%__match461300461301%_
                     _%$%hd460079460126%_
                     _%$%tl460080460128%_
                     _%$%hd460081460133%_
                     _%$%tl460082460135%_)))
              (if (null? _%$%tl460082460135%_)
                  (let ((_%arity460107%_ _%$%hd460079460126%_)
                        (_%dispatch460114%_ _%$%hd460081460133%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K460073460099%_
                       _%dispatch460114%_
                       _%arity460107%_)))
                  (_%__match461300461301%_
                   _%$%hd460079460126%_
                   _%$%tl460080460128%_
                   _%$%hd460081460133%_
                   _%$%tl460082460135%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match461294461295%_
                                                 _%$%hd460079460126%_
                                                 _%$%tl460080460128%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%E460072460092%_)))))))))
                      (let* ((_%$%type459554459664%_ _%type459551%_)
                             (_%$%else459572459672%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (gxc#raise-compile-error
                                   '"Unknown SSXI type declaration"
                                   _%path458963%_
                                   _%type459551%_)))))
                        (let ((_%$%K459658460052%_
                               (lambda (_%expr460050%_)
                                 (let ()
                                   (##fast-call
                                    gxc#optimizer-resolve-type-expression
                                    _%path458963%_
                                    _%expr460050%_))))
                              (_%$%K459655460037%_
                               (lambda (_%args460035%_)
                                 (let ()
                                   (declare (not safe))
                                   (_%procedure459553%_
                                    gxc#make-!lambda
                                    _%args460035%_))))
                              (_%$%K459652460021%_
                               (lambda (_%clauses460015%_)
                                 (let ((__obj461929
                                        (##structure
                                         gxc#!case-lambda::t
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ((__tmp461970
                                          (map (lambda (_%$%g460016460018%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%procedure459553%_
                                                    gxc#make-!lambda
                                                    _%$%g460016460018%_)))
                                               _%clauses460015%_)))
                                     (##fast-call
                                      gxc#!case-lambda:::init!__%
                                      '#f
                                      absent-value
                                      __obj461929
                                      __tmp461970))
                                   __obj461929)))
                              (_%$%K459649460001%_
                               (lambda (_%args459999%_)
                                 (let ()
                                   (declare (not safe))
                                   (_%procedure459553%_
                                    gxc#make-!primitive-lambda
                                    _%args459999%_))))
                              (_%$%K459646459985%_
                               (lambda (_%clauses459979%_)
                                 (let ((__obj461930
                                        (##structure
                                         gxc#!primitive-case-lambda::t
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ((__tmp461971
                                          (map (lambda (_%$%g459980459982%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%procedure459553%_
                                                    gxc#make-!primitive-lambda
                                                    _%$%g459980459982%_)))
                                               _%clauses459979%_)))
                                     (##fast-call
                                      gxc#!case-lambda:::init!__%
                                      '#f
                                      absent-value
                                      __obj461930
                                      __tmp461971))
                                   __obj461930)))
                              (_%$%K459643459965%_
                               (lambda (_%fields459963%_)
                                 (let ((_g461931_ gxc#make-!class)
                                       (_g461932_ _%fields459963%_))
                                   (if (list? _g461932_)
                                       (##apply _g461931_ _g461932_)
                                       (apply _g461931_ _g461932_)))))
                              (_%$%K459638459944%_
                               (lambda (_%name459942%_)
                                 (##structure gxc#!alias::t _%name459942%_)))
                              (_%$%K459633459923%_
                               (lambda (_%klass459921%_)
                                 (let ((__obj461933
                                        (##structure
                                         gxc#!predicate::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!predicate:::init!
                                      __obj461933
                                      _%klass459921%_))
                                   __obj461933)))
                              (_%$%K459628459902%_
                               (lambda (_%klass459900%_)
                                 (let ((__obj461934
                                        (##structure
                                         gxc#!primitive-predicate::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!primitive-predicate:::init!
                                      __obj461934
                                      _%klass459900%_))
                                   __obj461934)))
                              (_%$%K459623459881%_
                               (lambda (_%klass459879%_)
                                 (let ((__obj461935
                                        (##structure
                                         gxc#!instance-predicate::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (declare (not safe))
                                     (gxc#!instance-predicate:::init!
                                      __obj461935
                                      _%klass459879%_))
                                   __obj461935)))
                              (_%$%K459618459860%_
                               (lambda (_%klass459858%_)
                                 (let ((__obj461936
                                        (##structure
                                         gxc#!interface-satisfiability-predicate::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!interface-satisfiability-predicate:::init!
                                      __obj461936
                                      _%klass459858%_))
                                   __obj461936)))
                              (_%$%K459613459839%_
                               (lambda (_%klass459837%_)
                                 (let ((__obj461937
                                        (##structure
                                         gxc#!constructor::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!constructor:::init!
                                      __obj461937
                                      _%klass459837%_))
                                   __obj461937)))
                              (_%$%K459604459804%_
                               (lambda (_%checked?459800%_
                                        _%slot459801%_
                                        _%klass459802%_)
                                 (let ((__obj461938
                                        (##structure
                                         gxc#!accessor::t
                                         '#f
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!accessor:::init!
                                      __obj461938
                                      _%klass459802%_
                                      _%slot459801%_
                                      _%checked?459800%_))
                                   __obj461938)))
                              (_%$%K459595459767%_
                               (lambda (_%checked?459763%_
                                        _%slot459764%_
                                        _%klass459765%_)
                                 (let ((__obj461939
                                        (##structure
                                         gxc#!mutator::t
                                         '#f
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!mutator:::init!
                                      __obj461939
                                      _%klass459765%_
                                      _%slot459764%_
                                      _%checked?459763%_))
                                   __obj461939)))
                              (_%$%K459588459737%_
                               (lambda (_%methods459734%_ _%klass459735%_)
                                 (##structure
                                  gxc#!interface::t
                                  _%klass459735%_
                                  _%methods459734%_)))
                              (_%$%K459581459708%_
                               (lambda (_%dispatch459705%_ _%table459706%_)
                                 (let ((__obj461940
                                        (##structure
                                         gxc#!kw-lambda::t
                                         '#f
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!kw-lambda:::init!
                                      __obj461940
                                      _%table459706%_
                                      _%dispatch459705%_))
                                   __obj461940)))
                              (_%$%K459574459679%_
                               (lambda (_%main459676%_ _%keys459677%_)
                                 (let ((__obj461941
                                        (##structure
                                         gxc#!kw-lambda-primary::t
                                         '#f
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!kw-lambda-primary:::init!
                                      __obj461941
                                      _%keys459677%_
                                      _%main459676%_))
                                   __obj461941))))
                          (if (pair? _%$%type459554459664%_)
                              (let ((_%$%tl459660460057%_
                                     (##cdr _%$%type459554459664%_))
                                    (_%$%hd459659460055%_
                                     (##car _%$%type459554459664%_)))
                                (if (##eq? _%$%hd459659460055%_ '@type)
                                    (if (pair? _%$%tl459660460057%_)
                                        (let ((_%$%tl459662460062%_
                                               (##cdr _%$%tl459660460057%_))
                                              (_%$%hd459661460060%_
                                               (##car _%$%tl459660460057%_)))
                                          (if (null? _%$%tl459662460062%_)
                                              (let ((_%expr460065%_
                                                     _%$%hd459661460060%_))
                                                (declare (not safe))
                                                (_%$%K459658460052%_
                                                 _%expr460065%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else459572459672%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else459572459672%_)))
                                    (if (##eq? _%$%hd459659460055%_ '@lambda)
                                        (let ((_%args460045%_
                                               _%$%tl459660460057%_))
                                          (declare (not safe))
                                          (_%$%K459655460037%_ _%args460045%_))
                                        (if (##eq? _%$%hd459659460055%_
                                                   '@case-lambda)
                                            (let ((_%clauses460029%_
                                                   _%$%tl459660460057%_))
                                              (declare (not safe))
                                              (_%$%K459652460021%_
                                               _%clauses460029%_))
                                            (if (##eq? _%$%hd459659460055%_
                                                       '@primitive-lambda)
                                                (let ((_%args460009%_
                                                       _%$%tl459660460057%_))
                                                  (declare (not safe))
                                                  (_%$%K459649460001%_
                                                   _%args460009%_))
                                                (if (##eq? _%$%hd459659460055%_
                                                           '@primitive-case-lambda)
                                                    (let ((_%clauses459993%_
                                                           _%$%tl459660460057%_))
                                                      (declare (not safe))
                                                      (_%$%K459646459985%_
                                                       _%clauses459993%_))
                                                    (if (##eq? _%$%hd459659460055%_
                                                               '@class)
                                                        (let ((_%fields459973%_
                                                               _%$%tl459660460057%_))
                                                          (declare (not safe))
                                                          (_%$%K459643459965%_
                                                           _%fields459973%_))
                                                        (if (##eq? _%$%hd459659460055%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '@alias)
                    (if (pair? _%$%tl459660460057%_)
                        (let ((_%$%tl459642459954%_
                               (##cdr _%$%tl459660460057%_))
                              (_%$%hd459641459952%_
                               (##car _%$%tl459660460057%_)))
                          (if (null? _%$%tl459642459954%_)
                              (let ((_%name459957%_ _%$%hd459641459952%_))
                                (##structure gxc#!alias::t _%name459957%_))
                              (let ()
                                (declare (not safe))
                                (_%$%else459572459672%_))))
                        (let () (declare (not safe)) (_%$%else459572459672%_)))
                    (if (##eq? _%$%hd459659460055%_ '@predicate)
                        (if (pair? _%$%tl459660460057%_)
                            (let ((_%$%tl459637459933%_
                                   (##cdr _%$%tl459660460057%_))
                                  (_%$%hd459636459931%_
                                   (##car _%$%tl459660460057%_)))
                              (if (null? _%$%tl459637459933%_)
                                  (let* ((_%klass459936%_ _%$%hd459636459931%_)
                                         (__obj461946
                                          (##structure
                                           gxc#!predicate::t
                                           '#f
                                           '#f)))
                                    (let ()
                                      (##fast-call
                                       gxc#!predicate:::init!
                                       __obj461946
                                       _%klass459936%_))
                                    __obj461946)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else459572459672%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%else459572459672%_)))
                        (if (##eq? _%$%hd459659460055%_ '@primitive-predicate)
                            (if (pair? _%$%tl459660460057%_)
                                (let ((_%$%tl459632459912%_
                                       (##cdr _%$%tl459660460057%_))
                                      (_%$%hd459631459910%_
                                       (##car _%$%tl459660460057%_)))
                                  (if (null? _%$%tl459632459912%_)
                                      (let* ((_%klass459915%_
                                              _%$%hd459631459910%_)
                                             (__obj461945
                                              (##structure
                                               gxc#!primitive-predicate::t
                                               '#f
                                               '#f)))
                                        (let ()
                                          (##fast-call
                                           gxc#!primitive-predicate:::init!
                                           __obj461945
                                           _%klass459915%_))
                                        __obj461945)
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else459572459672%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else459572459672%_)))
                            (if (##eq? _%$%hd459659460055%_
                                       '@instance-predicate)
                                (if (pair? _%$%tl459660460057%_)
                                    (let ((_%$%tl459627459891%_
                                           (##cdr _%$%tl459660460057%_))
                                          (_%$%hd459626459889%_
                                           (##car _%$%tl459660460057%_)))
                                      (if (null? _%$%tl459627459891%_)
                                          (let* ((_%klass459894%_
                                                  _%$%hd459626459889%_)
                                                 (__obj461944
                                                  (##structure
                                                   gxc#!instance-predicate::t
                                                   '#f
                                                   '#f)))
                                            (let ()
                                              (declare (not safe))
                                              (gxc#!instance-predicate:::init!
                                               __obj461944
                                               _%klass459894%_))
                                            __obj461944)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else459572459672%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else459572459672%_)))
                                (if (##eq? _%$%hd459659460055%_
                                           '@interface-satisfiability-predicate)
                                    (if (pair? _%$%tl459660460057%_)
                                        (let ((_%$%tl459622459870%_
                                               (##cdr _%$%tl459660460057%_))
                                              (_%$%hd459621459868%_
                                               (##car _%$%tl459660460057%_)))
                                          (if (null? _%$%tl459622459870%_)
                                              (let* ((_%klass459873%_
                                                      _%$%hd459621459868%_)
                                                     (__obj461943
                                                      (##structure
                                                       gxc#!interface-satisfiability-predicate::t
                                                       '#f
                                                       '#f)))
                                                (let ()
                                                  (##fast-call
                                                   gxc#!interface-satisfiability-predicate:::init!
                                                   __obj461943
                                                   _%klass459873%_))
                                                __obj461943)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else459572459672%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else459572459672%_)))
                                    (if (##eq? _%$%hd459659460055%_
                                               '@constructor)
                                        (if (pair? _%$%tl459660460057%_)
                                            (let ((_%$%tl459617459849%_
                                                   (##cdr _%$%tl459660460057%_))
                                                  (_%$%hd459616459847%_
                                                   (##car _%$%tl459660460057%_)))
                                              (if (null? _%$%tl459617459849%_)
                                                  (let* ((_%klass459852%_
                                                          _%$%hd459616459847%_)
                                                         (__obj461942
                                                          (##structure
                                                           gxc#!constructor::t
                                                           '#f
                                                           '#f)))
                                                    (let ()
                                                      (##fast-call
                                                       gxc#!constructor:::init!
                                                       __obj461942
                                                       _%klass459852%_))
                                                    __obj461942)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else459572459672%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else459572459672%_)))
                                        (if (##eq? _%$%hd459659460055%_
                                                   '@accessor)
                                            (if (pair? _%$%tl459660460057%_)
                                                (let ((_%$%tl459608459814%_
                                                       (##cdr _%$%tl459660460057%_))
                                                      (_%$%hd459607459812%_
                                                       (##car _%$%tl459660460057%_)))
                                                  (if (pair? _%$%tl459608459814%_)
                                                      (let ((_%$%tl459610459821%_
                                                             (##cdr _%$%tl459608459814%_))
                                                            (_%$%hd459609459819%_
                                                             (##car _%$%tl459608459814%_)))
                                                        (if (pair? _%$%tl459610459821%_)
                                                            (let ((_%$%tl459612459828%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%tl459610459821%_))
                          (_%$%hd459611459826%_ (##car _%$%tl459610459821%_)))
                      (if (null? _%$%tl459612459828%_)
                          (let ((_%klass459817%_ _%$%hd459607459812%_)
                                (_%slot459824%_ _%$%hd459609459819%_)
                                (_%checked?459831%_ _%$%hd459611459826%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K459604459804%_
                               _%checked?459831%_
                               _%slot459824%_
                               _%klass459817%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else459572459672%_))))
                    (let () (declare (not safe)) (_%$%else459572459672%_))))
              (let () (declare (not safe)) (_%$%else459572459672%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else459572459672%_)))
                                            (if (##eq? _%$%hd459659460055%_
                                                       '@mutator)
                                                (if (pair? _%$%tl459660460057%_)
                                                    (let ((_%$%tl459599459777%_
                                                           (##cdr _%$%tl459660460057%_))
                                                          (_%$%hd459598459775%_
                                                           (##car _%$%tl459660460057%_)))
                                                      (if (pair? _%$%tl459599459777%_)
                                                          (let ((_%$%tl459601459784%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%tl459599459777%_))
                        (_%$%hd459600459782%_ (##car _%$%tl459599459777%_)))
                    (if (pair? _%$%tl459601459784%_)
                        (let ((_%$%tl459603459791%_
                               (##cdr _%$%tl459601459784%_))
                              (_%$%hd459602459789%_
                               (##car _%$%tl459601459784%_)))
                          (if (null? _%$%tl459603459791%_)
                              (let ((_%klass459780%_ _%$%hd459598459775%_)
                                    (_%slot459787%_ _%$%hd459600459782%_)
                                    (_%checked?459794%_ _%$%hd459602459789%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K459595459767%_
                                   _%checked?459794%_
                                   _%slot459787%_
                                   _%klass459780%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else459572459672%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%else459572459672%_))))
                  (let () (declare (not safe)) (_%$%else459572459672%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else459572459672%_)))
                                                (if (##eq? _%$%hd459659460055%_
                                                           '@interface)
                                                    (if (pair? _%$%tl459660460057%_)
                                                        (let ((_%$%tl459592459747%_
                                                               (##cdr _%$%tl459660460057%_))
                                                              (_%$%hd459591459745%_
                                                               (##car _%$%tl459660460057%_)))
                                                          (if (pair? _%$%tl459592459747%_)
                                                              (let ((_%$%tl459594459754%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##cdr _%$%tl459592459747%_))
                            (_%$%hd459593459752%_
                             (##car _%$%tl459592459747%_)))
                        (if (null? _%$%tl459594459754%_)
                            (let ((_%klass459750%_ _%$%hd459591459745%_)
                                  (_%methods459757%_ _%$%hd459593459752%_))
                              (let ()
                                (declare (not safe))
                                (_%$%K459588459737%_
                                 _%methods459757%_
                                 _%klass459750%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else459572459672%_))))
                      (let () (declare (not safe)) (_%$%else459572459672%_))))
                (let () (declare (not safe)) (_%$%else459572459672%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if (##eq? _%$%hd459659460055%_
                                                               '@kw-lambda)
                                                        (if (pair? _%$%tl459660460057%_)
                                                            (let ((_%$%tl459585459718%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%tl459660460057%_))
                          (_%$%hd459584459716%_ (##car _%$%tl459660460057%_)))
                      (if (pair? _%$%tl459585459718%_)
                          (let ((_%$%tl459587459725%_
                                 (##cdr _%$%tl459585459718%_))
                                (_%$%hd459586459723%_
                                 (##car _%$%tl459585459718%_)))
                            (if (null? _%$%tl459587459725%_)
                                (let ((_%table459721%_ _%$%hd459584459716%_)
                                      (_%dispatch459728%_
                                       _%$%hd459586459723%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%K459581459708%_
                                     _%dispatch459728%_
                                     _%table459721%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else459572459672%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else459572459672%_))))
                    (let () (declare (not safe)) (_%$%else459572459672%_)))
                (if (##eq? _%$%hd459659460055%_ '@kw-lambda-dispatch)
                    (if (pair? _%$%tl459660460057%_)
                        (let ((_%$%tl459578459689%_
                               (##cdr _%$%tl459660460057%_))
                              (_%$%hd459577459687%_
                               (##car _%$%tl459660460057%_)))
                          (if (pair? _%$%tl459578459689%_)
                              (let ((_%$%tl459580459696%_
                                     (##cdr _%$%tl459578459689%_))
                                    (_%$%hd459579459694%_
                                     (##car _%$%tl459578459689%_)))
                                (if (null? _%$%tl459580459696%_)
                                    (let ((_%keys459692%_ _%$%hd459577459687%_)
                                          (_%main459699%_
                                           _%$%hd459579459694%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K459574459679%_
                                         _%main459699%_
                                         _%keys459692%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else459572459672%_))))
                              (let ()
                                (declare (not safe))
                                (_%$%else459572459672%_))))
                        (let () (declare (not safe)) (_%$%else459572459672%_)))
                    (let ()
                      (declare (not safe))
                      (_%$%else459572459672%_))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (let ()
                                (declare (not safe))
                                (_%$%else459572459672%_)))))))))
          (let ()
            (declare (not safe))
            (gxc#verbose '"Loading SSXI " _%path458963%_))
          (##call-with-input-file
           _%path458963%_
           (lambda (_%port458980%_)
             (let ((_%header458987%_ (read _%port458980%_)))
               (if (equal? _%header458987%_
                           (cons 'gerbil-ssxi
                                 (cons '1 (cons _%id458968%_ '()))))
                   '#!void
                   (let ()
                     (declare (not safe))
                     (gxc#raise-compile-error
                      '"Incompatible SSXI header; rebuild the provider"
                      _%path458963%_
                      _%id458968%_
                      _%header458987%_))))
             (let _%loop458989%_ ()
               (let ((_%record458992%_ (read _%port458980%_)))
                 (if (eof-object? _%record458992%_)
                     '#!void
                     (begin
                       (let* ((_%$%record458993459081%_ _%record458992%_)
                              (_%$%else459004459089%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (gxc#raise-compile-error
                                    '"Unknown SSXI declaration"
                                    _%path458963%_
                                    _%record458992%_)))))
                         (let ((_%$%K459071459522%_
                                (lambda (_%arity459470%_
                                         _%type459471%_
                                         _%name459472%_)
                                  (let ((__tmp461972
                                         (let ()
                                           (declare (not safe))
                                           (_%decode458978%_ _%type459471%_))))
                                    (##fast-call
                                     gxc#optimizer-declare-type!__0
                                     _%name459472%_
                                     __tmp461972))
                                  (let* ((_%h459482%_
                                          (##structure-ref
                                           (let ()
                                             (declare (not safe))
                                             (gxc#current-compile-optimizer-info))
                                           '8
                                           gxc#optimizer-info::t
                                           '#f))
                                         (_%key459485%_ _%name459472%_)
                                         (_%value459488%_ _%arity459470%_)
                                         (_%key459510%_
                                          (let ((_%owner459502%_ _%h459482%_)
                                                (_%candidate459504%_
                                                 _%key459485%_))
                                            _%candidate459504%_))
                                         (_%value459520%_
                                          (let ((_%owner459512%_ _%h459482%_)
                                                (_%candidate459514%_
                                                 _%value459488%_))
                                            _%candidate459514%_)))
                                    (##fast-call
                                     __hash-put!
                                     _%h459482%_
                                     _%key459510%_
                                     _%value459520%_))))
                               (_%$%K459064459445%_
                                (lambda (_%type459442%_ _%name459443%_)
                                  (let ((__tmp461973
                                         (let ()
                                           (declare (not safe))
                                           (_%decode458978%_ _%type459442%_))))
                                    (##fast-call
                                     gxc#optimizer-declare-type!__0
                                     _%name459443%_
                                     __tmp461973))))
                               (_%$%K459057459416%_
                                (lambda (_%type459360%_ _%name459361%_)
                                  (let* ((_%h459376%_
                                          (let ()
                                            (##fast-call
                                             gxc#optimizer-case-dispatch)))
                                         (_%key459379%_ _%name459361%_)
                                         (_%value459382%_
                                          (let ()
                                            (declare (not safe))
                                            (_%decode458978%_ _%type459360%_)))
                                         (_%key459404%_
                                          (let ((_%owner459396%_ _%h459376%_)
                                                (_%candidate459398%_
                                                 _%key459379%_))
                                            _%candidate459398%_))
                                         (_%value459414%_
                                          (let ((_%owner459406%_ _%h459376%_)
                                                (_%candidate459408%_
                                                 _%value459382%_))
                                            _%candidate459408%_)))
                                    (##fast-call
                                     __hash-put!
                                     _%h459376%_
                                     _%key459404%_
                                     _%value459414%_))))
                               (_%$%K459050459334%_
                                (lambda (_%type459331%_ _%name459332%_)
                                  (let ((__tmp461974
                                         (let ()
                                           (declare (not safe))
                                           (_%decode458978%_ _%type459331%_))))
                                    (##fast-call
                                     gxc#optimizer-declare-class!
                                     _%name459332%_
                                     __tmp461974))
                                  (let ((__tmp461975
                                         (let ()
                                           (##fast-call
                                            gxc#optimizer-resolve-class
                                            _%path458963%_
                                            'class::t))))
                                    (##fast-call
                                     gxc#optimizer-declare-type!__0
                                     _%name459332%_
                                     __tmp461975))))
                               (_%$%K459043459305%_
                                (lambda (_%type459302%_ _%name459303%_)
                                  (let ((__tmp461976
                                         (let ()
                                           (declare (not safe))
                                           (_%decode458978%_ _%type459302%_))))
                                    (##fast-call
                                     gxc#optimizer-declare-builtin-class!
                                     _%name459303%_
                                     __tmp461976))))
                               (_%$%K459032459262%_
                                (lambda (_%rebind?459257%_
                                         _%impl459258%_
                                         _%method459259%_
                                         _%klass459260%_)
                                  (let ()
                                    (##fast-call
                                     gxc#optimizer-declare-method!__%
                                     _%klass459260%_
                                     _%method459259%_
                                     _%impl459258%_
                                     _%rebind?459257%_))))
                               (_%$%K459027459236%_
                                (lambda (_%clauses459233%_ _%name459234%_)
                                  (let ()
                                    (##fast-call
                                     gxc#load-predicate-summary!
                                     _%name459234%_
                                     _%clauses459233%_))))
                               (_%$%K459020459207%_
                                (lambda (_%summary459204%_ _%name459205%_)
                                  (let ()
                                    (##fast-call
                                     gxc#register-higher-order-summary!
                                     _%name459205%_
                                     _%summary459204%_))))
                               (_%$%K459013459176%_
                                (lambda (_%premises459147%_
                                         _%head459148%_
                                         _%name459149%_)
                                  (let* ((_%rules459151%_
                                          (##structure-ref
                                           (let ()
                                             (declare (not safe))
                                             (gxc#current-compile-optimizer-info))
                                           '9
                                           gxc#optimizer-info::t
                                           '#f))
                                         (_%name459154%_ _%name459149%_)
                                         (_%head459157%_ _%head459148%_)
                                         (_%premises459160%_
                                          _%premises459147%_)
                                         (_%rules459164%_ _%rules459151%_))
                                    (##fast-call
                                     gxc#__inference-add-rule!
                                     _%rules459164%_
                                     _%name459154%_
                                     _%head459157%_
                                     _%premises459160%_))))
                               (_%$%K459006459121%_
                                (lambda (_%code459093%_ _%name459094%_)
                                  (let ((_%proc459096%_
                                         (let ()
                                           (##fast-call
                                            gxc#optimizer-lookup-type
                                            _%name459094%_))))
                                    (if (##structure-instance-of?
                                         _%proc459096%_
                                         'gxc#!lambda::t)
                                        '#!void
                                        (let ()
                                          (declare (not safe))
                                          (gxc#raise-compile-error
                                           '"SSXI inline rule requires a procedure declaration"
                                           _%path458963%_
                                           _%name459094%_)))
                                    (let* ((_%type459098%_ _%proc459096%_)
                                           (_%code459101%_ _%code459093%_)
                                           (_%type459105%_ _%type459098%_))
                                      (##fast-call
                                       gxc#__install-compiled-inline-rule!
                                       _%type459105%_
                                       _%code459101%_))))))
                           (if (pair? _%$%record458993459081%_)
                               (let ((_%$%tl459073459527%_
                                      (##cdr _%$%record458993459081%_))
                                     (_%$%hd459072459525%_
                                      (##car _%$%record458993459081%_)))
                                 (if (##eq? _%$%hd459072459525%_ 'declare-type)
                                     (if (pair? _%$%tl459073459527%_)
                                         (let ((_%$%tl459075459532%_
                                                (##cdr _%$%tl459073459527%_))
                                               (_%$%hd459074459530%_
                                                (##car _%$%tl459073459527%_)))
                                           (if (pair? _%$%tl459075459532%_)
                                               (let ((_%$%tl459077459539%_
                                                      (##cdr _%$%tl459075459532%_))
                                                     (_%$%hd459076459537%_
                                                      (##car _%$%tl459075459532%_)))
                                                 (if (pair? _%$%tl459077459539%_)
                                                     (let ((_%$%tl459079459546%_
                                                            (##cdr _%$%tl459077459539%_))
                                                           (_%$%hd459078459544%_
                                                            (##car _%$%tl459077459539%_)))
                                                       (if (null? _%$%tl459079459546%_)
                                                           (let ((_%name459535%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd459074459530%_)
                         (_%type459542%_ _%$%hd459076459537%_)
                         (_%arity459549%_ _%$%hd459078459544%_))
                     (let ()
                       (declare (not safe))
                       (_%$%K459071459522%_
                        _%arity459549%_
                        _%type459542%_
                        _%name459535%_)))
                   (let () (declare (not safe)) (_%$%else459004459089%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (null? _%$%tl459077459539%_)
                                                         (let ((_%name459458%_
                                                                _%$%hd459074459530%_)
                                                               (_%type459465%_
                                                                _%$%hd459076459537%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%K459064459445%_
                                                              _%type459465%_
                                                              _%name459458%_)))
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%$%else459004459089%_)))))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%else459004459089%_))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%else459004459089%_)))
                                     (if (##eq? _%$%hd459072459525%_
                                                'declare-case-dispatch)
                                         (if (pair? _%$%tl459073459527%_)
                                             (let ((_%$%tl459061459426%_
                                                    (##cdr _%$%tl459073459527%_))
                                                   (_%$%hd459060459424%_
                                                    (##car _%$%tl459073459527%_)))
                                               (if (pair? _%$%tl459061459426%_)
                                                   (let ((_%$%tl459063459433%_
                                                          (##cdr _%$%tl459061459426%_))
                                                         (_%$%hd459062459431%_
                                                          (##car _%$%tl459061459426%_)))
                                                     (if (null? _%$%tl459063459433%_)
                                                         (let ((_%name459429%_
                                                                _%$%hd459060459424%_)
                                                               (_%type459436%_
                                                                _%$%hd459062459431%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%K459057459416%_
                                                              _%type459436%_
                                                              _%name459429%_)))
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%$%else459004459089%_))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%else459004459089%_))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else459004459089%_)))
                                         (if (##eq? _%$%hd459072459525%_
                                                    'declare-class)
                                             (if (pair? _%$%tl459073459527%_)
                                                 (let ((_%$%tl459054459344%_
                                                        (##cdr _%$%tl459073459527%_))
                                                       (_%$%hd459053459342%_
                                                        (##car _%$%tl459073459527%_)))
                                                   (if (pair? _%$%tl459054459344%_)
                                                       (let ((_%$%tl459056459351%_
                                                              (##cdr _%$%tl459054459344%_))
                                                             (_%$%hd459055459349%_
                                                              (##car _%$%tl459054459344%_)))
                                                         (if (null? _%$%tl459056459351%_)
                                                             (let ((_%name459347%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%hd459053459342%_)
                           (_%type459354%_ _%$%hd459055459349%_))
                       (let ()
                         (declare (not safe))
                         (_%$%K459050459334%_ _%type459354%_ _%name459347%_)))
                     (let () (declare (not safe)) (_%$%else459004459089%_))))
               (let () (declare (not safe)) (_%$%else459004459089%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%else459004459089%_)))
                                             (if (##eq? _%$%hd459072459525%_
                                                        'declare-builtin-class)
                                                 (if (pair? _%$%tl459073459527%_)
                                                     (let ((_%$%tl459047459315%_
                                                            (##cdr _%$%tl459073459527%_))
                                                           (_%$%hd459046459313%_
                                                            (##car _%$%tl459073459527%_)))
                                                       (if (pair? _%$%tl459047459315%_)
                                                           (let ((_%$%tl459049459322%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##cdr _%$%tl459047459315%_))
                         (_%$%hd459048459320%_ (##car _%$%tl459047459315%_)))
                     (if (null? _%$%tl459049459322%_)
                         (let ((_%name459318%_ _%$%hd459046459313%_)
                               (_%type459325%_ _%$%hd459048459320%_))
                           (let ()
                             (declare (not safe))
                             (_%$%K459043459305%_
                              _%type459325%_
                              _%name459318%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%else459004459089%_))))
                   (let () (declare (not safe)) (_%$%else459004459089%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%else459004459089%_)))
                                                 (if (##eq? _%$%hd459072459525%_
                                                            'declare-method)
                                                     (if (pair? _%$%tl459073459527%_)
                                                         (let ((_%$%tl459036459272%_
                                                                (##cdr _%$%tl459073459527%_))
                                                               (_%$%hd459035459270%_
                                                                (##car _%$%tl459073459527%_)))
                                                           (if (pair? _%$%tl459036459272%_)
                                                               (let ((_%$%tl459038459279%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##cdr _%$%tl459036459272%_))
                             (_%$%hd459037459277%_
                              (##car _%$%tl459036459272%_)))
                         (if (pair? _%$%tl459038459279%_)
                             (let ((_%$%tl459040459286%_
                                    (##cdr _%$%tl459038459279%_))
                                   (_%$%hd459039459284%_
                                    (##car _%$%tl459038459279%_)))
                               (if (pair? _%$%tl459040459286%_)
                                   (let ((_%$%tl459042459293%_
                                          (##cdr _%$%tl459040459286%_))
                                         (_%$%hd459041459291%_
                                          (##car _%$%tl459040459286%_)))
                                     (if (null? _%$%tl459042459293%_)
                                         (let ((_%klass459275%_
                                                _%$%hd459035459270%_)
                                               (_%method459282%_
                                                _%$%hd459037459277%_)
                                               (_%impl459289%_
                                                _%$%hd459039459284%_)
                                               (_%rebind?459296%_
                                                _%$%hd459041459291%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K459032459262%_
                                              _%rebind?459296%_
                                              _%impl459289%_
                                              _%method459282%_
                                              _%klass459275%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%else459004459089%_))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%else459004459089%_))))
                             (let ()
                               (declare (not safe))
                               (_%$%else459004459089%_))))
                       (let () (declare (not safe)) (_%$%else459004459089%_))))
                 (let () (declare (not safe)) (_%$%else459004459089%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (##eq? _%$%hd459072459525%_
                                                                'declare-predicate)
                                                         (if (pair? _%$%tl459073459527%_)
                                                             (let ((_%$%tl459031459246%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##cdr _%$%tl459073459527%_))
                           (_%$%hd459030459244%_ (##car _%$%tl459073459527%_)))
                       (let ((_%name459249%_ _%$%hd459030459244%_)
                             (_%clauses459251%_ _%$%tl459031459246%_))
                         (let ()
                           (declare (not safe))
                           (_%$%K459027459236%_
                            _%clauses459251%_
                            _%name459249%_))))
                     (let () (declare (not safe)) (_%$%else459004459089%_)))
                 (if (##eq? _%$%hd459072459525%_ 'declare-higher-order-summary)
                     (if (pair? _%$%tl459073459527%_)
                         (let ((_%$%tl459024459217%_
                                (##cdr _%$%tl459073459527%_))
                               (_%$%hd459023459215%_
                                (##car _%$%tl459073459527%_)))
                           (if (pair? _%$%tl459024459217%_)
                               (let ((_%$%tl459026459224%_
                                      (##cdr _%$%tl459024459217%_))
                                     (_%$%hd459025459222%_
                                      (##car _%$%tl459024459217%_)))
                                 (if (null? _%$%tl459026459224%_)
                                     (let ((_%name459220%_
                                            _%$%hd459023459215%_)
                                           (_%summary459227%_
                                            _%$%hd459025459222%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K459020459207%_
                                          _%summary459227%_
                                          _%name459220%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else459004459089%_))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%else459004459089%_))))
                         (let ()
                           (declare (not safe))
                           (_%$%else459004459089%_)))
                     (if (##eq? _%$%hd459072459525%_ 'declare-inference-rule)
                         (if (pair? _%$%tl459073459527%_)
                             (let ((_%$%tl459017459186%_
                                    (##cdr _%$%tl459073459527%_))
                                   (_%$%hd459016459184%_
                                    (##car _%$%tl459073459527%_)))
                               (if (pair? _%$%tl459017459186%_)
                                   (let ((_%$%tl459019459193%_
                                          (##cdr _%$%tl459017459186%_))
                                         (_%$%hd459018459191%_
                                          (##car _%$%tl459017459186%_)))
                                     (let ((_%name459189%_
                                            _%$%hd459016459184%_)
                                           (_%head459196%_
                                            _%$%hd459018459191%_)
                                           (_%premises459198%_
                                            _%$%tl459019459193%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K459013459176%_
                                          _%premises459198%_
                                          _%head459196%_
                                          _%name459189%_))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%else459004459089%_))))
                             (let ()
                               (declare (not safe))
                               (_%$%else459004459089%_)))
                         (if (##eq? _%$%hd459072459525%_ 'declare-inline-rule!)
                             (if (pair? _%$%tl459073459527%_)
                                 (let ((_%$%tl459010459131%_
                                        (##cdr _%$%tl459073459527%_))
                                       (_%$%hd459009459129%_
                                        (##car _%$%tl459073459527%_)))
                                   (if (pair? _%$%tl459010459131%_)
                                       (let ((_%$%tl459012459138%_
                                              (##cdr _%$%tl459010459131%_))
                                             (_%$%hd459011459136%_
                                              (##car _%$%tl459010459131%_)))
                                         (if (null? _%$%tl459012459138%_)
                                             (let ((_%name459134%_
                                                    _%$%hd459009459129%_)
                                                   (_%code459141%_
                                                    _%$%hd459011459136%_))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%K459006459121%_
                                                  _%code459141%_
                                                  _%name459134%_)))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else459004459089%_))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%else459004459089%_))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%else459004459089%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%else459004459089%_))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               (let ()
                                 (declare (not safe))
                                 (_%$%else459004459089%_)))))
                       (let () (declare (not safe)) (_%loop458989%_))))))))
          '#t))))
  (define gxc#read-ssxi!
    (lambda (_%path458928%_ _%id458929%_)
      (let* ((_%path458938%_ _%path458928%_) (_%id458943%_ _%id458929%_))
        (gxc#__read-ssxi! _%path458938%_ _%id458943%_))))
  (define gxc#__write-ssxi
    (lambda (_%id458901%_ _%records458902%_ _%port458903%_)
      (let ((_%id458912%_ _%id458901%_))
        (letrec ((_%emit458924%_
                  (lambda (_%record458926%_)
                    (if (and (pair? _%record458926%_)
                             (eq? (##car _%record458926%_) 'begin))
                        (for-each _%emit458924%_ (##cdr _%record458926%_))
                        (begin
                          (write _%record458926%_ _%port458903%_)
                          (newline _%port458903%_))))))
          (let ((__tmp461977
                 (cons 'gerbil-ssxi (cons '1 (cons _%id458912%_ '())))))
            (declare (not safe))
            (_%emit458924%_ __tmp461977))
          (let () (declare (not safe)) (_%emit458924%_ _%records458902%_))))))
  (define gxc#write-ssxi
    (lambda (_%id458878%_ _%records458879%_ _%port458880%_)
      (let ((_%id458889%_ _%id458878%_))
        (gxc#__write-ssxi _%id458889%_ _%records458879%_ _%port458880%_))))
  (define gxc#check-source__%
    (lambda (_%stx458642%_
             _%generate-specializers?458643%_
             _%sources458644%_
             _%emit-method458645%_)
      (letrec* ((_%rules458647%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '9
                  gxc#optimizer-info::t
                  '#f))
                (_%calls458650%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%writes458651%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%candidates458652%_
                 (let* ((_%stx458814%_ _%stx458642%_)
                        (_%rules458817%_ _%rules458647%_)
                        (_%sources458820%_ _%sources458644%_)
                        (_%calls458823%_ _%calls458650%_)
                        (_%writes458826%_ _%writes458651%_)
                        (_%rules458830%_ _%rules458817%_)
                        (_%sources458847%_
                         (let ((_%val458839%_ _%sources458820%_))
                           (if (or (not _%val458839%_)
                                   (##structure-direct-instance-of?
                                    _%val458839%_
                                    'HashTable::t))
                               _%val458839%_
                               (begin
                                 (let ()
                                   (declare (not safe))
                                   (raise-contract-violation-error
                                    '"contract violation"
                                    'context:
                                    'gerbil/compiler/optimize
                                    'contract:
                                    '((lambda (val)
                                        (or (not val) (HashTable? val)))
                                      val)
                                    'value:
                                    _%val458839%_))
                                 '#!void))))
                        (_%calls458850%_ _%calls458823%_)
                        (_%writes458853%_ _%writes458826%_))
                   (##fast-call
                    gxc#__collect-source-bindings__%
                    _%stx458814%_
                    _%rules458830%_
                    _%sources458847%_
                    _%calls458850%_
                    _%writes458853%_))))
        (let ()
          (##fast-call gxc#apply-collect-top-level-type-info _%stx458642%_))
        (let* ((_%stx458654%_ _%stx458642%_)
               (_%emit458659%_
                (lambda (_%decl458657%_)
                  (let ((_g461947_ gxc#optimizer-declare-method!)
                        (_g461948_ (cdr _%decl458657%_)))
                    (if (list? _g461948_)
                        (##apply _g461947_ _g461948_)
                        (apply _g461947_ _g461948_)))
                  (_%emit-method458645%_ _%decl458657%_)))
               (_%emit458666%_
                (let ((_%val458663%_ _%emit458659%_)) _%val458663%_)))
          (gxc#__collect-method-declarations__%
           '#f
           _%emit458666%_
           _%stx458654%_))
        (let* ((_%predicate-facts458694%_
                (let* ((_%stx458673%_ _%stx458642%_)
                       (_%rules458676%_ _%rules458647%_)
                       (_%candidates458679%_ _%candidates458652%_)
                       (_%rules458683%_ _%rules458676%_)
                       (_%candidates458690%_ _%candidates458679%_))
                  (##fast-call
                   gxc#__infer-predicate-summaries!
                   _%stx458673%_
                   _%rules458683%_
                   _%candidates458690%_)))
               (_%arithmetic458711%_
                (let* ((_%rules458696%_ _%rules458647%_)
                       (_%predicates458699%_ _%predicate-facts458694%_)
                       (_%rules458703%_ _%rules458696%_))
                  (##fast-call
                   gxc#__make-arithmetic-context
                   _%rules458703%_
                   _%predicates458699%_)))
               (_%stx458713%_
                (if _%generate-specializers?458643%_
                    (let ((__tmp461978
                           (let ()
                             (##fast-call
                              gxc#apply-generate-method-specializers
                              _%stx458642%_))))
                      (##fast-call gxc#apply-lift-top-lambdas __tmp461978))
                    _%stx458642%_)))
          (let () (##fast-call gxc#apply-collect-type-info _%stx458713%_))
          (let ((__tmp461980
                 (lambda ()
                   (letrec* ((_%guarded458717%_
                              (let ()
                                (##fast-call
                                 gxc#check-component-operations
                                 _%stx458713%_
                                 _%sources458644%_))))
                     (let ()
                       (##fast-call
                        gxc#refine-types!
                        _%guarded458717%_
                        _%calls458650%_
                        _%writes458651%_))
                     (let* ((_%pass458765%_
                             (let* ((_%calls458724%_ _%calls458650%_)
                                    (_%writes458727%_ _%writes458651%_)
                                    (_%changed?458730%_ '#f)
                                    (_%widen?458733%_ '#f)
                                    (_%calls458745%_ _%calls458724%_)
                                    (_%writes458761%_ _%writes458727%_))
                               (##fast-call
                                gxc#__make-::refine-type-info__%
                                '#f
                                _%changed?458730%_
                                _%widen?458733%_
                                _%calls458745%_
                                _%writes458761%_)))
                            (_%projections458768%_
                             (let ()
                               (declare (not safe))
                               (make-hash-table-eq)))
                            (_%checked458811%_
                             (let* ((_%stx458770%_ _%guarded458717%_)
                                    (_%rules458773%_ _%rules458647%_)
                                    (_%rewrite?458776%_
                                     _%generate-specializers?458643%_)
                                    (_%call-atoms458779%_
                                     _%predicate-facts458694%_)
                                    (_%refinement458782%_ _%pass458765%_)
                                    (_%projections458785%_
                                     _%projections458768%_)
                                    (_%arithmetic458788%_
                                     (let ()
                                       (##fast-call
                                        gxc#arithmetic-proof-lowerer
                                        _%arithmetic458711%_)))
                                    (_%rules458792%_ _%rules458773%_)
                                    (_%call-atoms458807%_
                                     (let ((_%val458804%_
                                            _%call-atoms458779%_))
                                       _%val458804%_)))
                               (##fast-call
                                gxc#__infer-source-checks
                                _%stx458770%_
                                _%rules458792%_
                                _%rewrite?458776%_
                                _%call-atoms458807%_
                                _%refinement458782%_
                                _%projections458785%_
                                _%arithmetic458788%_))))
                       (if (let ()
                             (##fast-call
                              unchecked-slot-ref
                              _%pass458765%_
                              'changed?))
                           (let ()
                             (##fast-call
                              gxc#refine-types!
                              _%checked458811%_
                              _%calls458650%_
                              _%writes458651%_))
                           '#!void)
                       (let ()
                         (##fast-call
                          gxc#apply-check-return-type__%
                          _%guarded458717%_
                          _%projections458768%_))
                       (if _%generate-specializers?458643%_
                           (let ()
                             (##fast-call
                              gxc#optimize-arithmetic__%
                              _%checked458811%_
                              _%rules458647%_
                              _%predicate-facts458694%_
                              _%arithmetic458711%_))
                           _%guarded458717%_)))))
                (__tmp461979
                 (let ()
                   (##fast-call
                    gxc#arithmetic-result-refiner
                    _%arithmetic458711%_))))
            (##fast-call
             call-with-parameters__1
             __tmp461980
             gxc#current-primitive-result-refiner
             __tmp461979))))))
  (define gxc#check-source__0
    (lambda (_%stx458860%_ _%generate-specializers?458861%_)
      (let* ((_%sources458863%_
              (let () (declare (not safe)) (make-hash-table-eq)))
             (_%emit-method458865%_ void))
        (gxc#check-source__%
         _%stx458860%_
         _%generate-specializers?458861%_
         _%sources458863%_
         _%emit-method458865%_))))
  (define gxc#check-source__1
    (lambda (_%stx458867%_ _%generate-specializers?458868%_ _%sources458869%_)
      (let ((_%emit-method458871%_ void))
        (gxc#check-source__%
         _%stx458867%_
         _%generate-specializers?458868%_
         _%sources458869%_
         _%emit-method458871%_))))
  (define gxc#check-source
    (lambda (_g461981_
             _g461982_
             #!optional
             (_g461983_ '#!missing-argument)
             (_g461984_ '#!missing-argument))
      (cond ((##eq? _g461983_ '#!missing-argument)
             (gxc#check-source__0 _g461981_ _g461982_))
            ((##eq? _g461984_ '#!missing-argument)
             (gxc#check-source__1 _g461981_ _g461982_ _g461983_))
            (else
             (gxc#check-source__% _g461981_ _g461982_ _g461983_ _g461984_)))))
  (define gxc#optimize-checked-source__%
    (lambda (_%stx458628%_ _%sources458629%_)
      (let ()
        (##fast-call gxc#apply-collect-top-level-declarations _%stx458628%_))
      (let ((__tmp461985
             (let ()
               (##fast-call gxc#apply-optimize-annotated _%stx458628%_))))
        (##fast-call
         gxc#apply-optimize-call__%
         __tmp461985
         _%sources458629%_))))
  (define gxc#optimize-checked-source__0
    (lambda (_%stx458634%_)
      (let ((_%sources458636%_ '#f))
        (gxc#optimize-checked-source__% _%stx458634%_ _%sources458636%_))))
  (define gxc#optimize-checked-source
    (lambda (_g461986_ #!optional (_g461987_ '#!missing-argument))
      (cond ((##eq? _g461987_ '#!missing-argument)
             (gxc#optimize-checked-source__0 _g461986_))
            (else (gxc#optimize-checked-source__% _g461986_ _g461987_)))))
  (define gxc#optimize-source
    (lambda (_%stx458623%_)
      (let ((_%sources458625%_
             (let () (declare (not safe)) (make-hash-table-eq))))
        (gxc#optimize-checked-source__%
         (gxc#check-source__1 _%stx458623%_ '#t _%sources458625%_)
         _%sources458625%_))))
  (define gxc#::generate-ssxi::t
    (let ((__tmp461989 (list gxc#::generate-runtime-empty::t))
          (__tmp461988 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::generate-ssxi::t
       '::generate-ssxi
       __tmp461989
       '()
       __tmp461988
       '#f)))
  (define gxc#::generate-ssxi?
    (let () (##fast-call __make-class-predicate gxc#::generate-ssxi::t)))
  (define gxc#make-::generate-ssxi
    (lambda _%$args458620%_
      (##apply make-instance gxc#::generate-ssxi::t _%$args458620%_)))
  (define gxc#::generate-ssxi-bind-methods!
    (let ((__tmp461990
           (lambda ()
             (force gxc#::generate-runtime-empty-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-ssxi::t
                '%#begin
                gxc#generate-runtime-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-ssxi::t
                '%#begin-syntax
                gxc#generate-ssxi-begin-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-ssxi::t
                '%#begin-annotation
                gxc#generate-ssxi-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-ssxi::t
                '%#module
                gxc#generate-ssxi-module%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-ssxi::t
                '%#define-values
                gxc#generate-ssxi-define-values%))
             (let () (##fast-call __seal-class! gxc#::generate-ssxi::t)))))
      (##fast-call make-atomic-promise __tmp461990)))
  (define gxc#apply-generate-ssxi
    (lambda (_%stx458610%_)
      (force gxc#::generate-ssxi-bind-methods!)
      (let* ((_%self458613%_
              (let ((__obj461950 (##structure gxc#::generate-ssxi::t)))
                __obj461950))
             (__tmp461991
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self458613%_
                   _%stx458610%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp461991
         gxc#current-compile-method
         _%self458613%_))))
  (define gxc#generate-ssxi-begin-syntax%
    (lambda (_%self458570%_ _%stx458571%_)
      (let* ((_%$%g458573458583%_
              (lambda (_%$%g458574458580%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g458574458580%_))))
             (_%$%g458572458607%_
              (lambda (_%$%g458574458586%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g458574458586%_))
                    (let ((_%$%e458576458588%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g458574458586%_))))
                      (let ((_%$%hd458577458591%_ (##car _%$%e458576458588%_))
                            (_%$%tl458578458593%_ (##cdr _%$%e458576458588%_)))
                        (let ((__tmp461993
                               (lambda ()
                                 (let ()
                                   (##fast-call
                                    gxc#generate-runtime-begin%
                                    _%self458570%_
                                    _%stx458571%_))))
                              (__tmp461992
                               (fx+ (let ()
                                      (declare (not safe))
                                      (gx#current-expander-phi))
                                    '1)))
                          (##fast-call
                           call-with-parameters__1
                           __tmp461993
                           gx#current-expander-phi
                           __tmp461992))))
                    (let ()
                      (declare (not safe))
                      (_%$%g458573458583%_ _%$%g458574458586%_))))))
        (declare (not safe))
        (_%$%g458572458607%_ _%stx458571%_))))
  (define gxc#generate-ssxi-module%
    (lambda (_%self458509%_ _%stx458510%_)
      (let* ((_%$%g458512458526%_
              (lambda (_%$%g458513458523%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g458513458523%_))))
             (_%$%g458511458567%_
              (lambda (_%$%g458513458529%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g458513458529%_))
                    (let ((_%$%e458516458531%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g458513458529%_))))
                      (let ((_%$%hd458517458534%_ (##car _%$%e458516458531%_))
                            (_%$%tl458518458536%_ (##cdr _%$%e458516458531%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl458518458536%_))
                            (let ((_%$%e458519458539%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl458518458536%_))))
                              (let ((_%$%hd458520458542%_
                                     (##car _%$%e458519458539%_))
                                    (_%$%tl458521458544%_
                                     (##cdr _%$%e458519458539%_)))
                                (let* ((_%ctx458561%_
                                        (let ()
                                          (##fast-call
                                           gxc#compile-syntax-local-e__0
                                           _%$%hd458520458542%_)))
                                       (_%code458563%_
                                        (##structure-ref
                                         _%ctx458561%_
                                         '11
                                         gx#module-context::t
                                         '#f))
                                       (__tmp461994
                                        (lambda ()
                                          (let ()
                                            (##fast-call
                                             gxc#compile-e__1
                                             _%self458509%_
                                             _%code458563%_)))))
                                  (##fast-call
                                   call-with-parameters__1
                                   __tmp461994
                                   gx#current-expander-context
                                   _%ctx458561%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g458512458526%_ _%$%g458513458529%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g458512458526%_ _%$%g458513458529%_))))))
        (declare (not safe))
        (_%$%g458511458567%_ _%stx458510%_))))
  (define gxc#fixed-entry-arity
    (lambda (_%id458334%_ _%rhs458335%_)
      (if (fxzero? (let () (declare (not safe)) (gx#current-expander-phi)))
          (if (let () (##fast-call gxc#mutable-binding? _%id458334%_))
              '#f
              (let _%recur458337%_ ((_%expr458339%_ _%rhs458335%_))
                (let* ((_%__stx461671461672%_ _%expr458339%_)
                       (_%$%g458343458378%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx461671461672%_)))))
                  (let ((_%__kont461673461674%_
                         (lambda (_%$%g458345458493%_)
                           (let ()
                             (declare (not safe))
                             (_%recur458337%_ _%$%g458345458493%_))))
                        (_%__kont461675461676%_
                         (lambda (_%$%g458355458436%_)
                           (length (let ((__tmp461995
                                          (lambda (_%$%g458456458459%_
                                                   _%$%g458457458461%_)
                                            (cons _%$%g458456458459%_
                                                  _%$%g458457458461%_))))
                                     (##fast-call
                                      foldr__0
                                      __tmp461995
                                      '()
                                      _%$%g458355458436%_)))))
                        (_%__kont461679461680%_ (lambda () '#f)))
                    (let* ((_%__match461728461729%_
                            (lambda (_%$%e458356458390%_
                                     _%$%hd458357458393%_
                                     _%$%tl458358458395%_
                                     _%$%e458359458398%_
                                     _%$%hd458360458401%_
                                     _%$%tl458361458403%_
                                     _%__splice461677461678%_
                                     _%$%target458362458406%_
                                     _%$%tl458364458408%_)
                              (letrec ((_%$%loop458365458411%_
                                        (lambda (_%$%hd458363458414%_
                                                 _%$%arg458369458416%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%hd458363458414%_))
                                              (let ((_%$%e458366458418%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%hd458363458414%_))))
                                                (let ((_%$%lp-tl458368458423%_
                                                       (##cdr _%$%e458366458418%_))
                                                      (_%$%lp-hd458367458421%_
                                                       (##car _%$%e458366458418%_)))
                                                  (let ((__tmp461996
                                                         (cons _%$%lp-hd458367458421%_
                                                               _%$%arg458369458416%_)))
                                                    (declare (not safe))
                                                    (_%$%loop458365458411%_
                                                     _%$%lp-tl458368458423%_
                                                     __tmp461996))))
                                              (let ((_%$%arg458370458426%_
                                                     (reverse _%$%arg458369458416%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl458361458403%_))
                                                    (let ((_%$%e458371458428%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl458361458403%_))))
                                                      (let ((_%$%tl458373458433%_
                                                             (##cdr _%$%e458371458428%_))
                                                            (_%$%hd458372458431%_
                                                             (##car _%$%e458371458428%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl458373458433%_))
                                                            (_%__kont461675461676%_
                                                             _%$%arg458370458426%_)
                                                            (_%__kont461679461680%_))))
                                                    (_%__kont461679461680%_)))))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%loop458365458411%_
                                   _%$%target458362458406%_
                                   '())))))
                           (_%__match461712461713%_
                            (lambda (_%$%e458356458390%_
                                     _%$%hd458357458393%_
                                     _%$%tl458358458395%_)
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#lambda
                                     _%$%hd458357458393%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl458358458395%_))
                                      (let ((_%$%e458359458398%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl458358458395%_))))
                                        (let ((_%$%tl458361458403%_
                                               (##cdr _%$%e458359458398%_))
                                              (_%$%hd458360458401%_
                                               (##car _%$%e458359458398%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair/null?
                                                 _%$%hd458360458401%_))
                                              (let ((_%__splice461677461678%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#syntax-split-splice->vector
                                                        _%$%hd458360458401%_
                                                        '0))))
                                                (let ((_%$%tl458364458408%_
                                                       (##vector-ref
                                                        _%__splice461677461678%_
                                                        '1))
                                                      (_%$%target458362458406%_
                                                       (##vector-ref
                                                        _%__splice461677461678%_
                                                        '0)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl458364458408%_))
                                                      (_%__match461728461729%_
                                                       _%$%e458356458390%_
                                                       _%$%hd458357458393%_
                                                       _%$%tl458358458395%_
                                                       _%$%e458359458398%_
                                                       _%$%hd458360458401%_
                                                       _%$%tl458361458403%_
                                                       _%__splice461677461678%_
                                                       _%$%target458362458406%_
                                                       _%$%tl458364458408%_)
                                                      (_%__kont461679461680%_))))
                                              (_%__kont461679461680%_))))
                                      (_%__kont461679461680%_))
                                  (_%__kont461679461680%_)))))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx461671461672%_))
                          (let ((_%$%e458346458469%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx461671461672%_))))
                            (let ((_%$%tl458348458474%_
                                   (##cdr _%$%e458346458469%_))
                                  (_%$%hd458347458472%_
                                   (##car _%$%e458346458469%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd458347458472%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#begin-annotation
                                         _%$%hd458347458472%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl458348458474%_))
                                          (let ((_%$%e458349458477%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl458348458474%_))))
                                            (let ((_%$%tl458351458482%_
                                                   (##cdr _%$%e458349458477%_))
                                                  (_%$%hd458350458480%_
                                                   (##car _%$%e458349458477%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl458351458482%_))
                                                  (let ((_%$%e458352458485%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl458351458482%_))))
                                                    (let ((_%$%tl458354458490%_
                                                           (##cdr _%$%e458352458485%_))
                                                          (_%$%hd458353458488%_
                                                           (##car _%$%e458352458485%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl458354458490%_))
                                                          (_%__kont461673461674%_
                                                           _%$%hd458353458488%_)
                                                          (_%__kont461679461680%_))))
                                                  (_%__kont461679461680%_))))
                                          (_%__kont461679461680%_))
                                      (_%__match461712461713%_
                                       _%$%e458346458469%_
                                       _%$%hd458347458472%_
                                       _%$%tl458348458474%_))
                                  (_%__kont461679461680%_))))
                          (_%__kont461679461680%_)))))))
          '#f)))
  (define gxc#generate-ssxi-define-values%
    (lambda (_%self458002%_ _%stx458003%_)
      (letrec* ((_%generate-type458005%_
                 (lambda (_%sym458278%_)
                   (let ((_%$e458280%_
                          (let ()
                            (##fast-call
                             gxc#optimizer-lookup-class
                             _%sym458278%_))))
                     (if _%$e458280%_
                         (let ((_%klass458283%_ _%$e458280%_))
                           (let ()
                             (declare (not safe))
                             (gxc#verbose
                              '"generate class decl"
                              _%sym458278%_))
                           (cons 'declare-class
                                 (cons _%sym458278%_
                                       (cons (let ((__method461954
                                                    (let ()
                                                      (##fast-call
                                                       method-ref
                                                       _%klass458283%_
                                                       'typedecl))))
                                               (if __method461954
                                                   (let ()
                                                     (declare (not safe))
                                                     (__method461954
                                                      _%klass458283%_))
                                                   (begin
                                                     (let ()
                                                       (declare (not safe))
                                                       (error '"Missing method"
                                                              _%klass458283%_
                                                              'typedecl))
                                                     '#!void)))
                                             '()))))
                         (let ((_%$e458285%_
                                (let ()
                                  (##fast-call
                                   gxc#optimizer-lookup-type
                                   _%sym458278%_))))
                           (if _%$e458285%_
                               (let ((_%type458288%_ _%$e458285%_))
                                 (let ()
                                   (declare (not safe))
                                   (gxc#verbose
                                    '"generate typedecl "
                                    _%sym458278%_
                                    '" "
                                    _%type458288%_))
                                 (if (##structure-instance-of?
                                      _%type458288%_
                                      'gxc#!class::t)
                                     (cons 'declare-type
                                           (cons _%sym458278%_
                                                 (cons (cons '@type
                                                             (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##fast-call
                              gxc#optimizer-lookup-class-name
                              _%type458288%_))
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (if (and (##structure-instance-of?
                                               _%type458288%_
                                               'gxc#!kw-lambda::t)
                                              (let ((__tmp461997
                                                     (##unchecked-structure-ref
                                                      _%type458288%_
                                                      '4
                                                      '#f
                                                      '#f)))
                                                (##fast-call
                                                 gxc#gensym-reference?
                                                 __tmp461997)))
                                         '(begin)
                                         (let ((_%$e458327%_
                                                (if (##structure-instance-of?
                                                     _%type458288%_
                                                     'gxc#!forall::t)
                                                    (let* ((_%h458301%_
                                                            (let ()
                                                              (##fast-call
                                                               gxc#optimizer-case-dispatch)))
                                                           (_%key458304%_
                                                            _%sym458278%_)
                                                           (_%key458325%_
                                                            (let ((_%owner458317%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%h458301%_)
                          (_%candidate458319%_ _%key458304%_))
                      _%candidate458319%_)))
              (##fast-call __hash-get _%h458301%_ _%key458325%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#f)))
                                           (if _%$e458327%_
                                               (let ((_%dispatch458330%_
                                                      _%$e458327%_))
                                                 (cons 'begin
                                                       (cons (cons 'declare-type
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%sym458278%_
                                 (cons (let ((__method461952
                                              (let ()
                                                (##fast-call
                                                 method-ref
                                                 _%type458288%_
                                                 'typedecl))))
                                         (if __method461952
                                             (let ()
                                               (declare (not safe))
                                               (__method461952 _%type458288%_))
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (error '"Missing method"
                                                        _%type458288%_
                                                        'typedecl))
                                               '#!void)))
                                       '())))
                     (cons (cons 'declare-case-dispatch
                                 (cons _%sym458278%_
                                       (cons (let ((__method461953
                                                    (let ()
                                                      (##fast-call
                                                       method-ref
                                                       _%dispatch458330%_
                                                       'typedecl))))
                                               (if __method461953
                                                   (let ()
                                                     (declare (not safe))
                                                     (__method461953
                                                      _%dispatch458330%_))
                                                   (begin
                                                     (let ()
                                                       (declare (not safe))
                                                       (error '"Missing method"
                                                              _%dispatch458330%_
                                                              'typedecl))
                                                     '#!void)))
                                             '())))
                           '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (cons 'declare-type
                                                     (cons _%sym458278%_
                                                           (cons (let ((__method461951
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (let ()
                                  (##fast-call
                                   method-ref
                                   _%type458288%_
                                   'typedecl))))
                           (if __method461951
                               (let ()
                                 (declare (not safe))
                                 (__method461951 _%type458288%_))
                               (begin
                                 (let ()
                                   (declare (not safe))
                                   (error '"Missing method"
                                          _%type458288%_
                                          'typedecl))
                                 '#!void)))
                         '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               '(begin)))))))
                (_%generate-e__461224461225%_
                 (lambda (_%id458185%_ _%rhs458186%_)
                   (let* ((_%sym458188%_
                           (if (let ()
                                 (##fast-call gx#identifier? _%id458185%_))
                               (let ()
                                 (##fast-call
                                  gxc#identifier-symbol
                                  _%id458185%_))
                               '#f))
                          (_%type458190%_
                           (let ()
                             (declare (not safe))
                             (_%generate-type458005%_ _%sym458188%_)))
                          (_%type458248%_
                           (let ((_%$e458192%_
                                  (if _%rhs458186%_
                                      (if (eq? (##car _%type458190%_)
                                               'declare-type)
                                          (gxc#fixed-entry-arity
                                           _%id458185%_
                                           _%rhs458186%_)
                                          '#f)
                                      '#f)))
                             (if _%$e458192%_
                                 (let ((_%arity458195%_ _%$e458192%_))
                                   (let* ((_%h458207%_
                                           (##structure-ref
                                            (let ()
                                              (declare (not safe))
                                              (gxc#current-compile-optimizer-info))
                                            '8
                                            gxc#optimizer-info::t
                                            '#f))
                                          (_%key458210%_ _%sym458188%_)
                                          (_%value458213%_ _%arity458195%_)
                                          (_%key458235%_
                                           (let ((_%owner458227%_ _%h458207%_)
                                                 (_%candidate458229%_
                                                  _%key458210%_))
                                             _%candidate458229%_))
                                          (_%value458245%_
                                           (let ((_%owner458237%_ _%h458207%_)
                                                 (_%candidate458239%_
                                                  _%value458213%_))
                                             _%candidate458239%_)))
                                     (##fast-call
                                      __hash-put!
                                      _%h458207%_
                                      _%key458235%_
                                      _%value458245%_))
                                   (append _%type458190%_
                                           (cons _%arity458195%_ '())))
                                 _%type458190%_)))
                          (_%proofs458265%_
                           (let* ((_%rules458250%_
                                   (##structure-ref
                                    (let ()
                                      (declare (not safe))
                                      (gxc#current-compile-optimizer-info))
                                    '9
                                    gxc#optimizer-info::t
                                    '#f))
                                  (_%name458253%_ _%sym458188%_)
                                  (_%rules458257%_ _%rules458250%_))
                             (##fast-call
                              gxc#__binding-proof-declarations
                              _%rules458257%_
                              _%name458253%_))))
                     (if (null? _%proofs458265%_)
                         _%type458248%_
                         (cons 'begin
                               (cons _%type458248%_ _%proofs458265%_))))))
                (_%generate-e__0__461226461227%_
                 (lambda (_%id458271%_)
                   (let ((_%rhs458273%_ '#f))
                     (declare (not safe))
                     (_%generate-e__461224461225%_
                      _%id458271%_
                      _%rhs458273%_))))
                (_%generate-e458006%_
                 (lambda (_g461998_ #!optional (_g461999_ '#!missing-argument))
                   (cond ((##eq? _g461999_ '#!missing-argument)
                          ((lambda (_%id458271%_)
                             (let ()
                               (declare (not safe))
                               (_%generate-e__0__461226461227%_ _%id458271%_)))
                           _g461998_))
                         (else
                          ((lambda (_%id458275%_ _%rhs458276%_)
                             (let ()
                               (declare (not safe))
                               (_%generate-e__461224461225%_
                                _%id458275%_
                                _%rhs458276%_)))
                           _g461998_
                           _g461999_))))))
        (let* ((_%__stx461731461732%_ _%stx458003%_)
               (_%$%g458011458050%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx461731461732%_)))))
          (let ((_%__kont461733461734%_
                 (lambda (_%$%g458013458164%_ _%$%g458014458165%_)
                   (let ()
                     (declare (not safe))
                     (_%generate-e__461224461225%_
                      _%$%g458014458165%_
                      _%$%g458013458164%_))))
                (_%__kont461735461736%_
                 (lambda (_%$%g458027458101%_)
                   (let ((_%types458125%_
                          (map _%generate-e458006%_
                               (let ((__tmp462000
                                      (lambda (_%$%g458117458120%_
                                               _%$%g458118458122%_)
                                        (cons _%$%g458117458120%_
                                              _%$%g458118458122%_))))
                                 (##fast-call
                                  foldr__0
                                  __tmp462000
                                  '()
                                  _%$%g458027458101%_)))))
                     (cons 'begin _%types458125%_)))))
            (let* ((_%__match461786461787%_
                    (lambda (_%$%e458028458055%_
                             _%$%hd458029458058%_
                             _%$%tl458030458060%_
                             _%$%e458031458063%_
                             _%$%hd458032458066%_
                             _%$%tl458033458068%_
                             _%__splice461737461738%_
                             _%$%target458034458071%_
                             _%$%tl458036458073%_)
                      (letrec ((_%$%loop458037458076%_
                                (lambda (_%$%hd458035458079%_
                                         _%$%id458041458081%_)
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%hd458035458079%_))
                                      (let ((_%$%e458038458083%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%hd458035458079%_))))
                                        (let ((_%$%lp-tl458040458088%_
                                               (##cdr _%$%e458038458083%_))
                                              (_%$%lp-hd458039458086%_
                                               (##car _%$%e458038458083%_)))
                                          (let ((__tmp462001
                                                 (cons _%$%lp-hd458039458086%_
                                                       _%$%id458041458081%_)))
                                            (declare (not safe))
                                            (_%$%loop458037458076%_
                                             _%$%lp-tl458040458088%_
                                             __tmp462001))))
                                      (let ((_%$%id458042458091%_
                                             (reverse _%$%id458041458081%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl458033458068%_))
                                            (let ((_%$%e458043458093%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl458033458068%_))))
                                              (let ((_%$%tl458045458098%_
                                                     (##cdr _%$%e458043458093%_))
                                                    (_%$%hd458044458096%_
                                                     (##car _%$%e458043458093%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl458045458098%_))
                                                    (_%__kont461735461736%_
                                                     _%$%id458042458091%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g458011458050%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g458011458050%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop458037458076%_
                           _%$%target458034458071%_
                           '())))))
                   (_%__match461778461779%_
                    (lambda (_%$%e458028458055%_
                             _%$%hd458029458058%_
                             _%$%tl458030458060%_
                             _%$%e458031458063%_
                             _%$%hd458032458066%_
                             _%$%tl458033458068%_)
                      (if (let ()
                            (##fast-call
                             gx#stx-pair/null?
                             _%$%hd458032458066%_))
                          (let ((_%__splice461737461738%_
                                 (let ()
                                   (##fast-call
                                    gx#syntax-split-splice->vector
                                    _%$%hd458032458066%_
                                    '0))))
                            (let ((_%$%tl458036458073%_
                                   (##vector-ref _%__splice461737461738%_ '1))
                                  (_%$%target458034458071%_
                                   (##vector-ref _%__splice461737461738%_ '0)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl458036458073%_))
                                  (_%__match461786461787%_
                                   _%$%e458028458055%_
                                   _%$%hd458029458058%_
                                   _%$%tl458030458060%_
                                   _%$%e458031458063%_
                                   _%$%hd458032458066%_
                                   _%$%tl458033458068%_
                                   _%__splice461737461738%_
                                   _%$%target458034458071%_
                                   _%$%tl458036458073%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g458011458050%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g458011458050%_))))))
              (if (let () (##fast-call gx#stx-pair? _%__stx461731461732%_))
                  (let ((_%$%e458015458132%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx461731461732%_))))
                    (let ((_%$%tl458017458137%_ (##cdr _%$%e458015458132%_))
                          (_%$%hd458016458135%_ (##car _%$%e458015458132%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl458017458137%_))
                          (let ((_%$%e458018458140%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl458017458137%_))))
                            (let ((_%$%tl458020458145%_
                                   (##cdr _%$%e458018458140%_))
                                  (_%$%hd458019458143%_
                                   (##car _%$%e458018458140%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd458019458143%_))
                                  (let ((_%$%e458021458148%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd458019458143%_))))
                                    (let ((_%$%tl458023458153%_
                                           (##cdr _%$%e458021458148%_))
                                          (_%$%hd458022458151%_
                                           (##car _%$%e458021458148%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl458023458153%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl458020458145%_))
                                              (let ((_%$%e458024458156%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl458020458145%_))))
                                                (let ((_%$%tl458026458161%_
                                                       (##cdr _%$%e458024458156%_))
                                                      (_%$%hd458025458159%_
                                                       (##car _%$%e458024458156%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl458026458161%_))
                                                      (_%__kont461733461734%_
                                                       _%$%hd458025458159%_
                                                       _%$%hd458022458151%_)
                                                      (_%__match461778461779%_
                                                       _%$%e458015458132%_
                                                       _%$%hd458016458135%_
                                                       _%$%tl458017458137%_
                                                       _%$%e458018458140%_
                                                       _%$%hd458019458143%_
                                                       _%$%tl458020458145%_))))
                                              (_%__match461778461779%_
                                               _%$%e458015458132%_
                                               _%$%hd458016458135%_
                                               _%$%tl458017458137%_
                                               _%$%e458018458140%_
                                               _%$%hd458019458143%_
                                               _%$%tl458020458145%_))
                                          (_%__match461778461779%_
                                           _%$%e458015458132%_
                                           _%$%hd458016458135%_
                                           _%$%tl458017458137%_
                                           _%$%e458018458140%_
                                           _%$%hd458019458143%_
                                           _%$%tl458020458145%_))))
                                  (_%__match461778461779%_
                                   _%$%e458015458132%_
                                   _%$%hd458016458135%_
                                   _%$%tl458017458137%_
                                   _%$%e458018458140%_
                                   _%$%hd458019458143%_
                                   _%$%tl458020458145%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g458011458050%_)))))
                  (let () (declare (not safe)) (_%$%g458011458050%_)))))))))
  (define gxc#::method-declarations::t
    (let ((__tmp462003 (list gxc#::void::t))
          (__tmp462002 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::method-declarations::t
       '::method-declarations
       __tmp462003
       '(emit)
       __tmp462002
       '#f)))
  (define gxc#::method-declarations?
    (let () (##fast-call __make-class-predicate gxc#::method-declarations::t)))
  (define gxc#::method-declarations-emit
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::method-declarations::t
       'emit)))
  (define gxc#::method-declarations-unchecked-emit-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::method-declarations::t
       'emit)))
  (define gxc#&::method-declarations-emit
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::method-declarations::t
       'emit)))
  (define gxc#&::method-declarations-unchecked-emit-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::method-declarations::t
       'emit)))
  (define gxc#__make-::method-declarations__%
    (lambda (_%@@keywords457963%_ _%$%emit457960457964%_)
      (let* ((_%emit457967%_
              (if (eq? _%$%emit457960457964%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'emit:))
                  _%$%emit457960457964%_))
             (_%emit457977%_ _%emit457967%_))
        (##structure gxc#::method-declarations::t _%emit457977%_))))
  (define gxc#__make-::method-declarations__@
    (letrec ((_g462005_
              (lambda (_g462006_
                       #!optional
                       (_g462008_ '#!missing-argument)
                       #!rest
                       _g462007_)
                (if (##vector? _g462006_)
                    (let _g462009_ ((_g462011_ _g462008_) (_g462012_ #f))
                      (cond ((##not (##pair? _g462011_))
                             (##apply gxc#__make-::method-declarations__%
                                      #f
                                      absent-value
                                      _g462008_))
                            ((##keyword? (##car _g462011_))
                             (let _g462010_ ((_g462011_ _g462011_)
                                             (_g462004_ absent-value))
                               (if (##pair? _g462011_)
                                   (let ((_g462013_ (##car _g462011_))
                                         (_g462014_ (##cdr _g462011_)))
                                     (cond ((##not (##pair? _g462014_))
                                            (##apply keyword-dispatch
                                                     _g462006_
                                                     _g462005_
                                                     _g462008_))
                                           ((and (##eq? _g462013_ 'emit:)
                                                 (##eq? _g462004_
                                                        absent-value))
                                            (_g462010_
                                             (##cdr _g462014_)
                                             (##car _g462014_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g462006_
                                                     _g462005_
                                                     _g462008_))))
                                   (if _g462012_
                                       (begin
                                         (##set-cdr! _g462012_ '())
                                         (##apply gxc#__make-::method-declarations__%
                                                  #f
                                                  _g462004_
                                                  _g462008_))
                                       (gxc#__make-::method-declarations__%
                                        #f
                                        _g462004_)))))
                            ((or (##eq? (##car _g462011_) '#!key)
                                 (##eq? (##car _g462011_) '#!rest))
                             (##apply keyword-dispatch
                                      _g462006_
                                      _g462005_
                                      _g462008_))
                            (else (_g462009_ (##cdr _g462011_) _g462011_))))
                    (##apply gxc#__make-::method-declarations__%
                             _g462006_
                             (symbolic-table-ref _g462006_ 'emit: absent-value)
                             (if (##eq? _g462008_ '#!missing-argument)
                                 _g462007_
                                 (##cons _g462008_ _g462007_)))))))
      _g462005_))
  (define gxc#__make-::method-declarations
    (lambda _%$%args457961457999%_
      (gxc#__make-::method-declarations__@ '#(emit:) _%$%args457961457999%_)))
  (define gxc#make-::method-declarations__%
    (lambda (_%@@keywords457917%_ _%$%emit457914457918%_)
      (let* ((_%emit457921%_
              (if (eq? _%$%emit457914457918%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'emit:))
                  _%$%emit457914457918%_))
             (_%emit457934%_
              (let ((_%val457931%_ _%emit457921%_))
                (if (procedure? _%val457931%_)
                    _%val457931%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val457931%_))
                      '#!void)))))
        (gxc#__make-::method-declarations__% '#f _%emit457934%_))))
  (define gxc#make-::method-declarations__@
    (letrec ((_g462016_
              (lambda (_g462017_
                       #!optional
                       (_g462019_ '#!missing-argument)
                       #!rest
                       _g462018_)
                (if (##vector? _g462017_)
                    (let _g462020_ ((_g462022_ _g462019_) (_g462023_ #f))
                      (cond ((##not (##pair? _g462022_))
                             (##apply gxc#make-::method-declarations__%
                                      #f
                                      absent-value
                                      _g462019_))
                            ((##keyword? (##car _g462022_))
                             (let _g462021_ ((_g462022_ _g462022_)
                                             (_g462015_ absent-value))
                               (if (##pair? _g462022_)
                                   (let ((_g462024_ (##car _g462022_))
                                         (_g462025_ (##cdr _g462022_)))
                                     (cond ((##not (##pair? _g462025_))
                                            (##apply keyword-dispatch
                                                     _g462017_
                                                     _g462016_
                                                     _g462019_))
                                           ((and (##eq? _g462024_ 'emit:)
                                                 (##eq? _g462015_
                                                        absent-value))
                                            (_g462021_
                                             (##cdr _g462025_)
                                             (##car _g462025_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g462017_
                                                     _g462016_
                                                     _g462019_))))
                                   (if _g462023_
                                       (begin
                                         (##set-cdr! _g462023_ '())
                                         (##apply gxc#make-::method-declarations__%
                                                  #f
                                                  _g462015_
                                                  _g462019_))
                                       (gxc#make-::method-declarations__%
                                        #f
                                        _g462015_)))))
                            ((or (##eq? (##car _g462022_) '#!key)
                                 (##eq? (##car _g462022_) '#!rest))
                             (##apply keyword-dispatch
                                      _g462017_
                                      _g462016_
                                      _g462019_))
                            (else (_g462020_ (##cdr _g462022_) _g462022_))))
                    (##apply gxc#make-::method-declarations__%
                             _g462017_
                             (symbolic-table-ref _g462017_ 'emit: absent-value)
                             (if (##eq? _g462019_ '#!missing-argument)
                                 _g462018_
                                 (##cons _g462019_ _g462018_)))))))
      _g462016_))
  (define gxc#make-::method-declarations
    (lambda _%$%args457915457956%_
      (gxc#make-::method-declarations__@ '#(emit:) _%$%args457915457956%_)))
  (define gxc#__::method-declarations-emit-set!
    (lambda (_%$obj457888%_ _%emit457889%_)
      (let* ((_%$obj457898%_ _%$obj457888%_) (_%emit457903%_ _%emit457889%_))
        (##unchecked-structure-set!
         _%$obj457898%_
         _%emit457903%_
         '1
         '#f
         '#f))))
  (define gxc#::method-declarations-emit-set!
    (lambda (_%$obj457855%_ _%emit457857%_)
      (let* ((_%$obj457870%_
              (let ((_%val457867%_ _%$obj457855%_))
                (if (##structure-direct-instance-of?
                     _%val457867%_
                     'gxc#::method-declarations::t)
                    _%val457867%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize
                         'contract:
                         '(::method-declarations? val)
                         'value:
                         _%val457867%_))
                      '#!void))))
             (_%emit457878%_
              (let ((_%val457875%_ _%emit457857%_))
                (if (procedure? _%val457875%_)
                    _%val457875%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val457875%_))
                      '#!void)))))
        (gxc#__::method-declarations-emit-set!
         _%$obj457870%_
         _%emit457878%_))))
  (define gxc#::method-declarations-bind-methods!
    (let ((__tmp462026
           (lambda ()
             (force gxc#::void-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::method-declarations::t
                '%#begin
                gxc#apply-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::method-declarations::t
                '%#begin-syntax
                gxc#apply-begin-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::method-declarations::t
                '%#begin-annotation
                gxc#apply-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::method-declarations::t
                '%#module
                gxc#apply-module%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::method-declarations::t
                '%#call
                gxc#collect-method-declaration%))
             (let ()
               (##fast-call __seal-class! gxc#::method-declarations::t)))))
      (##fast-call make-atomic-promise __tmp462026)))
  (define gxc#__collect-method-declarations__%
    (lambda (_%@@keywords457796%_ _%$%emit457793457797%_ _%stx457798%_)
      (let* ((_%emit457800%_
              (if (eq? _%$%emit457793457797%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'emit:))
                  _%$%emit457793457797%_))
             (_%emit457810%_ _%emit457800%_))
        (force gxc#::method-declarations-bind-methods!)
        (let* ((_%self457836%_
                (let* ((_%emit457822%_ _%emit457810%_)
                       (_%emit457829%_
                        (let ((_%val457826%_ _%emit457822%_)) _%val457826%_)))
                  (gxc#__make-::method-declarations__% '#f _%emit457829%_)))
               (__tmp462027
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self457836%_
                     _%stx457798%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp462027
           gxc#current-compile-method
           _%self457836%_)))))
  (define gxc#__collect-method-declarations__@
    (letrec ((_g462029_
              (lambda (_g462030_
                       #!optional
                       (_g462032_ '#!missing-argument)
                       #!rest
                       _g462031_)
                (if (##vector? _g462030_)
                    (let _g462033_ ((_g462035_ _g462032_) (_g462036_ #f))
                      (cond ((##not (##pair? _g462035_))
                             (##apply gxc#__collect-method-declarations__%
                                      #f
                                      absent-value
                                      _g462032_))
                            ((##keyword? (##car _g462035_))
                             (let _g462034_ ((_g462035_ _g462035_)
                                             (_g462028_ absent-value))
                               (if (##pair? _g462035_)
                                   (let ((_g462037_ (##car _g462035_))
                                         (_g462038_ (##cdr _g462035_)))
                                     (cond ((##not (##pair? _g462038_))
                                            (##apply keyword-dispatch
                                                     _g462030_
                                                     _g462029_
                                                     _g462032_))
                                           ((and (##eq? _g462037_ 'emit:)
                                                 (##eq? _g462028_
                                                        absent-value))
                                            (_g462034_
                                             (##cdr _g462038_)
                                             (##car _g462038_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g462030_
                                                     _g462029_
                                                     _g462032_))))
                                   (if _g462036_
                                       (begin
                                         (##set-cdr! _g462036_ '())
                                         (##apply gxc#__collect-method-declarations__%
                                                  #f
                                                  _g462028_
                                                  _g462032_))
                                       (gxc#__collect-method-declarations__%
                                        #f
                                        _g462028_)))))
                            ((or (##eq? (##car _g462035_) '#!key)
                                 (##eq? (##car _g462035_) '#!rest))
                             (##apply keyword-dispatch
                                      _g462030_
                                      _g462029_
                                      _g462032_))
                            (else (_g462033_ (##cdr _g462035_) _g462035_))))
                    (##apply gxc#__collect-method-declarations__%
                             _g462030_
                             (symbolic-table-ref _g462030_ 'emit: absent-value)
                             (if (##eq? _g462032_ '#!missing-argument)
                                 _g462031_
                                 (##cons _g462032_ _g462031_)))))))
      _g462029_))
  (define gxc#__collect-method-declarations
    (lambda _%$%args457794457851%_
      (gxc#__collect-method-declarations__@ '#(emit:) _%$%args457794457851%_)))
  (define gxc#collect-method-declarations__%
    (lambda (_%@@keywords457749%_ _%$%emit457746457750%_ _%stx457751%_)
      (let* ((_%emit457754%_
              (if (eq? _%$%emit457746457750%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'emit:))
                  _%$%emit457746457750%_))
             (_%emit457767%_
              (let ((_%val457764%_ _%emit457754%_))
                (if (procedure? _%val457764%_)
                    _%val457764%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize.ss\"@435.55-435.59"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val457764%_))
                      '#!void)))))
        (gxc#__collect-method-declarations__%
         '#f
         _%emit457767%_
         _%stx457751%_))))
  (define gxc#collect-method-declarations__@
    (letrec ((_g462040_
              (lambda (_g462041_
                       #!optional
                       (_g462043_ '#!missing-argument)
                       #!rest
                       _g462042_)
                (if (##vector? _g462041_)
                    (let _g462044_ ((_g462046_ _g462043_) (_g462047_ #f))
                      (cond ((##not (##pair? _g462046_))
                             (##apply gxc#collect-method-declarations__%
                                      #f
                                      absent-value
                                      _g462043_))
                            ((##keyword? (##car _g462046_))
                             (let _g462045_ ((_g462046_ _g462046_)
                                             (_g462039_ absent-value))
                               (if (##pair? _g462046_)
                                   (let ((_g462048_ (##car _g462046_))
                                         (_g462049_ (##cdr _g462046_)))
                                     (cond ((##not (##pair? _g462049_))
                                            (##apply keyword-dispatch
                                                     _g462041_
                                                     _g462040_
                                                     _g462043_))
                                           ((and (##eq? _g462048_ 'emit:)
                                                 (##eq? _g462039_
                                                        absent-value))
                                            (_g462045_
                                             (##cdr _g462049_)
                                             (##car _g462049_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g462041_
                                                     _g462040_
                                                     _g462043_))))
                                   (if _g462047_
                                       (begin
                                         (##set-cdr! _g462047_ '())
                                         (##apply gxc#collect-method-declarations__%
                                                  #f
                                                  _g462039_
                                                  _g462043_))
                                       (gxc#collect-method-declarations__%
                                        #f
                                        _g462039_)))))
                            ((or (##eq? (##car _g462046_) '#!key)
                                 (##eq? (##car _g462046_) '#!rest))
                             (##apply keyword-dispatch
                                      _g462041_
                                      _g462040_
                                      _g462043_))
                            (else (_g462044_ (##cdr _g462046_) _g462046_))))
                    (##apply gxc#collect-method-declarations__%
                             _g462041_
                             (symbolic-table-ref _g462041_ 'emit: absent-value)
                             (if (##eq? _g462043_ '#!missing-argument)
                                 _g462042_
                                 (##cons _g462043_ _g462042_)))))))
      _g462040_))
  (define gxc#collect-method-declarations
    (lambda _%$%args457747457789%_
      (gxc#collect-method-declarations__@ '#(emit:) _%$%args457747457789%_)))
  (define gxc#__collect-method-declaration%
    (lambda (_%self457718%_ _%stx457719%_)
      (let* ((_%self457728%_ _%self457718%_)
             (_%$%decl457739457741%_
              (let () (##fast-call gxc#method-declaration _%stx457719%_))))
        (if _%$%decl457739457741%_
            (let* ((_%decl457743%_ _%$%decl457739457741%_)
                   (__tmp462050
                    (##unchecked-structure-ref _%self457728%_ '1 '#f '#f)))
              (declare (not safe))
              (__tmp462050 _%decl457743%_))
            '#f))))
  (define gxc#collect-method-declaration%
    (lambda (_%self457696%_ _%stx457697%_)
      (let ((_%self457706%_ _%self457696%_))
        (gxc#__collect-method-declaration% _%self457706%_ _%stx457697%_))))
  (define gxc#generate-ssxi-begin-annotation%
    (lambda (_%self457394%_ _%stx457395%_)
      (let* ((_%__stx461789461790%_ _%stx457395%_)
             (_%$%g457399457463%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx461789461790%_)))))
        (let ((_%__kont461791461792%_
               (lambda (_%$%g457401457658%_
                        _%$%g457402457659%_
                        _%$%g457403457660%_)
                 (let* ((_%rule457683%_
                         (let ()
                           (##fast-call
                            gxc#procedure-specializer-rule
                            _%$%g457403457660%_
                            _%$%g457402457659%_
                            _%$%g457401457658%_)))
                        (_%binding457685%_
                         (let ()
                           (##fast-call
                            gxc#compile-resolve-identifier
                            _%$%g457401457658%_)))
                        (_%signature457690%_
                         (let ((__tmp462051
                                (##structure-ref
                                 _%binding457685%_
                                 '5
                                 gx#runtime-binding::t
                                 '#f)))
                           (##fast-call
                            gxc#optimizer-meta-type-expression
                            _%stx457395%_
                            __tmp462051))))
                   (cons 'begin
                         (cons (cons 'declare-type
                                     (cons (let ()
                                             (##fast-call
                                              gxc#identifier-symbol
                                              _%$%g457401457658%_))
                                           (cons (cons '@type
                                                       (cons _%signature457690%_
                                                             '()))
                                                 '())))
                               (cons (cons 'declare-inference-rule
                                           (cons (list-ref _%rule457683%_ '3)
                                                 (cons _%rule457683%_ '())))
                                     '()))))))
              (_%__kont461793461794%_
               (lambda (_%$%g457425457569%_ _%$%g457426457570%_)
                 (let* ((_%id457592%_
                         (let ()
                           (##fast-call
                            gxc#identifier-symbol
                            _%$%g457426457570%_)))
                        (_%type457594%_
                         (let ()
                           (##fast-call
                            gxc#optimizer-lookup-type
                            _%id457592%_))))
                   (cons 'declare-inline-rule!
                         (cons _%id457592%_
                               (cons (##structure-ref
                                      _%type457594%_
                                      '6
                                      gxc#!lambda::t
                                      '#f)
                                     '()))))))
              (_%__kont461795461796%_
               (lambda (_%$%g457448457492%_ _%$%g457449457493%_) '(begin))))
          (let* ((_%__match461920461921%_
                  (lambda (_%$%e457450457468%_
                           _%$%hd457451457471%_
                           _%$%tl457452457473%_
                           _%$%e457453457476%_
                           _%$%hd457454457479%_
                           _%$%tl457455457481%_
                           _%$%e457456457484%_
                           _%$%hd457457457487%_
                           _%$%tl457458457489%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl457458457489%_))
                        (_%__kont461795461796%_
                         _%$%hd457457457487%_
                         _%$%hd457454457479%_)
                        (let () (declare (not safe)) (_%$%g457399457463%_)))))
                 (_%__match461914461915%_
                  (lambda (_%$%e457450457468%_
                           _%$%hd457451457471%_
                           _%$%tl457452457473%_
                           _%$%e457453457476%_
                           _%$%hd457454457479%_
                           _%$%tl457455457481%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl457455457481%_))
                        (let ((_%$%e457456457484%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl457455457481%_))))
                          (let ((_%$%tl457458457489%_
                                 (##cdr _%$%e457456457484%_))
                                (_%$%hd457457457487%_
                                 (##car _%$%e457456457484%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl457458457489%_))
                                (_%__kont461795461796%_
                                 _%$%hd457457457487%_
                                 _%$%hd457454457479%_)
                                (let ()
                                  (declare (not safe))
                                  (_%$%g457399457463%_)))))
                        (let () (declare (not safe)) (_%$%g457399457463%_)))))
                 (_%__match461866461867%_
                  (lambda (_%$%e457427457513%_
                           _%$%hd457428457516%_
                           _%$%tl457429457518%_
                           _%$%e457430457521%_
                           _%$%hd457431457524%_
                           _%$%tl457432457526%_
                           _%$%e457433457529%_
                           _%$%hd457434457532%_
                           _%$%tl457435457534%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '@inline
                           _%$%hd457434457532%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl457435457534%_))
                            (let ((_%$%e457436457537%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl457435457534%_))))
                              (let ((_%$%tl457438457542%_
                                     (##cdr _%$%e457436457537%_))
                                    (_%$%hd457437457540%_
                                     (##car _%$%e457436457537%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl457438457542%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl457432457526%_))
                                        (let ((_%$%e457439457545%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl457432457526%_))))
                                          (let ((_%$%tl457441457550%_
                                                 (##cdr _%$%e457439457545%_))
                                                (_%$%hd457440457548%_
                                                 (##car _%$%e457439457545%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd457440457548%_))
                                                (let ((_%$%e457442457553%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd457440457548%_))))
                                                  (let ((_%$%tl457444457558%_
                                                         (##cdr _%$%e457442457553%_))
                                                        (_%$%hd457443457556%_
                                                         (##car _%$%e457442457553%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd457443457556%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#quote
                                                               _%$%hd457443457556%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl457444457558%_))
                        (let ((_%$%e457445457561%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl457444457558%_))))
                          (let ((_%$%tl457447457566%_
                                 (##cdr _%$%e457445457561%_))
                                (_%$%hd457446457564%_
                                 (##car _%$%e457445457561%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl457447457566%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl457441457550%_))
                                    (_%__kont461793461794%_
                                     _%$%hd457446457564%_
                                     _%$%hd457437457540%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g457399457463%_)))
                                (_%__match461920461921%_
                                 _%$%e457427457513%_
                                 _%$%hd457428457516%_
                                 _%$%tl457429457518%_
                                 _%$%e457430457521%_
                                 _%$%hd457431457524%_
                                 _%$%tl457432457526%_
                                 _%$%e457439457545%_
                                 _%$%hd457440457548%_
                                 _%$%tl457441457550%_))))
                        (_%__match461920461921%_
                         _%$%e457427457513%_
                         _%$%hd457428457516%_
                         _%$%tl457429457518%_
                         _%$%e457430457521%_
                         _%$%hd457431457524%_
                         _%$%tl457432457526%_
                         _%$%e457439457545%_
                         _%$%hd457440457548%_
                         _%$%tl457441457550%_))
                    (_%__match461920461921%_
                     _%$%e457427457513%_
                     _%$%hd457428457516%_
                     _%$%tl457429457518%_
                     _%$%e457430457521%_
                     _%$%hd457431457524%_
                     _%$%tl457432457526%_
                     _%$%e457439457545%_
                     _%$%hd457440457548%_
                     _%$%tl457441457550%_))
                (_%__match461920461921%_
                 _%$%e457427457513%_
                 _%$%hd457428457516%_
                 _%$%tl457429457518%_
                 _%$%e457430457521%_
                 _%$%hd457431457524%_
                 _%$%tl457432457526%_
                 _%$%e457439457545%_
                 _%$%hd457440457548%_
                 _%$%tl457441457550%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match461920461921%_
                                                 _%$%e457427457513%_
                                                 _%$%hd457428457516%_
                                                 _%$%tl457429457518%_
                                                 _%$%e457430457521%_
                                                 _%$%hd457431457524%_
                                                 _%$%tl457432457526%_
                                                 _%$%e457439457545%_
                                                 _%$%hd457440457548%_
                                                 _%$%tl457441457550%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g457399457463%_)))
                                    (_%__match461914461915%_
                                     _%$%e457427457513%_
                                     _%$%hd457428457516%_
                                     _%$%tl457429457518%_
                                     _%$%e457430457521%_
                                     _%$%hd457431457524%_
                                     _%$%tl457432457526%_))))
                            (_%__match461914461915%_
                             _%$%e457427457513%_
                             _%$%hd457428457516%_
                             _%$%tl457429457518%_
                             _%$%e457430457521%_
                             _%$%hd457431457524%_
                             _%$%tl457432457526%_))
                        (_%__match461914461915%_
                         _%$%e457427457513%_
                         _%$%hd457428457516%_
                         _%$%tl457429457518%_
                         _%$%e457430457521%_
                         _%$%hd457431457524%_
                         _%$%tl457432457526%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx461789461790%_))
                (let ((_%$%e457404457602%_
                       (let () (##fast-call gx#stx-e _%__stx461789461790%_))))
                  (let ((_%$%tl457406457607%_ (##cdr _%$%e457404457602%_))
                        (_%$%hd457405457605%_ (##car _%$%e457404457602%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl457406457607%_))
                        (let ((_%$%e457407457610%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl457406457607%_))))
                          (let ((_%$%tl457409457615%_
                                 (##cdr _%$%e457407457610%_))
                                (_%$%hd457408457613%_
                                 (##car _%$%e457407457610%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd457408457613%_))
                                (let ((_%$%e457410457618%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd457408457613%_))))
                                  (let ((_%$%tl457412457623%_
                                         (##cdr _%$%e457410457618%_))
                                        (_%$%hd457411457621%_
                                         (##car _%$%e457410457618%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd457411457621%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@procedure-specializer
                                               _%$%hd457411457621%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl457412457623%_))
                                                (let ((_%$%e457413457626%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl457412457623%_))))
                                                  (let ((_%$%tl457415457631%_
                                                         (##cdr _%$%e457413457626%_))
                                                        (_%$%hd457414457629%_
                                                         (##car _%$%e457413457626%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl457415457631%_))
                                                        (let ((_%$%e457416457634%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl457415457631%_))))
                  (let ((_%$%tl457418457639%_ (##cdr _%$%e457416457634%_))
                        (_%$%hd457417457637%_ (##car _%$%e457416457634%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl457418457639%_))
                        (let ((_%$%e457419457642%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl457418457639%_))))
                          (let ((_%$%tl457421457647%_
                                 (##cdr _%$%e457419457642%_))
                                (_%$%hd457420457645%_
                                 (##car _%$%e457419457642%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl457421457647%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl457409457615%_))
                                    (let ((_%$%e457422457650%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl457409457615%_))))
                                      (let ((_%$%tl457424457655%_
                                             (##cdr _%$%e457422457650%_))
                                            (_%$%hd457423457653%_
                                             (##car _%$%e457422457650%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl457424457655%_))
                                            (_%__kont461791461792%_
                                             _%$%hd457420457645%_
                                             _%$%hd457417457637%_
                                             _%$%hd457414457629%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g457399457463%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g457399457463%_)))
                                (_%__match461914461915%_
                                 _%$%e457404457602%_
                                 _%$%hd457405457605%_
                                 _%$%tl457406457607%_
                                 _%$%e457407457610%_
                                 _%$%hd457408457613%_
                                 _%$%tl457409457615%_))))
                        (_%__match461914461915%_
                         _%$%e457404457602%_
                         _%$%hd457405457605%_
                         _%$%tl457406457607%_
                         _%$%e457407457610%_
                         _%$%hd457408457613%_
                         _%$%tl457409457615%_))))
                (_%__match461914461915%_
                 _%$%e457404457602%_
                 _%$%hd457405457605%_
                 _%$%tl457406457607%_
                 _%$%e457407457610%_
                 _%$%hd457408457613%_
                 _%$%tl457409457615%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match461914461915%_
                                                 _%$%e457404457602%_
                                                 _%$%hd457405457605%_
                                                 _%$%tl457406457607%_
                                                 _%$%e457407457610%_
                                                 _%$%hd457408457613%_
                                                 _%$%tl457409457615%_))
                                            (_%__match461866461867%_
                                             _%$%e457404457602%_
                                             _%$%hd457405457605%_
                                             _%$%tl457406457607%_
                                             _%$%e457407457610%_
                                             _%$%hd457408457613%_
                                             _%$%tl457409457615%_
                                             _%$%e457410457618%_
                                             _%$%hd457411457621%_
                                             _%$%tl457412457623%_))
                                        (_%__match461914461915%_
                                         _%$%e457404457602%_
                                         _%$%hd457405457605%_
                                         _%$%tl457406457607%_
                                         _%$%e457407457610%_
                                         _%$%hd457408457613%_
                                         _%$%tl457409457615%_))))
                                (_%__match461914461915%_
                                 _%$%e457404457602%_
                                 _%$%hd457405457605%_
                                 _%$%tl457406457607%_
                                 _%$%e457407457610%_
                                 _%$%hd457408457613%_
                                 _%$%tl457409457615%_))))
                        (let () (declare (not safe)) (_%$%g457399457463%_)))))
                (let () (declare (not safe)) (_%$%g457399457463%_))))))))
  (define gxc#!unspecified::typedecl
    (lambda (_%self457372%_)
      (let ((_%self457382%_ _%self457372%_)) '(@type (unspecified)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!unspecified::t
     'typedecl
     gxc#!unspecified::typedecl
     '#f))
  (define gxc#!abort::typedecl
    (lambda (_%self457228%_)
      (let ((_%self457238%_ _%self457228%_)) '(@type (abort)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!abort::t
     'typedecl
     gxc#!abort::typedecl
     '#f))
  (define gxc#!values::typedecl
    (lambda (_%self457084%_)
      (let ((_%self457094%_ _%self457084%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self457094%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!values::t
     'typedecl
     gxc#!values::typedecl
     '#f))
  (define gxc#!application::typedecl
    (lambda (_%self456940%_)
      (let ((_%self456950%_ _%self456940%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self456950%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!application::t
     'typedecl
     gxc#!application::typedecl
     '#f))
  (define gxc#!union::typedecl
    (lambda (_%self456796%_)
      (let ((_%self456806%_ _%self456796%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self456806%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!union::t
     'typedecl
     gxc#!union::typedecl
     '#f))
  (define gxc#!nullable::typedecl
    (lambda (_%self456652%_)
      (let ((_%self456662%_ _%self456652%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self456662%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!nullable::t
     'typedecl
     gxc#!nullable::typedecl
     '#f))
  (define gxc#!alias::typedecl
    (lambda (_%self456508%_)
      (let ((_%self456518%_ _%self456508%_))
        (cons '@alias
              (cons (##unchecked-structure-ref _%self456518%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!alias::t
     'typedecl
     gxc#!alias::typedecl
     '#f))
  (define gxc#!class::typedecl
    (lambda (_%self456252%_)
      (let* ((_%self456262%_ _%self456252%_)
             (_%$%self456273456289%_ _%self456262%_)
             (_%$%E456275456292%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"No clause matching"
                         _%$%self456273456289%_
                         '((!class id
                                   super
                                   precendence-list
                                   slots
                                   fields
                                   constructor
                                   struct?
                                   final?
                                   system?
                                   metaclass
                                   methods))))
                '#!void))
             (_%$%K456276456328%_
              (lambda (_%methods456295%_
                       _%metaclass456296%_
                       _%system?456297%_
                       _%final?456298%_
                       _%struct?456299%_
                       _%constructor456300%_
                       _%fields456301%_
                       _%slots456302%_
                       _%precendence-list456303%_
                       _%super456304%_
                       _%id456305%_)
                (cons '@class
                      (cons _%id456305%_
                            (cons _%super456304%_
                                  (cons _%precendence-list456303%_
                                        (cons _%slots456302%_
                                              (cons _%fields456301%_
                                                    (cons _%constructor456300%_
                                                          (cons _%struct?456299%_
                                                                (cons _%final?456298%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%system?456297%_
                                    (cons _%metaclass456296%_
                                          (cons (if _%methods456295%_
                                                    (let ((_%h456316%_
                                                           _%methods456295%_))
                                                      (##fast-call
                                                       __hash->list
                                                       _%h456316%_))
                                                    '#f)
                                                '()))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
             (_%$%e456277456331%_
              (##unchecked-structure-ref _%$%self456273456289%_ '1 '#f '#f))
             (_%id456334%_ _%$%e456277456331%_)
             (_%$%e456278456336%_
              (##unchecked-structure-ref _%$%self456273456289%_ '2 '#f '#f))
             (_%super456339%_ _%$%e456278456336%_)
             (_%$%e456279456341%_
              (##unchecked-structure-ref _%$%self456273456289%_ '3 '#f '#f))
             (_%precendence-list456344%_ _%$%e456279456341%_)
             (_%$%e456280456346%_
              (##unchecked-structure-ref _%$%self456273456289%_ '4 '#f '#f))
             (_%slots456349%_ _%$%e456280456346%_)
             (_%$%e456281456351%_
              (##unchecked-structure-ref _%$%self456273456289%_ '5 '#f '#f))
             (_%fields456354%_ _%$%e456281456351%_)
             (_%$%e456282456356%_
              (##unchecked-structure-ref _%$%self456273456289%_ '6 '#f '#f))
             (_%constructor456359%_ _%$%e456282456356%_)
             (_%$%e456283456361%_
              (##unchecked-structure-ref _%$%self456273456289%_ '7 '#f '#f))
             (_%struct?456364%_ _%$%e456283456361%_)
             (_%$%e456284456366%_
              (##unchecked-structure-ref _%$%self456273456289%_ '8 '#f '#f))
             (_%final?456369%_ _%$%e456284456366%_)
             (_%$%e456285456371%_
              (##unchecked-structure-ref _%$%self456273456289%_ '9 '#f '#f))
             (_%system?456374%_ _%$%e456285456371%_)
             (_%$%e456286456376%_
              (##unchecked-structure-ref _%$%self456273456289%_ '10 '#f '#f))
             (_%metaclass456379%_ _%$%e456286456376%_)
             (_%$%e456287456381%_
              (##unchecked-structure-ref _%$%self456273456289%_ '11 '#f '#f))
             (_%methods456384%_ _%$%e456287456381%_))
        (declare (not safe))
        (_%$%K456276456328%_
         _%methods456384%_
         _%metaclass456379%_
         _%system?456374%_
         _%final?456369%_
         _%struct?456364%_
         _%constructor456359%_
         _%fields456354%_
         _%slots456349%_
         _%precendence-list456344%_
         _%super456339%_
         _%id456334%_))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!class::t
     'typedecl
     gxc#!class::typedecl
     '#f))
  (define gxc#!predicate::typedecl
    (lambda (_%self456108%_)
      (let ((_%self456118%_ _%self456108%_))
        (cons '@predicate
              (cons (##unchecked-structure-ref _%self456118%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!predicate::t
     'typedecl
     gxc#!predicate::typedecl
     '#f))
  (define gxc#!instance-predicate::typedecl
    (lambda (_%self455964%_)
      (let ((_%self455974%_ _%self455964%_))
        (cons '@instance-predicate
              (cons (##unchecked-structure-ref _%self455974%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!instance-predicate::t
     'typedecl
     gxc#!instance-predicate::typedecl
     '#f))
  (define gxc#!interface-satisfiability-predicate::typedecl
    (lambda (_%self455820%_)
      (let ((_%self455830%_ _%self455820%_))
        (cons '@interface-satisfiability-predicate
              (cons (##unchecked-structure-ref _%self455830%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!interface-satisfiability-predicate::t
     'typedecl
     gxc#!interface-satisfiability-predicate::typedecl
     '#f))
  (define gxc#!constructor::typedecl
    (lambda (_%self455676%_)
      (let ((_%self455686%_ _%self455676%_))
        (cons '@constructor
              (cons (##unchecked-structure-ref _%self455686%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!constructor::t
     'typedecl
     gxc#!constructor::typedecl
     '#f))
  (define gxc#!accessor::typedecl
    (lambda (_%self455532%_)
      (let ((_%self455542%_ _%self455532%_))
        (cons '@accessor
              (cons (##unchecked-structure-ref _%self455542%_ '1 '#f '#f)
                    (cons (##unchecked-structure-ref _%self455542%_ '3 '#f '#f)
                          (cons (##unchecked-structure-ref
                                 _%self455542%_
                                 '4
                                 '#f
                                 '#f)
                                '())))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!accessor::t
     'typedecl
     gxc#!accessor::typedecl
     '#f))
  (define gxc#!mutator::typedecl
    (lambda (_%self455388%_)
      (let ((_%self455398%_ _%self455388%_))
        (cons '@mutator
              (cons (##unchecked-structure-ref _%self455398%_ '1 '#f '#f)
                    (cons (##unchecked-structure-ref _%self455398%_ '3 '#f '#f)
                          (cons (##unchecked-structure-ref
                                 _%self455398%_
                                 '4
                                 '#f
                                 '#f)
                                '())))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!mutator::t
     'typedecl
     gxc#!mutator::typedecl
     '#f))
  (define gxc#!interface::typedecl
    (lambda (_%self455244%_)
      (let ((_%self455254%_ _%self455244%_))
        (cons '@interface
              (cons (##unchecked-structure-ref _%self455254%_ '1 '#f '#f)
                    (cons (##unchecked-structure-ref _%self455254%_ '2 '#f '#f)
                          '()))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!interface::t
     'typedecl
     gxc#!interface::typedecl
     '#f))
  (define gxc#!fn::typedecl
    (lambda (_%self455100%_)
      (let ((_%self455110%_ _%self455100%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self455110%_))
                    '())))))
  (let ()
    (##fast-call bind-method!__% gxc#!fn::t 'typedecl gxc#!fn::typedecl '#f))
  (define gxc#!forall::typedecl
    (lambda (_%self454956%_)
      (let ((_%self454966%_ _%self454956%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self454966%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!forall::t
     'typedecl
     gxc#!forall::typedecl
     '#f))
  (define gxc#!lambda::typedecl
    (lambda (_%self454750%_)
      (let ((_%self454760%_ _%self454750%_))
        (letrec ((_%open?454773%_
                  (lambda (_%term454826%_)
                    (let ((_%$e454828%_
                           (##structure-instance-of?
                            _%term454826%_
                            'gxc#!parameter::t)))
                      (if _%$e454828%_
                          _%$e454828%_
                          (if (pair? _%term454826%_)
                              (let ((_%$e454831%_
                                     (let ((__tmp462052
                                            (##car _%term454826%_)))
                                       (declare (not safe))
                                       (_%open?454773%_ __tmp462052))))
                                (if _%$e454831%_
                                    _%$e454831%_
                                    (let ((__tmp462053 (##cdr _%term454826%_)))
                                      (declare (not safe))
                                      (_%open?454773%_ __tmp462053))))
                              '#f))))))
          (let* ((_%$%self454774454783%_ _%self454760%_)
                 (_%$%E454776454786%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (error '"No clause matching"
                             _%$%self454774454783%_
                             '((!lambda _ signature arity dispatch))))
                    '#!void))
                 (_%$%K454777454805%_
                  (lambda (_%dispatch454789%_
                           _%arity454790%_
                           _%signature454791%_)
                    (let ((_%entry454793%_
                           (if _%dispatch454789%_
                               (if (let ()
                                     (##fast-call
                                      gxc#gensym-reference?
                                      _%dispatch454789%_))
                                   '#f
                                   _%dispatch454789%_)
                               '#f)))
                      (if (and _%signature454791%_
                               (if (let ((__tmp462054
                                          (##unchecked-structure-ref
                                           _%signature454791%_
                                           '1
                                           '#f
                                           '#f)))
                                     (declare (not safe))
                                     (_%open?454773%_ __tmp462054))
                                   '#f
                                   (not (let ((__tmp462055
                                               (##unchecked-structure-ref
                                                _%signature454791%_
                                                '3
                                                '#f
                                                '#f)))
                                          (declare (not safe))
                                          (_%open?454773%_ __tmp462055)))))
                          (let ((_%signature454795%_ _%signature454791%_))
                            (cons '@lambda
                                  (cons _%arity454790%_
                                        (cons _%entry454793%_
                                              (cons 'signature:
                                                    (cons (cons 'return:
                                                                (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%signature454795%_
                               '1
                               '#f
                               '#f)
                              (cons 'effect:
                                    (cons (##unchecked-structure-ref
                                           _%signature454795%_
                                           '2
                                           '#f
                                           '#f)
                                          (cons 'arguments:
                                                (cons (##unchecked-structure-ref
                                                       _%signature454795%_
                                                       '3
                                                       '#f
                                                       '#f)
                                                      (cons 'unchecked:
                                                            (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%signature454795%_
                           '4
                           '#f
                           '#f)
                          (cons 'origin:
                                (cons (##unchecked-structure-ref
                                       _%signature454795%_
                                       '5
                                       '#f
                                       '#f)
                                      (if (and (pair? (##unchecked-structure-ref
                                                       _%signature454795%_
                                                       '1
                                                       '#f
                                                       '#f))
                                               (##unchecked-structure-ref
                                                _%signature454795%_
                                                '6
                                                '#f
                                                '#f))
                                          (cons 'declared-return?:
                                                (cons '#t '()))
                                          '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                  '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                          (cons '@lambda
                                (cons _%arity454790%_
                                      (cons _%entry454793%_ '())))))))
                 (_%$%e454778454808%_
                  (##unchecked-structure-ref
                   _%$%self454774454783%_
                   '1
                   '#f
                   '#f))
                 (_%$%e454779454811%_
                  (##unchecked-structure-ref
                   _%$%self454774454783%_
                   '2
                   '#f
                   '#f))
                 (_%signature454814%_ _%$%e454779454811%_)
                 (_%$%e454780454816%_
                  (##unchecked-structure-ref
                   _%$%self454774454783%_
                   '3
                   '#f
                   '#f))
                 (_%arity454819%_ _%$%e454780454816%_)
                 (_%$%e454781454821%_
                  (##unchecked-structure-ref
                   _%$%self454774454783%_
                   '4
                   '#f
                   '#f))
                 (_%dispatch454824%_ _%$%e454781454821%_))
            (declare (not safe))
            (_%$%K454777454805%_
             _%dispatch454824%_
             _%arity454819%_
             _%signature454814%_))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!lambda::t
     'typedecl
     gxc#!lambda::typedecl
     '#f))
  (define gxc#!case-lambda::typedecl
    (lambda (_%self454601%_)
      (let ((_%self454611%_ _%self454601%_))
        (letrec ((_%clause-e454624%_
                  (lambda (_%clause454626%_)
                    (cdr (let ((__method461956
                                (let ()
                                  (##fast-call
                                   method-ref
                                   _%clause454626%_
                                   'typedecl))))
                           (if __method461956
                               (let ()
                                 (declare (not safe))
                                 (__method461956 _%clause454626%_))
                               (begin
                                 (let ()
                                   (declare (not safe))
                                   (error '"Missing method"
                                          _%clause454626%_
                                          'typedecl))
                                 '#!void)))))))
          (cons '@case-lambda
                (map _%clause-e454624%_
                     (##unchecked-structure-ref
                      _%self454611%_
                      '3
                      '#f
                      '#f)))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!case-lambda::t
     'typedecl
     gxc#!case-lambda::typedecl
     '#f))
  (define gxc#!kw-lambda::typedecl
    (lambda (_%self454457%_)
      (let ((_%self454467%_ _%self454457%_))
        (cons '@kw-lambda
              (cons (##unchecked-structure-ref _%self454467%_ '3 '#f '#f)
                    (cons (##unchecked-structure-ref _%self454467%_ '4 '#f '#f)
                          '()))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!kw-lambda::t
     'typedecl
     gxc#!kw-lambda::typedecl
     '#f))
  (define gxc#!kw-lambda-primary::typedecl
    (lambda (_%self454313%_)
      (let ((_%self454323%_ _%self454313%_))
        (cons '@kw-lambda-dispatch
              (cons (##unchecked-structure-ref _%self454323%_ '3 '#f '#f)
                    (cons (##unchecked-structure-ref _%self454323%_ '4 '#f '#f)
                          '()))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!kw-lambda-primary::t
     'typedecl
     gxc#!kw-lambda-primary::typedecl
     '#f))
  (define gxc#!primitive-predicate::typedecl
    (lambda (_%self454169%_)
      (let ((_%self454179%_ _%self454169%_))
        (cons '@primitive-predicate
              (cons (##unchecked-structure-ref _%self454179%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-predicate::t
     'typedecl
     gxc#!primitive-predicate::typedecl
     '#f))
  (define gxc#!primitive-lambda::typedecl
    (lambda (_%self454025%_)
      (let ((_%self454035%_ _%self454025%_))
        (cons '@primitive-lambda
              (##cdr (gxc#!lambda::typedecl _%self454035%_))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-lambda::t
     'typedecl
     gxc#!primitive-lambda::typedecl
     '#f))
  (define gxc#!primitive-case-lambda::typedecl
    (lambda (_%self453881%_)
      (let ((_%self453891%_ _%self453881%_))
        (cons '@primitive-case-lambda
              (##cdr (gxc#!case-lambda::typedecl _%self453891%_))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-case-lambda::t
     'typedecl
     gxc#!primitive-case-lambda::typedecl
     '#f)))
