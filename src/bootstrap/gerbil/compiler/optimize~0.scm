(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#optimizer-info-init!
    (lambda ()
      (if (let () (declare (not safe)) (gxc#current-compile-optimizer-info))
          '#!void
          (let ((__tmp461613
                 (let ((__obj461580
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
                     (##fast-call gxc#optimizer-info:::init! __obj461580))
                   __obj461580)))
            (declare (not safe))
            (gxc#current-compile-optimizer-info __tmp461613)))))
  (define gxc#optimize!__%
    (lambda (_%ctx460710%_ _%rewrite?460711%_ _%method-modules460712%_)
      (let ((__tmp461615
             (lambda ()
               (gxc#optimizer-load-builtin-ssxi _%ctx460710%_)
               (gxc#optimizer-load-ssxi-deps _%ctx460710%_)
               (let* ((_%h460722%_
                       (##structure-ref
                        (let ()
                          (declare (not safe))
                          (gxc#current-compile-optimizer-info))
                        '3
                        gxc#optimizer-info::t
                        '#f))
                      (_%key460725%_
                       (##structure-ref
                        _%ctx460710%_
                        '1
                        gx#expander-context::t
                        '#f))
                      (_%value460728%_ '#t)
                      (_%key460750%_
                       (let ((_%owner460742%_ _%h460722%_)
                             (_%candidate460744%_ _%key460725%_))
                         _%candidate460744%_))
                      (_%value460760%_
                       (let ((_%owner460752%_ _%h460722%_)
                             (_%candidate460754%_ _%value460728%_))
                         _%candidate460754%_)))
                 (##fast-call
                  __hash-put!
                  _%h460722%_
                  _%key460750%_
                  _%value460760%_))
               (let* ((_%source460762%_
                       (##structure-ref
                        _%ctx460710%_
                        '11
                        gx#module-context::t
                        '#f))
                      (_%sources460764%_
                       (let () (declare (not safe)) (make-hash-table-eq)))
                      (_%methods460766%_ '())
                      (_%code460850%_
                       (gxc#check-source__%
                        _%source460762%_
                        _%rewrite?460711%_
                        _%sources460764%_
                        (lambda (_%decl460768%_)
                          (if (and _%method-modules460712%_
                                   (fxzero? (let ()
                                              (declare (not safe))
                                              (gx#current-expander-phi))))
                              (let* ((_%h460779%_ _%method-modules460712%_)
                                     (_%key460782%_
                                      (let ()
                                        (declare (not safe))
                                        (gx#current-expander-context)))
                                     (_%value460785%_ '#t))
                                (if (##structure-instance-of?
                                     _%h460779%_
                                     'Table::template::t)
                                    (let* ((_%key460807%_
                                            (let ((_%owner460799%_ _%h460779%_)
                                                  (_%candidate460801%_
                                                   _%key460782%_))
                                              ((let* ((_%obj460804%_
                                                       _%owner460799%_)
                                                      (__method461581
                                                       (let ()
                                                         (##fast-call
                                                          method-ref
                                                          _%obj460804%_
                                                          '|[:0:]#Table::check-argument-0|))))
                                                 (if __method461581
                                                     (let ()
                                                       (declare (not safe))
                                                       (__method461581
                                                        _%obj460804%_))
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (error '"Missing method"
                                                                _%obj460804%_
                                                                '|[:0:]#Table::check-argument-0|))
                                                       '#!void)))
                                               _%candidate460801%_)))
                                           (_%value460817%_
                                            (let ((_%owner460809%_ _%h460779%_)
                                                  (_%candidate460811%_
                                                   _%value460785%_))
                                              ((let* ((_%obj460814%_
                                                       _%owner460809%_)
                                                      (__method461582
                                                       (let ()
                                                         (##fast-call
                                                          method-ref
                                                          _%obj460814%_
                                                          '|[:0:]#Table::check-argument-1|))))
                                                 (if __method461582
                                                     (let ()
                                                       (declare (not safe))
                                                       (__method461582
                                                        _%obj460814%_))
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (error '"Missing method"
                                                                _%obj460814%_
                                                                '|[:0:]#Table::check-argument-1|))
                                                       '#!void)))
                                               _%candidate460811%_))))
                                      (##fast-call
                                       __hash-put!
                                       _%h460779%_
                                       _%key460807%_
                                       _%value460817%_))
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
                                         _%h460779%_))
                                      '#!void)))
                              '#!void)
                          (if (let* ((_%h460824%_ _%sources460764%_)
                                     (_%key460827%_ (cadr _%decl460768%_))
                                     (_%key460848%_
                                      (let ((_%owner460840%_ _%h460824%_)
                                            (_%candidate460842%_
                                             _%key460827%_))
                                        _%candidate460842%_)))
                                (##fast-call
                                 __hash-get
                                 _%h460824%_
                                 _%key460848%_))
                              '#!void
                              (set! _%methods460766%_
                                    (cons _%decl460768%_
                                          _%methods460766%_)))))))
                 (if _%rewrite?460711%_
                     (##structure-set!
                      _%ctx460710%_
                      (gxc#optimize-checked-source__%
                       _%code460850%_
                       _%sources460764%_)
                      '11
                      gx#module-context::t
                      '#f)
                     (let ()
                       (##structure-set!
                        _%ctx460710%_
                        _%code460850%_
                        '11
                        gx#module-context::t
                        '#f)
                       (let ()
                         (##fast-call
                          gxc#apply-collect-top-level-declarations
                          _%code460850%_))))
                 (reverse _%methods460766%_))))
            (__tmp461614 (let () (declare (not safe)) (make-hash-table-eq))))
        (##fast-call
         call-with-parameters__1
         __tmp461615
         gxc#current-compile-local-type
         __tmp461614))))
  (define gxc#optimize!__0
    (lambda (_%ctx460858%_)
      (let* ((_%rewrite?460860%_ '#t) (_%method-modules460862%_ '#f))
        (gxc#optimize!__%
         _%ctx460858%_
         _%rewrite?460860%_
         _%method-modules460862%_))))
  (define gxc#optimize!__1
    (lambda (_%ctx460864%_ _%rewrite?460865%_)
      (let ((_%method-modules460867%_ '#f))
        (gxc#optimize!__%
         _%ctx460864%_
         _%rewrite?460865%_
         _%method-modules460867%_))))
  (define gxc#optimize!
    (lambda (_g461616_
             #!optional
             (_g461617_ '#!missing-argument)
             (_g461618_ '#!missing-argument))
      (cond ((##eq? _g461617_ '#!missing-argument)
             (gxc#optimize!__0 _g461616_))
            ((##eq? _g461618_ '#!missing-argument)
             (gxc#optimize!__1 _g461616_ _g461617_))
            (else (gxc#optimize!__% _g461616_ _g461617_ _g461618_)))))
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
    (lambda (_%ctx460544%_)
      (letrec ((_%load-it!460546%_
                (lambda (_%id460556%_)
                  (if (let* ((_%h460566%_
                              (##structure-ref
                               (let ()
                                 (declare (not safe))
                                 (gxc#current-compile-optimizer-info))
                               '3
                               gxc#optimizer-info::t
                               '#f))
                             (_%key460569%_ _%id460556%_)
                             (_%key460590%_
                              (let ((_%owner460582%_ _%h460566%_)
                                    (_%candidate460584%_ _%key460569%_))
                                _%candidate460584%_)))
                        (##fast-call __hash-get _%h460566%_ _%key460590%_))
                      '#!void
                      (begin
                        (if (eq? _%id460556%_ 'gerbil/builtin)
                            (let* ((_%path460592%_ (gxc#builtin-ssxi-path))
                                   (_%id460595%_ _%id460556%_)
                                   (_%path460599%_ _%path460592%_)
                                   (_%id460605%_ _%id460595%_))
                              (gxc#__read-ssxi! _%path460599%_ _%id460605%_))
                            (let ((_%provider460643%_
                                   (let ((_%$e460640%_
                                          (let* ((_%h460614%_
                                                  gx#__module-registry)
                                                 (_%key460617%_ _%id460556%_)
                                                 (_%key460638%_
                                                  (let ((_%owner460630%_
                                                         _%h460614%_)
                                                        (_%candidate460632%_
                                                         _%key460617%_))
                                                    _%candidate460632%_)))
                                            (##fast-call
                                             __hash-get
                                             _%h460614%_
                                             _%key460638%_))))
                                     (if _%$e460640%_
                                         _%$e460640%_
                                         (let ((__tmp461619
                                                (let ()
                                                  (declare (not safe))
                                                  (make-symbol__1
                                                   '":"
                                                   _%id460556%_))))
                                           (##fast-call
                                            gx#core-resolve-library-module-path
                                            __tmp461619))))))
                              (if (##structure-instance-of?
                                   _%provider460643%_
                                   'gx#module-context::t)
                                  (gxc#optimizer-import-ssxi
                                   _%provider460643%_)
                                  (let* ((_%provider460645%_
                                          _%provider460643%_)
                                         (_%id460648%_ _%id460556%_)
                                         (_%provider460652%_
                                          _%provider460645%_)
                                         (_%id460659%_ _%id460648%_))
                                    (gxc#__load-adjacent-ssxi!
                                     _%provider460652%_
                                     _%id460659%_)))))
                        (let* ((_%h460668%_
                                (##structure-ref
                                 (let ()
                                   (declare (not safe))
                                   (gxc#current-compile-optimizer-info))
                                 '3
                                 gxc#optimizer-info::t
                                 '#f))
                               (_%key460671%_ _%id460556%_)
                               (_%value460674%_ '#t)
                               (_%key460696%_
                                (let ((_%owner460688%_ _%h460668%_)
                                      (_%candidate460690%_ _%key460671%_))
                                  _%candidate460690%_))
                               (_%value460706%_
                                (let ((_%owner460698%_ _%h460668%_)
                                      (_%candidate460700%_ _%value460674%_))
                                  _%candidate460700%_)))
                          (##fast-call
                           __hash-put!
                           _%h460668%_
                           _%key460696%_
                           _%value460706%_)))))))
        (let* ((_%modid460548%_
                (##structure-ref _%ctx460544%_ '1 gx#expander-context::t '#f))
               (_%modid-str460550%_ (symbol->string _%modid460548%_)))
          (if (or (##string-prefix? '"gerbil/runtime" _%modid-str460550%_)
                  (##string-prefix? '"gerbil/core" _%modid-str460550%_))
              (for-each _%load-it!460546%_ '(gerbil/builtin))
              (for-each
               _%load-it!460546%_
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
    (lambda (_%ctx460351%_)
      (letrec* ((_%loaded460353%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '3
                  gxc#optimizer-info::t
                  '#f))
                (_%seen460356%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%visit-file460357%_
                 (lambda (_%mod460533%_)
                   (let ((_%$%prelude460534460536%_
                          (let ()
                            (##fast-call
                             gx#core-context-prelude__%
                             _%mod460533%_))))
                     (if _%$%prelude460534460536%_
                         (let ((_%prelude460538%_ _%$%prelude460534460536%_))
                           (declare (not safe))
                           (_%load-context460358%_ _%prelude460538%_))
                         '#f))
                   (let _%walk460540%_ ((_%mod460542%_ _%mod460533%_))
                     (for-each
                      _%visit-import460359%_
                      (##structure-ref
                       _%mod460542%_
                       '8
                       gx#module-context::t
                       '#f))
                     (for-each
                      _%walk460540%_
                      (##structure-ref
                       _%mod460542%_
                       '12
                       gx#module-context::t
                       '#f)))))
                (_%load-context460358%_
                 (lambda (_%mod460416%_)
                   (if (or (let* ((_%h460424%_ _%loaded460353%_)
                                  (_%key460427%_
                                   (##structure-ref
                                    _%mod460416%_
                                    '1
                                    gx#expander-context::t
                                    '#f))
                                  (_%key460448%_
                                   (let ((_%owner460440%_ _%h460424%_)
                                         (_%candidate460442%_ _%key460427%_))
                                     _%candidate460442%_)))
                             (##fast-call
                              __hash-get
                              _%h460424%_
                              _%key460448%_))
                           (let* ((_%h460459%_ _%seen460356%_)
                                  (_%key460462%_ _%mod460416%_)
                                  (_%key460483%_
                                   (let ((_%owner460475%_ _%h460459%_)
                                         (_%candidate460477%_ _%key460462%_))
                                     _%candidate460477%_)))
                             (##fast-call
                              __hash-get
                              _%h460459%_
                              _%key460483%_)))
                       '#!void
                       (begin
                         (let* ((_%h460490%_ _%seen460356%_)
                                (_%key460493%_ _%mod460416%_)
                                (_%value460496%_ '#t)
                                (_%key460518%_
                                 (let ((_%owner460510%_ _%h460490%_)
                                       (_%candidate460512%_ _%key460493%_))
                                   _%candidate460512%_))
                                (_%value460528%_
                                 (let ((_%owner460520%_ _%h460490%_)
                                       (_%candidate460522%_ _%value460496%_))
                                   _%candidate460522%_)))
                           (##fast-call
                            __hash-put!
                            _%h460490%_
                            _%key460518%_
                            _%value460528%_))
                         (if (##structure-instance-of?
                              _%mod460416%_
                              'gx#prelude-context::t)
                             (let ()
                               (for-each
                                _%visit-import460359%_
                                (##unchecked-structure-ref
                                 _%mod460416%_
                                 '7
                                 '#f
                                 '#f))
                               (gxc#optimizer-load-ssxi _%mod460416%_))
                             (if (##structure-instance-of?
                                  (##structure-ref
                                   _%mod460416%_
                                   '3
                                   gx#phi-context::t
                                   '#f)
                                  'gx#module-context::t)
                                 (let ((__tmp461620
                                        (##structure-ref
                                         _%mod460416%_
                                         '3
                                         gx#phi-context::t
                                         '#f)))
                                   (declare (not safe))
                                   (_%load-context460358%_ __tmp461620))
                                 (let ()
                                   (let ()
                                     (declare (not safe))
                                     (_%visit-file460357%_ _%mod460416%_))
                                   (gxc#optimizer-load-ssxi
                                    _%mod460416%_))))))))
                (_%visit-import460359%_
                 (lambda (_%in460406%_)
                   (if (or (##structure-instance-of?
                            _%in460406%_
                            'gx#module-context::t)
                           (##structure-instance-of?
                            _%in460406%_
                            'gx#prelude-context::t))
                       (let ()
                         (declare (not safe))
                         (_%load-context460358%_ _%in460406%_))
                       (if (##structure-direct-instance-of?
                            _%in460406%_
                            'gx#module-import::t)
                           (let ((__tmp461621
                                  (##unchecked-structure-ref
                                   _%in460406%_
                                   '1
                                   '#f
                                   '#f)))
                             (declare (not safe))
                             (_%visit-import460359%_ __tmp461621))
                           (if (##structure-direct-instance-of?
                                _%in460406%_
                                'gx#module-export::t)
                               (let ((__tmp461622
                                      (##unchecked-structure-ref
                                       _%in460406%_
                                       '1
                                       '#f
                                       '#f)))
                                 (declare (not safe))
                                 (_%visit-import460359%_ __tmp461622))
                               (if (##structure-direct-instance-of?
                                    _%in460406%_
                                    'gx#import-set::t)
                                   (let ((__tmp461623
                                          (##unchecked-structure-ref
                                           _%in460406%_
                                           '1
                                           '#f
                                           '#f)))
                                     (declare (not safe))
                                     (_%visit-import460359%_ __tmp461623))
                                   (let ()
                                     (declare (not safe))
                                     (error '"Unexpected module import"
                                            _%in460406%_)))))))))
        (let* ((_%h460366%_ _%seen460356%_)
               (_%key460369%_ _%ctx460351%_)
               (_%value460372%_ '#t)
               (_%key460394%_
                (let ((_%owner460386%_ _%h460366%_)
                      (_%candidate460388%_ _%key460369%_))
                  _%candidate460388%_))
               (_%value460404%_
                (let ((_%owner460396%_ _%h460366%_)
                      (_%candidate460398%_ _%value460372%_))
                  _%candidate460398%_)))
          (##fast-call __hash-put! _%h460366%_ _%key460394%_ _%value460404%_))
        (let () (declare (not safe)) (_%visit-file460357%_ _%ctx460351%_)))))
  (define gxc#optimizer-load-ssxi
    (lambda (_%ctx460246%_)
      (if (and (##structure-instance-of? _%ctx460246%_ 'gx#module-context::t)
               (list? (##unchecked-structure-ref _%ctx460246%_ '7 '#f '#f)))
          '#!void
          (let* ((_%ht460248%_
                  (##structure-ref
                   (let ()
                     (declare (not safe))
                     (gxc#current-compile-optimizer-info))
                   '3
                   gxc#optimizer-info::t
                   '#f))
                 (_%id460252%_
                  (##structure-ref
                   _%ctx460246%_
                   '1
                   gx#expander-context::t
                   '#f))
                 (_%mod460286%_
                  (let* ((_%h460260%_ _%ht460248%_)
                         (_%key460263%_ _%id460252%_)
                         (_%key460284%_
                          (let ((_%owner460276%_ _%h460260%_)
                                (_%candidate460278%_ _%key460263%_))
                            _%candidate460278%_)))
                    (##fast-call __hash-get _%h460260%_ _%key460284%_)))
                 (_%$e460290%_ _%mod460286%_))
            (if _%$e460290%_
                _%$e460290%_
                (let* ((_%mod460293%_
                        (gxc#optimizer-import-ssxi _%ctx460246%_))
                       (_%val460298%_
                        (let ((_%$e460295%_ _%mod460293%_))
                          (if _%$e460295%_ _%$e460295%_ '#!void))))
                  (let* ((_%h460311%_ _%ht460248%_)
                         (_%key460314%_ _%id460252%_)
                         (_%value460317%_ _%val460298%_)
                         (_%key460339%_
                          (let ((_%owner460331%_ _%h460311%_)
                                (_%candidate460333%_ _%key460314%_))
                            _%candidate460333%_))
                         (_%value460349%_
                          (let ((_%owner460341%_ _%h460311%_)
                                (_%candidate460343%_ _%value460317%_))
                            _%candidate460343%_)))
                    (##fast-call
                     __hash-put!
                     _%h460311%_
                     _%key460339%_
                     _%value460349%_))
                  _%val460298%_))))))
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
    (lambda (_%ctx460168%_)
      (let ((_%$%path460169460171%_
             (if (##structure-instance-of? _%ctx460168%_ 'gx#module-context::t)
                 (##unchecked-structure-ref _%ctx460168%_ '7 '#f '#f)
                 (##structure-ref
                  _%ctx460168%_
                  '6
                  gx#prelude-context::t
                  '#f))))
        (if _%$%path460169460171%_
            (let ((_%path460173%_ _%$%path460169460171%_))
              (if (string? _%path460173%_)
                  (if (and (##structure-instance-of?
                            _%ctx460168%_
                            'gx#module-context::t)
                           (not (equal? (path-extension _%path460173%_)
                                        '".ssi")))
                      (let ((_%sidecar460175%_
                             (path-expand
                              (##string-append
                               (let ()
                                 (##fast-call
                                  gxc#compile-module-output-base
                                  _%ctx460168%_))
                               '".ssxi"))))
                        (if (##file-exists? _%sidecar460175%_)
                            (if (eq? _%ctx460168%_
                                     (let* ((_%h460186%_
                                             gxc#compiled-ssxi-sources)
                                            (_%key460189%_ _%sidecar460175%_)
                                            (_%key460210%_
                                             (let ((_%owner460202%_
                                                    _%h460186%_)
                                                   (_%candidate460204%_
                                                    _%key460189%_))
                                               _%candidate460204%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h460186%_
                                        _%key460210%_)))
                                (let* ((_%path460212%_ _%sidecar460175%_)
                                       (_%id460215%_
                                        (##unchecked-structure-ref
                                         _%ctx460168%_
                                         '1
                                         '#f
                                         '#f))
                                       (_%path460219%_ _%path460212%_)
                                       (_%id460225%_ _%id460215%_))
                                  (gxc#__read-ssxi!
                                   _%path460219%_
                                   _%id460225%_))
                                (if (let ()
                                      (declare (not safe))
                                      (gxc#current-compile-optimize))
                                    (if (eq? (let ()
                                               (declare (not safe))
                                               (gx#current-compilation-target))
                                             'C)
                                        (gxc#import-source-fixed-entries!
                                         _%ctx460168%_
                                         _%sidecar460175%_)
                                        '#f)
                                    '#f))
                            '#f))
                      (let* ((_%provider460229%_ _%path460173%_)
                             (_%id460232%_
                              (##structure-ref
                               _%ctx460168%_
                               '1
                               gx#expander-context::t
                               '#f))
                             (_%provider460236%_ _%provider460229%_)
                             (_%id460242%_ _%id460232%_))
                        (gxc#__load-adjacent-ssxi!
                         _%provider460236%_
                         _%id460242%_)))
                  '#f))
            '#f))))
  (define gxc#import-source-fixed-entries!
    (lambda (_%ctx459879%_ _%path459880%_)
      (letrec* ((_%entries459882%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '8
                  gxc#optimizer-info::t
                  '#f))
                (_%arities459885%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%read-arities459886%_
                 (lambda (_%port460051%_)
                   (if (equal? (read _%port460051%_)
                               (cons 'gerbil-ssxi
                                     (cons '1
                                           (cons (##structure-ref
                                                  _%ctx459879%_
                                                  '1
                                                  gx#expander-context::t
                                                  '#f)
                                                 '()))))
                       (let _%loop460053%_ ()
                         (let ((_%record460056%_ (read _%port460051%_)))
                           (if (eof-object? _%record460056%_)
                               '#!void
                               (begin
                                 (let* ((_%$%record460057460072%_
                                         _%record460056%_)
                                        (_%$%E460060460076%_
                                         (lambda ()
                                           (let ()
                                             (declare (not safe))
                                             (error '"No clause matching"
                                                    _%$%record460057460072%_
                                                    '(['declare-type
                                                       name
                                                       _
                                                       arity])
                                                    '(_)))
                                           '#!void)))
                                   (let ((_%$%K460062460143%_
                                          (lambda (_%arity460087%_
                                                   _%name460088%_)
                                            (let* ((_%h460103%_
                                                    _%arities459885%_)
                                                   (_%key460106%_
                                                    _%name460088%_)
                                                   (_%value460109%_
                                                    _%arity460087%_)
                                                   (_%key460131%_
                                                    (let ((_%owner460123%_
                                                           _%h460103%_)
                                                          (_%candidate460125%_
                                                           _%key460106%_))
                                                      _%candidate460125%_))
                                                   (_%value460141%_
                                                    (let ((_%owner460133%_
                                                           _%h460103%_)
                                                          (_%candidate460135%_
                                                           _%value460109%_))
                                                      _%candidate460135%_)))
                                              (##fast-call
                                               __hash-put!
                                               _%h460103%_
                                               _%key460131%_
                                               _%value460141%_))))
                                         (_%$%K460061460081%_
                                          (lambda () '#!void)))
                                     (if (pair? _%$%record460057460072%_)
                                         (let ((_%$%tl460064460148%_
                                                (##cdr _%$%record460057460072%_))
                                               (_%$%hd460063460146%_
                                                (##car _%$%record460057460072%_)))
                                           (if (##eq? _%$%hd460063460146%_
                                                      'declare-type)
                                               (if (pair? _%$%tl460064460148%_)
                                                   (let ((_%$%tl460066460153%_
                                                          (##cdr _%$%tl460064460148%_))
                                                         (_%$%hd460065460151%_
                                                          (##car _%$%tl460064460148%_)))
                                                     (if (pair? _%$%tl460066460153%_)
                                                         (let ((_%$%tl460068460158%_
                                                                (##cdr _%$%tl460066460153%_)))
                                                           (if (pair? _%$%tl460068460158%_)
                                                               (let ((_%$%tl460070460163%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##cdr _%$%tl460068460158%_))
                             (_%$%hd460069460161%_
                              (##car _%$%tl460068460158%_)))
                         (if (null? _%$%tl460070460163%_)
                             (let ((_%name460156%_ _%$%hd460065460151%_)
                                   (_%arity460166%_ _%$%hd460069460161%_))
                               (let ()
                                 (declare (not safe))
                                 (_%$%K460062460143%_
                                  _%arity460166%_
                                  _%name460156%_)))
                             '#!void))
                       '#!void))
                 '#!void))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#!void)
                                               '#!void))
                                         '#!void)))
                                 (let ()
                                   (declare (not safe))
                                   (_%loop460053%_))))))
                       '#!void)))
                (_%visit459887%_
                 (lambda (_%hd459910%_ _%rhs459911%_)
                   (let* ((_%__stx460906460907%_ _%hd459910%_)
                          (_%$%g459914459924%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx460906460907%_)))))
                     (let ((_%__kont460908460909%_
                            (lambda (_%$%g459916459944%_)
                              (if (and (fxzero? (let ()
                                                  (declare (not safe))
                                                  (gx#current-expander-phi)))
                                       (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%g459916459944%_)))
                                  (let ((_%$%name459954459956%_
                                         (let ()
                                           (##fast-call
                                            gxc#identifier-symbol
                                            _%$%g459916459944%_))))
                                    (if _%$%name459954459956%_
                                        (let* ((_%name459958%_
                                                _%$%name459954459956%_)
                                               (_%$%arity459959459995%_
                                                (let* ((_%h459969%_
                                                        _%arities459885%_)
                                                       (_%key459972%_
                                                        _%name459958%_)
                                                       (_%key459993%_
                                                        (let ((_%owner459985%_
                                                               _%h459969%_)
                                                              (_%candidate459987%_
                                                               _%key459972%_))
                                                          _%candidate459987%_)))
                                                  (##fast-call
                                                   __hash-get
                                                   _%h459969%_
                                                   _%key459993%_))))
                                          (if _%$%arity459959459995%_
                                              (let ((_%arity459997%_
                                                     _%$%arity459959459995%_))
                                                (if (eqv? _%arity459997%_
                                                          (gxc#fixed-entry-arity
                                                           _%$%g459916459944%_
                                                           _%rhs459911%_))
                                                    (let* ((_%h460008%_
                                                            _%entries459882%_)
                                                           (_%key460011%_
                                                            _%name459958%_)
                                                           (_%value460014%_
                                                            _%arity459997%_)
                                                           (_%key460036%_
                                                            (let ((_%owner460028%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%h460008%_)
                          (_%candidate460030%_ _%key460011%_))
                      _%candidate460030%_))
                   (_%value460046%_
                    (let ((_%owner460038%_ _%h460008%_)
                          (_%candidate460040%_ _%value460014%_))
                      _%candidate460040%_)))
              (##fast-call
               __hash-put!
               _%h460008%_
               _%key460036%_
               _%value460046%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#!void))
                                              '#f))
                                        '#f))
                                  '#!void)))
                           (_%__kont460910460911%_ (lambda () '#!void)))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%__stx460906460907%_))
                           (let ((_%$%e459917459936%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%__stx460906460907%_))))
                             (let ((_%$%tl459919459941%_
                                    (##cdr _%$%e459917459936%_))
                                   (_%$%hd459918459939%_
                                    (##car _%$%e459917459936%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl459919459941%_))
                                   (_%__kont460908460909%_
                                    _%$%hd459918459939%_)
                                   (_%__kont460910460911%_))))
                           (_%__kont460910460911%_)))))))
        (##call-with-input-file _%path459880%_ _%read-arities459886%_)
        (if (##fxpositive?
             (let () (##fast-call hash-length _%arities459885%_)))
            (let ((__tmp461624
                   (lambda ()
                     (let ((__tmp461625
                            (lambda ()
                              (let* ((_%stx459891%_
                                      (##structure-ref
                                       _%ctx459879%_
                                       '11
                                       gx#module-context::t
                                       '#f))
                                     (_%visit459894%_ _%visit459887%_)
                                     (_%visit459901%_
                                      (let ((_%val459898%_ _%visit459894%_))
                                        _%val459898%_)))
                                (##fast-call
                                 gxc#__apply-module-proof-definitions__%
                                 '#f
                                 _%visit459901%_
                                 _%stx459891%_))
                              '#t)))
                       (##fast-call
                        call-with-parameters__1
                        __tmp461625
                        gx#current-expander-phi
                        '0)))))
              (##fast-call
               call-with-parameters__1
               __tmp461624
               gx#current-expander-context
               _%ctx459879%_))
            '#f))))
  (define gxc#__load-adjacent-ssxi!
    (lambda (_%provider459833%_ _%id459834%_)
      (let* ((_%provider459843%_ _%provider459833%_)
             (_%id459848%_ _%id459834%_))
        (if (equal? (path-extension _%provider459843%_) '".ssi")
            (let ((_%path459858%_
                   (##string-append
                    (path-strip-extension _%provider459843%_)
                    '".ssxi")))
              (if (##file-exists? _%path459858%_)
                  '#!void
                  (let ()
                    (declare (not safe))
                    (gxc#raise-compile-error
                     '"Missing SSXI, rebuild the provider"
                     _%provider459843%_
                     _%id459848%_
                     _%path459858%_)))
              (let* ((_%path459860%_ _%path459858%_)
                     (_%id459863%_ _%id459848%_)
                     (_%path459867%_ _%path459860%_)
                     (_%id459875%_ _%id459863%_))
                (gxc#__read-ssxi! _%path459867%_ _%id459875%_)))
            '#f))))
  (define gxc#load-adjacent-ssxi!
    (lambda (_%provider459808%_ _%id459809%_)
      (let* ((_%provider459818%_ _%provider459808%_)
             (_%id459823%_ _%id459809%_))
        (gxc#__load-adjacent-ssxi! _%provider459818%_ _%id459823%_))))
  (define gxc#__read-ssxi!
    (lambda (_%path458609%_ _%id458610%_)
      (let* ((_%path458619%_ _%path458609%_) (_%id458624%_ _%id458610%_))
        (letrec ((_%decode458634%_
                  (lambda (_%type459207%_)
                    (letrec ((_%procedure459209%_
                              (lambda (_%make459723%_ _%args459724%_)
                                (let* ((_%$%args459725459744%_ _%args459724%_)
                                       (_%$%E459728459748%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (error '"No clause matching"
                                                   _%$%args459725459744%_
                                                   '([arity
                                                      dispatch
                                                      signature:
                                                      sig])
                                                   '([arity dispatch])))
                                          '#!void)))
                                  (let ((_%$%K459734459779%_
                                         (lambda (_%sig459775%_
                                                  _%dispatch459776%_
                                                  _%arity459777%_)
                                           (_%make459723%_
                                            _%arity459777%_
                                            _%dispatch459776%_
                                            'signature:
                                            (let ((_g461583_
                                                   gxc#make-!signature)
                                                  (_g461584_ _%sig459775%_))
                                              (if (list? _g461584_)
                                                  (##apply _g461583_ _g461584_)
                                                  (apply _g461583_
                                                         _g461584_))))))
                                        (_%$%K459729459755%_
                                         (lambda (_%dispatch459752%_
                                                  _%arity459753%_)
                                           (_%make459723%_
                                            _%arity459753%_
                                            _%dispatch459752%_))))
                                    (let* ((_%__match460956460957%_
                                            (lambda (_%$%hd459730459758%_
                                                     _%$%tl459731459760%_
                                                     _%$%hd459732459765%_
                                                     _%$%tl459733459767%_)
                                              (let ((_%arity459763%_
                                                     _%$%hd459730459758%_)
                                                    (_%dispatch459770%_
                                                     _%$%hd459732459765%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%E459728459748%_)))))
                                           (_%__match460950460951%_
                                            (lambda (_%$%hd459730459758%_
                                                     _%$%tl459731459760%_)
                                              (let ((_%arity459763%_
                                                     _%$%hd459730459758%_))
                                                (declare (not safe))
                                                (_%$%E459728459748%_)))))
                                      (if (pair? _%$%args459725459744%_)
                                          (let ((_%$%tl459736459784%_
                                                 (##cdr _%$%args459725459744%_))
                                                (_%$%hd459735459782%_
                                                 (##car _%$%args459725459744%_)))
                                            (if (pair? _%$%tl459736459784%_)
                                                (let ((_%$%tl459738459791%_
                                                       (##cdr _%$%tl459736459784%_))
                                                      (_%$%hd459737459789%_
                                                       (##car _%$%tl459736459784%_)))
                                                  (if (pair? _%$%tl459738459791%_)
                                                      (let ((_%$%tl459740459798%_
                                                             (##cdr _%$%tl459738459791%_))
                                                            (_%$%hd459739459796%_
                                                             (##car _%$%tl459738459791%_)))
                                                        (if (##eq? _%$%hd459739459796%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           'signature:)
                    (if (pair? _%$%tl459740459798%_)
                        (let ((_%$%tl459742459803%_
                               (##cdr _%$%tl459740459798%_))
                              (_%$%hd459741459801%_
                               (##car _%$%tl459740459798%_)))
                          (if (null? _%$%tl459742459803%_)
                              (let ((_%arity459787%_ _%$%hd459735459782%_)
                                    (_%dispatch459794%_ _%$%hd459737459789%_)
                                    (_%sig459806%_ _%$%hd459741459801%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K459734459779%_
                                   _%sig459806%_
                                   _%dispatch459794%_
                                   _%arity459787%_)))
                              (_%__match460956460957%_
                               _%$%hd459735459782%_
                               _%$%tl459736459784%_
                               _%$%hd459737459789%_
                               _%$%tl459738459791%_)))
                        (_%__match460956460957%_
                         _%$%hd459735459782%_
                         _%$%tl459736459784%_
                         _%$%hd459737459789%_
                         _%$%tl459738459791%_))
                    (_%__match460956460957%_
                     _%$%hd459735459782%_
                     _%$%tl459736459784%_
                     _%$%hd459737459789%_
                     _%$%tl459738459791%_)))
              (if (null? _%$%tl459738459791%_)
                  (let ((_%arity459763%_ _%$%hd459735459782%_)
                        (_%dispatch459770%_ _%$%hd459737459789%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K459729459755%_
                       _%dispatch459770%_
                       _%arity459763%_)))
                  (_%__match460956460957%_
                   _%$%hd459735459782%_
                   _%$%tl459736459784%_
                   _%$%hd459737459789%_
                   _%$%tl459738459791%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match460950460951%_
                                                 _%$%hd459735459782%_
                                                 _%$%tl459736459784%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%E459728459748%_)))))))))
                      (let* ((_%$%type459210459320%_ _%type459207%_)
                             (_%$%else459228459328%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (gxc#raise-compile-error
                                   '"Unknown SSXI type declaration"
                                   _%path458619%_
                                   _%type459207%_)))))
                        (let ((_%$%K459314459708%_
                               (lambda (_%expr459706%_)
                                 (let ()
                                   (##fast-call
                                    gxc#optimizer-resolve-type-expression
                                    _%path458619%_
                                    _%expr459706%_))))
                              (_%$%K459311459693%_
                               (lambda (_%args459691%_)
                                 (let ()
                                   (declare (not safe))
                                   (_%procedure459209%_
                                    gxc#make-!lambda
                                    _%args459691%_))))
                              (_%$%K459308459677%_
                               (lambda (_%clauses459671%_)
                                 (let ((__obj461585
                                        (##structure
                                         gxc#!case-lambda::t
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ((__tmp461626
                                          (map (lambda (_%$%g459672459674%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%procedure459209%_
                                                    gxc#make-!lambda
                                                    _%$%g459672459674%_)))
                                               _%clauses459671%_)))
                                     (##fast-call
                                      gxc#!case-lambda:::init!__%
                                      '#f
                                      absent-value
                                      __obj461585
                                      __tmp461626))
                                   __obj461585)))
                              (_%$%K459305459657%_
                               (lambda (_%args459655%_)
                                 (let ()
                                   (declare (not safe))
                                   (_%procedure459209%_
                                    gxc#make-!primitive-lambda
                                    _%args459655%_))))
                              (_%$%K459302459641%_
                               (lambda (_%clauses459635%_)
                                 (let ((__obj461586
                                        (##structure
                                         gxc#!primitive-case-lambda::t
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ((__tmp461627
                                          (map (lambda (_%$%g459636459638%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%procedure459209%_
                                                    gxc#make-!primitive-lambda
                                                    _%$%g459636459638%_)))
                                               _%clauses459635%_)))
                                     (##fast-call
                                      gxc#!case-lambda:::init!__%
                                      '#f
                                      absent-value
                                      __obj461586
                                      __tmp461627))
                                   __obj461586)))
                              (_%$%K459299459621%_
                               (lambda (_%fields459619%_)
                                 (let ((_g461587_ gxc#make-!class)
                                       (_g461588_ _%fields459619%_))
                                   (if (list? _g461588_)
                                       (##apply _g461587_ _g461588_)
                                       (apply _g461587_ _g461588_)))))
                              (_%$%K459294459600%_
                               (lambda (_%name459598%_)
                                 (##structure gxc#!alias::t _%name459598%_)))
                              (_%$%K459289459579%_
                               (lambda (_%klass459577%_)
                                 (let ((__obj461589
                                        (##structure
                                         gxc#!predicate::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!predicate:::init!
                                      __obj461589
                                      _%klass459577%_))
                                   __obj461589)))
                              (_%$%K459284459558%_
                               (lambda (_%klass459556%_)
                                 (let ((__obj461590
                                        (##structure
                                         gxc#!primitive-predicate::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!primitive-predicate:::init!
                                      __obj461590
                                      _%klass459556%_))
                                   __obj461590)))
                              (_%$%K459279459537%_
                               (lambda (_%klass459535%_)
                                 (let ((__obj461591
                                        (##structure
                                         gxc#!instance-predicate::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (declare (not safe))
                                     (gxc#!instance-predicate:::init!
                                      __obj461591
                                      _%klass459535%_))
                                   __obj461591)))
                              (_%$%K459274459516%_
                               (lambda (_%klass459514%_)
                                 (let ((__obj461592
                                        (##structure
                                         gxc#!interface-satisfiability-predicate::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!interface-satisfiability-predicate:::init!
                                      __obj461592
                                      _%klass459514%_))
                                   __obj461592)))
                              (_%$%K459269459495%_
                               (lambda (_%klass459493%_)
                                 (let ((__obj461593
                                        (##structure
                                         gxc#!constructor::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!constructor:::init!
                                      __obj461593
                                      _%klass459493%_))
                                   __obj461593)))
                              (_%$%K459260459460%_
                               (lambda (_%checked?459456%_
                                        _%slot459457%_
                                        _%klass459458%_)
                                 (let ((__obj461594
                                        (##structure
                                         gxc#!accessor::t
                                         '#f
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!accessor:::init!
                                      __obj461594
                                      _%klass459458%_
                                      _%slot459457%_
                                      _%checked?459456%_))
                                   __obj461594)))
                              (_%$%K459251459423%_
                               (lambda (_%checked?459419%_
                                        _%slot459420%_
                                        _%klass459421%_)
                                 (let ((__obj461595
                                        (##structure
                                         gxc#!mutator::t
                                         '#f
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!mutator:::init!
                                      __obj461595
                                      _%klass459421%_
                                      _%slot459420%_
                                      _%checked?459419%_))
                                   __obj461595)))
                              (_%$%K459244459393%_
                               (lambda (_%methods459390%_ _%klass459391%_)
                                 (##structure
                                  gxc#!interface::t
                                  _%klass459391%_
                                  _%methods459390%_)))
                              (_%$%K459237459364%_
                               (lambda (_%dispatch459361%_ _%table459362%_)
                                 (let ((__obj461596
                                        (##structure
                                         gxc#!kw-lambda::t
                                         '#f
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!kw-lambda:::init!
                                      __obj461596
                                      _%table459362%_
                                      _%dispatch459361%_))
                                   __obj461596)))
                              (_%$%K459230459335%_
                               (lambda (_%main459332%_ _%keys459333%_)
                                 (let ((__obj461597
                                        (##structure
                                         gxc#!kw-lambda-primary::t
                                         '#f
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!kw-lambda-primary:::init!
                                      __obj461597
                                      _%keys459333%_
                                      _%main459332%_))
                                   __obj461597))))
                          (if (pair? _%$%type459210459320%_)
                              (let ((_%$%tl459316459713%_
                                     (##cdr _%$%type459210459320%_))
                                    (_%$%hd459315459711%_
                                     (##car _%$%type459210459320%_)))
                                (if (##eq? _%$%hd459315459711%_ '@type)
                                    (if (pair? _%$%tl459316459713%_)
                                        (let ((_%$%tl459318459718%_
                                               (##cdr _%$%tl459316459713%_))
                                              (_%$%hd459317459716%_
                                               (##car _%$%tl459316459713%_)))
                                          (if (null? _%$%tl459318459718%_)
                                              (let ((_%expr459721%_
                                                     _%$%hd459317459716%_))
                                                (declare (not safe))
                                                (_%$%K459314459708%_
                                                 _%expr459721%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else459228459328%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else459228459328%_)))
                                    (if (##eq? _%$%hd459315459711%_ '@lambda)
                                        (let ((_%args459701%_
                                               _%$%tl459316459713%_))
                                          (declare (not safe))
                                          (_%$%K459311459693%_ _%args459701%_))
                                        (if (##eq? _%$%hd459315459711%_
                                                   '@case-lambda)
                                            (let ((_%clauses459685%_
                                                   _%$%tl459316459713%_))
                                              (declare (not safe))
                                              (_%$%K459308459677%_
                                               _%clauses459685%_))
                                            (if (##eq? _%$%hd459315459711%_
                                                       '@primitive-lambda)
                                                (let ((_%args459665%_
                                                       _%$%tl459316459713%_))
                                                  (declare (not safe))
                                                  (_%$%K459305459657%_
                                                   _%args459665%_))
                                                (if (##eq? _%$%hd459315459711%_
                                                           '@primitive-case-lambda)
                                                    (let ((_%clauses459649%_
                                                           _%$%tl459316459713%_))
                                                      (declare (not safe))
                                                      (_%$%K459302459641%_
                                                       _%clauses459649%_))
                                                    (if (##eq? _%$%hd459315459711%_
                                                               '@class)
                                                        (let ((_%fields459629%_
                                                               _%$%tl459316459713%_))
                                                          (declare (not safe))
                                                          (_%$%K459299459621%_
                                                           _%fields459629%_))
                                                        (if (##eq? _%$%hd459315459711%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '@alias)
                    (if (pair? _%$%tl459316459713%_)
                        (let ((_%$%tl459298459610%_
                               (##cdr _%$%tl459316459713%_))
                              (_%$%hd459297459608%_
                               (##car _%$%tl459316459713%_)))
                          (if (null? _%$%tl459298459610%_)
                              (let ((_%name459613%_ _%$%hd459297459608%_))
                                (##structure gxc#!alias::t _%name459613%_))
                              (let ()
                                (declare (not safe))
                                (_%$%else459228459328%_))))
                        (let () (declare (not safe)) (_%$%else459228459328%_)))
                    (if (##eq? _%$%hd459315459711%_ '@predicate)
                        (if (pair? _%$%tl459316459713%_)
                            (let ((_%$%tl459293459589%_
                                   (##cdr _%$%tl459316459713%_))
                                  (_%$%hd459292459587%_
                                   (##car _%$%tl459316459713%_)))
                              (if (null? _%$%tl459293459589%_)
                                  (let* ((_%klass459592%_ _%$%hd459292459587%_)
                                         (__obj461602
                                          (##structure
                                           gxc#!predicate::t
                                           '#f
                                           '#f)))
                                    (let ()
                                      (##fast-call
                                       gxc#!predicate:::init!
                                       __obj461602
                                       _%klass459592%_))
                                    __obj461602)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else459228459328%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%else459228459328%_)))
                        (if (##eq? _%$%hd459315459711%_ '@primitive-predicate)
                            (if (pair? _%$%tl459316459713%_)
                                (let ((_%$%tl459288459568%_
                                       (##cdr _%$%tl459316459713%_))
                                      (_%$%hd459287459566%_
                                       (##car _%$%tl459316459713%_)))
                                  (if (null? _%$%tl459288459568%_)
                                      (let* ((_%klass459571%_
                                              _%$%hd459287459566%_)
                                             (__obj461601
                                              (##structure
                                               gxc#!primitive-predicate::t
                                               '#f
                                               '#f)))
                                        (let ()
                                          (##fast-call
                                           gxc#!primitive-predicate:::init!
                                           __obj461601
                                           _%klass459571%_))
                                        __obj461601)
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else459228459328%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else459228459328%_)))
                            (if (##eq? _%$%hd459315459711%_
                                       '@instance-predicate)
                                (if (pair? _%$%tl459316459713%_)
                                    (let ((_%$%tl459283459547%_
                                           (##cdr _%$%tl459316459713%_))
                                          (_%$%hd459282459545%_
                                           (##car _%$%tl459316459713%_)))
                                      (if (null? _%$%tl459283459547%_)
                                          (let* ((_%klass459550%_
                                                  _%$%hd459282459545%_)
                                                 (__obj461600
                                                  (##structure
                                                   gxc#!instance-predicate::t
                                                   '#f
                                                   '#f)))
                                            (let ()
                                              (declare (not safe))
                                              (gxc#!instance-predicate:::init!
                                               __obj461600
                                               _%klass459550%_))
                                            __obj461600)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else459228459328%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else459228459328%_)))
                                (if (##eq? _%$%hd459315459711%_
                                           '@interface-satisfiability-predicate)
                                    (if (pair? _%$%tl459316459713%_)
                                        (let ((_%$%tl459278459526%_
                                               (##cdr _%$%tl459316459713%_))
                                              (_%$%hd459277459524%_
                                               (##car _%$%tl459316459713%_)))
                                          (if (null? _%$%tl459278459526%_)
                                              (let* ((_%klass459529%_
                                                      _%$%hd459277459524%_)
                                                     (__obj461599
                                                      (##structure
                                                       gxc#!interface-satisfiability-predicate::t
                                                       '#f
                                                       '#f)))
                                                (let ()
                                                  (##fast-call
                                                   gxc#!interface-satisfiability-predicate:::init!
                                                   __obj461599
                                                   _%klass459529%_))
                                                __obj461599)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else459228459328%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else459228459328%_)))
                                    (if (##eq? _%$%hd459315459711%_
                                               '@constructor)
                                        (if (pair? _%$%tl459316459713%_)
                                            (let ((_%$%tl459273459505%_
                                                   (##cdr _%$%tl459316459713%_))
                                                  (_%$%hd459272459503%_
                                                   (##car _%$%tl459316459713%_)))
                                              (if (null? _%$%tl459273459505%_)
                                                  (let* ((_%klass459508%_
                                                          _%$%hd459272459503%_)
                                                         (__obj461598
                                                          (##structure
                                                           gxc#!constructor::t
                                                           '#f
                                                           '#f)))
                                                    (let ()
                                                      (##fast-call
                                                       gxc#!constructor:::init!
                                                       __obj461598
                                                       _%klass459508%_))
                                                    __obj461598)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else459228459328%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else459228459328%_)))
                                        (if (##eq? _%$%hd459315459711%_
                                                   '@accessor)
                                            (if (pair? _%$%tl459316459713%_)
                                                (let ((_%$%tl459264459470%_
                                                       (##cdr _%$%tl459316459713%_))
                                                      (_%$%hd459263459468%_
                                                       (##car _%$%tl459316459713%_)))
                                                  (if (pair? _%$%tl459264459470%_)
                                                      (let ((_%$%tl459266459477%_
                                                             (##cdr _%$%tl459264459470%_))
                                                            (_%$%hd459265459475%_
                                                             (##car _%$%tl459264459470%_)))
                                                        (if (pair? _%$%tl459266459477%_)
                                                            (let ((_%$%tl459268459484%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%tl459266459477%_))
                          (_%$%hd459267459482%_ (##car _%$%tl459266459477%_)))
                      (if (null? _%$%tl459268459484%_)
                          (let ((_%klass459473%_ _%$%hd459263459468%_)
                                (_%slot459480%_ _%$%hd459265459475%_)
                                (_%checked?459487%_ _%$%hd459267459482%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K459260459460%_
                               _%checked?459487%_
                               _%slot459480%_
                               _%klass459473%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else459228459328%_))))
                    (let () (declare (not safe)) (_%$%else459228459328%_))))
              (let () (declare (not safe)) (_%$%else459228459328%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else459228459328%_)))
                                            (if (##eq? _%$%hd459315459711%_
                                                       '@mutator)
                                                (if (pair? _%$%tl459316459713%_)
                                                    (let ((_%$%tl459255459433%_
                                                           (##cdr _%$%tl459316459713%_))
                                                          (_%$%hd459254459431%_
                                                           (##car _%$%tl459316459713%_)))
                                                      (if (pair? _%$%tl459255459433%_)
                                                          (let ((_%$%tl459257459440%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%tl459255459433%_))
                        (_%$%hd459256459438%_ (##car _%$%tl459255459433%_)))
                    (if (pair? _%$%tl459257459440%_)
                        (let ((_%$%tl459259459447%_
                               (##cdr _%$%tl459257459440%_))
                              (_%$%hd459258459445%_
                               (##car _%$%tl459257459440%_)))
                          (if (null? _%$%tl459259459447%_)
                              (let ((_%klass459436%_ _%$%hd459254459431%_)
                                    (_%slot459443%_ _%$%hd459256459438%_)
                                    (_%checked?459450%_ _%$%hd459258459445%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K459251459423%_
                                   _%checked?459450%_
                                   _%slot459443%_
                                   _%klass459436%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else459228459328%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%else459228459328%_))))
                  (let () (declare (not safe)) (_%$%else459228459328%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else459228459328%_)))
                                                (if (##eq? _%$%hd459315459711%_
                                                           '@interface)
                                                    (if (pair? _%$%tl459316459713%_)
                                                        (let ((_%$%tl459248459403%_
                                                               (##cdr _%$%tl459316459713%_))
                                                              (_%$%hd459247459401%_
                                                               (##car _%$%tl459316459713%_)))
                                                          (if (pair? _%$%tl459248459403%_)
                                                              (let ((_%$%tl459250459410%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##cdr _%$%tl459248459403%_))
                            (_%$%hd459249459408%_
                             (##car _%$%tl459248459403%_)))
                        (if (null? _%$%tl459250459410%_)
                            (let ((_%klass459406%_ _%$%hd459247459401%_)
                                  (_%methods459413%_ _%$%hd459249459408%_))
                              (let ()
                                (declare (not safe))
                                (_%$%K459244459393%_
                                 _%methods459413%_
                                 _%klass459406%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else459228459328%_))))
                      (let () (declare (not safe)) (_%$%else459228459328%_))))
                (let () (declare (not safe)) (_%$%else459228459328%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if (##eq? _%$%hd459315459711%_
                                                               '@kw-lambda)
                                                        (if (pair? _%$%tl459316459713%_)
                                                            (let ((_%$%tl459241459374%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%tl459316459713%_))
                          (_%$%hd459240459372%_ (##car _%$%tl459316459713%_)))
                      (if (pair? _%$%tl459241459374%_)
                          (let ((_%$%tl459243459381%_
                                 (##cdr _%$%tl459241459374%_))
                                (_%$%hd459242459379%_
                                 (##car _%$%tl459241459374%_)))
                            (if (null? _%$%tl459243459381%_)
                                (let ((_%table459377%_ _%$%hd459240459372%_)
                                      (_%dispatch459384%_
                                       _%$%hd459242459379%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%K459237459364%_
                                     _%dispatch459384%_
                                     _%table459377%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else459228459328%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else459228459328%_))))
                    (let () (declare (not safe)) (_%$%else459228459328%_)))
                (if (##eq? _%$%hd459315459711%_ '@kw-lambda-dispatch)
                    (if (pair? _%$%tl459316459713%_)
                        (let ((_%$%tl459234459345%_
                               (##cdr _%$%tl459316459713%_))
                              (_%$%hd459233459343%_
                               (##car _%$%tl459316459713%_)))
                          (if (pair? _%$%tl459234459345%_)
                              (let ((_%$%tl459236459352%_
                                     (##cdr _%$%tl459234459345%_))
                                    (_%$%hd459235459350%_
                                     (##car _%$%tl459234459345%_)))
                                (if (null? _%$%tl459236459352%_)
                                    (let ((_%keys459348%_ _%$%hd459233459343%_)
                                          (_%main459355%_
                                           _%$%hd459235459350%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K459230459335%_
                                         _%main459355%_
                                         _%keys459348%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else459228459328%_))))
                              (let ()
                                (declare (not safe))
                                (_%$%else459228459328%_))))
                        (let () (declare (not safe)) (_%$%else459228459328%_)))
                    (let ()
                      (declare (not safe))
                      (_%$%else459228459328%_))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (let ()
                                (declare (not safe))
                                (_%$%else459228459328%_)))))))))
          (let ()
            (declare (not safe))
            (gxc#verbose '"Loading SSXI " _%path458619%_))
          (##call-with-input-file
           _%path458619%_
           (lambda (_%port458636%_)
             (let ((_%header458643%_ (read _%port458636%_)))
               (if (equal? _%header458643%_
                           (cons 'gerbil-ssxi
                                 (cons '1 (cons _%id458624%_ '()))))
                   '#!void
                   (let ()
                     (declare (not safe))
                     (gxc#raise-compile-error
                      '"Incompatible SSXI header; rebuild the provider"
                      _%path458619%_
                      _%id458624%_
                      _%header458643%_))))
             (let _%loop458645%_ ()
               (let ((_%record458648%_ (read _%port458636%_)))
                 (if (eof-object? _%record458648%_)
                     '#!void
                     (begin
                       (let* ((_%$%record458649458737%_ _%record458648%_)
                              (_%$%else458660458745%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (gxc#raise-compile-error
                                    '"Unknown SSXI declaration"
                                    _%path458619%_
                                    _%record458648%_)))))
                         (let ((_%$%K458727459178%_
                                (lambda (_%arity459126%_
                                         _%type459127%_
                                         _%name459128%_)
                                  (let ((__tmp461628
                                         (let ()
                                           (declare (not safe))
                                           (_%decode458634%_ _%type459127%_))))
                                    (##fast-call
                                     gxc#optimizer-declare-type!__0
                                     _%name459128%_
                                     __tmp461628))
                                  (let* ((_%h459138%_
                                          (##structure-ref
                                           (let ()
                                             (declare (not safe))
                                             (gxc#current-compile-optimizer-info))
                                           '8
                                           gxc#optimizer-info::t
                                           '#f))
                                         (_%key459141%_ _%name459128%_)
                                         (_%value459144%_ _%arity459126%_)
                                         (_%key459166%_
                                          (let ((_%owner459158%_ _%h459138%_)
                                                (_%candidate459160%_
                                                 _%key459141%_))
                                            _%candidate459160%_))
                                         (_%value459176%_
                                          (let ((_%owner459168%_ _%h459138%_)
                                                (_%candidate459170%_
                                                 _%value459144%_))
                                            _%candidate459170%_)))
                                    (##fast-call
                                     __hash-put!
                                     _%h459138%_
                                     _%key459166%_
                                     _%value459176%_))))
                               (_%$%K458720459101%_
                                (lambda (_%type459098%_ _%name459099%_)
                                  (let ((__tmp461629
                                         (let ()
                                           (declare (not safe))
                                           (_%decode458634%_ _%type459098%_))))
                                    (##fast-call
                                     gxc#optimizer-declare-type!__0
                                     _%name459099%_
                                     __tmp461629))))
                               (_%$%K458713459072%_
                                (lambda (_%type459016%_ _%name459017%_)
                                  (let* ((_%h459032%_
                                          (let ()
                                            (##fast-call
                                             gxc#optimizer-case-dispatch)))
                                         (_%key459035%_ _%name459017%_)
                                         (_%value459038%_
                                          (let ()
                                            (declare (not safe))
                                            (_%decode458634%_ _%type459016%_)))
                                         (_%key459060%_
                                          (let ((_%owner459052%_ _%h459032%_)
                                                (_%candidate459054%_
                                                 _%key459035%_))
                                            _%candidate459054%_))
                                         (_%value459070%_
                                          (let ((_%owner459062%_ _%h459032%_)
                                                (_%candidate459064%_
                                                 _%value459038%_))
                                            _%candidate459064%_)))
                                    (##fast-call
                                     __hash-put!
                                     _%h459032%_
                                     _%key459060%_
                                     _%value459070%_))))
                               (_%$%K458706458990%_
                                (lambda (_%type458987%_ _%name458988%_)
                                  (let ((__tmp461630
                                         (let ()
                                           (declare (not safe))
                                           (_%decode458634%_ _%type458987%_))))
                                    (##fast-call
                                     gxc#optimizer-declare-class!
                                     _%name458988%_
                                     __tmp461630))
                                  (let ((__tmp461631
                                         (let ()
                                           (##fast-call
                                            gxc#optimizer-resolve-class
                                            _%path458619%_
                                            'class::t))))
                                    (##fast-call
                                     gxc#optimizer-declare-type!__0
                                     _%name458988%_
                                     __tmp461631))))
                               (_%$%K458699458961%_
                                (lambda (_%type458958%_ _%name458959%_)
                                  (let ((__tmp461632
                                         (let ()
                                           (declare (not safe))
                                           (_%decode458634%_ _%type458958%_))))
                                    (##fast-call
                                     gxc#optimizer-declare-builtin-class!
                                     _%name458959%_
                                     __tmp461632))))
                               (_%$%K458688458918%_
                                (lambda (_%rebind?458913%_
                                         _%impl458914%_
                                         _%method458915%_
                                         _%klass458916%_)
                                  (let ()
                                    (##fast-call
                                     gxc#optimizer-declare-method!__%
                                     _%klass458916%_
                                     _%method458915%_
                                     _%impl458914%_
                                     _%rebind?458913%_))))
                               (_%$%K458683458892%_
                                (lambda (_%clauses458889%_ _%name458890%_)
                                  (let ()
                                    (##fast-call
                                     gxc#load-predicate-summary!
                                     _%name458890%_
                                     _%clauses458889%_))))
                               (_%$%K458676458863%_
                                (lambda (_%summary458860%_ _%name458861%_)
                                  (let ()
                                    (##fast-call
                                     gxc#register-higher-order-summary!
                                     _%name458861%_
                                     _%summary458860%_))))
                               (_%$%K458669458832%_
                                (lambda (_%premises458803%_
                                         _%head458804%_
                                         _%name458805%_)
                                  (let* ((_%rules458807%_
                                          (##structure-ref
                                           (let ()
                                             (declare (not safe))
                                             (gxc#current-compile-optimizer-info))
                                           '9
                                           gxc#optimizer-info::t
                                           '#f))
                                         (_%name458810%_ _%name458805%_)
                                         (_%head458813%_ _%head458804%_)
                                         (_%premises458816%_
                                          _%premises458803%_)
                                         (_%rules458820%_ _%rules458807%_))
                                    (##fast-call
                                     gxc#__inference-add-rule!
                                     _%rules458820%_
                                     _%name458810%_
                                     _%head458813%_
                                     _%premises458816%_))))
                               (_%$%K458662458777%_
                                (lambda (_%code458749%_ _%name458750%_)
                                  (let ((_%proc458752%_
                                         (let ()
                                           (##fast-call
                                            gxc#optimizer-lookup-type
                                            _%name458750%_))))
                                    (if (##structure-instance-of?
                                         _%proc458752%_
                                         'gxc#!lambda::t)
                                        '#!void
                                        (let ()
                                          (declare (not safe))
                                          (gxc#raise-compile-error
                                           '"SSXI inline rule requires a procedure declaration"
                                           _%path458619%_
                                           _%name458750%_)))
                                    (let* ((_%type458754%_ _%proc458752%_)
                                           (_%code458757%_ _%code458749%_)
                                           (_%type458761%_ _%type458754%_))
                                      (##fast-call
                                       gxc#__install-compiled-inline-rule!
                                       _%type458761%_
                                       _%code458757%_))))))
                           (if (pair? _%$%record458649458737%_)
                               (let ((_%$%tl458729459183%_
                                      (##cdr _%$%record458649458737%_))
                                     (_%$%hd458728459181%_
                                      (##car _%$%record458649458737%_)))
                                 (if (##eq? _%$%hd458728459181%_ 'declare-type)
                                     (if (pair? _%$%tl458729459183%_)
                                         (let ((_%$%tl458731459188%_
                                                (##cdr _%$%tl458729459183%_))
                                               (_%$%hd458730459186%_
                                                (##car _%$%tl458729459183%_)))
                                           (if (pair? _%$%tl458731459188%_)
                                               (let ((_%$%tl458733459195%_
                                                      (##cdr _%$%tl458731459188%_))
                                                     (_%$%hd458732459193%_
                                                      (##car _%$%tl458731459188%_)))
                                                 (if (pair? _%$%tl458733459195%_)
                                                     (let ((_%$%tl458735459202%_
                                                            (##cdr _%$%tl458733459195%_))
                                                           (_%$%hd458734459200%_
                                                            (##car _%$%tl458733459195%_)))
                                                       (if (null? _%$%tl458735459202%_)
                                                           (let ((_%name459191%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd458730459186%_)
                         (_%type459198%_ _%$%hd458732459193%_)
                         (_%arity459205%_ _%$%hd458734459200%_))
                     (let ()
                       (declare (not safe))
                       (_%$%K458727459178%_
                        _%arity459205%_
                        _%type459198%_
                        _%name459191%_)))
                   (let () (declare (not safe)) (_%$%else458660458745%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (null? _%$%tl458733459195%_)
                                                         (let ((_%name459114%_
                                                                _%$%hd458730459186%_)
                                                               (_%type459121%_
                                                                _%$%hd458732459193%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%K458720459101%_
                                                              _%type459121%_
                                                              _%name459114%_)))
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%$%else458660458745%_)))))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%else458660458745%_))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%else458660458745%_)))
                                     (if (##eq? _%$%hd458728459181%_
                                                'declare-case-dispatch)
                                         (if (pair? _%$%tl458729459183%_)
                                             (let ((_%$%tl458717459082%_
                                                    (##cdr _%$%tl458729459183%_))
                                                   (_%$%hd458716459080%_
                                                    (##car _%$%tl458729459183%_)))
                                               (if (pair? _%$%tl458717459082%_)
                                                   (let ((_%$%tl458719459089%_
                                                          (##cdr _%$%tl458717459082%_))
                                                         (_%$%hd458718459087%_
                                                          (##car _%$%tl458717459082%_)))
                                                     (if (null? _%$%tl458719459089%_)
                                                         (let ((_%name459085%_
                                                                _%$%hd458716459080%_)
                                                               (_%type459092%_
                                                                _%$%hd458718459087%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%K458713459072%_
                                                              _%type459092%_
                                                              _%name459085%_)))
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%$%else458660458745%_))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%else458660458745%_))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else458660458745%_)))
                                         (if (##eq? _%$%hd458728459181%_
                                                    'declare-class)
                                             (if (pair? _%$%tl458729459183%_)
                                                 (let ((_%$%tl458710459000%_
                                                        (##cdr _%$%tl458729459183%_))
                                                       (_%$%hd458709458998%_
                                                        (##car _%$%tl458729459183%_)))
                                                   (if (pair? _%$%tl458710459000%_)
                                                       (let ((_%$%tl458712459007%_
                                                              (##cdr _%$%tl458710459000%_))
                                                             (_%$%hd458711459005%_
                                                              (##car _%$%tl458710459000%_)))
                                                         (if (null? _%$%tl458712459007%_)
                                                             (let ((_%name459003%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%hd458709458998%_)
                           (_%type459010%_ _%$%hd458711459005%_))
                       (let ()
                         (declare (not safe))
                         (_%$%K458706458990%_ _%type459010%_ _%name459003%_)))
                     (let () (declare (not safe)) (_%$%else458660458745%_))))
               (let () (declare (not safe)) (_%$%else458660458745%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%else458660458745%_)))
                                             (if (##eq? _%$%hd458728459181%_
                                                        'declare-builtin-class)
                                                 (if (pair? _%$%tl458729459183%_)
                                                     (let ((_%$%tl458703458971%_
                                                            (##cdr _%$%tl458729459183%_))
                                                           (_%$%hd458702458969%_
                                                            (##car _%$%tl458729459183%_)))
                                                       (if (pair? _%$%tl458703458971%_)
                                                           (let ((_%$%tl458705458978%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##cdr _%$%tl458703458971%_))
                         (_%$%hd458704458976%_ (##car _%$%tl458703458971%_)))
                     (if (null? _%$%tl458705458978%_)
                         (let ((_%name458974%_ _%$%hd458702458969%_)
                               (_%type458981%_ _%$%hd458704458976%_))
                           (let ()
                             (declare (not safe))
                             (_%$%K458699458961%_
                              _%type458981%_
                              _%name458974%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%else458660458745%_))))
                   (let () (declare (not safe)) (_%$%else458660458745%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%else458660458745%_)))
                                                 (if (##eq? _%$%hd458728459181%_
                                                            'declare-method)
                                                     (if (pair? _%$%tl458729459183%_)
                                                         (let ((_%$%tl458692458928%_
                                                                (##cdr _%$%tl458729459183%_))
                                                               (_%$%hd458691458926%_
                                                                (##car _%$%tl458729459183%_)))
                                                           (if (pair? _%$%tl458692458928%_)
                                                               (let ((_%$%tl458694458935%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##cdr _%$%tl458692458928%_))
                             (_%$%hd458693458933%_
                              (##car _%$%tl458692458928%_)))
                         (if (pair? _%$%tl458694458935%_)
                             (let ((_%$%tl458696458942%_
                                    (##cdr _%$%tl458694458935%_))
                                   (_%$%hd458695458940%_
                                    (##car _%$%tl458694458935%_)))
                               (if (pair? _%$%tl458696458942%_)
                                   (let ((_%$%tl458698458949%_
                                          (##cdr _%$%tl458696458942%_))
                                         (_%$%hd458697458947%_
                                          (##car _%$%tl458696458942%_)))
                                     (if (null? _%$%tl458698458949%_)
                                         (let ((_%klass458931%_
                                                _%$%hd458691458926%_)
                                               (_%method458938%_
                                                _%$%hd458693458933%_)
                                               (_%impl458945%_
                                                _%$%hd458695458940%_)
                                               (_%rebind?458952%_
                                                _%$%hd458697458947%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K458688458918%_
                                              _%rebind?458952%_
                                              _%impl458945%_
                                              _%method458938%_
                                              _%klass458931%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%else458660458745%_))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%else458660458745%_))))
                             (let ()
                               (declare (not safe))
                               (_%$%else458660458745%_))))
                       (let () (declare (not safe)) (_%$%else458660458745%_))))
                 (let () (declare (not safe)) (_%$%else458660458745%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (##eq? _%$%hd458728459181%_
                                                                'declare-predicate)
                                                         (if (pair? _%$%tl458729459183%_)
                                                             (let ((_%$%tl458687458902%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##cdr _%$%tl458729459183%_))
                           (_%$%hd458686458900%_ (##car _%$%tl458729459183%_)))
                       (let ((_%name458905%_ _%$%hd458686458900%_)
                             (_%clauses458907%_ _%$%tl458687458902%_))
                         (let ()
                           (declare (not safe))
                           (_%$%K458683458892%_
                            _%clauses458907%_
                            _%name458905%_))))
                     (let () (declare (not safe)) (_%$%else458660458745%_)))
                 (if (##eq? _%$%hd458728459181%_ 'declare-higher-order-summary)
                     (if (pair? _%$%tl458729459183%_)
                         (let ((_%$%tl458680458873%_
                                (##cdr _%$%tl458729459183%_))
                               (_%$%hd458679458871%_
                                (##car _%$%tl458729459183%_)))
                           (if (pair? _%$%tl458680458873%_)
                               (let ((_%$%tl458682458880%_
                                      (##cdr _%$%tl458680458873%_))
                                     (_%$%hd458681458878%_
                                      (##car _%$%tl458680458873%_)))
                                 (if (null? _%$%tl458682458880%_)
                                     (let ((_%name458876%_
                                            _%$%hd458679458871%_)
                                           (_%summary458883%_
                                            _%$%hd458681458878%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K458676458863%_
                                          _%summary458883%_
                                          _%name458876%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else458660458745%_))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%else458660458745%_))))
                         (let ()
                           (declare (not safe))
                           (_%$%else458660458745%_)))
                     (if (##eq? _%$%hd458728459181%_ 'declare-inference-rule)
                         (if (pair? _%$%tl458729459183%_)
                             (let ((_%$%tl458673458842%_
                                    (##cdr _%$%tl458729459183%_))
                                   (_%$%hd458672458840%_
                                    (##car _%$%tl458729459183%_)))
                               (if (pair? _%$%tl458673458842%_)
                                   (let ((_%$%tl458675458849%_
                                          (##cdr _%$%tl458673458842%_))
                                         (_%$%hd458674458847%_
                                          (##car _%$%tl458673458842%_)))
                                     (let ((_%name458845%_
                                            _%$%hd458672458840%_)
                                           (_%head458852%_
                                            _%$%hd458674458847%_)
                                           (_%premises458854%_
                                            _%$%tl458675458849%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K458669458832%_
                                          _%premises458854%_
                                          _%head458852%_
                                          _%name458845%_))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%else458660458745%_))))
                             (let ()
                               (declare (not safe))
                               (_%$%else458660458745%_)))
                         (if (##eq? _%$%hd458728459181%_ 'declare-inline-rule!)
                             (if (pair? _%$%tl458729459183%_)
                                 (let ((_%$%tl458666458787%_
                                        (##cdr _%$%tl458729459183%_))
                                       (_%$%hd458665458785%_
                                        (##car _%$%tl458729459183%_)))
                                   (if (pair? _%$%tl458666458787%_)
                                       (let ((_%$%tl458668458794%_
                                              (##cdr _%$%tl458666458787%_))
                                             (_%$%hd458667458792%_
                                              (##car _%$%tl458666458787%_)))
                                         (if (null? _%$%tl458668458794%_)
                                             (let ((_%name458790%_
                                                    _%$%hd458665458785%_)
                                                   (_%code458797%_
                                                    _%$%hd458667458792%_))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%K458662458777%_
                                                  _%code458797%_
                                                  _%name458790%_)))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else458660458745%_))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%else458660458745%_))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%else458660458745%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%else458660458745%_))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               (let ()
                                 (declare (not safe))
                                 (_%$%else458660458745%_)))))
                       (let () (declare (not safe)) (_%loop458645%_))))))))
          '#t))))
  (define gxc#read-ssxi!
    (lambda (_%path458584%_ _%id458585%_)
      (let* ((_%path458594%_ _%path458584%_) (_%id458599%_ _%id458585%_))
        (gxc#__read-ssxi! _%path458594%_ _%id458599%_))))
  (define gxc#__write-ssxi
    (lambda (_%id458557%_ _%records458558%_ _%port458559%_)
      (let ((_%id458568%_ _%id458557%_))
        (letrec ((_%emit458580%_
                  (lambda (_%record458582%_)
                    (if (and (pair? _%record458582%_)
                             (eq? (##car _%record458582%_) 'begin))
                        (for-each _%emit458580%_ (##cdr _%record458582%_))
                        (begin
                          (write _%record458582%_ _%port458559%_)
                          (newline _%port458559%_))))))
          (let ((__tmp461633
                 (cons 'gerbil-ssxi (cons '1 (cons _%id458568%_ '())))))
            (declare (not safe))
            (_%emit458580%_ __tmp461633))
          (let () (declare (not safe)) (_%emit458580%_ _%records458558%_))))))
  (define gxc#write-ssxi
    (lambda (_%id458534%_ _%records458535%_ _%port458536%_)
      (let ((_%id458545%_ _%id458534%_))
        (gxc#__write-ssxi _%id458545%_ _%records458535%_ _%port458536%_))))
  (define gxc#check-source__%
    (lambda (_%stx458298%_
             _%generate-specializers?458299%_
             _%sources458300%_
             _%emit-method458301%_)
      (letrec* ((_%rules458303%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '9
                  gxc#optimizer-info::t
                  '#f))
                (_%calls458306%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%writes458307%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%candidates458308%_
                 (let* ((_%stx458470%_ _%stx458298%_)
                        (_%rules458473%_ _%rules458303%_)
                        (_%sources458476%_ _%sources458300%_)
                        (_%calls458479%_ _%calls458306%_)
                        (_%writes458482%_ _%writes458307%_)
                        (_%rules458486%_ _%rules458473%_)
                        (_%sources458503%_
                         (let ((_%val458495%_ _%sources458476%_))
                           (if (or (not _%val458495%_)
                                   (##structure-direct-instance-of?
                                    _%val458495%_
                                    'HashTable::t))
                               _%val458495%_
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
                                    _%val458495%_))
                                 '#!void))))
                        (_%calls458506%_ _%calls458479%_)
                        (_%writes458509%_ _%writes458482%_))
                   (##fast-call
                    gxc#__collect-source-bindings__%
                    _%stx458470%_
                    _%rules458486%_
                    _%sources458503%_
                    _%calls458506%_
                    _%writes458509%_))))
        (let ()
          (##fast-call gxc#apply-collect-top-level-type-info _%stx458298%_))
        (let* ((_%stx458310%_ _%stx458298%_)
               (_%emit458315%_
                (lambda (_%decl458313%_)
                  (let ((_g461603_ gxc#optimizer-declare-method!)
                        (_g461604_ (cdr _%decl458313%_)))
                    (if (list? _g461604_)
                        (##apply _g461603_ _g461604_)
                        (apply _g461603_ _g461604_)))
                  (_%emit-method458301%_ _%decl458313%_)))
               (_%emit458322%_
                (let ((_%val458319%_ _%emit458315%_)) _%val458319%_)))
          (gxc#__collect-method-declarations__%
           '#f
           _%emit458322%_
           _%stx458310%_))
        (let* ((_%predicate-facts458350%_
                (let* ((_%stx458329%_ _%stx458298%_)
                       (_%rules458332%_ _%rules458303%_)
                       (_%candidates458335%_ _%candidates458308%_)
                       (_%rules458339%_ _%rules458332%_)
                       (_%candidates458346%_ _%candidates458335%_))
                  (##fast-call
                   gxc#__infer-predicate-summaries!
                   _%stx458329%_
                   _%rules458339%_
                   _%candidates458346%_)))
               (_%arithmetic458367%_
                (let* ((_%rules458352%_ _%rules458303%_)
                       (_%predicates458355%_ _%predicate-facts458350%_)
                       (_%rules458359%_ _%rules458352%_))
                  (##fast-call
                   gxc#__make-arithmetic-context
                   _%rules458359%_
                   _%predicates458355%_)))
               (_%stx458369%_
                (if _%generate-specializers?458299%_
                    (let ((__tmp461634
                           (let ()
                             (##fast-call
                              gxc#apply-generate-method-specializers
                              _%stx458298%_))))
                      (##fast-call gxc#apply-lift-top-lambdas __tmp461634))
                    _%stx458298%_)))
          (let () (##fast-call gxc#apply-collect-type-info _%stx458369%_))
          (let ((__tmp461636
                 (lambda ()
                   (letrec* ((_%guarded458373%_
                              (let ()
                                (##fast-call
                                 gxc#check-component-operations
                                 _%stx458369%_
                                 _%sources458300%_))))
                     (let ()
                       (##fast-call
                        gxc#refine-types!
                        _%guarded458373%_
                        _%calls458306%_
                        _%writes458307%_))
                     (let* ((_%pass458421%_
                             (let* ((_%calls458380%_ _%calls458306%_)
                                    (_%writes458383%_ _%writes458307%_)
                                    (_%changed?458386%_ '#f)
                                    (_%widen?458389%_ '#f)
                                    (_%calls458401%_ _%calls458380%_)
                                    (_%writes458417%_ _%writes458383%_))
                               (##fast-call
                                gxc#__make-::refine-type-info__%
                                '#f
                                _%changed?458386%_
                                _%widen?458389%_
                                _%calls458401%_
                                _%writes458417%_)))
                            (_%projections458424%_
                             (let ()
                               (declare (not safe))
                               (make-hash-table-eq)))
                            (_%checked458467%_
                             (let* ((_%stx458426%_ _%guarded458373%_)
                                    (_%rules458429%_ _%rules458303%_)
                                    (_%rewrite?458432%_
                                     _%generate-specializers?458299%_)
                                    (_%call-atoms458435%_
                                     _%predicate-facts458350%_)
                                    (_%refinement458438%_ _%pass458421%_)
                                    (_%projections458441%_
                                     _%projections458424%_)
                                    (_%arithmetic458444%_
                                     (let ()
                                       (##fast-call
                                        gxc#arithmetic-proof-lowerer
                                        _%arithmetic458367%_)))
                                    (_%rules458448%_ _%rules458429%_)
                                    (_%call-atoms458463%_
                                     (let ((_%val458460%_
                                            _%call-atoms458435%_))
                                       _%val458460%_)))
                               (##fast-call
                                gxc#__infer-source-checks
                                _%stx458426%_
                                _%rules458448%_
                                _%rewrite?458432%_
                                _%call-atoms458463%_
                                _%refinement458438%_
                                _%projections458441%_
                                _%arithmetic458444%_))))
                       (if (let ()
                             (##fast-call
                              unchecked-slot-ref
                              _%pass458421%_
                              'changed?))
                           (let ()
                             (##fast-call
                              gxc#refine-types!
                              _%checked458467%_
                              _%calls458306%_
                              _%writes458307%_))
                           '#!void)
                       (let ()
                         (##fast-call
                          gxc#apply-check-return-type__%
                          _%guarded458373%_
                          _%projections458424%_))
                       (if _%generate-specializers?458299%_
                           (let ()
                             (##fast-call
                              gxc#optimize-arithmetic__%
                              _%checked458467%_
                              _%rules458303%_
                              _%predicate-facts458350%_
                              _%arithmetic458367%_))
                           _%guarded458373%_)))))
                (__tmp461635
                 (let ()
                   (##fast-call
                    gxc#arithmetic-result-refiner
                    _%arithmetic458367%_))))
            (##fast-call
             call-with-parameters__1
             __tmp461636
             gxc#current-primitive-result-refiner
             __tmp461635))))))
  (define gxc#check-source__0
    (lambda (_%stx458516%_ _%generate-specializers?458517%_)
      (let* ((_%sources458519%_
              (let () (declare (not safe)) (make-hash-table-eq)))
             (_%emit-method458521%_ void))
        (gxc#check-source__%
         _%stx458516%_
         _%generate-specializers?458517%_
         _%sources458519%_
         _%emit-method458521%_))))
  (define gxc#check-source__1
    (lambda (_%stx458523%_ _%generate-specializers?458524%_ _%sources458525%_)
      (let ((_%emit-method458527%_ void))
        (gxc#check-source__%
         _%stx458523%_
         _%generate-specializers?458524%_
         _%sources458525%_
         _%emit-method458527%_))))
  (define gxc#check-source
    (lambda (_g461637_
             _g461638_
             #!optional
             (_g461639_ '#!missing-argument)
             (_g461640_ '#!missing-argument))
      (cond ((##eq? _g461639_ '#!missing-argument)
             (gxc#check-source__0 _g461637_ _g461638_))
            ((##eq? _g461640_ '#!missing-argument)
             (gxc#check-source__1 _g461637_ _g461638_ _g461639_))
            (else
             (gxc#check-source__% _g461637_ _g461638_ _g461639_ _g461640_)))))
  (define gxc#optimize-checked-source__%
    (lambda (_%stx458284%_ _%sources458285%_)
      (let ()
        (##fast-call gxc#apply-collect-top-level-declarations _%stx458284%_))
      (let ((__tmp461641
             (let ()
               (##fast-call gxc#apply-optimize-annotated _%stx458284%_))))
        (##fast-call
         gxc#apply-optimize-call__%
         __tmp461641
         _%sources458285%_))))
  (define gxc#optimize-checked-source__0
    (lambda (_%stx458290%_)
      (let ((_%sources458292%_ '#f))
        (gxc#optimize-checked-source__% _%stx458290%_ _%sources458292%_))))
  (define gxc#optimize-checked-source
    (lambda (_g461642_ #!optional (_g461643_ '#!missing-argument))
      (cond ((##eq? _g461643_ '#!missing-argument)
             (gxc#optimize-checked-source__0 _g461642_))
            (else (gxc#optimize-checked-source__% _g461642_ _g461643_)))))
  (define gxc#optimize-source
    (lambda (_%stx458279%_)
      (let ((_%sources458281%_
             (let () (declare (not safe)) (make-hash-table-eq))))
        (gxc#optimize-checked-source__%
         (gxc#check-source__1 _%stx458279%_ '#t _%sources458281%_)
         _%sources458281%_))))
  (define gxc#::generate-ssxi::t
    (let ((__tmp461645 (list gxc#::generate-runtime-empty::t))
          (__tmp461644 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::generate-ssxi::t
       '::generate-ssxi
       __tmp461645
       '()
       __tmp461644
       '#f)))
  (define gxc#::generate-ssxi?
    (let () (##fast-call __make-class-predicate gxc#::generate-ssxi::t)))
  (define gxc#make-::generate-ssxi
    (lambda _%$args458276%_
      (##apply make-instance gxc#::generate-ssxi::t _%$args458276%_)))
  (define gxc#::generate-ssxi-bind-methods!
    (let ((__tmp461646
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
      (##fast-call make-atomic-promise __tmp461646)))
  (define gxc#apply-generate-ssxi
    (lambda (_%stx458266%_)
      (force gxc#::generate-ssxi-bind-methods!)
      (let* ((_%self458269%_
              (let ((__obj461606 (##structure gxc#::generate-ssxi::t)))
                __obj461606))
             (__tmp461647
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self458269%_
                   _%stx458266%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp461647
         gxc#current-compile-method
         _%self458269%_))))
  (define gxc#generate-ssxi-begin-syntax%
    (lambda (_%self458226%_ _%stx458227%_)
      (let* ((_%$%g458229458239%_
              (lambda (_%$%g458230458236%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g458230458236%_))))
             (_%$%g458228458263%_
              (lambda (_%$%g458230458242%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g458230458242%_))
                    (let ((_%$%e458232458244%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g458230458242%_))))
                      (let ((_%$%hd458233458247%_ (##car _%$%e458232458244%_))
                            (_%$%tl458234458249%_ (##cdr _%$%e458232458244%_)))
                        (let ((__tmp461649
                               (lambda ()
                                 (let ()
                                   (##fast-call
                                    gxc#generate-runtime-begin%
                                    _%self458226%_
                                    _%stx458227%_))))
                              (__tmp461648
                               (fx+ (let ()
                                      (declare (not safe))
                                      (gx#current-expander-phi))
                                    '1)))
                          (##fast-call
                           call-with-parameters__1
                           __tmp461649
                           gx#current-expander-phi
                           __tmp461648))))
                    (let ()
                      (declare (not safe))
                      (_%$%g458229458239%_ _%$%g458230458242%_))))))
        (declare (not safe))
        (_%$%g458228458263%_ _%stx458227%_))))
  (define gxc#generate-ssxi-module%
    (lambda (_%self458165%_ _%stx458166%_)
      (let* ((_%$%g458168458182%_
              (lambda (_%$%g458169458179%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g458169458179%_))))
             (_%$%g458167458223%_
              (lambda (_%$%g458169458185%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g458169458185%_))
                    (let ((_%$%e458172458187%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g458169458185%_))))
                      (let ((_%$%hd458173458190%_ (##car _%$%e458172458187%_))
                            (_%$%tl458174458192%_ (##cdr _%$%e458172458187%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl458174458192%_))
                            (let ((_%$%e458175458195%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl458174458192%_))))
                              (let ((_%$%hd458176458198%_
                                     (##car _%$%e458175458195%_))
                                    (_%$%tl458177458200%_
                                     (##cdr _%$%e458175458195%_)))
                                (let* ((_%ctx458217%_
                                        (let ()
                                          (##fast-call
                                           gxc#compile-syntax-local-e__0
                                           _%$%hd458176458198%_)))
                                       (_%code458219%_
                                        (##structure-ref
                                         _%ctx458217%_
                                         '11
                                         gx#module-context::t
                                         '#f))
                                       (__tmp461650
                                        (lambda ()
                                          (let ()
                                            (##fast-call
                                             gxc#compile-e__1
                                             _%self458165%_
                                             _%code458219%_)))))
                                  (##fast-call
                                   call-with-parameters__1
                                   __tmp461650
                                   gx#current-expander-context
                                   _%ctx458217%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g458168458182%_ _%$%g458169458185%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g458168458182%_ _%$%g458169458185%_))))))
        (declare (not safe))
        (_%$%g458167458223%_ _%stx458166%_))))
  (define gxc#fixed-entry-arity
    (lambda (_%id457990%_ _%rhs457991%_)
      (if (fxzero? (let () (declare (not safe)) (gx#current-expander-phi)))
          (if (let () (##fast-call gxc#mutable-binding? _%id457990%_))
              '#f
              (let _%recur457993%_ ((_%expr457995%_ _%rhs457991%_))
                (let* ((_%__stx461327461328%_ _%expr457995%_)
                       (_%$%g457999458034%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx461327461328%_)))))
                  (let ((_%__kont461329461330%_
                         (lambda (_%$%g458001458149%_)
                           (let ()
                             (declare (not safe))
                             (_%recur457993%_ _%$%g458001458149%_))))
                        (_%__kont461331461332%_
                         (lambda (_%$%g458011458092%_)
                           (length (let ((__tmp461651
                                          (lambda (_%$%g458112458115%_
                                                   _%$%g458113458117%_)
                                            (cons _%$%g458112458115%_
                                                  _%$%g458113458117%_))))
                                     (##fast-call
                                      foldr__0
                                      __tmp461651
                                      '()
                                      _%$%g458011458092%_)))))
                        (_%__kont461335461336%_ (lambda () '#f)))
                    (let* ((_%__match461384461385%_
                            (lambda (_%$%e458012458046%_
                                     _%$%hd458013458049%_
                                     _%$%tl458014458051%_
                                     _%$%e458015458054%_
                                     _%$%hd458016458057%_
                                     _%$%tl458017458059%_
                                     _%__splice461333461334%_
                                     _%$%target458018458062%_
                                     _%$%tl458020458064%_)
                              (letrec ((_%$%loop458021458067%_
                                        (lambda (_%$%hd458019458070%_
                                                 _%$%arg458025458072%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%hd458019458070%_))
                                              (let ((_%$%e458022458074%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%hd458019458070%_))))
                                                (let ((_%$%lp-tl458024458079%_
                                                       (##cdr _%$%e458022458074%_))
                                                      (_%$%lp-hd458023458077%_
                                                       (##car _%$%e458022458074%_)))
                                                  (let ((__tmp461652
                                                         (cons _%$%lp-hd458023458077%_
                                                               _%$%arg458025458072%_)))
                                                    (declare (not safe))
                                                    (_%$%loop458021458067%_
                                                     _%$%lp-tl458024458079%_
                                                     __tmp461652))))
                                              (let ((_%$%arg458026458082%_
                                                     (reverse _%$%arg458025458072%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl458017458059%_))
                                                    (let ((_%$%e458027458084%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl458017458059%_))))
                                                      (let ((_%$%tl458029458089%_
                                                             (##cdr _%$%e458027458084%_))
                                                            (_%$%hd458028458087%_
                                                             (##car _%$%e458027458084%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl458029458089%_))
                                                            (_%__kont461331461332%_
                                                             _%$%arg458026458082%_)
                                                            (_%__kont461335461336%_))))
                                                    (_%__kont461335461336%_)))))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%loop458021458067%_
                                   _%$%target458018458062%_
                                   '())))))
                           (_%__match461368461369%_
                            (lambda (_%$%e458012458046%_
                                     _%$%hd458013458049%_
                                     _%$%tl458014458051%_)
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#lambda
                                     _%$%hd458013458049%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl458014458051%_))
                                      (let ((_%$%e458015458054%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl458014458051%_))))
                                        (let ((_%$%tl458017458059%_
                                               (##cdr _%$%e458015458054%_))
                                              (_%$%hd458016458057%_
                                               (##car _%$%e458015458054%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair/null?
                                                 _%$%hd458016458057%_))
                                              (let ((_%__splice461333461334%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#syntax-split-splice->vector
                                                        _%$%hd458016458057%_
                                                        '0))))
                                                (let ((_%$%tl458020458064%_
                                                       (##vector-ref
                                                        _%__splice461333461334%_
                                                        '1))
                                                      (_%$%target458018458062%_
                                                       (##vector-ref
                                                        _%__splice461333461334%_
                                                        '0)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl458020458064%_))
                                                      (_%__match461384461385%_
                                                       _%$%e458012458046%_
                                                       _%$%hd458013458049%_
                                                       _%$%tl458014458051%_
                                                       _%$%e458015458054%_
                                                       _%$%hd458016458057%_
                                                       _%$%tl458017458059%_
                                                       _%__splice461333461334%_
                                                       _%$%target458018458062%_
                                                       _%$%tl458020458064%_)
                                                      (_%__kont461335461336%_))))
                                              (_%__kont461335461336%_))))
                                      (_%__kont461335461336%_))
                                  (_%__kont461335461336%_)))))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx461327461328%_))
                          (let ((_%$%e458002458125%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx461327461328%_))))
                            (let ((_%$%tl458004458130%_
                                   (##cdr _%$%e458002458125%_))
                                  (_%$%hd458003458128%_
                                   (##car _%$%e458002458125%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd458003458128%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#begin-annotation
                                         _%$%hd458003458128%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl458004458130%_))
                                          (let ((_%$%e458005458133%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl458004458130%_))))
                                            (let ((_%$%tl458007458138%_
                                                   (##cdr _%$%e458005458133%_))
                                                  (_%$%hd458006458136%_
                                                   (##car _%$%e458005458133%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl458007458138%_))
                                                  (let ((_%$%e458008458141%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl458007458138%_))))
                                                    (let ((_%$%tl458010458146%_
                                                           (##cdr _%$%e458008458141%_))
                                                          (_%$%hd458009458144%_
                                                           (##car _%$%e458008458141%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl458010458146%_))
                                                          (_%__kont461329461330%_
                                                           _%$%hd458009458144%_)
                                                          (_%__kont461335461336%_))))
                                                  (_%__kont461335461336%_))))
                                          (_%__kont461335461336%_))
                                      (_%__match461368461369%_
                                       _%$%e458002458125%_
                                       _%$%hd458003458128%_
                                       _%$%tl458004458130%_))
                                  (_%__kont461335461336%_))))
                          (_%__kont461335461336%_)))))))
          '#f)))
  (define gxc#generate-ssxi-define-values%
    (lambda (_%self457658%_ _%stx457659%_)
      (letrec* ((_%generate-type457661%_
                 (lambda (_%sym457934%_)
                   (let ((_%$e457936%_
                          (let ()
                            (##fast-call
                             gxc#optimizer-lookup-class
                             _%sym457934%_))))
                     (if _%$e457936%_
                         (let ((_%klass457939%_ _%$e457936%_))
                           (let ()
                             (declare (not safe))
                             (gxc#verbose
                              '"generate class decl"
                              _%sym457934%_))
                           (cons 'declare-class
                                 (cons _%sym457934%_
                                       (cons (let ((__method461610
                                                    (let ()
                                                      (##fast-call
                                                       method-ref
                                                       _%klass457939%_
                                                       'typedecl))))
                                               (if __method461610
                                                   (let ()
                                                     (declare (not safe))
                                                     (__method461610
                                                      _%klass457939%_))
                                                   (begin
                                                     (let ()
                                                       (declare (not safe))
                                                       (error '"Missing method"
                                                              _%klass457939%_
                                                              'typedecl))
                                                     '#!void)))
                                             '()))))
                         (let ((_%$e457941%_
                                (let ()
                                  (##fast-call
                                   gxc#optimizer-lookup-type
                                   _%sym457934%_))))
                           (if _%$e457941%_
                               (let ((_%type457944%_ _%$e457941%_))
                                 (let ()
                                   (declare (not safe))
                                   (gxc#verbose
                                    '"generate typedecl "
                                    _%sym457934%_
                                    '" "
                                    _%type457944%_))
                                 (if (##structure-instance-of?
                                      _%type457944%_
                                      'gxc#!class::t)
                                     (cons 'declare-type
                                           (cons _%sym457934%_
                                                 (cons (cons '@type
                                                             (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##fast-call
                              gxc#optimizer-lookup-class-name
                              _%type457944%_))
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (if (and (##structure-instance-of?
                                               _%type457944%_
                                               'gxc#!kw-lambda::t)
                                              (let ((__tmp461653
                                                     (##unchecked-structure-ref
                                                      _%type457944%_
                                                      '4
                                                      '#f
                                                      '#f)))
                                                (##fast-call
                                                 gxc#gensym-reference?
                                                 __tmp461653)))
                                         '(begin)
                                         (let ((_%$e457983%_
                                                (if (##structure-instance-of?
                                                     _%type457944%_
                                                     'gxc#!forall::t)
                                                    (let* ((_%h457957%_
                                                            (let ()
                                                              (##fast-call
                                                               gxc#optimizer-case-dispatch)))
                                                           (_%key457960%_
                                                            _%sym457934%_)
                                                           (_%key457981%_
                                                            (let ((_%owner457973%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%h457957%_)
                          (_%candidate457975%_ _%key457960%_))
                      _%candidate457975%_)))
              (##fast-call __hash-get _%h457957%_ _%key457981%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#f)))
                                           (if _%$e457983%_
                                               (let ((_%dispatch457986%_
                                                      _%$e457983%_))
                                                 (cons 'begin
                                                       (cons (cons 'declare-type
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%sym457934%_
                                 (cons (let ((__method461608
                                              (let ()
                                                (##fast-call
                                                 method-ref
                                                 _%type457944%_
                                                 'typedecl))))
                                         (if __method461608
                                             (let ()
                                               (declare (not safe))
                                               (__method461608 _%type457944%_))
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (error '"Missing method"
                                                        _%type457944%_
                                                        'typedecl))
                                               '#!void)))
                                       '())))
                     (cons (cons 'declare-case-dispatch
                                 (cons _%sym457934%_
                                       (cons (let ((__method461609
                                                    (let ()
                                                      (##fast-call
                                                       method-ref
                                                       _%dispatch457986%_
                                                       'typedecl))))
                                               (if __method461609
                                                   (let ()
                                                     (declare (not safe))
                                                     (__method461609
                                                      _%dispatch457986%_))
                                                   (begin
                                                     (let ()
                                                       (declare (not safe))
                                                       (error '"Missing method"
                                                              _%dispatch457986%_
                                                              'typedecl))
                                                     '#!void)))
                                             '())))
                           '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (cons 'declare-type
                                                     (cons _%sym457934%_
                                                           (cons (let ((__method461607
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (let ()
                                  (##fast-call
                                   method-ref
                                   _%type457944%_
                                   'typedecl))))
                           (if __method461607
                               (let ()
                                 (declare (not safe))
                                 (__method461607 _%type457944%_))
                               (begin
                                 (let ()
                                   (declare (not safe))
                                   (error '"Missing method"
                                          _%type457944%_
                                          'typedecl))
                                 '#!void)))
                         '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               '(begin)))))))
                (_%generate-e__460880460881%_
                 (lambda (_%id457841%_ _%rhs457842%_)
                   (let* ((_%sym457844%_
                           (if (let ()
                                 (##fast-call gx#identifier? _%id457841%_))
                               (let ()
                                 (##fast-call
                                  gxc#identifier-symbol
                                  _%id457841%_))
                               '#f))
                          (_%type457846%_
                           (let ()
                             (declare (not safe))
                             (_%generate-type457661%_ _%sym457844%_)))
                          (_%type457904%_
                           (let ((_%$e457848%_
                                  (if _%rhs457842%_
                                      (if (eq? (##car _%type457846%_)
                                               'declare-type)
                                          (gxc#fixed-entry-arity
                                           _%id457841%_
                                           _%rhs457842%_)
                                          '#f)
                                      '#f)))
                             (if _%$e457848%_
                                 (let ((_%arity457851%_ _%$e457848%_))
                                   (let* ((_%h457863%_
                                           (##structure-ref
                                            (let ()
                                              (declare (not safe))
                                              (gxc#current-compile-optimizer-info))
                                            '8
                                            gxc#optimizer-info::t
                                            '#f))
                                          (_%key457866%_ _%sym457844%_)
                                          (_%value457869%_ _%arity457851%_)
                                          (_%key457891%_
                                           (let ((_%owner457883%_ _%h457863%_)
                                                 (_%candidate457885%_
                                                  _%key457866%_))
                                             _%candidate457885%_))
                                          (_%value457901%_
                                           (let ((_%owner457893%_ _%h457863%_)
                                                 (_%candidate457895%_
                                                  _%value457869%_))
                                             _%candidate457895%_)))
                                     (##fast-call
                                      __hash-put!
                                      _%h457863%_
                                      _%key457891%_
                                      _%value457901%_))
                                   (append _%type457846%_
                                           (cons _%arity457851%_ '())))
                                 _%type457846%_)))
                          (_%proofs457921%_
                           (let* ((_%rules457906%_
                                   (##structure-ref
                                    (let ()
                                      (declare (not safe))
                                      (gxc#current-compile-optimizer-info))
                                    '9
                                    gxc#optimizer-info::t
                                    '#f))
                                  (_%name457909%_ _%sym457844%_)
                                  (_%rules457913%_ _%rules457906%_))
                             (##fast-call
                              gxc#__binding-proof-declarations
                              _%rules457913%_
                              _%name457909%_))))
                     (if (null? _%proofs457921%_)
                         _%type457904%_
                         (cons 'begin
                               (cons _%type457904%_ _%proofs457921%_))))))
                (_%generate-e__0__460882460883%_
                 (lambda (_%id457927%_)
                   (let ((_%rhs457929%_ '#f))
                     (declare (not safe))
                     (_%generate-e__460880460881%_
                      _%id457927%_
                      _%rhs457929%_))))
                (_%generate-e457662%_
                 (lambda (_g461654_ #!optional (_g461655_ '#!missing-argument))
                   (cond ((##eq? _g461655_ '#!missing-argument)
                          ((lambda (_%id457927%_)
                             (let ()
                               (declare (not safe))
                               (_%generate-e__0__460882460883%_ _%id457927%_)))
                           _g461654_))
                         (else
                          ((lambda (_%id457931%_ _%rhs457932%_)
                             (let ()
                               (declare (not safe))
                               (_%generate-e__460880460881%_
                                _%id457931%_
                                _%rhs457932%_)))
                           _g461654_
                           _g461655_))))))
        (let* ((_%__stx461387461388%_ _%stx457659%_)
               (_%$%g457667457706%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx461387461388%_)))))
          (let ((_%__kont461389461390%_
                 (lambda (_%$%g457669457820%_ _%$%g457670457821%_)
                   (let ()
                     (declare (not safe))
                     (_%generate-e__460880460881%_
                      _%$%g457670457821%_
                      _%$%g457669457820%_))))
                (_%__kont461391461392%_
                 (lambda (_%$%g457683457757%_)
                   (let ((_%types457781%_
                          (map _%generate-e457662%_
                               (let ((__tmp461656
                                      (lambda (_%$%g457773457776%_
                                               _%$%g457774457778%_)
                                        (cons _%$%g457773457776%_
                                              _%$%g457774457778%_))))
                                 (##fast-call
                                  foldr__0
                                  __tmp461656
                                  '()
                                  _%$%g457683457757%_)))))
                     (cons 'begin _%types457781%_)))))
            (let* ((_%__match461442461443%_
                    (lambda (_%$%e457684457711%_
                             _%$%hd457685457714%_
                             _%$%tl457686457716%_
                             _%$%e457687457719%_
                             _%$%hd457688457722%_
                             _%$%tl457689457724%_
                             _%__splice461393461394%_
                             _%$%target457690457727%_
                             _%$%tl457692457729%_)
                      (letrec ((_%$%loop457693457732%_
                                (lambda (_%$%hd457691457735%_
                                         _%$%id457697457737%_)
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%hd457691457735%_))
                                      (let ((_%$%e457694457739%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%hd457691457735%_))))
                                        (let ((_%$%lp-tl457696457744%_
                                               (##cdr _%$%e457694457739%_))
                                              (_%$%lp-hd457695457742%_
                                               (##car _%$%e457694457739%_)))
                                          (let ((__tmp461657
                                                 (cons _%$%lp-hd457695457742%_
                                                       _%$%id457697457737%_)))
                                            (declare (not safe))
                                            (_%$%loop457693457732%_
                                             _%$%lp-tl457696457744%_
                                             __tmp461657))))
                                      (let ((_%$%id457698457747%_
                                             (reverse _%$%id457697457737%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl457689457724%_))
                                            (let ((_%$%e457699457749%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl457689457724%_))))
                                              (let ((_%$%tl457701457754%_
                                                     (##cdr _%$%e457699457749%_))
                                                    (_%$%hd457700457752%_
                                                     (##car _%$%e457699457749%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl457701457754%_))
                                                    (_%__kont461391461392%_
                                                     _%$%id457698457747%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g457667457706%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g457667457706%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop457693457732%_
                           _%$%target457690457727%_
                           '())))))
                   (_%__match461434461435%_
                    (lambda (_%$%e457684457711%_
                             _%$%hd457685457714%_
                             _%$%tl457686457716%_
                             _%$%e457687457719%_
                             _%$%hd457688457722%_
                             _%$%tl457689457724%_)
                      (if (let ()
                            (##fast-call
                             gx#stx-pair/null?
                             _%$%hd457688457722%_))
                          (let ((_%__splice461393461394%_
                                 (let ()
                                   (##fast-call
                                    gx#syntax-split-splice->vector
                                    _%$%hd457688457722%_
                                    '0))))
                            (let ((_%$%tl457692457729%_
                                   (##vector-ref _%__splice461393461394%_ '1))
                                  (_%$%target457690457727%_
                                   (##vector-ref _%__splice461393461394%_ '0)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl457692457729%_))
                                  (_%__match461442461443%_
                                   _%$%e457684457711%_
                                   _%$%hd457685457714%_
                                   _%$%tl457686457716%_
                                   _%$%e457687457719%_
                                   _%$%hd457688457722%_
                                   _%$%tl457689457724%_
                                   _%__splice461393461394%_
                                   _%$%target457690457727%_
                                   _%$%tl457692457729%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g457667457706%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g457667457706%_))))))
              (if (let () (##fast-call gx#stx-pair? _%__stx461387461388%_))
                  (let ((_%$%e457671457788%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx461387461388%_))))
                    (let ((_%$%tl457673457793%_ (##cdr _%$%e457671457788%_))
                          (_%$%hd457672457791%_ (##car _%$%e457671457788%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl457673457793%_))
                          (let ((_%$%e457674457796%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl457673457793%_))))
                            (let ((_%$%tl457676457801%_
                                   (##cdr _%$%e457674457796%_))
                                  (_%$%hd457675457799%_
                                   (##car _%$%e457674457796%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd457675457799%_))
                                  (let ((_%$%e457677457804%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd457675457799%_))))
                                    (let ((_%$%tl457679457809%_
                                           (##cdr _%$%e457677457804%_))
                                          (_%$%hd457678457807%_
                                           (##car _%$%e457677457804%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl457679457809%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl457676457801%_))
                                              (let ((_%$%e457680457812%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl457676457801%_))))
                                                (let ((_%$%tl457682457817%_
                                                       (##cdr _%$%e457680457812%_))
                                                      (_%$%hd457681457815%_
                                                       (##car _%$%e457680457812%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl457682457817%_))
                                                      (_%__kont461389461390%_
                                                       _%$%hd457681457815%_
                                                       _%$%hd457678457807%_)
                                                      (_%__match461434461435%_
                                                       _%$%e457671457788%_
                                                       _%$%hd457672457791%_
                                                       _%$%tl457673457793%_
                                                       _%$%e457674457796%_
                                                       _%$%hd457675457799%_
                                                       _%$%tl457676457801%_))))
                                              (_%__match461434461435%_
                                               _%$%e457671457788%_
                                               _%$%hd457672457791%_
                                               _%$%tl457673457793%_
                                               _%$%e457674457796%_
                                               _%$%hd457675457799%_
                                               _%$%tl457676457801%_))
                                          (_%__match461434461435%_
                                           _%$%e457671457788%_
                                           _%$%hd457672457791%_
                                           _%$%tl457673457793%_
                                           _%$%e457674457796%_
                                           _%$%hd457675457799%_
                                           _%$%tl457676457801%_))))
                                  (_%__match461434461435%_
                                   _%$%e457671457788%_
                                   _%$%hd457672457791%_
                                   _%$%tl457673457793%_
                                   _%$%e457674457796%_
                                   _%$%hd457675457799%_
                                   _%$%tl457676457801%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g457667457706%_)))))
                  (let () (declare (not safe)) (_%$%g457667457706%_)))))))))
  (define gxc#::method-declarations::t
    (let ((__tmp461659 (list gxc#::void::t))
          (__tmp461658 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::method-declarations::t
       '::method-declarations
       __tmp461659
       '(emit)
       __tmp461658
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
    (lambda (_%@@keywords457619%_ _%$%emit457616457620%_)
      (let* ((_%emit457623%_
              (if (eq? _%$%emit457616457620%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'emit:))
                  _%$%emit457616457620%_))
             (_%emit457633%_ _%emit457623%_))
        (##structure gxc#::method-declarations::t _%emit457633%_))))
  (define gxc#__make-::method-declarations__@
    (letrec ((_g461661_
              (lambda (_g461662_
                       #!optional
                       (_g461664_ '#!missing-argument)
                       #!rest
                       _g461663_)
                (if (##vector? _g461662_)
                    (let _g461665_ ((_g461667_ _g461664_) (_g461668_ #f))
                      (cond ((##not (##pair? _g461667_))
                             (##apply gxc#__make-::method-declarations__%
                                      #f
                                      absent-value
                                      _g461664_))
                            ((##keyword? (##car _g461667_))
                             (let _g461666_ ((_g461667_ _g461667_)
                                             (_g461660_ absent-value))
                               (if (##pair? _g461667_)
                                   (let ((_g461669_ (##car _g461667_))
                                         (_g461670_ (##cdr _g461667_)))
                                     (cond ((##not (##pair? _g461670_))
                                            (##apply keyword-dispatch
                                                     _g461662_
                                                     _g461661_
                                                     _g461664_))
                                           ((and (##eq? _g461669_ 'emit:)
                                                 (##eq? _g461660_
                                                        absent-value))
                                            (_g461666_
                                             (##cdr _g461670_)
                                             (##car _g461670_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g461662_
                                                     _g461661_
                                                     _g461664_))))
                                   (if _g461668_
                                       (begin
                                         (##set-cdr! _g461668_ '())
                                         (##apply gxc#__make-::method-declarations__%
                                                  #f
                                                  _g461660_
                                                  _g461664_))
                                       (gxc#__make-::method-declarations__%
                                        #f
                                        _g461660_)))))
                            ((or (##eq? (##car _g461667_) '#!key)
                                 (##eq? (##car _g461667_) '#!rest))
                             (##apply keyword-dispatch
                                      _g461662_
                                      _g461661_
                                      _g461664_))
                            (else (_g461665_ (##cdr _g461667_) _g461667_))))
                    (##apply gxc#__make-::method-declarations__%
                             _g461662_
                             (symbolic-table-ref _g461662_ 'emit: absent-value)
                             (if (##eq? _g461664_ '#!missing-argument)
                                 _g461663_
                                 (##cons _g461664_ _g461663_)))))))
      _g461661_))
  (define gxc#__make-::method-declarations
    (lambda _%$%args457617457655%_
      (gxc#__make-::method-declarations__@ '#(emit:) _%$%args457617457655%_)))
  (define gxc#make-::method-declarations__%
    (lambda (_%@@keywords457573%_ _%$%emit457570457574%_)
      (let* ((_%emit457577%_
              (if (eq? _%$%emit457570457574%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'emit:))
                  _%$%emit457570457574%_))
             (_%emit457590%_
              (let ((_%val457587%_ _%emit457577%_))
                (if (procedure? _%val457587%_)
                    _%val457587%_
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
                         _%val457587%_))
                      '#!void)))))
        (gxc#__make-::method-declarations__% '#f _%emit457590%_))))
  (define gxc#make-::method-declarations__@
    (letrec ((_g461672_
              (lambda (_g461673_
                       #!optional
                       (_g461675_ '#!missing-argument)
                       #!rest
                       _g461674_)
                (if (##vector? _g461673_)
                    (let _g461676_ ((_g461678_ _g461675_) (_g461679_ #f))
                      (cond ((##not (##pair? _g461678_))
                             (##apply gxc#make-::method-declarations__%
                                      #f
                                      absent-value
                                      _g461675_))
                            ((##keyword? (##car _g461678_))
                             (let _g461677_ ((_g461678_ _g461678_)
                                             (_g461671_ absent-value))
                               (if (##pair? _g461678_)
                                   (let ((_g461680_ (##car _g461678_))
                                         (_g461681_ (##cdr _g461678_)))
                                     (cond ((##not (##pair? _g461681_))
                                            (##apply keyword-dispatch
                                                     _g461673_
                                                     _g461672_
                                                     _g461675_))
                                           ((and (##eq? _g461680_ 'emit:)
                                                 (##eq? _g461671_
                                                        absent-value))
                                            (_g461677_
                                             (##cdr _g461681_)
                                             (##car _g461681_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g461673_
                                                     _g461672_
                                                     _g461675_))))
                                   (if _g461679_
                                       (begin
                                         (##set-cdr! _g461679_ '())
                                         (##apply gxc#make-::method-declarations__%
                                                  #f
                                                  _g461671_
                                                  _g461675_))
                                       (gxc#make-::method-declarations__%
                                        #f
                                        _g461671_)))))
                            ((or (##eq? (##car _g461678_) '#!key)
                                 (##eq? (##car _g461678_) '#!rest))
                             (##apply keyword-dispatch
                                      _g461673_
                                      _g461672_
                                      _g461675_))
                            (else (_g461676_ (##cdr _g461678_) _g461678_))))
                    (##apply gxc#make-::method-declarations__%
                             _g461673_
                             (symbolic-table-ref _g461673_ 'emit: absent-value)
                             (if (##eq? _g461675_ '#!missing-argument)
                                 _g461674_
                                 (##cons _g461675_ _g461674_)))))))
      _g461672_))
  (define gxc#make-::method-declarations
    (lambda _%$%args457571457612%_
      (gxc#make-::method-declarations__@ '#(emit:) _%$%args457571457612%_)))
  (define gxc#__::method-declarations-emit-set!
    (lambda (_%$obj457544%_ _%emit457545%_)
      (let* ((_%$obj457554%_ _%$obj457544%_) (_%emit457559%_ _%emit457545%_))
        (##unchecked-structure-set!
         _%$obj457554%_
         _%emit457559%_
         '1
         '#f
         '#f))))
  (define gxc#::method-declarations-emit-set!
    (lambda (_%$obj457511%_ _%emit457513%_)
      (let* ((_%$obj457526%_
              (let ((_%val457523%_ _%$obj457511%_))
                (if (##structure-direct-instance-of?
                     _%val457523%_
                     'gxc#::method-declarations::t)
                    _%val457523%_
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
                         _%val457523%_))
                      '#!void))))
             (_%emit457534%_
              (let ((_%val457531%_ _%emit457513%_))
                (if (procedure? _%val457531%_)
                    _%val457531%_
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
                         _%val457531%_))
                      '#!void)))))
        (gxc#__::method-declarations-emit-set!
         _%$obj457526%_
         _%emit457534%_))))
  (define gxc#::method-declarations-bind-methods!
    (let ((__tmp461682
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
      (##fast-call make-atomic-promise __tmp461682)))
  (define gxc#__collect-method-declarations__%
    (lambda (_%@@keywords457452%_ _%$%emit457449457453%_ _%stx457454%_)
      (let* ((_%emit457456%_
              (if (eq? _%$%emit457449457453%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'emit:))
                  _%$%emit457449457453%_))
             (_%emit457466%_ _%emit457456%_))
        (force gxc#::method-declarations-bind-methods!)
        (let* ((_%self457492%_
                (let* ((_%emit457478%_ _%emit457466%_)
                       (_%emit457485%_
                        (let ((_%val457482%_ _%emit457478%_)) _%val457482%_)))
                  (gxc#__make-::method-declarations__% '#f _%emit457485%_)))
               (__tmp461683
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self457492%_
                     _%stx457454%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp461683
           gxc#current-compile-method
           _%self457492%_)))))
  (define gxc#__collect-method-declarations__@
    (letrec ((_g461685_
              (lambda (_g461686_
                       #!optional
                       (_g461688_ '#!missing-argument)
                       #!rest
                       _g461687_)
                (if (##vector? _g461686_)
                    (let _g461689_ ((_g461691_ _g461688_) (_g461692_ #f))
                      (cond ((##not (##pair? _g461691_))
                             (##apply gxc#__collect-method-declarations__%
                                      #f
                                      absent-value
                                      _g461688_))
                            ((##keyword? (##car _g461691_))
                             (let _g461690_ ((_g461691_ _g461691_)
                                             (_g461684_ absent-value))
                               (if (##pair? _g461691_)
                                   (let ((_g461693_ (##car _g461691_))
                                         (_g461694_ (##cdr _g461691_)))
                                     (cond ((##not (##pair? _g461694_))
                                            (##apply keyword-dispatch
                                                     _g461686_
                                                     _g461685_
                                                     _g461688_))
                                           ((and (##eq? _g461693_ 'emit:)
                                                 (##eq? _g461684_
                                                        absent-value))
                                            (_g461690_
                                             (##cdr _g461694_)
                                             (##car _g461694_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g461686_
                                                     _g461685_
                                                     _g461688_))))
                                   (if _g461692_
                                       (begin
                                         (##set-cdr! _g461692_ '())
                                         (##apply gxc#__collect-method-declarations__%
                                                  #f
                                                  _g461684_
                                                  _g461688_))
                                       (gxc#__collect-method-declarations__%
                                        #f
                                        _g461684_)))))
                            ((or (##eq? (##car _g461691_) '#!key)
                                 (##eq? (##car _g461691_) '#!rest))
                             (##apply keyword-dispatch
                                      _g461686_
                                      _g461685_
                                      _g461688_))
                            (else (_g461689_ (##cdr _g461691_) _g461691_))))
                    (##apply gxc#__collect-method-declarations__%
                             _g461686_
                             (symbolic-table-ref _g461686_ 'emit: absent-value)
                             (if (##eq? _g461688_ '#!missing-argument)
                                 _g461687_
                                 (##cons _g461688_ _g461687_)))))))
      _g461685_))
  (define gxc#__collect-method-declarations
    (lambda _%$%args457450457507%_
      (gxc#__collect-method-declarations__@ '#(emit:) _%$%args457450457507%_)))
  (define gxc#collect-method-declarations__%
    (lambda (_%@@keywords457405%_ _%$%emit457402457406%_ _%stx457407%_)
      (let* ((_%emit457410%_
              (if (eq? _%$%emit457402457406%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'emit:))
                  _%$%emit457402457406%_))
             (_%emit457423%_
              (let ((_%val457420%_ _%emit457410%_))
                (if (procedure? _%val457420%_)
                    _%val457420%_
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
                         _%val457420%_))
                      '#!void)))))
        (gxc#__collect-method-declarations__%
         '#f
         _%emit457423%_
         _%stx457407%_))))
  (define gxc#collect-method-declarations__@
    (letrec ((_g461696_
              (lambda (_g461697_
                       #!optional
                       (_g461699_ '#!missing-argument)
                       #!rest
                       _g461698_)
                (if (##vector? _g461697_)
                    (let _g461700_ ((_g461702_ _g461699_) (_g461703_ #f))
                      (cond ((##not (##pair? _g461702_))
                             (##apply gxc#collect-method-declarations__%
                                      #f
                                      absent-value
                                      _g461699_))
                            ((##keyword? (##car _g461702_))
                             (let _g461701_ ((_g461702_ _g461702_)
                                             (_g461695_ absent-value))
                               (if (##pair? _g461702_)
                                   (let ((_g461704_ (##car _g461702_))
                                         (_g461705_ (##cdr _g461702_)))
                                     (cond ((##not (##pair? _g461705_))
                                            (##apply keyword-dispatch
                                                     _g461697_
                                                     _g461696_
                                                     _g461699_))
                                           ((and (##eq? _g461704_ 'emit:)
                                                 (##eq? _g461695_
                                                        absent-value))
                                            (_g461701_
                                             (##cdr _g461705_)
                                             (##car _g461705_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g461697_
                                                     _g461696_
                                                     _g461699_))))
                                   (if _g461703_
                                       (begin
                                         (##set-cdr! _g461703_ '())
                                         (##apply gxc#collect-method-declarations__%
                                                  #f
                                                  _g461695_
                                                  _g461699_))
                                       (gxc#collect-method-declarations__%
                                        #f
                                        _g461695_)))))
                            ((or (##eq? (##car _g461702_) '#!key)
                                 (##eq? (##car _g461702_) '#!rest))
                             (##apply keyword-dispatch
                                      _g461697_
                                      _g461696_
                                      _g461699_))
                            (else (_g461700_ (##cdr _g461702_) _g461702_))))
                    (##apply gxc#collect-method-declarations__%
                             _g461697_
                             (symbolic-table-ref _g461697_ 'emit: absent-value)
                             (if (##eq? _g461699_ '#!missing-argument)
                                 _g461698_
                                 (##cons _g461699_ _g461698_)))))))
      _g461696_))
  (define gxc#collect-method-declarations
    (lambda _%$%args457403457445%_
      (gxc#collect-method-declarations__@ '#(emit:) _%$%args457403457445%_)))
  (define gxc#__collect-method-declaration%
    (lambda (_%self457374%_ _%stx457375%_)
      (let* ((_%self457384%_ _%self457374%_)
             (_%$%decl457395457397%_
              (let () (##fast-call gxc#method-declaration _%stx457375%_))))
        (if _%$%decl457395457397%_
            (let* ((_%decl457399%_ _%$%decl457395457397%_)
                   (__tmp461706
                    (##unchecked-structure-ref _%self457384%_ '1 '#f '#f)))
              (declare (not safe))
              (__tmp461706 _%decl457399%_))
            '#f))))
  (define gxc#collect-method-declaration%
    (lambda (_%self457352%_ _%stx457353%_)
      (let ((_%self457362%_ _%self457352%_))
        (gxc#__collect-method-declaration% _%self457362%_ _%stx457353%_))))
  (define gxc#generate-ssxi-begin-annotation%
    (lambda (_%self457050%_ _%stx457051%_)
      (let* ((_%__stx461445461446%_ _%stx457051%_)
             (_%$%g457055457119%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx461445461446%_)))))
        (let ((_%__kont461447461448%_
               (lambda (_%$%g457057457314%_
                        _%$%g457058457315%_
                        _%$%g457059457316%_)
                 (let* ((_%rule457339%_
                         (let ()
                           (##fast-call
                            gxc#procedure-specializer-rule
                            _%$%g457059457316%_
                            _%$%g457058457315%_
                            _%$%g457057457314%_)))
                        (_%binding457341%_
                         (let ()
                           (##fast-call
                            gxc#compile-resolve-identifier
                            _%$%g457057457314%_)))
                        (_%signature457346%_
                         (let ((__tmp461707
                                (##structure-ref
                                 _%binding457341%_
                                 '5
                                 gx#runtime-binding::t
                                 '#f)))
                           (##fast-call
                            gxc#optimizer-meta-type-expression
                            _%stx457051%_
                            __tmp461707))))
                   (cons 'begin
                         (cons (cons 'declare-type
                                     (cons (let ()
                                             (##fast-call
                                              gxc#identifier-symbol
                                              _%$%g457057457314%_))
                                           (cons (cons '@type
                                                       (cons _%signature457346%_
                                                             '()))
                                                 '())))
                               (cons (cons 'declare-inference-rule
                                           (cons (list-ref _%rule457339%_ '3)
                                                 (cons _%rule457339%_ '())))
                                     '()))))))
              (_%__kont461449461450%_
               (lambda (_%$%g457081457225%_ _%$%g457082457226%_)
                 (let* ((_%id457248%_
                         (let ()
                           (##fast-call
                            gxc#identifier-symbol
                            _%$%g457082457226%_)))
                        (_%type457250%_
                         (let ()
                           (##fast-call
                            gxc#optimizer-lookup-type
                            _%id457248%_))))
                   (cons 'declare-inline-rule!
                         (cons _%id457248%_
                               (cons (##structure-ref
                                      _%type457250%_
                                      '6
                                      gxc#!lambda::t
                                      '#f)
                                     '()))))))
              (_%__kont461451461452%_
               (lambda (_%$%g457104457148%_ _%$%g457105457149%_) '(begin))))
          (let* ((_%__match461576461577%_
                  (lambda (_%$%e457106457124%_
                           _%$%hd457107457127%_
                           _%$%tl457108457129%_
                           _%$%e457109457132%_
                           _%$%hd457110457135%_
                           _%$%tl457111457137%_
                           _%$%e457112457140%_
                           _%$%hd457113457143%_
                           _%$%tl457114457145%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl457114457145%_))
                        (_%__kont461451461452%_
                         _%$%hd457113457143%_
                         _%$%hd457110457135%_)
                        (let () (declare (not safe)) (_%$%g457055457119%_)))))
                 (_%__match461570461571%_
                  (lambda (_%$%e457106457124%_
                           _%$%hd457107457127%_
                           _%$%tl457108457129%_
                           _%$%e457109457132%_
                           _%$%hd457110457135%_
                           _%$%tl457111457137%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl457111457137%_))
                        (let ((_%$%e457112457140%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl457111457137%_))))
                          (let ((_%$%tl457114457145%_
                                 (##cdr _%$%e457112457140%_))
                                (_%$%hd457113457143%_
                                 (##car _%$%e457112457140%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl457114457145%_))
                                (_%__kont461451461452%_
                                 _%$%hd457113457143%_
                                 _%$%hd457110457135%_)
                                (let ()
                                  (declare (not safe))
                                  (_%$%g457055457119%_)))))
                        (let () (declare (not safe)) (_%$%g457055457119%_)))))
                 (_%__match461522461523%_
                  (lambda (_%$%e457083457169%_
                           _%$%hd457084457172%_
                           _%$%tl457085457174%_
                           _%$%e457086457177%_
                           _%$%hd457087457180%_
                           _%$%tl457088457182%_
                           _%$%e457089457185%_
                           _%$%hd457090457188%_
                           _%$%tl457091457190%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '@inline
                           _%$%hd457090457188%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl457091457190%_))
                            (let ((_%$%e457092457193%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl457091457190%_))))
                              (let ((_%$%tl457094457198%_
                                     (##cdr _%$%e457092457193%_))
                                    (_%$%hd457093457196%_
                                     (##car _%$%e457092457193%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl457094457198%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl457088457182%_))
                                        (let ((_%$%e457095457201%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl457088457182%_))))
                                          (let ((_%$%tl457097457206%_
                                                 (##cdr _%$%e457095457201%_))
                                                (_%$%hd457096457204%_
                                                 (##car _%$%e457095457201%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd457096457204%_))
                                                (let ((_%$%e457098457209%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd457096457204%_))))
                                                  (let ((_%$%tl457100457214%_
                                                         (##cdr _%$%e457098457209%_))
                                                        (_%$%hd457099457212%_
                                                         (##car _%$%e457098457209%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd457099457212%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#quote
                                                               _%$%hd457099457212%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl457100457214%_))
                        (let ((_%$%e457101457217%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl457100457214%_))))
                          (let ((_%$%tl457103457222%_
                                 (##cdr _%$%e457101457217%_))
                                (_%$%hd457102457220%_
                                 (##car _%$%e457101457217%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl457103457222%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl457097457206%_))
                                    (_%__kont461449461450%_
                                     _%$%hd457102457220%_
                                     _%$%hd457093457196%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g457055457119%_)))
                                (_%__match461576461577%_
                                 _%$%e457083457169%_
                                 _%$%hd457084457172%_
                                 _%$%tl457085457174%_
                                 _%$%e457086457177%_
                                 _%$%hd457087457180%_
                                 _%$%tl457088457182%_
                                 _%$%e457095457201%_
                                 _%$%hd457096457204%_
                                 _%$%tl457097457206%_))))
                        (_%__match461576461577%_
                         _%$%e457083457169%_
                         _%$%hd457084457172%_
                         _%$%tl457085457174%_
                         _%$%e457086457177%_
                         _%$%hd457087457180%_
                         _%$%tl457088457182%_
                         _%$%e457095457201%_
                         _%$%hd457096457204%_
                         _%$%tl457097457206%_))
                    (_%__match461576461577%_
                     _%$%e457083457169%_
                     _%$%hd457084457172%_
                     _%$%tl457085457174%_
                     _%$%e457086457177%_
                     _%$%hd457087457180%_
                     _%$%tl457088457182%_
                     _%$%e457095457201%_
                     _%$%hd457096457204%_
                     _%$%tl457097457206%_))
                (_%__match461576461577%_
                 _%$%e457083457169%_
                 _%$%hd457084457172%_
                 _%$%tl457085457174%_
                 _%$%e457086457177%_
                 _%$%hd457087457180%_
                 _%$%tl457088457182%_
                 _%$%e457095457201%_
                 _%$%hd457096457204%_
                 _%$%tl457097457206%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match461576461577%_
                                                 _%$%e457083457169%_
                                                 _%$%hd457084457172%_
                                                 _%$%tl457085457174%_
                                                 _%$%e457086457177%_
                                                 _%$%hd457087457180%_
                                                 _%$%tl457088457182%_
                                                 _%$%e457095457201%_
                                                 _%$%hd457096457204%_
                                                 _%$%tl457097457206%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g457055457119%_)))
                                    (_%__match461570461571%_
                                     _%$%e457083457169%_
                                     _%$%hd457084457172%_
                                     _%$%tl457085457174%_
                                     _%$%e457086457177%_
                                     _%$%hd457087457180%_
                                     _%$%tl457088457182%_))))
                            (_%__match461570461571%_
                             _%$%e457083457169%_
                             _%$%hd457084457172%_
                             _%$%tl457085457174%_
                             _%$%e457086457177%_
                             _%$%hd457087457180%_
                             _%$%tl457088457182%_))
                        (_%__match461570461571%_
                         _%$%e457083457169%_
                         _%$%hd457084457172%_
                         _%$%tl457085457174%_
                         _%$%e457086457177%_
                         _%$%hd457087457180%_
                         _%$%tl457088457182%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx461445461446%_))
                (let ((_%$%e457060457258%_
                       (let () (##fast-call gx#stx-e _%__stx461445461446%_))))
                  (let ((_%$%tl457062457263%_ (##cdr _%$%e457060457258%_))
                        (_%$%hd457061457261%_ (##car _%$%e457060457258%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl457062457263%_))
                        (let ((_%$%e457063457266%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl457062457263%_))))
                          (let ((_%$%tl457065457271%_
                                 (##cdr _%$%e457063457266%_))
                                (_%$%hd457064457269%_
                                 (##car _%$%e457063457266%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd457064457269%_))
                                (let ((_%$%e457066457274%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd457064457269%_))))
                                  (let ((_%$%tl457068457279%_
                                         (##cdr _%$%e457066457274%_))
                                        (_%$%hd457067457277%_
                                         (##car _%$%e457066457274%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd457067457277%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@procedure-specializer
                                               _%$%hd457067457277%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl457068457279%_))
                                                (let ((_%$%e457069457282%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl457068457279%_))))
                                                  (let ((_%$%tl457071457287%_
                                                         (##cdr _%$%e457069457282%_))
                                                        (_%$%hd457070457285%_
                                                         (##car _%$%e457069457282%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl457071457287%_))
                                                        (let ((_%$%e457072457290%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl457071457287%_))))
                  (let ((_%$%tl457074457295%_ (##cdr _%$%e457072457290%_))
                        (_%$%hd457073457293%_ (##car _%$%e457072457290%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl457074457295%_))
                        (let ((_%$%e457075457298%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl457074457295%_))))
                          (let ((_%$%tl457077457303%_
                                 (##cdr _%$%e457075457298%_))
                                (_%$%hd457076457301%_
                                 (##car _%$%e457075457298%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl457077457303%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl457065457271%_))
                                    (let ((_%$%e457078457306%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl457065457271%_))))
                                      (let ((_%$%tl457080457311%_
                                             (##cdr _%$%e457078457306%_))
                                            (_%$%hd457079457309%_
                                             (##car _%$%e457078457306%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl457080457311%_))
                                            (_%__kont461447461448%_
                                             _%$%hd457076457301%_
                                             _%$%hd457073457293%_
                                             _%$%hd457070457285%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g457055457119%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g457055457119%_)))
                                (_%__match461570461571%_
                                 _%$%e457060457258%_
                                 _%$%hd457061457261%_
                                 _%$%tl457062457263%_
                                 _%$%e457063457266%_
                                 _%$%hd457064457269%_
                                 _%$%tl457065457271%_))))
                        (_%__match461570461571%_
                         _%$%e457060457258%_
                         _%$%hd457061457261%_
                         _%$%tl457062457263%_
                         _%$%e457063457266%_
                         _%$%hd457064457269%_
                         _%$%tl457065457271%_))))
                (_%__match461570461571%_
                 _%$%e457060457258%_
                 _%$%hd457061457261%_
                 _%$%tl457062457263%_
                 _%$%e457063457266%_
                 _%$%hd457064457269%_
                 _%$%tl457065457271%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match461570461571%_
                                                 _%$%e457060457258%_
                                                 _%$%hd457061457261%_
                                                 _%$%tl457062457263%_
                                                 _%$%e457063457266%_
                                                 _%$%hd457064457269%_
                                                 _%$%tl457065457271%_))
                                            (_%__match461522461523%_
                                             _%$%e457060457258%_
                                             _%$%hd457061457261%_
                                             _%$%tl457062457263%_
                                             _%$%e457063457266%_
                                             _%$%hd457064457269%_
                                             _%$%tl457065457271%_
                                             _%$%e457066457274%_
                                             _%$%hd457067457277%_
                                             _%$%tl457068457279%_))
                                        (_%__match461570461571%_
                                         _%$%e457060457258%_
                                         _%$%hd457061457261%_
                                         _%$%tl457062457263%_
                                         _%$%e457063457266%_
                                         _%$%hd457064457269%_
                                         _%$%tl457065457271%_))))
                                (_%__match461570461571%_
                                 _%$%e457060457258%_
                                 _%$%hd457061457261%_
                                 _%$%tl457062457263%_
                                 _%$%e457063457266%_
                                 _%$%hd457064457269%_
                                 _%$%tl457065457271%_))))
                        (let () (declare (not safe)) (_%$%g457055457119%_)))))
                (let () (declare (not safe)) (_%$%g457055457119%_))))))))
  (define gxc#!unspecified::typedecl
    (lambda (_%self457028%_)
      (let ((_%self457038%_ _%self457028%_)) '(@type (unspecified)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!unspecified::t
     'typedecl
     gxc#!unspecified::typedecl
     '#f))
  (define gxc#!abort::typedecl
    (lambda (_%self456884%_)
      (let ((_%self456894%_ _%self456884%_)) '(@type (abort)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!abort::t
     'typedecl
     gxc#!abort::typedecl
     '#f))
  (define gxc#!values::typedecl
    (lambda (_%self456740%_)
      (let ((_%self456750%_ _%self456740%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self456750%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!values::t
     'typedecl
     gxc#!values::typedecl
     '#f))
  (define gxc#!application::typedecl
    (lambda (_%self456596%_)
      (let ((_%self456606%_ _%self456596%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self456606%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!application::t
     'typedecl
     gxc#!application::typedecl
     '#f))
  (define gxc#!union::typedecl
    (lambda (_%self456452%_)
      (let ((_%self456462%_ _%self456452%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self456462%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!union::t
     'typedecl
     gxc#!union::typedecl
     '#f))
  (define gxc#!nullable::typedecl
    (lambda (_%self456308%_)
      (let ((_%self456318%_ _%self456308%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self456318%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!nullable::t
     'typedecl
     gxc#!nullable::typedecl
     '#f))
  (define gxc#!alias::typedecl
    (lambda (_%self456164%_)
      (let ((_%self456174%_ _%self456164%_))
        (cons '@alias
              (cons (##unchecked-structure-ref _%self456174%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!alias::t
     'typedecl
     gxc#!alias::typedecl
     '#f))
  (define gxc#!class::typedecl
    (lambda (_%self455908%_)
      (let* ((_%self455918%_ _%self455908%_)
             (_%$%self455929455945%_ _%self455918%_)
             (_%$%E455931455948%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"No clause matching"
                         _%$%self455929455945%_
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
             (_%$%K455932455984%_
              (lambda (_%methods455951%_
                       _%metaclass455952%_
                       _%system?455953%_
                       _%final?455954%_
                       _%struct?455955%_
                       _%constructor455956%_
                       _%fields455957%_
                       _%slots455958%_
                       _%precendence-list455959%_
                       _%super455960%_
                       _%id455961%_)
                (cons '@class
                      (cons _%id455961%_
                            (cons _%super455960%_
                                  (cons _%precendence-list455959%_
                                        (cons _%slots455958%_
                                              (cons _%fields455957%_
                                                    (cons _%constructor455956%_
                                                          (cons _%struct?455955%_
                                                                (cons _%final?455954%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%system?455953%_
                                    (cons _%metaclass455952%_
                                          (cons (if _%methods455951%_
                                                    (let ((_%h455972%_
                                                           _%methods455951%_))
                                                      (##fast-call
                                                       __hash->list
                                                       _%h455972%_))
                                                    '#f)
                                                '()))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
             (_%$%e455933455987%_
              (##unchecked-structure-ref _%$%self455929455945%_ '1 '#f '#f))
             (_%id455990%_ _%$%e455933455987%_)
             (_%$%e455934455992%_
              (##unchecked-structure-ref _%$%self455929455945%_ '2 '#f '#f))
             (_%super455995%_ _%$%e455934455992%_)
             (_%$%e455935455997%_
              (##unchecked-structure-ref _%$%self455929455945%_ '3 '#f '#f))
             (_%precendence-list456000%_ _%$%e455935455997%_)
             (_%$%e455936456002%_
              (##unchecked-structure-ref _%$%self455929455945%_ '4 '#f '#f))
             (_%slots456005%_ _%$%e455936456002%_)
             (_%$%e455937456007%_
              (##unchecked-structure-ref _%$%self455929455945%_ '5 '#f '#f))
             (_%fields456010%_ _%$%e455937456007%_)
             (_%$%e455938456012%_
              (##unchecked-structure-ref _%$%self455929455945%_ '6 '#f '#f))
             (_%constructor456015%_ _%$%e455938456012%_)
             (_%$%e455939456017%_
              (##unchecked-structure-ref _%$%self455929455945%_ '7 '#f '#f))
             (_%struct?456020%_ _%$%e455939456017%_)
             (_%$%e455940456022%_
              (##unchecked-structure-ref _%$%self455929455945%_ '8 '#f '#f))
             (_%final?456025%_ _%$%e455940456022%_)
             (_%$%e455941456027%_
              (##unchecked-structure-ref _%$%self455929455945%_ '9 '#f '#f))
             (_%system?456030%_ _%$%e455941456027%_)
             (_%$%e455942456032%_
              (##unchecked-structure-ref _%$%self455929455945%_ '10 '#f '#f))
             (_%metaclass456035%_ _%$%e455942456032%_)
             (_%$%e455943456037%_
              (##unchecked-structure-ref _%$%self455929455945%_ '11 '#f '#f))
             (_%methods456040%_ _%$%e455943456037%_))
        (declare (not safe))
        (_%$%K455932455984%_
         _%methods456040%_
         _%metaclass456035%_
         _%system?456030%_
         _%final?456025%_
         _%struct?456020%_
         _%constructor456015%_
         _%fields456010%_
         _%slots456005%_
         _%precendence-list456000%_
         _%super455995%_
         _%id455990%_))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!class::t
     'typedecl
     gxc#!class::typedecl
     '#f))
  (define gxc#!predicate::typedecl
    (lambda (_%self455764%_)
      (let ((_%self455774%_ _%self455764%_))
        (cons '@predicate
              (cons (##unchecked-structure-ref _%self455774%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!predicate::t
     'typedecl
     gxc#!predicate::typedecl
     '#f))
  (define gxc#!instance-predicate::typedecl
    (lambda (_%self455620%_)
      (let ((_%self455630%_ _%self455620%_))
        (cons '@instance-predicate
              (cons (##unchecked-structure-ref _%self455630%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!instance-predicate::t
     'typedecl
     gxc#!instance-predicate::typedecl
     '#f))
  (define gxc#!interface-satisfiability-predicate::typedecl
    (lambda (_%self455476%_)
      (let ((_%self455486%_ _%self455476%_))
        (cons '@interface-satisfiability-predicate
              (cons (##unchecked-structure-ref _%self455486%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!interface-satisfiability-predicate::t
     'typedecl
     gxc#!interface-satisfiability-predicate::typedecl
     '#f))
  (define gxc#!constructor::typedecl
    (lambda (_%self455332%_)
      (let ((_%self455342%_ _%self455332%_))
        (cons '@constructor
              (cons (##unchecked-structure-ref _%self455342%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!constructor::t
     'typedecl
     gxc#!constructor::typedecl
     '#f))
  (define gxc#!accessor::typedecl
    (lambda (_%self455188%_)
      (let ((_%self455198%_ _%self455188%_))
        (cons '@accessor
              (cons (##unchecked-structure-ref _%self455198%_ '1 '#f '#f)
                    (cons (##unchecked-structure-ref _%self455198%_ '3 '#f '#f)
                          (cons (##unchecked-structure-ref
                                 _%self455198%_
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
    (lambda (_%self455044%_)
      (let ((_%self455054%_ _%self455044%_))
        (cons '@mutator
              (cons (##unchecked-structure-ref _%self455054%_ '1 '#f '#f)
                    (cons (##unchecked-structure-ref _%self455054%_ '3 '#f '#f)
                          (cons (##unchecked-structure-ref
                                 _%self455054%_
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
    (lambda (_%self454900%_)
      (let ((_%self454910%_ _%self454900%_))
        (cons '@interface
              (cons (##unchecked-structure-ref _%self454910%_ '1 '#f '#f)
                    (cons (##unchecked-structure-ref _%self454910%_ '2 '#f '#f)
                          '()))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!interface::t
     'typedecl
     gxc#!interface::typedecl
     '#f))
  (define gxc#!fn::typedecl
    (lambda (_%self454756%_)
      (let ((_%self454766%_ _%self454756%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self454766%_))
                    '())))))
  (let ()
    (##fast-call bind-method!__% gxc#!fn::t 'typedecl gxc#!fn::typedecl '#f))
  (define gxc#!forall::typedecl
    (lambda (_%self454612%_)
      (let ((_%self454622%_ _%self454612%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self454622%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!forall::t
     'typedecl
     gxc#!forall::typedecl
     '#f))
  (define gxc#!lambda::typedecl
    (lambda (_%self454406%_)
      (let ((_%self454416%_ _%self454406%_))
        (letrec ((_%open?454429%_
                  (lambda (_%term454482%_)
                    (let ((_%$e454484%_
                           (##structure-instance-of?
                            _%term454482%_
                            'gxc#!parameter::t)))
                      (if _%$e454484%_
                          _%$e454484%_
                          (if (pair? _%term454482%_)
                              (let ((_%$e454487%_
                                     (let ((__tmp461708
                                            (##car _%term454482%_)))
                                       (declare (not safe))
                                       (_%open?454429%_ __tmp461708))))
                                (if _%$e454487%_
                                    _%$e454487%_
                                    (let ((__tmp461709 (##cdr _%term454482%_)))
                                      (declare (not safe))
                                      (_%open?454429%_ __tmp461709))))
                              '#f))))))
          (let* ((_%$%self454430454439%_ _%self454416%_)
                 (_%$%E454432454442%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (error '"No clause matching"
                             _%$%self454430454439%_
                             '((!lambda _ signature arity dispatch))))
                    '#!void))
                 (_%$%K454433454461%_
                  (lambda (_%dispatch454445%_
                           _%arity454446%_
                           _%signature454447%_)
                    (let ((_%entry454449%_
                           (if _%dispatch454445%_
                               (if (let ()
                                     (##fast-call
                                      gxc#gensym-reference?
                                      _%dispatch454445%_))
                                   '#f
                                   _%dispatch454445%_)
                               '#f)))
                      (if (and _%signature454447%_
                               (if (let ((__tmp461710
                                          (##unchecked-structure-ref
                                           _%signature454447%_
                                           '1
                                           '#f
                                           '#f)))
                                     (declare (not safe))
                                     (_%open?454429%_ __tmp461710))
                                   '#f
                                   (not (let ((__tmp461711
                                               (##unchecked-structure-ref
                                                _%signature454447%_
                                                '3
                                                '#f
                                                '#f)))
                                          (declare (not safe))
                                          (_%open?454429%_ __tmp461711)))))
                          (let ((_%signature454451%_ _%signature454447%_))
                            (cons '@lambda
                                  (cons _%arity454446%_
                                        (cons _%entry454449%_
                                              (cons 'signature:
                                                    (cons (cons 'return:
                                                                (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%signature454451%_
                               '1
                               '#f
                               '#f)
                              (cons 'effect:
                                    (cons (##unchecked-structure-ref
                                           _%signature454451%_
                                           '2
                                           '#f
                                           '#f)
                                          (cons 'arguments:
                                                (cons (##unchecked-structure-ref
                                                       _%signature454451%_
                                                       '3
                                                       '#f
                                                       '#f)
                                                      (cons 'unchecked:
                                                            (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%signature454451%_
                           '4
                           '#f
                           '#f)
                          (cons 'origin:
                                (cons (##unchecked-structure-ref
                                       _%signature454451%_
                                       '5
                                       '#f
                                       '#f)
                                      (if (and (pair? (##unchecked-structure-ref
                                                       _%signature454451%_
                                                       '1
                                                       '#f
                                                       '#f))
                                               (##unchecked-structure-ref
                                                _%signature454451%_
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
                                (cons _%arity454446%_
                                      (cons _%entry454449%_ '())))))))
                 (_%$%e454434454464%_
                  (##unchecked-structure-ref
                   _%$%self454430454439%_
                   '1
                   '#f
                   '#f))
                 (_%$%e454435454467%_
                  (##unchecked-structure-ref
                   _%$%self454430454439%_
                   '2
                   '#f
                   '#f))
                 (_%signature454470%_ _%$%e454435454467%_)
                 (_%$%e454436454472%_
                  (##unchecked-structure-ref
                   _%$%self454430454439%_
                   '3
                   '#f
                   '#f))
                 (_%arity454475%_ _%$%e454436454472%_)
                 (_%$%e454437454477%_
                  (##unchecked-structure-ref
                   _%$%self454430454439%_
                   '4
                   '#f
                   '#f))
                 (_%dispatch454480%_ _%$%e454437454477%_))
            (declare (not safe))
            (_%$%K454433454461%_
             _%dispatch454480%_
             _%arity454475%_
             _%signature454470%_))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!lambda::t
     'typedecl
     gxc#!lambda::typedecl
     '#f))
  (define gxc#!case-lambda::typedecl
    (lambda (_%self454257%_)
      (let ((_%self454267%_ _%self454257%_))
        (letrec ((_%clause-e454280%_
                  (lambda (_%clause454282%_)
                    (cdr (let ((__method461612
                                (let ()
                                  (##fast-call
                                   method-ref
                                   _%clause454282%_
                                   'typedecl))))
                           (if __method461612
                               (let ()
                                 (declare (not safe))
                                 (__method461612 _%clause454282%_))
                               (begin
                                 (let ()
                                   (declare (not safe))
                                   (error '"Missing method"
                                          _%clause454282%_
                                          'typedecl))
                                 '#!void)))))))
          (cons '@case-lambda
                (map _%clause-e454280%_
                     (##unchecked-structure-ref
                      _%self454267%_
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
    (lambda (_%self454113%_)
      (let ((_%self454123%_ _%self454113%_))
        (cons '@kw-lambda
              (cons (##unchecked-structure-ref _%self454123%_ '3 '#f '#f)
                    (cons (##unchecked-structure-ref _%self454123%_ '4 '#f '#f)
                          '()))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!kw-lambda::t
     'typedecl
     gxc#!kw-lambda::typedecl
     '#f))
  (define gxc#!kw-lambda-primary::typedecl
    (lambda (_%self453969%_)
      (let ((_%self453979%_ _%self453969%_))
        (cons '@kw-lambda-dispatch
              (cons (##unchecked-structure-ref _%self453979%_ '3 '#f '#f)
                    (cons (##unchecked-structure-ref _%self453979%_ '4 '#f '#f)
                          '()))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!kw-lambda-primary::t
     'typedecl
     gxc#!kw-lambda-primary::typedecl
     '#f))
  (define gxc#!primitive-predicate::typedecl
    (lambda (_%self453825%_)
      (let ((_%self453835%_ _%self453825%_))
        (cons '@primitive-predicate
              (cons (##unchecked-structure-ref _%self453835%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-predicate::t
     'typedecl
     gxc#!primitive-predicate::typedecl
     '#f))
  (define gxc#!primitive-lambda::typedecl
    (lambda (_%self453681%_)
      (let ((_%self453691%_ _%self453681%_))
        (cons '@primitive-lambda
              (##cdr (gxc#!lambda::typedecl _%self453691%_))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-lambda::t
     'typedecl
     gxc#!primitive-lambda::typedecl
     '#f))
  (define gxc#!primitive-case-lambda::typedecl
    (lambda (_%self453537%_)
      (let ((_%self453547%_ _%self453537%_))
        (cons '@primitive-case-lambda
              (##cdr (gxc#!case-lambda::typedecl _%self453547%_))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-case-lambda::t
     'typedecl
     gxc#!primitive-case-lambda::typedecl
     '#f)))
