(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#optimizer-info-init!
    (lambda ()
      (if (let () (declare (not safe)) (gxc#current-compile-optimizer-info))
          '#!void
          (let ((__tmp462750
                 (let ((__obj462717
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
                     (##fast-call gxc#optimizer-info:::init! __obj462717))
                   __obj462717)))
            (declare (not safe))
            (gxc#current-compile-optimizer-info __tmp462750)))))
  (define gxc#optimize!__%
    (lambda (_%ctx461847%_ _%rewrite?461848%_ _%method-modules461849%_)
      (let ((__tmp462752
             (lambda ()
               (gxc#optimizer-load-builtin-ssxi _%ctx461847%_)
               (gxc#optimizer-load-ssxi-deps _%ctx461847%_)
               (let* ((_%h461859%_
                       (##structure-ref
                        (let ()
                          (declare (not safe))
                          (gxc#current-compile-optimizer-info))
                        '3
                        gxc#optimizer-info::t
                        '#f))
                      (_%key461862%_
                       (##structure-ref
                        _%ctx461847%_
                        '1
                        gx#expander-context::t
                        '#f))
                      (_%value461865%_ '#t)
                      (_%key461887%_
                       (let ((_%owner461879%_ _%h461859%_)
                             (_%candidate461881%_ _%key461862%_))
                         _%candidate461881%_))
                      (_%value461897%_
                       (let ((_%owner461889%_ _%h461859%_)
                             (_%candidate461891%_ _%value461865%_))
                         _%candidate461891%_)))
                 (##fast-call
                  __hash-put!
                  _%h461859%_
                  _%key461887%_
                  _%value461897%_))
               (let* ((_%source461899%_
                       (##structure-ref
                        _%ctx461847%_
                        '11
                        gx#module-context::t
                        '#f))
                      (_%sources461901%_
                       (let () (declare (not safe)) (make-hash-table-eq)))
                      (_%methods461903%_ '())
                      (_%code461987%_
                       (gxc#check-source__%
                        _%source461899%_
                        _%rewrite?461848%_
                        _%sources461901%_
                        (lambda (_%decl461905%_)
                          (if (and _%method-modules461849%_
                                   (fxzero? (let ()
                                              (declare (not safe))
                                              (gx#current-expander-phi))))
                              (let* ((_%h461916%_ _%method-modules461849%_)
                                     (_%key461919%_
                                      (let ()
                                        (declare (not safe))
                                        (gx#current-expander-context)))
                                     (_%value461922%_ '#t))
                                (if (##structure-instance-of?
                                     _%h461916%_
                                     'Table::template::t)
                                    (let* ((_%key461944%_
                                            (let ((_%owner461936%_ _%h461916%_)
                                                  (_%candidate461938%_
                                                   _%key461919%_))
                                              ((let* ((_%obj461941%_
                                                       _%owner461936%_)
                                                      (__method462718
                                                       (let ()
                                                         (##fast-call
                                                          method-ref
                                                          _%obj461941%_
                                                          '|[:0:]#Table::check-argument-0|))))
                                                 (if __method462718
                                                     (let ()
                                                       (declare (not safe))
                                                       (__method462718
                                                        _%obj461941%_))
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (error '"Missing method"
                                                                _%obj461941%_
                                                                '|[:0:]#Table::check-argument-0|))
                                                       '#!void)))
                                               _%candidate461938%_)))
                                           (_%value461954%_
                                            (let ((_%owner461946%_ _%h461916%_)
                                                  (_%candidate461948%_
                                                   _%value461922%_))
                                              ((let* ((_%obj461951%_
                                                       _%owner461946%_)
                                                      (__method462719
                                                       (let ()
                                                         (##fast-call
                                                          method-ref
                                                          _%obj461951%_
                                                          '|[:0:]#Table::check-argument-1|))))
                                                 (if __method462719
                                                     (let ()
                                                       (declare (not safe))
                                                       (__method462719
                                                        _%obj461951%_))
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (error '"Missing method"
                                                                _%obj461951%_
                                                                '|[:0:]#Table::check-argument-1|))
                                                       '#!void)))
                                               _%candidate461948%_))))
                                      (##fast-call
                                       __hash-put!
                                       _%h461916%_
                                       _%key461944%_
                                       _%value461954%_))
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
                                         _%h461916%_))
                                      '#!void)))
                              '#!void)
                          (if (let* ((_%h461961%_ _%sources461901%_)
                                     (_%key461964%_ (cadr _%decl461905%_))
                                     (_%key461985%_
                                      (let ((_%owner461977%_ _%h461961%_)
                                            (_%candidate461979%_
                                             _%key461964%_))
                                        _%candidate461979%_)))
                                (##fast-call
                                 __hash-get
                                 _%h461961%_
                                 _%key461985%_))
                              '#!void
                              (set! _%methods461903%_
                                    (cons _%decl461905%_
                                          _%methods461903%_)))))))
                 (if _%rewrite?461848%_
                     (##structure-set!
                      _%ctx461847%_
                      (gxc#optimize-checked-source__%
                       _%code461987%_
                       _%sources461901%_)
                      '11
                      gx#module-context::t
                      '#f)
                     (let ()
                       (##structure-set!
                        _%ctx461847%_
                        _%code461987%_
                        '11
                        gx#module-context::t
                        '#f)
                       (let ()
                         (##fast-call
                          gxc#apply-collect-top-level-declarations
                          _%code461987%_))))
                 (reverse _%methods461903%_))))
            (__tmp462751 (let () (declare (not safe)) (make-hash-table-eq))))
        (##fast-call
         call-with-parameters__1
         __tmp462752
         gxc#current-compile-local-type
         __tmp462751))))
  (define gxc#optimize!__0
    (lambda (_%ctx461995%_)
      (let* ((_%rewrite?461997%_ '#t) (_%method-modules461999%_ '#f))
        (gxc#optimize!__%
         _%ctx461995%_
         _%rewrite?461997%_
         _%method-modules461999%_))))
  (define gxc#optimize!__1
    (lambda (_%ctx462001%_ _%rewrite?462002%_)
      (let ((_%method-modules462004%_ '#f))
        (gxc#optimize!__%
         _%ctx462001%_
         _%rewrite?462002%_
         _%method-modules462004%_))))
  (define gxc#optimize!
    (lambda (_g462753_
             #!optional
             (_g462754_ '#!missing-argument)
             (_g462755_ '#!missing-argument))
      (cond ((##eq? _g462754_ '#!missing-argument)
             (gxc#optimize!__0 _g462753_))
            ((##eq? _g462755_ '#!missing-argument)
             (gxc#optimize!__1 _g462753_ _g462754_))
            (else (gxc#optimize!__% _g462753_ _g462754_ _g462755_)))))
  (define gxc#builtin-ssxi-path
    (lambda ()
      (path-expand
       '"builtin.ssxi"
       (path-directory
        (let ()
          (##fast-call
           gx#core-resolve-library-module-path__0
           ':gerbil/compiler))))))
  (define gxc#optimizer-load-builtin-ssxi
    (lambda (_%ctx461681%_)
      (letrec ((_%load-it!461683%_
                (lambda (_%id461693%_)
                  (if (let* ((_%h461703%_
                              (##structure-ref
                               (let ()
                                 (declare (not safe))
                                 (gxc#current-compile-optimizer-info))
                               '3
                               gxc#optimizer-info::t
                               '#f))
                             (_%key461706%_ _%id461693%_)
                             (_%key461727%_
                              (let ((_%owner461719%_ _%h461703%_)
                                    (_%candidate461721%_ _%key461706%_))
                                _%candidate461721%_)))
                        (##fast-call __hash-get _%h461703%_ _%key461727%_))
                      '#!void
                      (begin
                        (if (eq? _%id461693%_ 'gerbil/builtin)
                            (let* ((_%path461729%_ (gxc#builtin-ssxi-path))
                                   (_%id461732%_ _%id461693%_)
                                   (_%path461736%_ _%path461729%_)
                                   (_%id461742%_ _%id461732%_))
                              (gxc#__read-ssxi! _%path461736%_ _%id461742%_))
                            (let ((_%provider461780%_
                                   (let ((_%$e461777%_
                                          (let* ((_%h461751%_
                                                  gx#__module-registry)
                                                 (_%key461754%_ _%id461693%_)
                                                 (_%key461775%_
                                                  (let ((_%owner461767%_
                                                         _%h461751%_)
                                                        (_%candidate461769%_
                                                         _%key461754%_))
                                                    _%candidate461769%_)))
                                            (##fast-call
                                             __hash-get
                                             _%h461751%_
                                             _%key461775%_))))
                                     (if _%$e461777%_
                                         _%$e461777%_
                                         (let ((__tmp462756
                                                (let ()
                                                  (declare (not safe))
                                                  (make-symbol__1
                                                   '":"
                                                   _%id461693%_))))
                                           (##fast-call
                                            gx#core-resolve-library-module-path__0
                                            __tmp462756))))))
                              (if (##structure-instance-of?
                                   _%provider461780%_
                                   'gx#module-context::t)
                                  (gxc#optimizer-import-ssxi
                                   _%provider461780%_)
                                  (let* ((_%provider461782%_
                                          _%provider461780%_)
                                         (_%id461785%_ _%id461693%_)
                                         (_%provider461789%_
                                          _%provider461782%_)
                                         (_%id461796%_ _%id461785%_))
                                    (gxc#__load-adjacent-ssxi!
                                     _%provider461789%_
                                     _%id461796%_)))))
                        (let* ((_%h461805%_
                                (##structure-ref
                                 (let ()
                                   (declare (not safe))
                                   (gxc#current-compile-optimizer-info))
                                 '3
                                 gxc#optimizer-info::t
                                 '#f))
                               (_%key461808%_ _%id461693%_)
                               (_%value461811%_ '#t)
                               (_%key461833%_
                                (let ((_%owner461825%_ _%h461805%_)
                                      (_%candidate461827%_ _%key461808%_))
                                  _%candidate461827%_))
                               (_%value461843%_
                                (let ((_%owner461835%_ _%h461805%_)
                                      (_%candidate461837%_ _%value461811%_))
                                  _%candidate461837%_)))
                          (##fast-call
                           __hash-put!
                           _%h461805%_
                           _%key461833%_
                           _%value461843%_)))))))
        (let* ((_%modid461685%_
                (##structure-ref _%ctx461681%_ '1 gx#expander-context::t '#f))
               (_%modid-str461687%_ (symbol->string _%modid461685%_)))
          (if (or (##string-prefix? '"gerbil/runtime" _%modid-str461687%_)
                  (##string-prefix? '"gerbil/core" _%modid-str461687%_))
              (for-each _%load-it!461683%_ '(gerbil/builtin))
              (for-each
               _%load-it!461683%_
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
    (lambda (_%ctx461488%_)
      (letrec* ((_%loaded461490%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '3
                  gxc#optimizer-info::t
                  '#f))
                (_%seen461493%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%visit-file461494%_
                 (lambda (_%mod461670%_)
                   (let ((_%$%prelude461671461673%_
                          (let ()
                            (##fast-call
                             gx#core-context-prelude__%
                             _%mod461670%_))))
                     (if _%$%prelude461671461673%_
                         (let ((_%prelude461675%_ _%$%prelude461671461673%_))
                           (declare (not safe))
                           (_%load-context461495%_ _%prelude461675%_))
                         '#f))
                   (let _%walk461677%_ ((_%mod461679%_ _%mod461670%_))
                     (for-each
                      _%visit-import461496%_
                      (##structure-ref
                       _%mod461679%_
                       '8
                       gx#module-context::t
                       '#f))
                     (for-each
                      _%walk461677%_
                      (##structure-ref
                       _%mod461679%_
                       '12
                       gx#module-context::t
                       '#f)))))
                (_%load-context461495%_
                 (lambda (_%mod461553%_)
                   (if (or (let* ((_%h461561%_ _%loaded461490%_)
                                  (_%key461564%_
                                   (##structure-ref
                                    _%mod461553%_
                                    '1
                                    gx#expander-context::t
                                    '#f))
                                  (_%key461585%_
                                   (let ((_%owner461577%_ _%h461561%_)
                                         (_%candidate461579%_ _%key461564%_))
                                     _%candidate461579%_)))
                             (##fast-call
                              __hash-get
                              _%h461561%_
                              _%key461585%_))
                           (let* ((_%h461596%_ _%seen461493%_)
                                  (_%key461599%_ _%mod461553%_)
                                  (_%key461620%_
                                   (let ((_%owner461612%_ _%h461596%_)
                                         (_%candidate461614%_ _%key461599%_))
                                     _%candidate461614%_)))
                             (##fast-call
                              __hash-get
                              _%h461596%_
                              _%key461620%_)))
                       '#!void
                       (begin
                         (let* ((_%h461627%_ _%seen461493%_)
                                (_%key461630%_ _%mod461553%_)
                                (_%value461633%_ '#t)
                                (_%key461655%_
                                 (let ((_%owner461647%_ _%h461627%_)
                                       (_%candidate461649%_ _%key461630%_))
                                   _%candidate461649%_))
                                (_%value461665%_
                                 (let ((_%owner461657%_ _%h461627%_)
                                       (_%candidate461659%_ _%value461633%_))
                                   _%candidate461659%_)))
                           (##fast-call
                            __hash-put!
                            _%h461627%_
                            _%key461655%_
                            _%value461665%_))
                         (if (##structure-instance-of?
                              _%mod461553%_
                              'gx#prelude-context::t)
                             (let ()
                               (for-each
                                _%visit-import461496%_
                                (##unchecked-structure-ref
                                 _%mod461553%_
                                 '7
                                 '#f
                                 '#f))
                               (gxc#optimizer-load-ssxi _%mod461553%_))
                             (if (##structure-instance-of?
                                  (##structure-ref
                                   _%mod461553%_
                                   '3
                                   gx#phi-context::t
                                   '#f)
                                  'gx#module-context::t)
                                 (let ((__tmp462757
                                        (##structure-ref
                                         _%mod461553%_
                                         '3
                                         gx#phi-context::t
                                         '#f)))
                                   (declare (not safe))
                                   (_%load-context461495%_ __tmp462757))
                                 (let ()
                                   (let ()
                                     (declare (not safe))
                                     (_%visit-file461494%_ _%mod461553%_))
                                   (gxc#optimizer-load-ssxi
                                    _%mod461553%_))))))))
                (_%visit-import461496%_
                 (lambda (_%in461543%_)
                   (if (or (##structure-instance-of?
                            _%in461543%_
                            'gx#module-context::t)
                           (##structure-instance-of?
                            _%in461543%_
                            'gx#prelude-context::t))
                       (let ()
                         (declare (not safe))
                         (_%load-context461495%_ _%in461543%_))
                       (if (##structure-direct-instance-of?
                            _%in461543%_
                            'gx#module-import::t)
                           (let ((__tmp462758
                                  (##unchecked-structure-ref
                                   _%in461543%_
                                   '1
                                   '#f
                                   '#f)))
                             (declare (not safe))
                             (_%visit-import461496%_ __tmp462758))
                           (if (##structure-direct-instance-of?
                                _%in461543%_
                                'gx#module-export::t)
                               (let ((__tmp462759
                                      (##unchecked-structure-ref
                                       _%in461543%_
                                       '1
                                       '#f
                                       '#f)))
                                 (declare (not safe))
                                 (_%visit-import461496%_ __tmp462759))
                               (if (##structure-direct-instance-of?
                                    _%in461543%_
                                    'gx#import-set::t)
                                   (let ((__tmp462760
                                          (##unchecked-structure-ref
                                           _%in461543%_
                                           '1
                                           '#f
                                           '#f)))
                                     (declare (not safe))
                                     (_%visit-import461496%_ __tmp462760))
                                   (let ()
                                     (declare (not safe))
                                     (error '"Unexpected module import"
                                            _%in461543%_)))))))))
        (let* ((_%h461503%_ _%seen461493%_)
               (_%key461506%_ _%ctx461488%_)
               (_%value461509%_ '#t)
               (_%key461531%_
                (let ((_%owner461523%_ _%h461503%_)
                      (_%candidate461525%_ _%key461506%_))
                  _%candidate461525%_))
               (_%value461541%_
                (let ((_%owner461533%_ _%h461503%_)
                      (_%candidate461535%_ _%value461509%_))
                  _%candidate461535%_)))
          (##fast-call __hash-put! _%h461503%_ _%key461531%_ _%value461541%_))
        (let () (declare (not safe)) (_%visit-file461494%_ _%ctx461488%_)))))
  (define gxc#optimizer-load-ssxi
    (lambda (_%ctx461383%_)
      (if (and (##structure-instance-of? _%ctx461383%_ 'gx#module-context::t)
               (list? (##unchecked-structure-ref _%ctx461383%_ '7 '#f '#f)))
          '#!void
          (let* ((_%ht461385%_
                  (##structure-ref
                   (let ()
                     (declare (not safe))
                     (gxc#current-compile-optimizer-info))
                   '3
                   gxc#optimizer-info::t
                   '#f))
                 (_%id461389%_
                  (##structure-ref
                   _%ctx461383%_
                   '1
                   gx#expander-context::t
                   '#f))
                 (_%mod461423%_
                  (let* ((_%h461397%_ _%ht461385%_)
                         (_%key461400%_ _%id461389%_)
                         (_%key461421%_
                          (let ((_%owner461413%_ _%h461397%_)
                                (_%candidate461415%_ _%key461400%_))
                            _%candidate461415%_)))
                    (##fast-call __hash-get _%h461397%_ _%key461421%_)))
                 (_%$e461427%_ _%mod461423%_))
            (if _%$e461427%_
                _%$e461427%_
                (let* ((_%mod461430%_
                        (gxc#optimizer-import-ssxi _%ctx461383%_))
                       (_%val461435%_
                        (let ((_%$e461432%_ _%mod461430%_))
                          (if _%$e461432%_ _%$e461432%_ '#!void))))
                  (let* ((_%h461448%_ _%ht461385%_)
                         (_%key461451%_ _%id461389%_)
                         (_%value461454%_ _%val461435%_)
                         (_%key461476%_
                          (let ((_%owner461468%_ _%h461448%_)
                                (_%candidate461470%_ _%key461451%_))
                            _%candidate461470%_))
                         (_%value461486%_
                          (let ((_%owner461478%_ _%h461448%_)
                                (_%candidate461480%_ _%value461454%_))
                            _%candidate461480%_)))
                    (##fast-call
                     __hash-put!
                     _%h461448%_
                     _%key461476%_
                     _%value461486%_))
                  _%val461435%_))))))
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
    (lambda (_%ctx461305%_)
      (let ((_%$%path461306461308%_
             (if (##structure-instance-of? _%ctx461305%_ 'gx#module-context::t)
                 (##unchecked-structure-ref _%ctx461305%_ '7 '#f '#f)
                 (##structure-ref
                  _%ctx461305%_
                  '6
                  gx#prelude-context::t
                  '#f))))
        (if _%$%path461306461308%_
            (let ((_%path461310%_ _%$%path461306461308%_))
              (if (string? _%path461310%_)
                  (if (and (##structure-instance-of?
                            _%ctx461305%_
                            'gx#module-context::t)
                           (not (equal? (path-extension _%path461310%_)
                                        '".ssi")))
                      (let ((_%sidecar461312%_
                             (path-expand
                              (##string-append
                               (let ()
                                 (##fast-call
                                  gxc#compile-module-output-base
                                  _%ctx461305%_))
                               '".ssxi"))))
                        (if (##file-exists? _%sidecar461312%_)
                            (if (eq? _%ctx461305%_
                                     (let* ((_%h461323%_
                                             gxc#compiled-ssxi-sources)
                                            (_%key461326%_ _%sidecar461312%_)
                                            (_%key461347%_
                                             (let ((_%owner461339%_
                                                    _%h461323%_)
                                                   (_%candidate461341%_
                                                    _%key461326%_))
                                               _%candidate461341%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h461323%_
                                        _%key461347%_)))
                                (let* ((_%path461349%_ _%sidecar461312%_)
                                       (_%id461352%_
                                        (##unchecked-structure-ref
                                         _%ctx461305%_
                                         '1
                                         '#f
                                         '#f))
                                       (_%path461356%_ _%path461349%_)
                                       (_%id461362%_ _%id461352%_))
                                  (gxc#__read-ssxi!
                                   _%path461356%_
                                   _%id461362%_))
                                (if (let ()
                                      (declare (not safe))
                                      (gxc#current-compile-optimize))
                                    (if (eq? (let ()
                                               (declare (not safe))
                                               (gx#current-compilation-target))
                                             'C)
                                        (gxc#import-source-fixed-entries!
                                         _%ctx461305%_
                                         _%sidecar461312%_)
                                        '#f)
                                    '#f))
                            '#f))
                      (let* ((_%provider461366%_ _%path461310%_)
                             (_%id461369%_
                              (##structure-ref
                               _%ctx461305%_
                               '1
                               gx#expander-context::t
                               '#f))
                             (_%provider461373%_ _%provider461366%_)
                             (_%id461379%_ _%id461369%_))
                        (gxc#__load-adjacent-ssxi!
                         _%provider461373%_
                         _%id461379%_)))
                  '#f))
            '#f))))
  (define gxc#import-source-fixed-entries!
    (lambda (_%ctx461016%_ _%path461017%_)
      (letrec* ((_%entries461019%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '8
                  gxc#optimizer-info::t
                  '#f))
                (_%arities461022%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%read-arities461023%_
                 (lambda (_%port461188%_)
                   (if (equal? (read _%port461188%_)
                               (cons 'gerbil-ssxi
                                     (cons '1
                                           (cons (##structure-ref
                                                  _%ctx461016%_
                                                  '1
                                                  gx#expander-context::t
                                                  '#f)
                                                 '()))))
                       (let _%loop461190%_ ()
                         (let ((_%record461193%_ (read _%port461188%_)))
                           (if (eof-object? _%record461193%_)
                               '#!void
                               (begin
                                 (let* ((_%$%record461194461209%_
                                         _%record461193%_)
                                        (_%$%E461197461213%_
                                         (lambda ()
                                           (let ()
                                             (declare (not safe))
                                             (error '"No clause matching"
                                                    _%$%record461194461209%_
                                                    '(['declare-type
                                                       name
                                                       _
                                                       arity])
                                                    '(_)))
                                           '#!void)))
                                   (let ((_%$%K461199461280%_
                                          (lambda (_%arity461224%_
                                                   _%name461225%_)
                                            (let* ((_%h461240%_
                                                    _%arities461022%_)
                                                   (_%key461243%_
                                                    _%name461225%_)
                                                   (_%value461246%_
                                                    _%arity461224%_)
                                                   (_%key461268%_
                                                    (let ((_%owner461260%_
                                                           _%h461240%_)
                                                          (_%candidate461262%_
                                                           _%key461243%_))
                                                      _%candidate461262%_))
                                                   (_%value461278%_
                                                    (let ((_%owner461270%_
                                                           _%h461240%_)
                                                          (_%candidate461272%_
                                                           _%value461246%_))
                                                      _%candidate461272%_)))
                                              (##fast-call
                                               __hash-put!
                                               _%h461240%_
                                               _%key461268%_
                                               _%value461278%_))))
                                         (_%$%K461198461218%_
                                          (lambda () '#!void)))
                                     (if (pair? _%$%record461194461209%_)
                                         (let ((_%$%tl461201461285%_
                                                (##cdr _%$%record461194461209%_))
                                               (_%$%hd461200461283%_
                                                (##car _%$%record461194461209%_)))
                                           (if (##eq? _%$%hd461200461283%_
                                                      'declare-type)
                                               (if (pair? _%$%tl461201461285%_)
                                                   (let ((_%$%tl461203461290%_
                                                          (##cdr _%$%tl461201461285%_))
                                                         (_%$%hd461202461288%_
                                                          (##car _%$%tl461201461285%_)))
                                                     (if (pair? _%$%tl461203461290%_)
                                                         (let ((_%$%tl461205461295%_
                                                                (##cdr _%$%tl461203461290%_)))
                                                           (if (pair? _%$%tl461205461295%_)
                                                               (let ((_%$%tl461207461300%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##cdr _%$%tl461205461295%_))
                             (_%$%hd461206461298%_
                              (##car _%$%tl461205461295%_)))
                         (if (null? _%$%tl461207461300%_)
                             (let ((_%name461293%_ _%$%hd461202461288%_)
                                   (_%arity461303%_ _%$%hd461206461298%_))
                               (let ()
                                 (declare (not safe))
                                 (_%$%K461199461280%_
                                  _%arity461303%_
                                  _%name461293%_)))
                             '#!void))
                       '#!void))
                 '#!void))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#!void)
                                               '#!void))
                                         '#!void)))
                                 (let ()
                                   (declare (not safe))
                                   (_%loop461190%_))))))
                       '#!void)))
                (_%visit461024%_
                 (lambda (_%hd461047%_ _%rhs461048%_)
                   (let* ((_%__stx462043462044%_ _%hd461047%_)
                          (_%$%g461051461061%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx462043462044%_)))))
                     (let ((_%__kont462045462046%_
                            (lambda (_%$%g461053461081%_)
                              (if (and (fxzero? (let ()
                                                  (declare (not safe))
                                                  (gx#current-expander-phi)))
                                       (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%g461053461081%_)))
                                  (let ((_%$%name461091461093%_
                                         (let ()
                                           (##fast-call
                                            gxc#identifier-symbol
                                            _%$%g461053461081%_))))
                                    (if _%$%name461091461093%_
                                        (let* ((_%name461095%_
                                                _%$%name461091461093%_)
                                               (_%$%arity461096461132%_
                                                (let* ((_%h461106%_
                                                        _%arities461022%_)
                                                       (_%key461109%_
                                                        _%name461095%_)
                                                       (_%key461130%_
                                                        (let ((_%owner461122%_
                                                               _%h461106%_)
                                                              (_%candidate461124%_
                                                               _%key461109%_))
                                                          _%candidate461124%_)))
                                                  (##fast-call
                                                   __hash-get
                                                   _%h461106%_
                                                   _%key461130%_))))
                                          (if _%$%arity461096461132%_
                                              (let ((_%arity461134%_
                                                     _%$%arity461096461132%_))
                                                (if (eqv? _%arity461134%_
                                                          (gxc#fixed-entry-arity
                                                           _%$%g461053461081%_
                                                           _%rhs461048%_))
                                                    (let* ((_%h461145%_
                                                            _%entries461019%_)
                                                           (_%key461148%_
                                                            _%name461095%_)
                                                           (_%value461151%_
                                                            _%arity461134%_)
                                                           (_%key461173%_
                                                            (let ((_%owner461165%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%h461145%_)
                          (_%candidate461167%_ _%key461148%_))
                      _%candidate461167%_))
                   (_%value461183%_
                    (let ((_%owner461175%_ _%h461145%_)
                          (_%candidate461177%_ _%value461151%_))
                      _%candidate461177%_)))
              (##fast-call
               __hash-put!
               _%h461145%_
               _%key461173%_
               _%value461183%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#!void))
                                              '#f))
                                        '#f))
                                  '#!void)))
                           (_%__kont462047462048%_ (lambda () '#!void)))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%__stx462043462044%_))
                           (let ((_%$%e461054461073%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%__stx462043462044%_))))
                             (let ((_%$%tl461056461078%_
                                    (##cdr _%$%e461054461073%_))
                                   (_%$%hd461055461076%_
                                    (##car _%$%e461054461073%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl461056461078%_))
                                   (_%__kont462045462046%_
                                    _%$%hd461055461076%_)
                                   (_%__kont462047462048%_))))
                           (_%__kont462047462048%_)))))))
        (##call-with-input-file _%path461017%_ _%read-arities461023%_)
        (if (##fxpositive?
             (let () (##fast-call hash-length _%arities461022%_)))
            (let ((__tmp462761
                   (lambda ()
                     (let ((__tmp462762
                            (lambda ()
                              (let* ((_%stx461028%_
                                      (##structure-ref
                                       _%ctx461016%_
                                       '11
                                       gx#module-context::t
                                       '#f))
                                     (_%visit461031%_ _%visit461024%_)
                                     (_%visit461038%_
                                      (let ((_%val461035%_ _%visit461031%_))
                                        _%val461035%_)))
                                (##fast-call
                                 gxc#__apply-module-proof-definitions__%
                                 '#f
                                 _%visit461038%_
                                 _%stx461028%_))
                              '#t)))
                       (##fast-call
                        call-with-parameters__1
                        __tmp462762
                        gx#current-expander-phi
                        '0)))))
              (##fast-call
               call-with-parameters__1
               __tmp462761
               gx#current-expander-context
               _%ctx461016%_))
            '#f))))
  (define gxc#__load-adjacent-ssxi!
    (lambda (_%provider460970%_ _%id460971%_)
      (let* ((_%provider460980%_ _%provider460970%_)
             (_%id460985%_ _%id460971%_))
        (if (equal? (path-extension _%provider460980%_) '".ssi")
            (let ((_%path460995%_
                   (##string-append
                    (path-strip-extension _%provider460980%_)
                    '".ssxi")))
              (if (##file-exists? _%path460995%_)
                  '#!void
                  (let ()
                    (declare (not safe))
                    (gxc#raise-compile-error
                     '"Missing SSXI, rebuild the provider"
                     _%provider460980%_
                     _%id460985%_
                     _%path460995%_)))
              (let* ((_%path460997%_ _%path460995%_)
                     (_%id461000%_ _%id460985%_)
                     (_%path461004%_ _%path460997%_)
                     (_%id461012%_ _%id461000%_))
                (gxc#__read-ssxi! _%path461004%_ _%id461012%_)))
            '#f))))
  (define gxc#load-adjacent-ssxi!
    (lambda (_%provider460945%_ _%id460946%_)
      (let* ((_%provider460955%_ _%provider460945%_)
             (_%id460960%_ _%id460946%_))
        (gxc#__load-adjacent-ssxi! _%provider460955%_ _%id460960%_))))
  (define gxc#__read-ssxi!
    (lambda (_%path459746%_ _%id459747%_)
      (let* ((_%path459756%_ _%path459746%_) (_%id459761%_ _%id459747%_))
        (letrec ((_%decode459771%_
                  (lambda (_%type460344%_)
                    (letrec ((_%procedure460346%_
                              (lambda (_%make460860%_ _%args460861%_)
                                (let* ((_%$%args460862460881%_ _%args460861%_)
                                       (_%$%E460865460885%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (error '"No clause matching"
                                                   _%$%args460862460881%_
                                                   '([arity
                                                      dispatch
                                                      signature:
                                                      sig])
                                                   '([arity dispatch])))
                                          '#!void)))
                                  (let ((_%$%K460871460916%_
                                         (lambda (_%sig460912%_
                                                  _%dispatch460913%_
                                                  _%arity460914%_)
                                           (_%make460860%_
                                            _%arity460914%_
                                            _%dispatch460913%_
                                            'signature:
                                            (let ((_g462720_
                                                   gxc#make-!signature)
                                                  (_g462721_ _%sig460912%_))
                                              (if (list? _g462721_)
                                                  (##apply _g462720_ _g462721_)
                                                  (apply _g462720_
                                                         _g462721_))))))
                                        (_%$%K460866460892%_
                                         (lambda (_%dispatch460889%_
                                                  _%arity460890%_)
                                           (_%make460860%_
                                            _%arity460890%_
                                            _%dispatch460889%_))))
                                    (let* ((_%__match462093462094%_
                                            (lambda (_%$%hd460867460895%_
                                                     _%$%tl460868460897%_
                                                     _%$%hd460869460902%_
                                                     _%$%tl460870460904%_)
                                              (let ((_%arity460900%_
                                                     _%$%hd460867460895%_)
                                                    (_%dispatch460907%_
                                                     _%$%hd460869460902%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%E460865460885%_)))))
                                           (_%__match462087462088%_
                                            (lambda (_%$%hd460867460895%_
                                                     _%$%tl460868460897%_)
                                              (let ((_%arity460900%_
                                                     _%$%hd460867460895%_))
                                                (declare (not safe))
                                                (_%$%E460865460885%_)))))
                                      (if (pair? _%$%args460862460881%_)
                                          (let ((_%$%tl460873460921%_
                                                 (##cdr _%$%args460862460881%_))
                                                (_%$%hd460872460919%_
                                                 (##car _%$%args460862460881%_)))
                                            (if (pair? _%$%tl460873460921%_)
                                                (let ((_%$%tl460875460928%_
                                                       (##cdr _%$%tl460873460921%_))
                                                      (_%$%hd460874460926%_
                                                       (##car _%$%tl460873460921%_)))
                                                  (if (pair? _%$%tl460875460928%_)
                                                      (let ((_%$%tl460877460935%_
                                                             (##cdr _%$%tl460875460928%_))
                                                            (_%$%hd460876460933%_
                                                             (##car _%$%tl460875460928%_)))
                                                        (if (##eq? _%$%hd460876460933%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           'signature:)
                    (if (pair? _%$%tl460877460935%_)
                        (let ((_%$%tl460879460940%_
                               (##cdr _%$%tl460877460935%_))
                              (_%$%hd460878460938%_
                               (##car _%$%tl460877460935%_)))
                          (if (null? _%$%tl460879460940%_)
                              (let ((_%arity460924%_ _%$%hd460872460919%_)
                                    (_%dispatch460931%_ _%$%hd460874460926%_)
                                    (_%sig460943%_ _%$%hd460878460938%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K460871460916%_
                                   _%sig460943%_
                                   _%dispatch460931%_
                                   _%arity460924%_)))
                              (_%__match462093462094%_
                               _%$%hd460872460919%_
                               _%$%tl460873460921%_
                               _%$%hd460874460926%_
                               _%$%tl460875460928%_)))
                        (_%__match462093462094%_
                         _%$%hd460872460919%_
                         _%$%tl460873460921%_
                         _%$%hd460874460926%_
                         _%$%tl460875460928%_))
                    (_%__match462093462094%_
                     _%$%hd460872460919%_
                     _%$%tl460873460921%_
                     _%$%hd460874460926%_
                     _%$%tl460875460928%_)))
              (if (null? _%$%tl460875460928%_)
                  (let ((_%arity460900%_ _%$%hd460872460919%_)
                        (_%dispatch460907%_ _%$%hd460874460926%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K460866460892%_
                       _%dispatch460907%_
                       _%arity460900%_)))
                  (_%__match462093462094%_
                   _%$%hd460872460919%_
                   _%$%tl460873460921%_
                   _%$%hd460874460926%_
                   _%$%tl460875460928%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match462087462088%_
                                                 _%$%hd460872460919%_
                                                 _%$%tl460873460921%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%E460865460885%_)))))))))
                      (let* ((_%$%type460347460457%_ _%type460344%_)
                             (_%$%else460365460465%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (gxc#raise-compile-error
                                   '"Unknown SSXI type declaration"
                                   _%path459756%_
                                   _%type460344%_)))))
                        (let ((_%$%K460451460845%_
                               (lambda (_%expr460843%_)
                                 (let ()
                                   (##fast-call
                                    gxc#optimizer-resolve-type-expression
                                    _%path459756%_
                                    _%expr460843%_))))
                              (_%$%K460448460830%_
                               (lambda (_%args460828%_)
                                 (let ()
                                   (declare (not safe))
                                   (_%procedure460346%_
                                    gxc#make-!lambda
                                    _%args460828%_))))
                              (_%$%K460445460814%_
                               (lambda (_%clauses460808%_)
                                 (let ((__obj462722
                                        (##structure
                                         gxc#!case-lambda::t
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ((__tmp462763
                                          (map (lambda (_%$%g460809460811%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%procedure460346%_
                                                    gxc#make-!lambda
                                                    _%$%g460809460811%_)))
                                               _%clauses460808%_)))
                                     (##fast-call
                                      gxc#!case-lambda:::init!__%
                                      '#f
                                      absent-value
                                      __obj462722
                                      __tmp462763))
                                   __obj462722)))
                              (_%$%K460442460794%_
                               (lambda (_%args460792%_)
                                 (let ()
                                   (declare (not safe))
                                   (_%procedure460346%_
                                    gxc#make-!primitive-lambda
                                    _%args460792%_))))
                              (_%$%K460439460778%_
                               (lambda (_%clauses460772%_)
                                 (let ((__obj462723
                                        (##structure
                                         gxc#!primitive-case-lambda::t
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ((__tmp462764
                                          (map (lambda (_%$%g460773460775%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%procedure460346%_
                                                    gxc#make-!primitive-lambda
                                                    _%$%g460773460775%_)))
                                               _%clauses460772%_)))
                                     (##fast-call
                                      gxc#!case-lambda:::init!__%
                                      '#f
                                      absent-value
                                      __obj462723
                                      __tmp462764))
                                   __obj462723)))
                              (_%$%K460436460758%_
                               (lambda (_%fields460756%_)
                                 (let ((_g462724_ gxc#make-!class)
                                       (_g462725_ _%fields460756%_))
                                   (if (list? _g462725_)
                                       (##apply _g462724_ _g462725_)
                                       (apply _g462724_ _g462725_)))))
                              (_%$%K460431460737%_
                               (lambda (_%name460735%_)
                                 (##structure gxc#!alias::t _%name460735%_)))
                              (_%$%K460426460716%_
                               (lambda (_%klass460714%_)
                                 (let ((__obj462726
                                        (##structure
                                         gxc#!predicate::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!predicate:::init!
                                      __obj462726
                                      _%klass460714%_))
                                   __obj462726)))
                              (_%$%K460421460695%_
                               (lambda (_%klass460693%_)
                                 (let ((__obj462727
                                        (##structure
                                         gxc#!primitive-predicate::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!primitive-predicate:::init!
                                      __obj462727
                                      _%klass460693%_))
                                   __obj462727)))
                              (_%$%K460416460674%_
                               (lambda (_%klass460672%_)
                                 (let ((__obj462728
                                        (##structure
                                         gxc#!instance-predicate::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (declare (not safe))
                                     (gxc#!instance-predicate:::init!
                                      __obj462728
                                      _%klass460672%_))
                                   __obj462728)))
                              (_%$%K460411460653%_
                               (lambda (_%klass460651%_)
                                 (let ((__obj462729
                                        (##structure
                                         gxc#!interface-satisfiability-predicate::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!interface-satisfiability-predicate:::init!
                                      __obj462729
                                      _%klass460651%_))
                                   __obj462729)))
                              (_%$%K460406460632%_
                               (lambda (_%klass460630%_)
                                 (let ((__obj462730
                                        (##structure
                                         gxc#!constructor::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!constructor:::init!
                                      __obj462730
                                      _%klass460630%_))
                                   __obj462730)))
                              (_%$%K460397460597%_
                               (lambda (_%checked?460593%_
                                        _%slot460594%_
                                        _%klass460595%_)
                                 (let ((__obj462731
                                        (##structure
                                         gxc#!accessor::t
                                         '#f
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!accessor:::init!
                                      __obj462731
                                      _%klass460595%_
                                      _%slot460594%_
                                      _%checked?460593%_))
                                   __obj462731)))
                              (_%$%K460388460560%_
                               (lambda (_%checked?460556%_
                                        _%slot460557%_
                                        _%klass460558%_)
                                 (let ((__obj462732
                                        (##structure
                                         gxc#!mutator::t
                                         '#f
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!mutator:::init!
                                      __obj462732
                                      _%klass460558%_
                                      _%slot460557%_
                                      _%checked?460556%_))
                                   __obj462732)))
                              (_%$%K460381460530%_
                               (lambda (_%methods460527%_ _%klass460528%_)
                                 (##structure
                                  gxc#!interface::t
                                  _%klass460528%_
                                  _%methods460527%_)))
                              (_%$%K460374460501%_
                               (lambda (_%dispatch460498%_ _%table460499%_)
                                 (let ((__obj462733
                                        (##structure
                                         gxc#!kw-lambda::t
                                         '#f
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!kw-lambda:::init!
                                      __obj462733
                                      _%table460499%_
                                      _%dispatch460498%_))
                                   __obj462733)))
                              (_%$%K460367460472%_
                               (lambda (_%main460469%_ _%keys460470%_)
                                 (let ((__obj462734
                                        (##structure
                                         gxc#!kw-lambda-primary::t
                                         '#f
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!kw-lambda-primary:::init!
                                      __obj462734
                                      _%keys460470%_
                                      _%main460469%_))
                                   __obj462734))))
                          (if (pair? _%$%type460347460457%_)
                              (let ((_%$%tl460453460850%_
                                     (##cdr _%$%type460347460457%_))
                                    (_%$%hd460452460848%_
                                     (##car _%$%type460347460457%_)))
                                (if (##eq? _%$%hd460452460848%_ '@type)
                                    (if (pair? _%$%tl460453460850%_)
                                        (let ((_%$%tl460455460855%_
                                               (##cdr _%$%tl460453460850%_))
                                              (_%$%hd460454460853%_
                                               (##car _%$%tl460453460850%_)))
                                          (if (null? _%$%tl460455460855%_)
                                              (let ((_%expr460858%_
                                                     _%$%hd460454460853%_))
                                                (declare (not safe))
                                                (_%$%K460451460845%_
                                                 _%expr460858%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else460365460465%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else460365460465%_)))
                                    (if (##eq? _%$%hd460452460848%_ '@lambda)
                                        (let ((_%args460838%_
                                               _%$%tl460453460850%_))
                                          (declare (not safe))
                                          (_%$%K460448460830%_ _%args460838%_))
                                        (if (##eq? _%$%hd460452460848%_
                                                   '@case-lambda)
                                            (let ((_%clauses460822%_
                                                   _%$%tl460453460850%_))
                                              (declare (not safe))
                                              (_%$%K460445460814%_
                                               _%clauses460822%_))
                                            (if (##eq? _%$%hd460452460848%_
                                                       '@primitive-lambda)
                                                (let ((_%args460802%_
                                                       _%$%tl460453460850%_))
                                                  (declare (not safe))
                                                  (_%$%K460442460794%_
                                                   _%args460802%_))
                                                (if (##eq? _%$%hd460452460848%_
                                                           '@primitive-case-lambda)
                                                    (let ((_%clauses460786%_
                                                           _%$%tl460453460850%_))
                                                      (declare (not safe))
                                                      (_%$%K460439460778%_
                                                       _%clauses460786%_))
                                                    (if (##eq? _%$%hd460452460848%_
                                                               '@class)
                                                        (let ((_%fields460766%_
                                                               _%$%tl460453460850%_))
                                                          (declare (not safe))
                                                          (_%$%K460436460758%_
                                                           _%fields460766%_))
                                                        (if (##eq? _%$%hd460452460848%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '@alias)
                    (if (pair? _%$%tl460453460850%_)
                        (let ((_%$%tl460435460747%_
                               (##cdr _%$%tl460453460850%_))
                              (_%$%hd460434460745%_
                               (##car _%$%tl460453460850%_)))
                          (if (null? _%$%tl460435460747%_)
                              (let ((_%name460750%_ _%$%hd460434460745%_))
                                (##structure gxc#!alias::t _%name460750%_))
                              (let ()
                                (declare (not safe))
                                (_%$%else460365460465%_))))
                        (let () (declare (not safe)) (_%$%else460365460465%_)))
                    (if (##eq? _%$%hd460452460848%_ '@predicate)
                        (if (pair? _%$%tl460453460850%_)
                            (let ((_%$%tl460430460726%_
                                   (##cdr _%$%tl460453460850%_))
                                  (_%$%hd460429460724%_
                                   (##car _%$%tl460453460850%_)))
                              (if (null? _%$%tl460430460726%_)
                                  (let* ((_%klass460729%_ _%$%hd460429460724%_)
                                         (__obj462739
                                          (##structure
                                           gxc#!predicate::t
                                           '#f
                                           '#f)))
                                    (let ()
                                      (##fast-call
                                       gxc#!predicate:::init!
                                       __obj462739
                                       _%klass460729%_))
                                    __obj462739)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else460365460465%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%else460365460465%_)))
                        (if (##eq? _%$%hd460452460848%_ '@primitive-predicate)
                            (if (pair? _%$%tl460453460850%_)
                                (let ((_%$%tl460425460705%_
                                       (##cdr _%$%tl460453460850%_))
                                      (_%$%hd460424460703%_
                                       (##car _%$%tl460453460850%_)))
                                  (if (null? _%$%tl460425460705%_)
                                      (let* ((_%klass460708%_
                                              _%$%hd460424460703%_)
                                             (__obj462738
                                              (##structure
                                               gxc#!primitive-predicate::t
                                               '#f
                                               '#f)))
                                        (let ()
                                          (##fast-call
                                           gxc#!primitive-predicate:::init!
                                           __obj462738
                                           _%klass460708%_))
                                        __obj462738)
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else460365460465%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else460365460465%_)))
                            (if (##eq? _%$%hd460452460848%_
                                       '@instance-predicate)
                                (if (pair? _%$%tl460453460850%_)
                                    (let ((_%$%tl460420460684%_
                                           (##cdr _%$%tl460453460850%_))
                                          (_%$%hd460419460682%_
                                           (##car _%$%tl460453460850%_)))
                                      (if (null? _%$%tl460420460684%_)
                                          (let* ((_%klass460687%_
                                                  _%$%hd460419460682%_)
                                                 (__obj462737
                                                  (##structure
                                                   gxc#!instance-predicate::t
                                                   '#f
                                                   '#f)))
                                            (let ()
                                              (declare (not safe))
                                              (gxc#!instance-predicate:::init!
                                               __obj462737
                                               _%klass460687%_))
                                            __obj462737)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else460365460465%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else460365460465%_)))
                                (if (##eq? _%$%hd460452460848%_
                                           '@interface-satisfiability-predicate)
                                    (if (pair? _%$%tl460453460850%_)
                                        (let ((_%$%tl460415460663%_
                                               (##cdr _%$%tl460453460850%_))
                                              (_%$%hd460414460661%_
                                               (##car _%$%tl460453460850%_)))
                                          (if (null? _%$%tl460415460663%_)
                                              (let* ((_%klass460666%_
                                                      _%$%hd460414460661%_)
                                                     (__obj462736
                                                      (##structure
                                                       gxc#!interface-satisfiability-predicate::t
                                                       '#f
                                                       '#f)))
                                                (let ()
                                                  (##fast-call
                                                   gxc#!interface-satisfiability-predicate:::init!
                                                   __obj462736
                                                   _%klass460666%_))
                                                __obj462736)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else460365460465%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else460365460465%_)))
                                    (if (##eq? _%$%hd460452460848%_
                                               '@constructor)
                                        (if (pair? _%$%tl460453460850%_)
                                            (let ((_%$%tl460410460642%_
                                                   (##cdr _%$%tl460453460850%_))
                                                  (_%$%hd460409460640%_
                                                   (##car _%$%tl460453460850%_)))
                                              (if (null? _%$%tl460410460642%_)
                                                  (let* ((_%klass460645%_
                                                          _%$%hd460409460640%_)
                                                         (__obj462735
                                                          (##structure
                                                           gxc#!constructor::t
                                                           '#f
                                                           '#f)))
                                                    (let ()
                                                      (##fast-call
                                                       gxc#!constructor:::init!
                                                       __obj462735
                                                       _%klass460645%_))
                                                    __obj462735)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else460365460465%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else460365460465%_)))
                                        (if (##eq? _%$%hd460452460848%_
                                                   '@accessor)
                                            (if (pair? _%$%tl460453460850%_)
                                                (let ((_%$%tl460401460607%_
                                                       (##cdr _%$%tl460453460850%_))
                                                      (_%$%hd460400460605%_
                                                       (##car _%$%tl460453460850%_)))
                                                  (if (pair? _%$%tl460401460607%_)
                                                      (let ((_%$%tl460403460614%_
                                                             (##cdr _%$%tl460401460607%_))
                                                            (_%$%hd460402460612%_
                                                             (##car _%$%tl460401460607%_)))
                                                        (if (pair? _%$%tl460403460614%_)
                                                            (let ((_%$%tl460405460621%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%tl460403460614%_))
                          (_%$%hd460404460619%_ (##car _%$%tl460403460614%_)))
                      (if (null? _%$%tl460405460621%_)
                          (let ((_%klass460610%_ _%$%hd460400460605%_)
                                (_%slot460617%_ _%$%hd460402460612%_)
                                (_%checked?460624%_ _%$%hd460404460619%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K460397460597%_
                               _%checked?460624%_
                               _%slot460617%_
                               _%klass460610%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else460365460465%_))))
                    (let () (declare (not safe)) (_%$%else460365460465%_))))
              (let () (declare (not safe)) (_%$%else460365460465%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else460365460465%_)))
                                            (if (##eq? _%$%hd460452460848%_
                                                       '@mutator)
                                                (if (pair? _%$%tl460453460850%_)
                                                    (let ((_%$%tl460392460570%_
                                                           (##cdr _%$%tl460453460850%_))
                                                          (_%$%hd460391460568%_
                                                           (##car _%$%tl460453460850%_)))
                                                      (if (pair? _%$%tl460392460570%_)
                                                          (let ((_%$%tl460394460577%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%tl460392460570%_))
                        (_%$%hd460393460575%_ (##car _%$%tl460392460570%_)))
                    (if (pair? _%$%tl460394460577%_)
                        (let ((_%$%tl460396460584%_
                               (##cdr _%$%tl460394460577%_))
                              (_%$%hd460395460582%_
                               (##car _%$%tl460394460577%_)))
                          (if (null? _%$%tl460396460584%_)
                              (let ((_%klass460573%_ _%$%hd460391460568%_)
                                    (_%slot460580%_ _%$%hd460393460575%_)
                                    (_%checked?460587%_ _%$%hd460395460582%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K460388460560%_
                                   _%checked?460587%_
                                   _%slot460580%_
                                   _%klass460573%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else460365460465%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%else460365460465%_))))
                  (let () (declare (not safe)) (_%$%else460365460465%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else460365460465%_)))
                                                (if (##eq? _%$%hd460452460848%_
                                                           '@interface)
                                                    (if (pair? _%$%tl460453460850%_)
                                                        (let ((_%$%tl460385460540%_
                                                               (##cdr _%$%tl460453460850%_))
                                                              (_%$%hd460384460538%_
                                                               (##car _%$%tl460453460850%_)))
                                                          (if (pair? _%$%tl460385460540%_)
                                                              (let ((_%$%tl460387460547%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##cdr _%$%tl460385460540%_))
                            (_%$%hd460386460545%_
                             (##car _%$%tl460385460540%_)))
                        (if (null? _%$%tl460387460547%_)
                            (let ((_%klass460543%_ _%$%hd460384460538%_)
                                  (_%methods460550%_ _%$%hd460386460545%_))
                              (let ()
                                (declare (not safe))
                                (_%$%K460381460530%_
                                 _%methods460550%_
                                 _%klass460543%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else460365460465%_))))
                      (let () (declare (not safe)) (_%$%else460365460465%_))))
                (let () (declare (not safe)) (_%$%else460365460465%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if (##eq? _%$%hd460452460848%_
                                                               '@kw-lambda)
                                                        (if (pair? _%$%tl460453460850%_)
                                                            (let ((_%$%tl460378460511%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%tl460453460850%_))
                          (_%$%hd460377460509%_ (##car _%$%tl460453460850%_)))
                      (if (pair? _%$%tl460378460511%_)
                          (let ((_%$%tl460380460518%_
                                 (##cdr _%$%tl460378460511%_))
                                (_%$%hd460379460516%_
                                 (##car _%$%tl460378460511%_)))
                            (if (null? _%$%tl460380460518%_)
                                (let ((_%table460514%_ _%$%hd460377460509%_)
                                      (_%dispatch460521%_
                                       _%$%hd460379460516%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%K460374460501%_
                                     _%dispatch460521%_
                                     _%table460514%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else460365460465%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else460365460465%_))))
                    (let () (declare (not safe)) (_%$%else460365460465%_)))
                (if (##eq? _%$%hd460452460848%_ '@kw-lambda-dispatch)
                    (if (pair? _%$%tl460453460850%_)
                        (let ((_%$%tl460371460482%_
                               (##cdr _%$%tl460453460850%_))
                              (_%$%hd460370460480%_
                               (##car _%$%tl460453460850%_)))
                          (if (pair? _%$%tl460371460482%_)
                              (let ((_%$%tl460373460489%_
                                     (##cdr _%$%tl460371460482%_))
                                    (_%$%hd460372460487%_
                                     (##car _%$%tl460371460482%_)))
                                (if (null? _%$%tl460373460489%_)
                                    (let ((_%keys460485%_ _%$%hd460370460480%_)
                                          (_%main460492%_
                                           _%$%hd460372460487%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K460367460472%_
                                         _%main460492%_
                                         _%keys460485%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else460365460465%_))))
                              (let ()
                                (declare (not safe))
                                (_%$%else460365460465%_))))
                        (let () (declare (not safe)) (_%$%else460365460465%_)))
                    (let ()
                      (declare (not safe))
                      (_%$%else460365460465%_))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (let ()
                                (declare (not safe))
                                (_%$%else460365460465%_)))))))))
          (let ()
            (declare (not safe))
            (gxc#verbose '"Loading SSXI " _%path459756%_))
          (##call-with-input-file
           _%path459756%_
           (lambda (_%port459773%_)
             (let ((_%header459780%_ (read _%port459773%_)))
               (if (equal? _%header459780%_
                           (cons 'gerbil-ssxi
                                 (cons '1 (cons _%id459761%_ '()))))
                   '#!void
                   (let ()
                     (declare (not safe))
                     (gxc#raise-compile-error
                      '"Incompatible SSXI header; rebuild the provider"
                      _%path459756%_
                      _%id459761%_
                      _%header459780%_))))
             (let _%loop459782%_ ()
               (let ((_%record459785%_ (read _%port459773%_)))
                 (if (eof-object? _%record459785%_)
                     '#!void
                     (begin
                       (let* ((_%$%record459786459874%_ _%record459785%_)
                              (_%$%else459797459882%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (gxc#raise-compile-error
                                    '"Unknown SSXI declaration"
                                    _%path459756%_
                                    _%record459785%_)))))
                         (let ((_%$%K459864460315%_
                                (lambda (_%arity460263%_
                                         _%type460264%_
                                         _%name460265%_)
                                  (let ((__tmp462765
                                         (let ()
                                           (declare (not safe))
                                           (_%decode459771%_ _%type460264%_))))
                                    (##fast-call
                                     gxc#optimizer-declare-type!__0
                                     _%name460265%_
                                     __tmp462765))
                                  (let* ((_%h460275%_
                                          (##structure-ref
                                           (let ()
                                             (declare (not safe))
                                             (gxc#current-compile-optimizer-info))
                                           '8
                                           gxc#optimizer-info::t
                                           '#f))
                                         (_%key460278%_ _%name460265%_)
                                         (_%value460281%_ _%arity460263%_)
                                         (_%key460303%_
                                          (let ((_%owner460295%_ _%h460275%_)
                                                (_%candidate460297%_
                                                 _%key460278%_))
                                            _%candidate460297%_))
                                         (_%value460313%_
                                          (let ((_%owner460305%_ _%h460275%_)
                                                (_%candidate460307%_
                                                 _%value460281%_))
                                            _%candidate460307%_)))
                                    (##fast-call
                                     __hash-put!
                                     _%h460275%_
                                     _%key460303%_
                                     _%value460313%_))))
                               (_%$%K459857460238%_
                                (lambda (_%type460235%_ _%name460236%_)
                                  (let ((__tmp462766
                                         (let ()
                                           (declare (not safe))
                                           (_%decode459771%_ _%type460235%_))))
                                    (##fast-call
                                     gxc#optimizer-declare-type!__0
                                     _%name460236%_
                                     __tmp462766))))
                               (_%$%K459850460209%_
                                (lambda (_%type460153%_ _%name460154%_)
                                  (let* ((_%h460169%_
                                          (let ()
                                            (##fast-call
                                             gxc#optimizer-case-dispatch)))
                                         (_%key460172%_ _%name460154%_)
                                         (_%value460175%_
                                          (let ()
                                            (declare (not safe))
                                            (_%decode459771%_ _%type460153%_)))
                                         (_%key460197%_
                                          (let ((_%owner460189%_ _%h460169%_)
                                                (_%candidate460191%_
                                                 _%key460172%_))
                                            _%candidate460191%_))
                                         (_%value460207%_
                                          (let ((_%owner460199%_ _%h460169%_)
                                                (_%candidate460201%_
                                                 _%value460175%_))
                                            _%candidate460201%_)))
                                    (##fast-call
                                     __hash-put!
                                     _%h460169%_
                                     _%key460197%_
                                     _%value460207%_))))
                               (_%$%K459843460127%_
                                (lambda (_%type460124%_ _%name460125%_)
                                  (let ((__tmp462767
                                         (let ()
                                           (declare (not safe))
                                           (_%decode459771%_ _%type460124%_))))
                                    (##fast-call
                                     gxc#optimizer-declare-class!
                                     _%name460125%_
                                     __tmp462767))
                                  (let ((__tmp462768
                                         (let ()
                                           (##fast-call
                                            gxc#optimizer-resolve-class
                                            _%path459756%_
                                            'class::t))))
                                    (##fast-call
                                     gxc#optimizer-declare-type!__0
                                     _%name460125%_
                                     __tmp462768))))
                               (_%$%K459836460098%_
                                (lambda (_%type460095%_ _%name460096%_)
                                  (let ((__tmp462769
                                         (let ()
                                           (declare (not safe))
                                           (_%decode459771%_ _%type460095%_))))
                                    (##fast-call
                                     gxc#optimizer-declare-builtin-class!
                                     _%name460096%_
                                     __tmp462769))))
                               (_%$%K459825460055%_
                                (lambda (_%rebind?460050%_
                                         _%impl460051%_
                                         _%method460052%_
                                         _%klass460053%_)
                                  (let ()
                                    (##fast-call
                                     gxc#optimizer-declare-method!__%
                                     _%klass460053%_
                                     _%method460052%_
                                     _%impl460051%_
                                     _%rebind?460050%_))))
                               (_%$%K459820460029%_
                                (lambda (_%clauses460026%_ _%name460027%_)
                                  (let ()
                                    (##fast-call
                                     gxc#load-predicate-summary!
                                     _%name460027%_
                                     _%clauses460026%_))))
                               (_%$%K459813460000%_
                                (lambda (_%summary459997%_ _%name459998%_)
                                  (let ()
                                    (##fast-call
                                     gxc#register-higher-order-summary!
                                     _%name459998%_
                                     _%summary459997%_))))
                               (_%$%K459806459969%_
                                (lambda (_%premises459940%_
                                         _%head459941%_
                                         _%name459942%_)
                                  (let* ((_%rules459944%_
                                          (##structure-ref
                                           (let ()
                                             (declare (not safe))
                                             (gxc#current-compile-optimizer-info))
                                           '9
                                           gxc#optimizer-info::t
                                           '#f))
                                         (_%name459947%_ _%name459942%_)
                                         (_%head459950%_ _%head459941%_)
                                         (_%premises459953%_
                                          _%premises459940%_)
                                         (_%rules459957%_ _%rules459944%_))
                                    (##fast-call
                                     gxc#__inference-add-rule!
                                     _%rules459957%_
                                     _%name459947%_
                                     _%head459950%_
                                     _%premises459953%_))))
                               (_%$%K459799459914%_
                                (lambda (_%code459886%_ _%name459887%_)
                                  (let ((_%proc459889%_
                                         (let ()
                                           (##fast-call
                                            gxc#optimizer-lookup-type
                                            _%name459887%_))))
                                    (if (##structure-instance-of?
                                         _%proc459889%_
                                         'gxc#!lambda::t)
                                        '#!void
                                        (let ()
                                          (declare (not safe))
                                          (gxc#raise-compile-error
                                           '"SSXI inline rule requires a procedure declaration"
                                           _%path459756%_
                                           _%name459887%_)))
                                    (let* ((_%type459891%_ _%proc459889%_)
                                           (_%code459894%_ _%code459886%_)
                                           (_%type459898%_ _%type459891%_))
                                      (##fast-call
                                       gxc#__install-compiled-inline-rule!
                                       _%type459898%_
                                       _%code459894%_))))))
                           (if (pair? _%$%record459786459874%_)
                               (let ((_%$%tl459866460320%_
                                      (##cdr _%$%record459786459874%_))
                                     (_%$%hd459865460318%_
                                      (##car _%$%record459786459874%_)))
                                 (if (##eq? _%$%hd459865460318%_ 'declare-type)
                                     (if (pair? _%$%tl459866460320%_)
                                         (let ((_%$%tl459868460325%_
                                                (##cdr _%$%tl459866460320%_))
                                               (_%$%hd459867460323%_
                                                (##car _%$%tl459866460320%_)))
                                           (if (pair? _%$%tl459868460325%_)
                                               (let ((_%$%tl459870460332%_
                                                      (##cdr _%$%tl459868460325%_))
                                                     (_%$%hd459869460330%_
                                                      (##car _%$%tl459868460325%_)))
                                                 (if (pair? _%$%tl459870460332%_)
                                                     (let ((_%$%tl459872460339%_
                                                            (##cdr _%$%tl459870460332%_))
                                                           (_%$%hd459871460337%_
                                                            (##car _%$%tl459870460332%_)))
                                                       (if (null? _%$%tl459872460339%_)
                                                           (let ((_%name460328%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd459867460323%_)
                         (_%type460335%_ _%$%hd459869460330%_)
                         (_%arity460342%_ _%$%hd459871460337%_))
                     (let ()
                       (declare (not safe))
                       (_%$%K459864460315%_
                        _%arity460342%_
                        _%type460335%_
                        _%name460328%_)))
                   (let () (declare (not safe)) (_%$%else459797459882%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (null? _%$%tl459870460332%_)
                                                         (let ((_%name460251%_
                                                                _%$%hd459867460323%_)
                                                               (_%type460258%_
                                                                _%$%hd459869460330%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%K459857460238%_
                                                              _%type460258%_
                                                              _%name460251%_)))
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%$%else459797459882%_)))))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%else459797459882%_))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%else459797459882%_)))
                                     (if (##eq? _%$%hd459865460318%_
                                                'declare-case-dispatch)
                                         (if (pair? _%$%tl459866460320%_)
                                             (let ((_%$%tl459854460219%_
                                                    (##cdr _%$%tl459866460320%_))
                                                   (_%$%hd459853460217%_
                                                    (##car _%$%tl459866460320%_)))
                                               (if (pair? _%$%tl459854460219%_)
                                                   (let ((_%$%tl459856460226%_
                                                          (##cdr _%$%tl459854460219%_))
                                                         (_%$%hd459855460224%_
                                                          (##car _%$%tl459854460219%_)))
                                                     (if (null? _%$%tl459856460226%_)
                                                         (let ((_%name460222%_
                                                                _%$%hd459853460217%_)
                                                               (_%type460229%_
                                                                _%$%hd459855460224%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%K459850460209%_
                                                              _%type460229%_
                                                              _%name460222%_)))
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%$%else459797459882%_))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%else459797459882%_))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else459797459882%_)))
                                         (if (##eq? _%$%hd459865460318%_
                                                    'declare-class)
                                             (if (pair? _%$%tl459866460320%_)
                                                 (let ((_%$%tl459847460137%_
                                                        (##cdr _%$%tl459866460320%_))
                                                       (_%$%hd459846460135%_
                                                        (##car _%$%tl459866460320%_)))
                                                   (if (pair? _%$%tl459847460137%_)
                                                       (let ((_%$%tl459849460144%_
                                                              (##cdr _%$%tl459847460137%_))
                                                             (_%$%hd459848460142%_
                                                              (##car _%$%tl459847460137%_)))
                                                         (if (null? _%$%tl459849460144%_)
                                                             (let ((_%name460140%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%hd459846460135%_)
                           (_%type460147%_ _%$%hd459848460142%_))
                       (let ()
                         (declare (not safe))
                         (_%$%K459843460127%_ _%type460147%_ _%name460140%_)))
                     (let () (declare (not safe)) (_%$%else459797459882%_))))
               (let () (declare (not safe)) (_%$%else459797459882%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%else459797459882%_)))
                                             (if (##eq? _%$%hd459865460318%_
                                                        'declare-builtin-class)
                                                 (if (pair? _%$%tl459866460320%_)
                                                     (let ((_%$%tl459840460108%_
                                                            (##cdr _%$%tl459866460320%_))
                                                           (_%$%hd459839460106%_
                                                            (##car _%$%tl459866460320%_)))
                                                       (if (pair? _%$%tl459840460108%_)
                                                           (let ((_%$%tl459842460115%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##cdr _%$%tl459840460108%_))
                         (_%$%hd459841460113%_ (##car _%$%tl459840460108%_)))
                     (if (null? _%$%tl459842460115%_)
                         (let ((_%name460111%_ _%$%hd459839460106%_)
                               (_%type460118%_ _%$%hd459841460113%_))
                           (let ()
                             (declare (not safe))
                             (_%$%K459836460098%_
                              _%type460118%_
                              _%name460111%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%else459797459882%_))))
                   (let () (declare (not safe)) (_%$%else459797459882%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%else459797459882%_)))
                                                 (if (##eq? _%$%hd459865460318%_
                                                            'declare-method)
                                                     (if (pair? _%$%tl459866460320%_)
                                                         (let ((_%$%tl459829460065%_
                                                                (##cdr _%$%tl459866460320%_))
                                                               (_%$%hd459828460063%_
                                                                (##car _%$%tl459866460320%_)))
                                                           (if (pair? _%$%tl459829460065%_)
                                                               (let ((_%$%tl459831460072%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##cdr _%$%tl459829460065%_))
                             (_%$%hd459830460070%_
                              (##car _%$%tl459829460065%_)))
                         (if (pair? _%$%tl459831460072%_)
                             (let ((_%$%tl459833460079%_
                                    (##cdr _%$%tl459831460072%_))
                                   (_%$%hd459832460077%_
                                    (##car _%$%tl459831460072%_)))
                               (if (pair? _%$%tl459833460079%_)
                                   (let ((_%$%tl459835460086%_
                                          (##cdr _%$%tl459833460079%_))
                                         (_%$%hd459834460084%_
                                          (##car _%$%tl459833460079%_)))
                                     (if (null? _%$%tl459835460086%_)
                                         (let ((_%klass460068%_
                                                _%$%hd459828460063%_)
                                               (_%method460075%_
                                                _%$%hd459830460070%_)
                                               (_%impl460082%_
                                                _%$%hd459832460077%_)
                                               (_%rebind?460089%_
                                                _%$%hd459834460084%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K459825460055%_
                                              _%rebind?460089%_
                                              _%impl460082%_
                                              _%method460075%_
                                              _%klass460068%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%else459797459882%_))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%else459797459882%_))))
                             (let ()
                               (declare (not safe))
                               (_%$%else459797459882%_))))
                       (let () (declare (not safe)) (_%$%else459797459882%_))))
                 (let () (declare (not safe)) (_%$%else459797459882%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (##eq? _%$%hd459865460318%_
                                                                'declare-predicate)
                                                         (if (pair? _%$%tl459866460320%_)
                                                             (let ((_%$%tl459824460039%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##cdr _%$%tl459866460320%_))
                           (_%$%hd459823460037%_ (##car _%$%tl459866460320%_)))
                       (let ((_%name460042%_ _%$%hd459823460037%_)
                             (_%clauses460044%_ _%$%tl459824460039%_))
                         (let ()
                           (declare (not safe))
                           (_%$%K459820460029%_
                            _%clauses460044%_
                            _%name460042%_))))
                     (let () (declare (not safe)) (_%$%else459797459882%_)))
                 (if (##eq? _%$%hd459865460318%_ 'declare-higher-order-summary)
                     (if (pair? _%$%tl459866460320%_)
                         (let ((_%$%tl459817460010%_
                                (##cdr _%$%tl459866460320%_))
                               (_%$%hd459816460008%_
                                (##car _%$%tl459866460320%_)))
                           (if (pair? _%$%tl459817460010%_)
                               (let ((_%$%tl459819460017%_
                                      (##cdr _%$%tl459817460010%_))
                                     (_%$%hd459818460015%_
                                      (##car _%$%tl459817460010%_)))
                                 (if (null? _%$%tl459819460017%_)
                                     (let ((_%name460013%_
                                            _%$%hd459816460008%_)
                                           (_%summary460020%_
                                            _%$%hd459818460015%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K459813460000%_
                                          _%summary460020%_
                                          _%name460013%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else459797459882%_))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%else459797459882%_))))
                         (let ()
                           (declare (not safe))
                           (_%$%else459797459882%_)))
                     (if (##eq? _%$%hd459865460318%_ 'declare-inference-rule)
                         (if (pair? _%$%tl459866460320%_)
                             (let ((_%$%tl459810459979%_
                                    (##cdr _%$%tl459866460320%_))
                                   (_%$%hd459809459977%_
                                    (##car _%$%tl459866460320%_)))
                               (if (pair? _%$%tl459810459979%_)
                                   (let ((_%$%tl459812459986%_
                                          (##cdr _%$%tl459810459979%_))
                                         (_%$%hd459811459984%_
                                          (##car _%$%tl459810459979%_)))
                                     (let ((_%name459982%_
                                            _%$%hd459809459977%_)
                                           (_%head459989%_
                                            _%$%hd459811459984%_)
                                           (_%premises459991%_
                                            _%$%tl459812459986%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K459806459969%_
                                          _%premises459991%_
                                          _%head459989%_
                                          _%name459982%_))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%else459797459882%_))))
                             (let ()
                               (declare (not safe))
                               (_%$%else459797459882%_)))
                         (if (##eq? _%$%hd459865460318%_ 'declare-inline-rule!)
                             (if (pair? _%$%tl459866460320%_)
                                 (let ((_%$%tl459803459924%_
                                        (##cdr _%$%tl459866460320%_))
                                       (_%$%hd459802459922%_
                                        (##car _%$%tl459866460320%_)))
                                   (if (pair? _%$%tl459803459924%_)
                                       (let ((_%$%tl459805459931%_
                                              (##cdr _%$%tl459803459924%_))
                                             (_%$%hd459804459929%_
                                              (##car _%$%tl459803459924%_)))
                                         (if (null? _%$%tl459805459931%_)
                                             (let ((_%name459927%_
                                                    _%$%hd459802459922%_)
                                                   (_%code459934%_
                                                    _%$%hd459804459929%_))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%K459799459914%_
                                                  _%code459934%_
                                                  _%name459927%_)))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else459797459882%_))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%else459797459882%_))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%else459797459882%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%else459797459882%_))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               (let ()
                                 (declare (not safe))
                                 (_%$%else459797459882%_)))))
                       (let () (declare (not safe)) (_%loop459782%_))))))))
          '#t))))
  (define gxc#read-ssxi!
    (lambda (_%path459721%_ _%id459722%_)
      (let* ((_%path459731%_ _%path459721%_) (_%id459736%_ _%id459722%_))
        (gxc#__read-ssxi! _%path459731%_ _%id459736%_))))
  (define gxc#__write-ssxi
    (lambda (_%id459694%_ _%records459695%_ _%port459696%_)
      (let ((_%id459705%_ _%id459694%_))
        (letrec ((_%emit459717%_
                  (lambda (_%record459719%_)
                    (if (and (pair? _%record459719%_)
                             (eq? (##car _%record459719%_) 'begin))
                        (for-each _%emit459717%_ (##cdr _%record459719%_))
                        (begin
                          (write _%record459719%_ _%port459696%_)
                          (newline _%port459696%_))))))
          (let ((__tmp462770
                 (cons 'gerbil-ssxi (cons '1 (cons _%id459705%_ '())))))
            (declare (not safe))
            (_%emit459717%_ __tmp462770))
          (let () (declare (not safe)) (_%emit459717%_ _%records459695%_))))))
  (define gxc#write-ssxi
    (lambda (_%id459671%_ _%records459672%_ _%port459673%_)
      (let ((_%id459682%_ _%id459671%_))
        (gxc#__write-ssxi _%id459682%_ _%records459672%_ _%port459673%_))))
  (define gxc#check-source__%
    (lambda (_%stx459435%_
             _%generate-specializers?459436%_
             _%sources459437%_
             _%emit-method459438%_)
      (letrec* ((_%rules459440%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '9
                  gxc#optimizer-info::t
                  '#f))
                (_%calls459443%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%writes459444%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%candidates459445%_
                 (let* ((_%stx459607%_ _%stx459435%_)
                        (_%rules459610%_ _%rules459440%_)
                        (_%sources459613%_ _%sources459437%_)
                        (_%calls459616%_ _%calls459443%_)
                        (_%writes459619%_ _%writes459444%_)
                        (_%rules459623%_ _%rules459610%_)
                        (_%sources459640%_
                         (let ((_%val459632%_ _%sources459613%_))
                           (if (or (not _%val459632%_)
                                   (##structure-direct-instance-of?
                                    _%val459632%_
                                    'HashTable::t))
                               _%val459632%_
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
                                    _%val459632%_))
                                 '#!void))))
                        (_%calls459643%_ _%calls459616%_)
                        (_%writes459646%_ _%writes459619%_))
                   (##fast-call
                    gxc#__collect-source-bindings__%
                    _%stx459607%_
                    _%rules459623%_
                    _%sources459640%_
                    _%calls459643%_
                    _%writes459646%_))))
        (let ()
          (##fast-call gxc#apply-collect-top-level-type-info _%stx459435%_))
        (let* ((_%stx459447%_ _%stx459435%_)
               (_%emit459452%_
                (lambda (_%decl459450%_)
                  (let ((_g462740_ gxc#optimizer-declare-method!)
                        (_g462741_ (cdr _%decl459450%_)))
                    (if (list? _g462741_)
                        (##apply _g462740_ _g462741_)
                        (apply _g462740_ _g462741_)))
                  (_%emit-method459438%_ _%decl459450%_)))
               (_%emit459459%_
                (let ((_%val459456%_ _%emit459452%_)) _%val459456%_)))
          (gxc#__collect-method-declarations__%
           '#f
           _%emit459459%_
           _%stx459447%_))
        (let* ((_%predicate-facts459487%_
                (let* ((_%stx459466%_ _%stx459435%_)
                       (_%rules459469%_ _%rules459440%_)
                       (_%candidates459472%_ _%candidates459445%_)
                       (_%rules459476%_ _%rules459469%_)
                       (_%candidates459483%_ _%candidates459472%_))
                  (##fast-call
                   gxc#__infer-predicate-summaries!
                   _%stx459466%_
                   _%rules459476%_
                   _%candidates459483%_)))
               (_%arithmetic459504%_
                (let* ((_%rules459489%_ _%rules459440%_)
                       (_%predicates459492%_ _%predicate-facts459487%_)
                       (_%rules459496%_ _%rules459489%_))
                  (##fast-call
                   gxc#__make-arithmetic-context
                   _%rules459496%_
                   _%predicates459492%_)))
               (_%stx459506%_
                (if _%generate-specializers?459436%_
                    (let ((__tmp462771
                           (let ()
                             (##fast-call
                              gxc#apply-generate-method-specializers
                              _%stx459435%_))))
                      (##fast-call gxc#apply-lift-top-lambdas __tmp462771))
                    _%stx459435%_)))
          (let () (##fast-call gxc#apply-collect-type-info _%stx459506%_))
          (let ((__tmp462773
                 (lambda ()
                   (letrec* ((_%guarded459510%_
                              (let ()
                                (##fast-call
                                 gxc#check-component-operations
                                 _%stx459506%_
                                 _%sources459437%_))))
                     (let ()
                       (##fast-call
                        gxc#refine-types!
                        _%guarded459510%_
                        _%calls459443%_
                        _%writes459444%_))
                     (let* ((_%pass459558%_
                             (let* ((_%calls459517%_ _%calls459443%_)
                                    (_%writes459520%_ _%writes459444%_)
                                    (_%changed?459523%_ '#f)
                                    (_%widen?459526%_ '#f)
                                    (_%calls459538%_ _%calls459517%_)
                                    (_%writes459554%_ _%writes459520%_))
                               (##fast-call
                                gxc#__make-::refine-type-info__%
                                '#f
                                _%changed?459523%_
                                _%widen?459526%_
                                _%calls459538%_
                                _%writes459554%_)))
                            (_%projections459561%_
                             (let ()
                               (declare (not safe))
                               (make-hash-table-eq)))
                            (_%checked459604%_
                             (let* ((_%stx459563%_ _%guarded459510%_)
                                    (_%rules459566%_ _%rules459440%_)
                                    (_%rewrite?459569%_
                                     _%generate-specializers?459436%_)
                                    (_%call-atoms459572%_
                                     _%predicate-facts459487%_)
                                    (_%refinement459575%_ _%pass459558%_)
                                    (_%projections459578%_
                                     _%projections459561%_)
                                    (_%arithmetic459581%_
                                     (let ()
                                       (##fast-call
                                        gxc#arithmetic-proof-lowerer
                                        _%arithmetic459504%_)))
                                    (_%rules459585%_ _%rules459566%_)
                                    (_%call-atoms459600%_
                                     (let ((_%val459597%_
                                            _%call-atoms459572%_))
                                       _%val459597%_)))
                               (##fast-call
                                gxc#__infer-source-checks
                                _%stx459563%_
                                _%rules459585%_
                                _%rewrite?459569%_
                                _%call-atoms459600%_
                                _%refinement459575%_
                                _%projections459578%_
                                _%arithmetic459581%_))))
                       (if (let ()
                             (##fast-call
                              unchecked-slot-ref
                              _%pass459558%_
                              'changed?))
                           (let ()
                             (##fast-call
                              gxc#refine-types!
                              _%checked459604%_
                              _%calls459443%_
                              _%writes459444%_))
                           '#!void)
                       (let ()
                         (##fast-call
                          gxc#apply-check-return-type__%
                          _%guarded459510%_
                          _%projections459561%_))
                       (if _%generate-specializers?459436%_
                           (let ()
                             (##fast-call
                              gxc#optimize-arithmetic__%
                              _%checked459604%_
                              _%rules459440%_
                              _%predicate-facts459487%_
                              _%arithmetic459504%_))
                           _%guarded459510%_)))))
                (__tmp462772
                 (let ()
                   (##fast-call
                    gxc#arithmetic-result-refiner
                    _%arithmetic459504%_))))
            (##fast-call
             call-with-parameters__1
             __tmp462773
             gxc#current-primitive-result-refiner
             __tmp462772))))))
  (define gxc#check-source__0
    (lambda (_%stx459653%_ _%generate-specializers?459654%_)
      (let* ((_%sources459656%_
              (let () (declare (not safe)) (make-hash-table-eq)))
             (_%emit-method459658%_ void))
        (gxc#check-source__%
         _%stx459653%_
         _%generate-specializers?459654%_
         _%sources459656%_
         _%emit-method459658%_))))
  (define gxc#check-source__1
    (lambda (_%stx459660%_ _%generate-specializers?459661%_ _%sources459662%_)
      (let ((_%emit-method459664%_ void))
        (gxc#check-source__%
         _%stx459660%_
         _%generate-specializers?459661%_
         _%sources459662%_
         _%emit-method459664%_))))
  (define gxc#check-source
    (lambda (_g462774_
             _g462775_
             #!optional
             (_g462776_ '#!missing-argument)
             (_g462777_ '#!missing-argument))
      (cond ((##eq? _g462776_ '#!missing-argument)
             (gxc#check-source__0 _g462774_ _g462775_))
            ((##eq? _g462777_ '#!missing-argument)
             (gxc#check-source__1 _g462774_ _g462775_ _g462776_))
            (else
             (gxc#check-source__% _g462774_ _g462775_ _g462776_ _g462777_)))))
  (define gxc#optimize-checked-source__%
    (lambda (_%stx459421%_ _%sources459422%_)
      (let ()
        (##fast-call gxc#apply-collect-top-level-declarations _%stx459421%_))
      (let ((__tmp462778
             (let ()
               (##fast-call gxc#apply-optimize-annotated _%stx459421%_))))
        (##fast-call
         gxc#apply-optimize-call__%
         __tmp462778
         _%sources459422%_))))
  (define gxc#optimize-checked-source__0
    (lambda (_%stx459427%_)
      (let ((_%sources459429%_ '#f))
        (gxc#optimize-checked-source__% _%stx459427%_ _%sources459429%_))))
  (define gxc#optimize-checked-source
    (lambda (_g462779_ #!optional (_g462780_ '#!missing-argument))
      (cond ((##eq? _g462780_ '#!missing-argument)
             (gxc#optimize-checked-source__0 _g462779_))
            (else (gxc#optimize-checked-source__% _g462779_ _g462780_)))))
  (define gxc#optimize-source
    (lambda (_%stx459416%_)
      (let ((_%sources459418%_
             (let () (declare (not safe)) (make-hash-table-eq))))
        (gxc#optimize-checked-source__%
         (gxc#check-source__1 _%stx459416%_ '#t _%sources459418%_)
         _%sources459418%_))))
  (define gxc#::generate-ssxi::t
    (let ((__tmp462782 (list gxc#::generate-runtime-empty::t))
          (__tmp462781 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::generate-ssxi::t
       '::generate-ssxi
       __tmp462782
       '()
       __tmp462781
       '#f)))
  (define gxc#::generate-ssxi?
    (let () (##fast-call __make-class-predicate gxc#::generate-ssxi::t)))
  (define gxc#make-::generate-ssxi
    (lambda _%$args459413%_
      (##apply make-instance gxc#::generate-ssxi::t _%$args459413%_)))
  (define gxc#::generate-ssxi-bind-methods!
    (let ((__tmp462783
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
      (##fast-call make-atomic-promise __tmp462783)))
  (define gxc#apply-generate-ssxi
    (lambda (_%stx459403%_)
      (force gxc#::generate-ssxi-bind-methods!)
      (let* ((_%self459406%_
              (let ((__obj462743 (##structure gxc#::generate-ssxi::t)))
                __obj462743))
             (__tmp462784
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self459406%_
                   _%stx459403%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp462784
         gxc#current-compile-method
         _%self459406%_))))
  (define gxc#generate-ssxi-begin-syntax%
    (lambda (_%self459363%_ _%stx459364%_)
      (let* ((_%$%g459366459376%_
              (lambda (_%$%g459367459373%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g459367459373%_))))
             (_%$%g459365459400%_
              (lambda (_%$%g459367459379%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g459367459379%_))
                    (let ((_%$%e459369459381%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g459367459379%_))))
                      (let ((_%$%hd459370459384%_ (##car _%$%e459369459381%_))
                            (_%$%tl459371459386%_ (##cdr _%$%e459369459381%_)))
                        (let ((__tmp462786
                               (lambda ()
                                 (let ()
                                   (##fast-call
                                    gxc#generate-runtime-begin%
                                    _%self459363%_
                                    _%stx459364%_))))
                              (__tmp462785
                               (fx+ (let ()
                                      (declare (not safe))
                                      (gx#current-expander-phi))
                                    '1)))
                          (##fast-call
                           call-with-parameters__1
                           __tmp462786
                           gx#current-expander-phi
                           __tmp462785))))
                    (let ()
                      (declare (not safe))
                      (_%$%g459366459376%_ _%$%g459367459379%_))))))
        (declare (not safe))
        (_%$%g459365459400%_ _%stx459364%_))))
  (define gxc#generate-ssxi-module%
    (lambda (_%self459302%_ _%stx459303%_)
      (let* ((_%$%g459305459319%_
              (lambda (_%$%g459306459316%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g459306459316%_))))
             (_%$%g459304459360%_
              (lambda (_%$%g459306459322%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g459306459322%_))
                    (let ((_%$%e459309459324%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g459306459322%_))))
                      (let ((_%$%hd459310459327%_ (##car _%$%e459309459324%_))
                            (_%$%tl459311459329%_ (##cdr _%$%e459309459324%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl459311459329%_))
                            (let ((_%$%e459312459332%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl459311459329%_))))
                              (let ((_%$%hd459313459335%_
                                     (##car _%$%e459312459332%_))
                                    (_%$%tl459314459337%_
                                     (##cdr _%$%e459312459332%_)))
                                (let* ((_%ctx459354%_
                                        (let ()
                                          (##fast-call
                                           gxc#compile-syntax-local-e__0
                                           _%$%hd459313459335%_)))
                                       (_%code459356%_
                                        (##structure-ref
                                         _%ctx459354%_
                                         '11
                                         gx#module-context::t
                                         '#f))
                                       (__tmp462787
                                        (lambda ()
                                          (let ()
                                            (##fast-call
                                             gxc#compile-e__1
                                             _%self459302%_
                                             _%code459356%_)))))
                                  (##fast-call
                                   call-with-parameters__1
                                   __tmp462787
                                   gx#current-expander-context
                                   _%ctx459354%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g459305459319%_ _%$%g459306459322%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g459305459319%_ _%$%g459306459322%_))))))
        (declare (not safe))
        (_%$%g459304459360%_ _%stx459303%_))))
  (define gxc#fixed-entry-arity
    (lambda (_%id459127%_ _%rhs459128%_)
      (if (fxzero? (let () (declare (not safe)) (gx#current-expander-phi)))
          (if (let () (##fast-call gxc#mutable-binding? _%id459127%_))
              '#f
              (let _%recur459130%_ ((_%expr459132%_ _%rhs459128%_))
                (let* ((_%__stx462464462465%_ _%expr459132%_)
                       (_%$%g459136459171%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx462464462465%_)))))
                  (let ((_%__kont462466462467%_
                         (lambda (_%$%g459138459286%_)
                           (let ()
                             (declare (not safe))
                             (_%recur459130%_ _%$%g459138459286%_))))
                        (_%__kont462468462469%_
                         (lambda (_%$%g459148459229%_)
                           (length (let ((__tmp462788
                                          (lambda (_%$%g459249459252%_
                                                   _%$%g459250459254%_)
                                            (cons _%$%g459249459252%_
                                                  _%$%g459250459254%_))))
                                     (##fast-call
                                      foldr__0
                                      __tmp462788
                                      '()
                                      _%$%g459148459229%_)))))
                        (_%__kont462472462473%_ (lambda () '#f)))
                    (let* ((_%__match462521462522%_
                            (lambda (_%$%e459149459183%_
                                     _%$%hd459150459186%_
                                     _%$%tl459151459188%_
                                     _%$%e459152459191%_
                                     _%$%hd459153459194%_
                                     _%$%tl459154459196%_
                                     _%__splice462470462471%_
                                     _%$%target459155459199%_
                                     _%$%tl459157459201%_)
                              (letrec ((_%$%loop459158459204%_
                                        (lambda (_%$%hd459156459207%_
                                                 _%$%arg459162459209%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%hd459156459207%_))
                                              (let ((_%$%e459159459211%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%hd459156459207%_))))
                                                (let ((_%$%lp-tl459161459216%_
                                                       (##cdr _%$%e459159459211%_))
                                                      (_%$%lp-hd459160459214%_
                                                       (##car _%$%e459159459211%_)))
                                                  (let ((__tmp462789
                                                         (cons _%$%lp-hd459160459214%_
                                                               _%$%arg459162459209%_)))
                                                    (declare (not safe))
                                                    (_%$%loop459158459204%_
                                                     _%$%lp-tl459161459216%_
                                                     __tmp462789))))
                                              (let ((_%$%arg459163459219%_
                                                     (reverse _%$%arg459162459209%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl459154459196%_))
                                                    (let ((_%$%e459164459221%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl459154459196%_))))
                                                      (let ((_%$%tl459166459226%_
                                                             (##cdr _%$%e459164459221%_))
                                                            (_%$%hd459165459224%_
                                                             (##car _%$%e459164459221%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl459166459226%_))
                                                            (_%__kont462468462469%_
                                                             _%$%arg459163459219%_)
                                                            (_%__kont462472462473%_))))
                                                    (_%__kont462472462473%_)))))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%loop459158459204%_
                                   _%$%target459155459199%_
                                   '())))))
                           (_%__match462505462506%_
                            (lambda (_%$%e459149459183%_
                                     _%$%hd459150459186%_
                                     _%$%tl459151459188%_)
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#lambda
                                     _%$%hd459150459186%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl459151459188%_))
                                      (let ((_%$%e459152459191%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl459151459188%_))))
                                        (let ((_%$%tl459154459196%_
                                               (##cdr _%$%e459152459191%_))
                                              (_%$%hd459153459194%_
                                               (##car _%$%e459152459191%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair/null?
                                                 _%$%hd459153459194%_))
                                              (let ((_%__splice462470462471%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#syntax-split-splice->vector
                                                        _%$%hd459153459194%_
                                                        '0))))
                                                (let ((_%$%tl459157459201%_
                                                       (##vector-ref
                                                        _%__splice462470462471%_
                                                        '1))
                                                      (_%$%target459155459199%_
                                                       (##vector-ref
                                                        _%__splice462470462471%_
                                                        '0)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl459157459201%_))
                                                      (_%__match462521462522%_
                                                       _%$%e459149459183%_
                                                       _%$%hd459150459186%_
                                                       _%$%tl459151459188%_
                                                       _%$%e459152459191%_
                                                       _%$%hd459153459194%_
                                                       _%$%tl459154459196%_
                                                       _%__splice462470462471%_
                                                       _%$%target459155459199%_
                                                       _%$%tl459157459201%_)
                                                      (_%__kont462472462473%_))))
                                              (_%__kont462472462473%_))))
                                      (_%__kont462472462473%_))
                                  (_%__kont462472462473%_)))))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx462464462465%_))
                          (let ((_%$%e459139459262%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx462464462465%_))))
                            (let ((_%$%tl459141459267%_
                                   (##cdr _%$%e459139459262%_))
                                  (_%$%hd459140459265%_
                                   (##car _%$%e459139459262%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd459140459265%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#begin-annotation
                                         _%$%hd459140459265%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl459141459267%_))
                                          (let ((_%$%e459142459270%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl459141459267%_))))
                                            (let ((_%$%tl459144459275%_
                                                   (##cdr _%$%e459142459270%_))
                                                  (_%$%hd459143459273%_
                                                   (##car _%$%e459142459270%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl459144459275%_))
                                                  (let ((_%$%e459145459278%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl459144459275%_))))
                                                    (let ((_%$%tl459147459283%_
                                                           (##cdr _%$%e459145459278%_))
                                                          (_%$%hd459146459281%_
                                                           (##car _%$%e459145459278%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl459147459283%_))
                                                          (_%__kont462466462467%_
                                                           _%$%hd459146459281%_)
                                                          (_%__kont462472462473%_))))
                                                  (_%__kont462472462473%_))))
                                          (_%__kont462472462473%_))
                                      (_%__match462505462506%_
                                       _%$%e459139459262%_
                                       _%$%hd459140459265%_
                                       _%$%tl459141459267%_))
                                  (_%__kont462472462473%_))))
                          (_%__kont462472462473%_)))))))
          '#f)))
  (define gxc#generate-ssxi-define-values%
    (lambda (_%self458795%_ _%stx458796%_)
      (letrec* ((_%generate-type458798%_
                 (lambda (_%sym459071%_)
                   (let ((_%$e459073%_
                          (let ()
                            (##fast-call
                             gxc#optimizer-lookup-class
                             _%sym459071%_))))
                     (if _%$e459073%_
                         (let ((_%klass459076%_ _%$e459073%_))
                           (let ()
                             (declare (not safe))
                             (gxc#verbose
                              '"generate class decl"
                              _%sym459071%_))
                           (cons 'declare-class
                                 (cons _%sym459071%_
                                       (cons (let ((__method462747
                                                    (let ()
                                                      (##fast-call
                                                       method-ref
                                                       _%klass459076%_
                                                       'typedecl))))
                                               (if __method462747
                                                   (let ()
                                                     (declare (not safe))
                                                     (__method462747
                                                      _%klass459076%_))
                                                   (begin
                                                     (let ()
                                                       (declare (not safe))
                                                       (error '"Missing method"
                                                              _%klass459076%_
                                                              'typedecl))
                                                     '#!void)))
                                             '()))))
                         (let ((_%$e459078%_
                                (let ()
                                  (##fast-call
                                   gxc#optimizer-lookup-type
                                   _%sym459071%_))))
                           (if _%$e459078%_
                               (let ((_%type459081%_ _%$e459078%_))
                                 (let ()
                                   (declare (not safe))
                                   (gxc#verbose
                                    '"generate typedecl "
                                    _%sym459071%_
                                    '" "
                                    _%type459081%_))
                                 (if (##structure-instance-of?
                                      _%type459081%_
                                      'gxc#!class::t)
                                     (cons 'declare-type
                                           (cons _%sym459071%_
                                                 (cons (cons '@type
                                                             (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##fast-call
                              gxc#optimizer-lookup-class-name
                              _%type459081%_))
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (if (and (##structure-instance-of?
                                               _%type459081%_
                                               'gxc#!kw-lambda::t)
                                              (let ((__tmp462790
                                                     (##unchecked-structure-ref
                                                      _%type459081%_
                                                      '4
                                                      '#f
                                                      '#f)))
                                                (##fast-call
                                                 gxc#gensym-reference?
                                                 __tmp462790)))
                                         '(begin)
                                         (let ((_%$e459120%_
                                                (if (##structure-instance-of?
                                                     _%type459081%_
                                                     'gxc#!forall::t)
                                                    (let* ((_%h459094%_
                                                            (let ()
                                                              (##fast-call
                                                               gxc#optimizer-case-dispatch)))
                                                           (_%key459097%_
                                                            _%sym459071%_)
                                                           (_%key459118%_
                                                            (let ((_%owner459110%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%h459094%_)
                          (_%candidate459112%_ _%key459097%_))
                      _%candidate459112%_)))
              (##fast-call __hash-get _%h459094%_ _%key459118%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#f)))
                                           (if _%$e459120%_
                                               (let ((_%dispatch459123%_
                                                      _%$e459120%_))
                                                 (cons 'begin
                                                       (cons (cons 'declare-type
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%sym459071%_
                                 (cons (let ((__method462745
                                              (let ()
                                                (##fast-call
                                                 method-ref
                                                 _%type459081%_
                                                 'typedecl))))
                                         (if __method462745
                                             (let ()
                                               (declare (not safe))
                                               (__method462745 _%type459081%_))
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (error '"Missing method"
                                                        _%type459081%_
                                                        'typedecl))
                                               '#!void)))
                                       '())))
                     (cons (cons 'declare-case-dispatch
                                 (cons _%sym459071%_
                                       (cons (let ((__method462746
                                                    (let ()
                                                      (##fast-call
                                                       method-ref
                                                       _%dispatch459123%_
                                                       'typedecl))))
                                               (if __method462746
                                                   (let ()
                                                     (declare (not safe))
                                                     (__method462746
                                                      _%dispatch459123%_))
                                                   (begin
                                                     (let ()
                                                       (declare (not safe))
                                                       (error '"Missing method"
                                                              _%dispatch459123%_
                                                              'typedecl))
                                                     '#!void)))
                                             '())))
                           '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (cons 'declare-type
                                                     (cons _%sym459071%_
                                                           (cons (let ((__method462744
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (let ()
                                  (##fast-call
                                   method-ref
                                   _%type459081%_
                                   'typedecl))))
                           (if __method462744
                               (let ()
                                 (declare (not safe))
                                 (__method462744 _%type459081%_))
                               (begin
                                 (let ()
                                   (declare (not safe))
                                   (error '"Missing method"
                                          _%type459081%_
                                          'typedecl))
                                 '#!void)))
                         '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               '(begin)))))))
                (_%generate-e__462017462018%_
                 (lambda (_%id458978%_ _%rhs458979%_)
                   (let* ((_%sym458981%_
                           (if (let ()
                                 (##fast-call gx#identifier? _%id458978%_))
                               (let ()
                                 (##fast-call
                                  gxc#identifier-symbol
                                  _%id458978%_))
                               '#f))
                          (_%type458983%_
                           (let ()
                             (declare (not safe))
                             (_%generate-type458798%_ _%sym458981%_)))
                          (_%type459041%_
                           (let ((_%$e458985%_
                                  (if _%rhs458979%_
                                      (if (eq? (##car _%type458983%_)
                                               'declare-type)
                                          (gxc#fixed-entry-arity
                                           _%id458978%_
                                           _%rhs458979%_)
                                          '#f)
                                      '#f)))
                             (if _%$e458985%_
                                 (let ((_%arity458988%_ _%$e458985%_))
                                   (let* ((_%h459000%_
                                           (##structure-ref
                                            (let ()
                                              (declare (not safe))
                                              (gxc#current-compile-optimizer-info))
                                            '8
                                            gxc#optimizer-info::t
                                            '#f))
                                          (_%key459003%_ _%sym458981%_)
                                          (_%value459006%_ _%arity458988%_)
                                          (_%key459028%_
                                           (let ((_%owner459020%_ _%h459000%_)
                                                 (_%candidate459022%_
                                                  _%key459003%_))
                                             _%candidate459022%_))
                                          (_%value459038%_
                                           (let ((_%owner459030%_ _%h459000%_)
                                                 (_%candidate459032%_
                                                  _%value459006%_))
                                             _%candidate459032%_)))
                                     (##fast-call
                                      __hash-put!
                                      _%h459000%_
                                      _%key459028%_
                                      _%value459038%_))
                                   (append _%type458983%_
                                           (cons _%arity458988%_ '())))
                                 _%type458983%_)))
                          (_%proofs459058%_
                           (let* ((_%rules459043%_
                                   (##structure-ref
                                    (let ()
                                      (declare (not safe))
                                      (gxc#current-compile-optimizer-info))
                                    '9
                                    gxc#optimizer-info::t
                                    '#f))
                                  (_%name459046%_ _%sym458981%_)
                                  (_%rules459050%_ _%rules459043%_))
                             (##fast-call
                              gxc#__binding-proof-declarations
                              _%rules459050%_
                              _%name459046%_))))
                     (if (null? _%proofs459058%_)
                         _%type459041%_
                         (cons 'begin
                               (cons _%type459041%_ _%proofs459058%_))))))
                (_%generate-e__0__462019462020%_
                 (lambda (_%id459064%_)
                   (let ((_%rhs459066%_ '#f))
                     (declare (not safe))
                     (_%generate-e__462017462018%_
                      _%id459064%_
                      _%rhs459066%_))))
                (_%generate-e458799%_
                 (lambda (_g462791_ #!optional (_g462792_ '#!missing-argument))
                   (cond ((##eq? _g462792_ '#!missing-argument)
                          ((lambda (_%id459064%_)
                             (let ()
                               (declare (not safe))
                               (_%generate-e__0__462019462020%_ _%id459064%_)))
                           _g462791_))
                         (else
                          ((lambda (_%id459068%_ _%rhs459069%_)
                             (let ()
                               (declare (not safe))
                               (_%generate-e__462017462018%_
                                _%id459068%_
                                _%rhs459069%_)))
                           _g462791_
                           _g462792_))))))
        (let* ((_%__stx462524462525%_ _%stx458796%_)
               (_%$%g458804458843%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx462524462525%_)))))
          (let ((_%__kont462526462527%_
                 (lambda (_%$%g458806458957%_ _%$%g458807458958%_)
                   (let ()
                     (declare (not safe))
                     (_%generate-e__462017462018%_
                      _%$%g458807458958%_
                      _%$%g458806458957%_))))
                (_%__kont462528462529%_
                 (lambda (_%$%g458820458894%_)
                   (let ((_%types458918%_
                          (map _%generate-e458799%_
                               (let ((__tmp462793
                                      (lambda (_%$%g458910458913%_
                                               _%$%g458911458915%_)
                                        (cons _%$%g458910458913%_
                                              _%$%g458911458915%_))))
                                 (##fast-call
                                  foldr__0
                                  __tmp462793
                                  '()
                                  _%$%g458820458894%_)))))
                     (cons 'begin _%types458918%_)))))
            (let* ((_%__match462579462580%_
                    (lambda (_%$%e458821458848%_
                             _%$%hd458822458851%_
                             _%$%tl458823458853%_
                             _%$%e458824458856%_
                             _%$%hd458825458859%_
                             _%$%tl458826458861%_
                             _%__splice462530462531%_
                             _%$%target458827458864%_
                             _%$%tl458829458866%_)
                      (letrec ((_%$%loop458830458869%_
                                (lambda (_%$%hd458828458872%_
                                         _%$%id458834458874%_)
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%hd458828458872%_))
                                      (let ((_%$%e458831458876%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%hd458828458872%_))))
                                        (let ((_%$%lp-tl458833458881%_
                                               (##cdr _%$%e458831458876%_))
                                              (_%$%lp-hd458832458879%_
                                               (##car _%$%e458831458876%_)))
                                          (let ((__tmp462794
                                                 (cons _%$%lp-hd458832458879%_
                                                       _%$%id458834458874%_)))
                                            (declare (not safe))
                                            (_%$%loop458830458869%_
                                             _%$%lp-tl458833458881%_
                                             __tmp462794))))
                                      (let ((_%$%id458835458884%_
                                             (reverse _%$%id458834458874%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl458826458861%_))
                                            (let ((_%$%e458836458886%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl458826458861%_))))
                                              (let ((_%$%tl458838458891%_
                                                     (##cdr _%$%e458836458886%_))
                                                    (_%$%hd458837458889%_
                                                     (##car _%$%e458836458886%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl458838458891%_))
                                                    (_%__kont462528462529%_
                                                     _%$%id458835458884%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g458804458843%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g458804458843%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop458830458869%_
                           _%$%target458827458864%_
                           '())))))
                   (_%__match462571462572%_
                    (lambda (_%$%e458821458848%_
                             _%$%hd458822458851%_
                             _%$%tl458823458853%_
                             _%$%e458824458856%_
                             _%$%hd458825458859%_
                             _%$%tl458826458861%_)
                      (if (let ()
                            (##fast-call
                             gx#stx-pair/null?
                             _%$%hd458825458859%_))
                          (let ((_%__splice462530462531%_
                                 (let ()
                                   (##fast-call
                                    gx#syntax-split-splice->vector
                                    _%$%hd458825458859%_
                                    '0))))
                            (let ((_%$%tl458829458866%_
                                   (##vector-ref _%__splice462530462531%_ '1))
                                  (_%$%target458827458864%_
                                   (##vector-ref _%__splice462530462531%_ '0)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl458829458866%_))
                                  (_%__match462579462580%_
                                   _%$%e458821458848%_
                                   _%$%hd458822458851%_
                                   _%$%tl458823458853%_
                                   _%$%e458824458856%_
                                   _%$%hd458825458859%_
                                   _%$%tl458826458861%_
                                   _%__splice462530462531%_
                                   _%$%target458827458864%_
                                   _%$%tl458829458866%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g458804458843%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g458804458843%_))))))
              (if (let () (##fast-call gx#stx-pair? _%__stx462524462525%_))
                  (let ((_%$%e458808458925%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx462524462525%_))))
                    (let ((_%$%tl458810458930%_ (##cdr _%$%e458808458925%_))
                          (_%$%hd458809458928%_ (##car _%$%e458808458925%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl458810458930%_))
                          (let ((_%$%e458811458933%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl458810458930%_))))
                            (let ((_%$%tl458813458938%_
                                   (##cdr _%$%e458811458933%_))
                                  (_%$%hd458812458936%_
                                   (##car _%$%e458811458933%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd458812458936%_))
                                  (let ((_%$%e458814458941%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd458812458936%_))))
                                    (let ((_%$%tl458816458946%_
                                           (##cdr _%$%e458814458941%_))
                                          (_%$%hd458815458944%_
                                           (##car _%$%e458814458941%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl458816458946%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl458813458938%_))
                                              (let ((_%$%e458817458949%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl458813458938%_))))
                                                (let ((_%$%tl458819458954%_
                                                       (##cdr _%$%e458817458949%_))
                                                      (_%$%hd458818458952%_
                                                       (##car _%$%e458817458949%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl458819458954%_))
                                                      (_%__kont462526462527%_
                                                       _%$%hd458818458952%_
                                                       _%$%hd458815458944%_)
                                                      (_%__match462571462572%_
                                                       _%$%e458808458925%_
                                                       _%$%hd458809458928%_
                                                       _%$%tl458810458930%_
                                                       _%$%e458811458933%_
                                                       _%$%hd458812458936%_
                                                       _%$%tl458813458938%_))))
                                              (_%__match462571462572%_
                                               _%$%e458808458925%_
                                               _%$%hd458809458928%_
                                               _%$%tl458810458930%_
                                               _%$%e458811458933%_
                                               _%$%hd458812458936%_
                                               _%$%tl458813458938%_))
                                          (_%__match462571462572%_
                                           _%$%e458808458925%_
                                           _%$%hd458809458928%_
                                           _%$%tl458810458930%_
                                           _%$%e458811458933%_
                                           _%$%hd458812458936%_
                                           _%$%tl458813458938%_))))
                                  (_%__match462571462572%_
                                   _%$%e458808458925%_
                                   _%$%hd458809458928%_
                                   _%$%tl458810458930%_
                                   _%$%e458811458933%_
                                   _%$%hd458812458936%_
                                   _%$%tl458813458938%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g458804458843%_)))))
                  (let () (declare (not safe)) (_%$%g458804458843%_)))))))))
  (define gxc#::method-declarations::t
    (let ((__tmp462796 (list gxc#::void::t))
          (__tmp462795 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::method-declarations::t
       '::method-declarations
       __tmp462796
       '(emit)
       __tmp462795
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
    (lambda (_%@@keywords458756%_ _%$%emit458753458757%_)
      (let* ((_%emit458760%_
              (if (eq? _%$%emit458753458757%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'emit:))
                  _%$%emit458753458757%_))
             (_%emit458770%_ _%emit458760%_))
        (##structure gxc#::method-declarations::t _%emit458770%_))))
  (define gxc#__make-::method-declarations__@
    (letrec ((_g462798_
              (lambda (_g462799_
                       #!optional
                       (_g462801_ '#!missing-argument)
                       #!rest
                       _g462800_)
                (if (##vector? _g462799_)
                    (let _g462802_ ((_g462804_ _g462801_) (_g462805_ #f))
                      (cond ((##not (##pair? _g462804_))
                             (##apply gxc#__make-::method-declarations__%
                                      #f
                                      absent-value
                                      _g462801_))
                            ((##keyword? (##car _g462804_))
                             (let _g462803_ ((_g462804_ _g462804_)
                                             (_g462797_ absent-value))
                               (if (##pair? _g462804_)
                                   (let ((_g462806_ (##car _g462804_))
                                         (_g462807_ (##cdr _g462804_)))
                                     (cond ((##not (##pair? _g462807_))
                                            (##apply keyword-dispatch
                                                     _g462799_
                                                     _g462798_
                                                     _g462801_))
                                           ((and (##eq? _g462806_ 'emit:)
                                                 (##eq? _g462797_
                                                        absent-value))
                                            (_g462803_
                                             (##cdr _g462807_)
                                             (##car _g462807_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g462799_
                                                     _g462798_
                                                     _g462801_))))
                                   (if _g462805_
                                       (begin
                                         (##set-cdr! _g462805_ '())
                                         (##apply gxc#__make-::method-declarations__%
                                                  #f
                                                  _g462797_
                                                  _g462801_))
                                       (gxc#__make-::method-declarations__%
                                        #f
                                        _g462797_)))))
                            ((or (##eq? (##car _g462804_) '#!key)
                                 (##eq? (##car _g462804_) '#!rest))
                             (##apply keyword-dispatch
                                      _g462799_
                                      _g462798_
                                      _g462801_))
                            (else (_g462802_ (##cdr _g462804_) _g462804_))))
                    (##apply gxc#__make-::method-declarations__%
                             _g462799_
                             (symbolic-table-ref _g462799_ 'emit: absent-value)
                             (if (##eq? _g462801_ '#!missing-argument)
                                 _g462800_
                                 (##cons _g462801_ _g462800_)))))))
      _g462798_))
  (define gxc#__make-::method-declarations
    (lambda _%$%args458754458792%_
      (gxc#__make-::method-declarations__@ '#(emit:) _%$%args458754458792%_)))
  (define gxc#make-::method-declarations__%
    (lambda (_%@@keywords458710%_ _%$%emit458707458711%_)
      (let* ((_%emit458714%_
              (if (eq? _%$%emit458707458711%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'emit:))
                  _%$%emit458707458711%_))
             (_%emit458727%_
              (let ((_%val458724%_ _%emit458714%_))
                (if (procedure? _%val458724%_)
                    _%val458724%_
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
                         _%val458724%_))
                      '#!void)))))
        (gxc#__make-::method-declarations__% '#f _%emit458727%_))))
  (define gxc#make-::method-declarations__@
    (letrec ((_g462809_
              (lambda (_g462810_
                       #!optional
                       (_g462812_ '#!missing-argument)
                       #!rest
                       _g462811_)
                (if (##vector? _g462810_)
                    (let _g462813_ ((_g462815_ _g462812_) (_g462816_ #f))
                      (cond ((##not (##pair? _g462815_))
                             (##apply gxc#make-::method-declarations__%
                                      #f
                                      absent-value
                                      _g462812_))
                            ((##keyword? (##car _g462815_))
                             (let _g462814_ ((_g462815_ _g462815_)
                                             (_g462808_ absent-value))
                               (if (##pair? _g462815_)
                                   (let ((_g462817_ (##car _g462815_))
                                         (_g462818_ (##cdr _g462815_)))
                                     (cond ((##not (##pair? _g462818_))
                                            (##apply keyword-dispatch
                                                     _g462810_
                                                     _g462809_
                                                     _g462812_))
                                           ((and (##eq? _g462817_ 'emit:)
                                                 (##eq? _g462808_
                                                        absent-value))
                                            (_g462814_
                                             (##cdr _g462818_)
                                             (##car _g462818_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g462810_
                                                     _g462809_
                                                     _g462812_))))
                                   (if _g462816_
                                       (begin
                                         (##set-cdr! _g462816_ '())
                                         (##apply gxc#make-::method-declarations__%
                                                  #f
                                                  _g462808_
                                                  _g462812_))
                                       (gxc#make-::method-declarations__%
                                        #f
                                        _g462808_)))))
                            ((or (##eq? (##car _g462815_) '#!key)
                                 (##eq? (##car _g462815_) '#!rest))
                             (##apply keyword-dispatch
                                      _g462810_
                                      _g462809_
                                      _g462812_))
                            (else (_g462813_ (##cdr _g462815_) _g462815_))))
                    (##apply gxc#make-::method-declarations__%
                             _g462810_
                             (symbolic-table-ref _g462810_ 'emit: absent-value)
                             (if (##eq? _g462812_ '#!missing-argument)
                                 _g462811_
                                 (##cons _g462812_ _g462811_)))))))
      _g462809_))
  (define gxc#make-::method-declarations
    (lambda _%$%args458708458749%_
      (gxc#make-::method-declarations__@ '#(emit:) _%$%args458708458749%_)))
  (define gxc#__::method-declarations-emit-set!
    (lambda (_%$obj458681%_ _%emit458682%_)
      (let* ((_%$obj458691%_ _%$obj458681%_) (_%emit458696%_ _%emit458682%_))
        (##unchecked-structure-set!
         _%$obj458691%_
         _%emit458696%_
         '1
         '#f
         '#f))))
  (define gxc#::method-declarations-emit-set!
    (lambda (_%$obj458648%_ _%emit458650%_)
      (let* ((_%$obj458663%_
              (let ((_%val458660%_ _%$obj458648%_))
                (if (##structure-direct-instance-of?
                     _%val458660%_
                     'gxc#::method-declarations::t)
                    _%val458660%_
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
                         _%val458660%_))
                      '#!void))))
             (_%emit458671%_
              (let ((_%val458668%_ _%emit458650%_))
                (if (procedure? _%val458668%_)
                    _%val458668%_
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
                         _%val458668%_))
                      '#!void)))))
        (gxc#__::method-declarations-emit-set!
         _%$obj458663%_
         _%emit458671%_))))
  (define gxc#::method-declarations-bind-methods!
    (let ((__tmp462819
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
      (##fast-call make-atomic-promise __tmp462819)))
  (define gxc#__collect-method-declarations__%
    (lambda (_%@@keywords458589%_ _%$%emit458586458590%_ _%stx458591%_)
      (let* ((_%emit458593%_
              (if (eq? _%$%emit458586458590%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'emit:))
                  _%$%emit458586458590%_))
             (_%emit458603%_ _%emit458593%_))
        (force gxc#::method-declarations-bind-methods!)
        (let* ((_%self458629%_
                (let* ((_%emit458615%_ _%emit458603%_)
                       (_%emit458622%_
                        (let ((_%val458619%_ _%emit458615%_)) _%val458619%_)))
                  (gxc#__make-::method-declarations__% '#f _%emit458622%_)))
               (__tmp462820
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self458629%_
                     _%stx458591%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp462820
           gxc#current-compile-method
           _%self458629%_)))))
  (define gxc#__collect-method-declarations__@
    (letrec ((_g462822_
              (lambda (_g462823_
                       #!optional
                       (_g462825_ '#!missing-argument)
                       #!rest
                       _g462824_)
                (if (##vector? _g462823_)
                    (let _g462826_ ((_g462828_ _g462825_) (_g462829_ #f))
                      (cond ((##not (##pair? _g462828_))
                             (##apply gxc#__collect-method-declarations__%
                                      #f
                                      absent-value
                                      _g462825_))
                            ((##keyword? (##car _g462828_))
                             (let _g462827_ ((_g462828_ _g462828_)
                                             (_g462821_ absent-value))
                               (if (##pair? _g462828_)
                                   (let ((_g462830_ (##car _g462828_))
                                         (_g462831_ (##cdr _g462828_)))
                                     (cond ((##not (##pair? _g462831_))
                                            (##apply keyword-dispatch
                                                     _g462823_
                                                     _g462822_
                                                     _g462825_))
                                           ((and (##eq? _g462830_ 'emit:)
                                                 (##eq? _g462821_
                                                        absent-value))
                                            (_g462827_
                                             (##cdr _g462831_)
                                             (##car _g462831_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g462823_
                                                     _g462822_
                                                     _g462825_))))
                                   (if _g462829_
                                       (begin
                                         (##set-cdr! _g462829_ '())
                                         (##apply gxc#__collect-method-declarations__%
                                                  #f
                                                  _g462821_
                                                  _g462825_))
                                       (gxc#__collect-method-declarations__%
                                        #f
                                        _g462821_)))))
                            ((or (##eq? (##car _g462828_) '#!key)
                                 (##eq? (##car _g462828_) '#!rest))
                             (##apply keyword-dispatch
                                      _g462823_
                                      _g462822_
                                      _g462825_))
                            (else (_g462826_ (##cdr _g462828_) _g462828_))))
                    (##apply gxc#__collect-method-declarations__%
                             _g462823_
                             (symbolic-table-ref _g462823_ 'emit: absent-value)
                             (if (##eq? _g462825_ '#!missing-argument)
                                 _g462824_
                                 (##cons _g462825_ _g462824_)))))))
      _g462822_))
  (define gxc#__collect-method-declarations
    (lambda _%$%args458587458644%_
      (gxc#__collect-method-declarations__@ '#(emit:) _%$%args458587458644%_)))
  (define gxc#collect-method-declarations__%
    (lambda (_%@@keywords458542%_ _%$%emit458539458543%_ _%stx458544%_)
      (let* ((_%emit458547%_
              (if (eq? _%$%emit458539458543%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'emit:))
                  _%$%emit458539458543%_))
             (_%emit458560%_
              (let ((_%val458557%_ _%emit458547%_))
                (if (procedure? _%val458557%_)
                    _%val458557%_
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
                         _%val458557%_))
                      '#!void)))))
        (gxc#__collect-method-declarations__%
         '#f
         _%emit458560%_
         _%stx458544%_))))
  (define gxc#collect-method-declarations__@
    (letrec ((_g462833_
              (lambda (_g462834_
                       #!optional
                       (_g462836_ '#!missing-argument)
                       #!rest
                       _g462835_)
                (if (##vector? _g462834_)
                    (let _g462837_ ((_g462839_ _g462836_) (_g462840_ #f))
                      (cond ((##not (##pair? _g462839_))
                             (##apply gxc#collect-method-declarations__%
                                      #f
                                      absent-value
                                      _g462836_))
                            ((##keyword? (##car _g462839_))
                             (let _g462838_ ((_g462839_ _g462839_)
                                             (_g462832_ absent-value))
                               (if (##pair? _g462839_)
                                   (let ((_g462841_ (##car _g462839_))
                                         (_g462842_ (##cdr _g462839_)))
                                     (cond ((##not (##pair? _g462842_))
                                            (##apply keyword-dispatch
                                                     _g462834_
                                                     _g462833_
                                                     _g462836_))
                                           ((and (##eq? _g462841_ 'emit:)
                                                 (##eq? _g462832_
                                                        absent-value))
                                            (_g462838_
                                             (##cdr _g462842_)
                                             (##car _g462842_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g462834_
                                                     _g462833_
                                                     _g462836_))))
                                   (if _g462840_
                                       (begin
                                         (##set-cdr! _g462840_ '())
                                         (##apply gxc#collect-method-declarations__%
                                                  #f
                                                  _g462832_
                                                  _g462836_))
                                       (gxc#collect-method-declarations__%
                                        #f
                                        _g462832_)))))
                            ((or (##eq? (##car _g462839_) '#!key)
                                 (##eq? (##car _g462839_) '#!rest))
                             (##apply keyword-dispatch
                                      _g462834_
                                      _g462833_
                                      _g462836_))
                            (else (_g462837_ (##cdr _g462839_) _g462839_))))
                    (##apply gxc#collect-method-declarations__%
                             _g462834_
                             (symbolic-table-ref _g462834_ 'emit: absent-value)
                             (if (##eq? _g462836_ '#!missing-argument)
                                 _g462835_
                                 (##cons _g462836_ _g462835_)))))))
      _g462833_))
  (define gxc#collect-method-declarations
    (lambda _%$%args458540458582%_
      (gxc#collect-method-declarations__@ '#(emit:) _%$%args458540458582%_)))
  (define gxc#__collect-method-declaration%
    (lambda (_%self458511%_ _%stx458512%_)
      (let* ((_%self458521%_ _%self458511%_)
             (_%$%decl458532458534%_
              (let () (##fast-call gxc#method-declaration _%stx458512%_))))
        (if _%$%decl458532458534%_
            (let* ((_%decl458536%_ _%$%decl458532458534%_)
                   (__tmp462843
                    (##unchecked-structure-ref _%self458521%_ '1 '#f '#f)))
              (declare (not safe))
              (__tmp462843 _%decl458536%_))
            '#f))))
  (define gxc#collect-method-declaration%
    (lambda (_%self458489%_ _%stx458490%_)
      (let ((_%self458499%_ _%self458489%_))
        (gxc#__collect-method-declaration% _%self458499%_ _%stx458490%_))))
  (define gxc#generate-ssxi-begin-annotation%
    (lambda (_%self458187%_ _%stx458188%_)
      (let* ((_%__stx462582462583%_ _%stx458188%_)
             (_%$%g458192458256%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx462582462583%_)))))
        (let ((_%__kont462584462585%_
               (lambda (_%$%g458194458451%_
                        _%$%g458195458452%_
                        _%$%g458196458453%_)
                 (let* ((_%rule458476%_
                         (let ()
                           (##fast-call
                            gxc#procedure-specializer-rule
                            _%$%g458196458453%_
                            _%$%g458195458452%_
                            _%$%g458194458451%_)))
                        (_%binding458478%_
                         (let ()
                           (##fast-call
                            gxc#compile-resolve-identifier
                            _%$%g458194458451%_)))
                        (_%signature458483%_
                         (let ((__tmp462844
                                (##structure-ref
                                 _%binding458478%_
                                 '5
                                 gx#runtime-binding::t
                                 '#f)))
                           (##fast-call
                            gxc#optimizer-meta-type-expression
                            _%stx458188%_
                            __tmp462844))))
                   (cons 'begin
                         (cons (cons 'declare-type
                                     (cons (let ()
                                             (##fast-call
                                              gxc#identifier-symbol
                                              _%$%g458194458451%_))
                                           (cons (cons '@type
                                                       (cons _%signature458483%_
                                                             '()))
                                                 '())))
                               (cons (cons 'declare-inference-rule
                                           (cons (list-ref _%rule458476%_ '3)
                                                 (cons _%rule458476%_ '())))
                                     '()))))))
              (_%__kont462586462587%_
               (lambda (_%$%g458218458362%_ _%$%g458219458363%_)
                 (let* ((_%id458385%_
                         (let ()
                           (##fast-call
                            gxc#identifier-symbol
                            _%$%g458219458363%_)))
                        (_%type458387%_
                         (let ()
                           (##fast-call
                            gxc#optimizer-lookup-type
                            _%id458385%_))))
                   (cons 'declare-inline-rule!
                         (cons _%id458385%_
                               (cons (##structure-ref
                                      _%type458387%_
                                      '6
                                      gxc#!lambda::t
                                      '#f)
                                     '()))))))
              (_%__kont462588462589%_
               (lambda (_%$%g458241458285%_ _%$%g458242458286%_) '(begin))))
          (let* ((_%__match462713462714%_
                  (lambda (_%$%e458243458261%_
                           _%$%hd458244458264%_
                           _%$%tl458245458266%_
                           _%$%e458246458269%_
                           _%$%hd458247458272%_
                           _%$%tl458248458274%_
                           _%$%e458249458277%_
                           _%$%hd458250458280%_
                           _%$%tl458251458282%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl458251458282%_))
                        (_%__kont462588462589%_
                         _%$%hd458250458280%_
                         _%$%hd458247458272%_)
                        (let () (declare (not safe)) (_%$%g458192458256%_)))))
                 (_%__match462707462708%_
                  (lambda (_%$%e458243458261%_
                           _%$%hd458244458264%_
                           _%$%tl458245458266%_
                           _%$%e458246458269%_
                           _%$%hd458247458272%_
                           _%$%tl458248458274%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl458248458274%_))
                        (let ((_%$%e458249458277%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl458248458274%_))))
                          (let ((_%$%tl458251458282%_
                                 (##cdr _%$%e458249458277%_))
                                (_%$%hd458250458280%_
                                 (##car _%$%e458249458277%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl458251458282%_))
                                (_%__kont462588462589%_
                                 _%$%hd458250458280%_
                                 _%$%hd458247458272%_)
                                (let ()
                                  (declare (not safe))
                                  (_%$%g458192458256%_)))))
                        (let () (declare (not safe)) (_%$%g458192458256%_)))))
                 (_%__match462659462660%_
                  (lambda (_%$%e458220458306%_
                           _%$%hd458221458309%_
                           _%$%tl458222458311%_
                           _%$%e458223458314%_
                           _%$%hd458224458317%_
                           _%$%tl458225458319%_
                           _%$%e458226458322%_
                           _%$%hd458227458325%_
                           _%$%tl458228458327%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '@inline
                           _%$%hd458227458325%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl458228458327%_))
                            (let ((_%$%e458229458330%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl458228458327%_))))
                              (let ((_%$%tl458231458335%_
                                     (##cdr _%$%e458229458330%_))
                                    (_%$%hd458230458333%_
                                     (##car _%$%e458229458330%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl458231458335%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl458225458319%_))
                                        (let ((_%$%e458232458338%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl458225458319%_))))
                                          (let ((_%$%tl458234458343%_
                                                 (##cdr _%$%e458232458338%_))
                                                (_%$%hd458233458341%_
                                                 (##car _%$%e458232458338%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd458233458341%_))
                                                (let ((_%$%e458235458346%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd458233458341%_))))
                                                  (let ((_%$%tl458237458351%_
                                                         (##cdr _%$%e458235458346%_))
                                                        (_%$%hd458236458349%_
                                                         (##car _%$%e458235458346%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd458236458349%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#quote
                                                               _%$%hd458236458349%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl458237458351%_))
                        (let ((_%$%e458238458354%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl458237458351%_))))
                          (let ((_%$%tl458240458359%_
                                 (##cdr _%$%e458238458354%_))
                                (_%$%hd458239458357%_
                                 (##car _%$%e458238458354%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl458240458359%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl458234458343%_))
                                    (_%__kont462586462587%_
                                     _%$%hd458239458357%_
                                     _%$%hd458230458333%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g458192458256%_)))
                                (_%__match462713462714%_
                                 _%$%e458220458306%_
                                 _%$%hd458221458309%_
                                 _%$%tl458222458311%_
                                 _%$%e458223458314%_
                                 _%$%hd458224458317%_
                                 _%$%tl458225458319%_
                                 _%$%e458232458338%_
                                 _%$%hd458233458341%_
                                 _%$%tl458234458343%_))))
                        (_%__match462713462714%_
                         _%$%e458220458306%_
                         _%$%hd458221458309%_
                         _%$%tl458222458311%_
                         _%$%e458223458314%_
                         _%$%hd458224458317%_
                         _%$%tl458225458319%_
                         _%$%e458232458338%_
                         _%$%hd458233458341%_
                         _%$%tl458234458343%_))
                    (_%__match462713462714%_
                     _%$%e458220458306%_
                     _%$%hd458221458309%_
                     _%$%tl458222458311%_
                     _%$%e458223458314%_
                     _%$%hd458224458317%_
                     _%$%tl458225458319%_
                     _%$%e458232458338%_
                     _%$%hd458233458341%_
                     _%$%tl458234458343%_))
                (_%__match462713462714%_
                 _%$%e458220458306%_
                 _%$%hd458221458309%_
                 _%$%tl458222458311%_
                 _%$%e458223458314%_
                 _%$%hd458224458317%_
                 _%$%tl458225458319%_
                 _%$%e458232458338%_
                 _%$%hd458233458341%_
                 _%$%tl458234458343%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match462713462714%_
                                                 _%$%e458220458306%_
                                                 _%$%hd458221458309%_
                                                 _%$%tl458222458311%_
                                                 _%$%e458223458314%_
                                                 _%$%hd458224458317%_
                                                 _%$%tl458225458319%_
                                                 _%$%e458232458338%_
                                                 _%$%hd458233458341%_
                                                 _%$%tl458234458343%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g458192458256%_)))
                                    (_%__match462707462708%_
                                     _%$%e458220458306%_
                                     _%$%hd458221458309%_
                                     _%$%tl458222458311%_
                                     _%$%e458223458314%_
                                     _%$%hd458224458317%_
                                     _%$%tl458225458319%_))))
                            (_%__match462707462708%_
                             _%$%e458220458306%_
                             _%$%hd458221458309%_
                             _%$%tl458222458311%_
                             _%$%e458223458314%_
                             _%$%hd458224458317%_
                             _%$%tl458225458319%_))
                        (_%__match462707462708%_
                         _%$%e458220458306%_
                         _%$%hd458221458309%_
                         _%$%tl458222458311%_
                         _%$%e458223458314%_
                         _%$%hd458224458317%_
                         _%$%tl458225458319%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx462582462583%_))
                (let ((_%$%e458197458395%_
                       (let () (##fast-call gx#stx-e _%__stx462582462583%_))))
                  (let ((_%$%tl458199458400%_ (##cdr _%$%e458197458395%_))
                        (_%$%hd458198458398%_ (##car _%$%e458197458395%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl458199458400%_))
                        (let ((_%$%e458200458403%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl458199458400%_))))
                          (let ((_%$%tl458202458408%_
                                 (##cdr _%$%e458200458403%_))
                                (_%$%hd458201458406%_
                                 (##car _%$%e458200458403%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd458201458406%_))
                                (let ((_%$%e458203458411%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd458201458406%_))))
                                  (let ((_%$%tl458205458416%_
                                         (##cdr _%$%e458203458411%_))
                                        (_%$%hd458204458414%_
                                         (##car _%$%e458203458411%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd458204458414%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@procedure-specializer
                                               _%$%hd458204458414%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl458205458416%_))
                                                (let ((_%$%e458206458419%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl458205458416%_))))
                                                  (let ((_%$%tl458208458424%_
                                                         (##cdr _%$%e458206458419%_))
                                                        (_%$%hd458207458422%_
                                                         (##car _%$%e458206458419%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl458208458424%_))
                                                        (let ((_%$%e458209458427%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl458208458424%_))))
                  (let ((_%$%tl458211458432%_ (##cdr _%$%e458209458427%_))
                        (_%$%hd458210458430%_ (##car _%$%e458209458427%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl458211458432%_))
                        (let ((_%$%e458212458435%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl458211458432%_))))
                          (let ((_%$%tl458214458440%_
                                 (##cdr _%$%e458212458435%_))
                                (_%$%hd458213458438%_
                                 (##car _%$%e458212458435%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl458214458440%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl458202458408%_))
                                    (let ((_%$%e458215458443%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl458202458408%_))))
                                      (let ((_%$%tl458217458448%_
                                             (##cdr _%$%e458215458443%_))
                                            (_%$%hd458216458446%_
                                             (##car _%$%e458215458443%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl458217458448%_))
                                            (_%__kont462584462585%_
                                             _%$%hd458213458438%_
                                             _%$%hd458210458430%_
                                             _%$%hd458207458422%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g458192458256%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g458192458256%_)))
                                (_%__match462707462708%_
                                 _%$%e458197458395%_
                                 _%$%hd458198458398%_
                                 _%$%tl458199458400%_
                                 _%$%e458200458403%_
                                 _%$%hd458201458406%_
                                 _%$%tl458202458408%_))))
                        (_%__match462707462708%_
                         _%$%e458197458395%_
                         _%$%hd458198458398%_
                         _%$%tl458199458400%_
                         _%$%e458200458403%_
                         _%$%hd458201458406%_
                         _%$%tl458202458408%_))))
                (_%__match462707462708%_
                 _%$%e458197458395%_
                 _%$%hd458198458398%_
                 _%$%tl458199458400%_
                 _%$%e458200458403%_
                 _%$%hd458201458406%_
                 _%$%tl458202458408%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match462707462708%_
                                                 _%$%e458197458395%_
                                                 _%$%hd458198458398%_
                                                 _%$%tl458199458400%_
                                                 _%$%e458200458403%_
                                                 _%$%hd458201458406%_
                                                 _%$%tl458202458408%_))
                                            (_%__match462659462660%_
                                             _%$%e458197458395%_
                                             _%$%hd458198458398%_
                                             _%$%tl458199458400%_
                                             _%$%e458200458403%_
                                             _%$%hd458201458406%_
                                             _%$%tl458202458408%_
                                             _%$%e458203458411%_
                                             _%$%hd458204458414%_
                                             _%$%tl458205458416%_))
                                        (_%__match462707462708%_
                                         _%$%e458197458395%_
                                         _%$%hd458198458398%_
                                         _%$%tl458199458400%_
                                         _%$%e458200458403%_
                                         _%$%hd458201458406%_
                                         _%$%tl458202458408%_))))
                                (_%__match462707462708%_
                                 _%$%e458197458395%_
                                 _%$%hd458198458398%_
                                 _%$%tl458199458400%_
                                 _%$%e458200458403%_
                                 _%$%hd458201458406%_
                                 _%$%tl458202458408%_))))
                        (let () (declare (not safe)) (_%$%g458192458256%_)))))
                (let () (declare (not safe)) (_%$%g458192458256%_))))))))
  (define gxc#!unspecified::typedecl
    (lambda (_%self458165%_)
      (let ((_%self458175%_ _%self458165%_)) '(@type (unspecified)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!unspecified::t
     'typedecl
     gxc#!unspecified::typedecl
     '#f))
  (define gxc#!abort::typedecl
    (lambda (_%self458021%_)
      (let ((_%self458031%_ _%self458021%_)) '(@type (abort)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!abort::t
     'typedecl
     gxc#!abort::typedecl
     '#f))
  (define gxc#!values::typedecl
    (lambda (_%self457877%_)
      (let ((_%self457887%_ _%self457877%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self457887%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!values::t
     'typedecl
     gxc#!values::typedecl
     '#f))
  (define gxc#!application::typedecl
    (lambda (_%self457733%_)
      (let ((_%self457743%_ _%self457733%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self457743%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!application::t
     'typedecl
     gxc#!application::typedecl
     '#f))
  (define gxc#!union::typedecl
    (lambda (_%self457589%_)
      (let ((_%self457599%_ _%self457589%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self457599%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!union::t
     'typedecl
     gxc#!union::typedecl
     '#f))
  (define gxc#!nullable::typedecl
    (lambda (_%self457445%_)
      (let ((_%self457455%_ _%self457445%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self457455%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!nullable::t
     'typedecl
     gxc#!nullable::typedecl
     '#f))
  (define gxc#!alias::typedecl
    (lambda (_%self457301%_)
      (let ((_%self457311%_ _%self457301%_))
        (cons '@alias
              (cons (##unchecked-structure-ref _%self457311%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!alias::t
     'typedecl
     gxc#!alias::typedecl
     '#f))
  (define gxc#!class::typedecl
    (lambda (_%self457045%_)
      (let* ((_%self457055%_ _%self457045%_)
             (_%$%self457066457082%_ _%self457055%_)
             (_%$%E457068457085%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"No clause matching"
                         _%$%self457066457082%_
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
             (_%$%K457069457121%_
              (lambda (_%methods457088%_
                       _%metaclass457089%_
                       _%system?457090%_
                       _%final?457091%_
                       _%struct?457092%_
                       _%constructor457093%_
                       _%fields457094%_
                       _%slots457095%_
                       _%precendence-list457096%_
                       _%super457097%_
                       _%id457098%_)
                (cons '@class
                      (cons _%id457098%_
                            (cons _%super457097%_
                                  (cons _%precendence-list457096%_
                                        (cons _%slots457095%_
                                              (cons _%fields457094%_
                                                    (cons _%constructor457093%_
                                                          (cons _%struct?457092%_
                                                                (cons _%final?457091%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%system?457090%_
                                    (cons _%metaclass457089%_
                                          (cons (if _%methods457088%_
                                                    (let ((_%h457109%_
                                                           _%methods457088%_))
                                                      (##fast-call
                                                       __hash->list
                                                       _%h457109%_))
                                                    '#f)
                                                '()))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
             (_%$%e457070457124%_
              (##unchecked-structure-ref _%$%self457066457082%_ '1 '#f '#f))
             (_%id457127%_ _%$%e457070457124%_)
             (_%$%e457071457129%_
              (##unchecked-structure-ref _%$%self457066457082%_ '2 '#f '#f))
             (_%super457132%_ _%$%e457071457129%_)
             (_%$%e457072457134%_
              (##unchecked-structure-ref _%$%self457066457082%_ '3 '#f '#f))
             (_%precendence-list457137%_ _%$%e457072457134%_)
             (_%$%e457073457139%_
              (##unchecked-structure-ref _%$%self457066457082%_ '4 '#f '#f))
             (_%slots457142%_ _%$%e457073457139%_)
             (_%$%e457074457144%_
              (##unchecked-structure-ref _%$%self457066457082%_ '5 '#f '#f))
             (_%fields457147%_ _%$%e457074457144%_)
             (_%$%e457075457149%_
              (##unchecked-structure-ref _%$%self457066457082%_ '6 '#f '#f))
             (_%constructor457152%_ _%$%e457075457149%_)
             (_%$%e457076457154%_
              (##unchecked-structure-ref _%$%self457066457082%_ '7 '#f '#f))
             (_%struct?457157%_ _%$%e457076457154%_)
             (_%$%e457077457159%_
              (##unchecked-structure-ref _%$%self457066457082%_ '8 '#f '#f))
             (_%final?457162%_ _%$%e457077457159%_)
             (_%$%e457078457164%_
              (##unchecked-structure-ref _%$%self457066457082%_ '9 '#f '#f))
             (_%system?457167%_ _%$%e457078457164%_)
             (_%$%e457079457169%_
              (##unchecked-structure-ref _%$%self457066457082%_ '10 '#f '#f))
             (_%metaclass457172%_ _%$%e457079457169%_)
             (_%$%e457080457174%_
              (##unchecked-structure-ref _%$%self457066457082%_ '11 '#f '#f))
             (_%methods457177%_ _%$%e457080457174%_))
        (declare (not safe))
        (_%$%K457069457121%_
         _%methods457177%_
         _%metaclass457172%_
         _%system?457167%_
         _%final?457162%_
         _%struct?457157%_
         _%constructor457152%_
         _%fields457147%_
         _%slots457142%_
         _%precendence-list457137%_
         _%super457132%_
         _%id457127%_))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!class::t
     'typedecl
     gxc#!class::typedecl
     '#f))
  (define gxc#!predicate::typedecl
    (lambda (_%self456901%_)
      (let ((_%self456911%_ _%self456901%_))
        (cons '@predicate
              (cons (##unchecked-structure-ref _%self456911%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!predicate::t
     'typedecl
     gxc#!predicate::typedecl
     '#f))
  (define gxc#!instance-predicate::typedecl
    (lambda (_%self456757%_)
      (let ((_%self456767%_ _%self456757%_))
        (cons '@instance-predicate
              (cons (##unchecked-structure-ref _%self456767%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!instance-predicate::t
     'typedecl
     gxc#!instance-predicate::typedecl
     '#f))
  (define gxc#!interface-satisfiability-predicate::typedecl
    (lambda (_%self456613%_)
      (let ((_%self456623%_ _%self456613%_))
        (cons '@interface-satisfiability-predicate
              (cons (##unchecked-structure-ref _%self456623%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!interface-satisfiability-predicate::t
     'typedecl
     gxc#!interface-satisfiability-predicate::typedecl
     '#f))
  (define gxc#!constructor::typedecl
    (lambda (_%self456469%_)
      (let ((_%self456479%_ _%self456469%_))
        (cons '@constructor
              (cons (##unchecked-structure-ref _%self456479%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!constructor::t
     'typedecl
     gxc#!constructor::typedecl
     '#f))
  (define gxc#!accessor::typedecl
    (lambda (_%self456325%_)
      (let ((_%self456335%_ _%self456325%_))
        (cons '@accessor
              (cons (##unchecked-structure-ref _%self456335%_ '1 '#f '#f)
                    (cons (##unchecked-structure-ref _%self456335%_ '3 '#f '#f)
                          (cons (##unchecked-structure-ref
                                 _%self456335%_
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
    (lambda (_%self456181%_)
      (let ((_%self456191%_ _%self456181%_))
        (cons '@mutator
              (cons (##unchecked-structure-ref _%self456191%_ '1 '#f '#f)
                    (cons (##unchecked-structure-ref _%self456191%_ '3 '#f '#f)
                          (cons (##unchecked-structure-ref
                                 _%self456191%_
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
    (lambda (_%self456037%_)
      (let ((_%self456047%_ _%self456037%_))
        (cons '@interface
              (cons (##unchecked-structure-ref _%self456047%_ '1 '#f '#f)
                    (cons (##unchecked-structure-ref _%self456047%_ '2 '#f '#f)
                          '()))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!interface::t
     'typedecl
     gxc#!interface::typedecl
     '#f))
  (define gxc#!fn::typedecl
    (lambda (_%self455893%_)
      (let ((_%self455903%_ _%self455893%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self455903%_))
                    '())))))
  (let ()
    (##fast-call bind-method!__% gxc#!fn::t 'typedecl gxc#!fn::typedecl '#f))
  (define gxc#!forall::typedecl
    (lambda (_%self455749%_)
      (let ((_%self455759%_ _%self455749%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self455759%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!forall::t
     'typedecl
     gxc#!forall::typedecl
     '#f))
  (define gxc#!lambda::typedecl
    (lambda (_%self455543%_)
      (let ((_%self455553%_ _%self455543%_))
        (letrec ((_%open?455566%_
                  (lambda (_%term455619%_)
                    (let ((_%$e455621%_
                           (##structure-instance-of?
                            _%term455619%_
                            'gxc#!parameter::t)))
                      (if _%$e455621%_
                          _%$e455621%_
                          (if (pair? _%term455619%_)
                              (let ((_%$e455624%_
                                     (let ((__tmp462845
                                            (##car _%term455619%_)))
                                       (declare (not safe))
                                       (_%open?455566%_ __tmp462845))))
                                (if _%$e455624%_
                                    _%$e455624%_
                                    (let ((__tmp462846 (##cdr _%term455619%_)))
                                      (declare (not safe))
                                      (_%open?455566%_ __tmp462846))))
                              '#f))))))
          (let* ((_%$%self455567455576%_ _%self455553%_)
                 (_%$%E455569455579%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (error '"No clause matching"
                             _%$%self455567455576%_
                             '((!lambda _ signature arity dispatch))))
                    '#!void))
                 (_%$%K455570455598%_
                  (lambda (_%dispatch455582%_
                           _%arity455583%_
                           _%signature455584%_)
                    (let ((_%entry455586%_
                           (if _%dispatch455582%_
                               (if (let ()
                                     (##fast-call
                                      gxc#gensym-reference?
                                      _%dispatch455582%_))
                                   '#f
                                   _%dispatch455582%_)
                               '#f)))
                      (if (and _%signature455584%_
                               (if (let ((__tmp462847
                                          (##unchecked-structure-ref
                                           _%signature455584%_
                                           '1
                                           '#f
                                           '#f)))
                                     (declare (not safe))
                                     (_%open?455566%_ __tmp462847))
                                   '#f
                                   (not (let ((__tmp462848
                                               (##unchecked-structure-ref
                                                _%signature455584%_
                                                '3
                                                '#f
                                                '#f)))
                                          (declare (not safe))
                                          (_%open?455566%_ __tmp462848)))))
                          (let ((_%signature455588%_ _%signature455584%_))
                            (cons '@lambda
                                  (cons _%arity455583%_
                                        (cons _%entry455586%_
                                              (cons 'signature:
                                                    (cons (cons 'return:
                                                                (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%signature455588%_
                               '1
                               '#f
                               '#f)
                              (cons 'effect:
                                    (cons (##unchecked-structure-ref
                                           _%signature455588%_
                                           '2
                                           '#f
                                           '#f)
                                          (cons 'arguments:
                                                (cons (##unchecked-structure-ref
                                                       _%signature455588%_
                                                       '3
                                                       '#f
                                                       '#f)
                                                      (cons 'unchecked:
                                                            (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%signature455588%_
                           '4
                           '#f
                           '#f)
                          (cons 'origin:
                                (cons (##unchecked-structure-ref
                                       _%signature455588%_
                                       '5
                                       '#f
                                       '#f)
                                      (if (and (pair? (##unchecked-structure-ref
                                                       _%signature455588%_
                                                       '1
                                                       '#f
                                                       '#f))
                                               (##unchecked-structure-ref
                                                _%signature455588%_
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
                                (cons _%arity455583%_
                                      (cons _%entry455586%_ '())))))))
                 (_%$%e455571455601%_
                  (##unchecked-structure-ref
                   _%$%self455567455576%_
                   '1
                   '#f
                   '#f))
                 (_%$%e455572455604%_
                  (##unchecked-structure-ref
                   _%$%self455567455576%_
                   '2
                   '#f
                   '#f))
                 (_%signature455607%_ _%$%e455572455604%_)
                 (_%$%e455573455609%_
                  (##unchecked-structure-ref
                   _%$%self455567455576%_
                   '3
                   '#f
                   '#f))
                 (_%arity455612%_ _%$%e455573455609%_)
                 (_%$%e455574455614%_
                  (##unchecked-structure-ref
                   _%$%self455567455576%_
                   '4
                   '#f
                   '#f))
                 (_%dispatch455617%_ _%$%e455574455614%_))
            (declare (not safe))
            (_%$%K455570455598%_
             _%dispatch455617%_
             _%arity455612%_
             _%signature455607%_))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!lambda::t
     'typedecl
     gxc#!lambda::typedecl
     '#f))
  (define gxc#!case-lambda::typedecl
    (lambda (_%self455394%_)
      (let ((_%self455404%_ _%self455394%_))
        (letrec ((_%clause-e455417%_
                  (lambda (_%clause455419%_)
                    (cdr (let ((__method462749
                                (let ()
                                  (##fast-call
                                   method-ref
                                   _%clause455419%_
                                   'typedecl))))
                           (if __method462749
                               (let ()
                                 (declare (not safe))
                                 (__method462749 _%clause455419%_))
                               (begin
                                 (let ()
                                   (declare (not safe))
                                   (error '"Missing method"
                                          _%clause455419%_
                                          'typedecl))
                                 '#!void)))))))
          (cons '@case-lambda
                (map _%clause-e455417%_
                     (##unchecked-structure-ref
                      _%self455404%_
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
    (lambda (_%self455250%_)
      (let ((_%self455260%_ _%self455250%_))
        (cons '@kw-lambda
              (cons (##unchecked-structure-ref _%self455260%_ '3 '#f '#f)
                    (cons (##unchecked-structure-ref _%self455260%_ '4 '#f '#f)
                          '()))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!kw-lambda::t
     'typedecl
     gxc#!kw-lambda::typedecl
     '#f))
  (define gxc#!kw-lambda-primary::typedecl
    (lambda (_%self455106%_)
      (let ((_%self455116%_ _%self455106%_))
        (cons '@kw-lambda-dispatch
              (cons (##unchecked-structure-ref _%self455116%_ '3 '#f '#f)
                    (cons (##unchecked-structure-ref _%self455116%_ '4 '#f '#f)
                          '()))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!kw-lambda-primary::t
     'typedecl
     gxc#!kw-lambda-primary::typedecl
     '#f))
  (define gxc#!primitive-predicate::typedecl
    (lambda (_%self454962%_)
      (let ((_%self454972%_ _%self454962%_))
        (cons '@primitive-predicate
              (cons (##unchecked-structure-ref _%self454972%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-predicate::t
     'typedecl
     gxc#!primitive-predicate::typedecl
     '#f))
  (define gxc#!primitive-lambda::typedecl
    (lambda (_%self454818%_)
      (let ((_%self454828%_ _%self454818%_))
        (cons '@primitive-lambda
              (##cdr (gxc#!lambda::typedecl _%self454828%_))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-lambda::t
     'typedecl
     gxc#!primitive-lambda::typedecl
     '#f))
  (define gxc#!primitive-case-lambda::typedecl
    (lambda (_%self454674%_)
      (let ((_%self454684%_ _%self454674%_))
        (cons '@primitive-case-lambda
              (##cdr (gxc#!case-lambda::typedecl _%self454684%_))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-case-lambda::t
     'typedecl
     gxc#!primitive-case-lambda::typedecl
     '#f)))
