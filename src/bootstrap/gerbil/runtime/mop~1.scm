(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g199911_|
    (gx#core-deserialize-mark
     '(0)
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g199912_|
    (##structure
     gx#syntax-quote::t
     'return-contract
     #f
     (gx#current-expander-context)
     (list |[1]#_g199911_|)
     #f))
  (define |[1]#_g199913_|
    (##structure
     gx#syntax-quote::t
     'using
     #f
     (gx#current-expander-context)
     (list |[1]#_g199911_|)
     #f))
  (define |[1]#_g200050_|
    (gx#core-deserialize-mark
     '(0)
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g200051_|
    (##structure
     gx#syntax-quote::t
     'return-contract
     #f
     (gx#current-expander-context)
     (list |[1]#_g200050_|)
     #f))
  (define |[1]#_g200052_|
    (##structure
     gx#syntax-quote::t
     'using
     #f
     (gx#current-expander-context)
     (list |[1]#_g200050_|)
     #f))
  (begin
    (define |[:0:]#@class-type|
      (let ((__tmp199894 (gx#datum->syntax '#f 'class-type))
            (__tmp199893 (gx#datum->syntax '#f '__class-type))
            (__tmp199892
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199894
         __tmp199893
         __tmp199892)))
    (define |[:0:]#@class-type=?|
      (let ((__tmp199897 (gx#datum->syntax '#f 'class-type=?))
            (__tmp199896 (gx#datum->syntax '#f '__class-type=?))
            (__tmp199895
             (cons (cons (gx#datum->syntax '#f 'x)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'y)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':class)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199897
         __tmp199896
         __tmp199895)))
    (define |[:0:]#fxflag-set?|
      (lambda (_%$stx188550%_)
        (let* ((_%__stx199492199494%_ _%$stx188550%_)
               (_%$%g188555188584%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx199492199494%_))))
          (let ((_%__kont199495199496%_
                 (lambda (_%$%g188557188677%_ _%$%g188558188679%_)
                   (cons (gx#datum->syntax '#f '##fx=)
                         (cons (cons (gx#datum->syntax '#f '##fxand)
                                     (cons _%$%g188558188679%_
                                           (cons _%$%g188557188677%_ '())))
                               (cons _%$%g188557188677%_ '())))))
                (_%__kont199497199498%_
                 (lambda (_%$%g188568188621%_ _%$%g188569188623%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons (cons _%$%g188568188621%_
                                     (cons _%$%g188568188621%_ '()))
                               (cons (cons (gx#datum->syntax '#f '##fx=)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '##fxand)
                                                       (cons _%$%g188569188623%_
                                                             (cons _%$%g188568188621%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons _%$%g188568188621%_
                                                       '())))
                                     '()))))))
            (let ((_%__match199519199520%_
                   (lambda (_%$%e188559188647%_
                            _%$%hd188560188651%_
                            _%$%tl188561188654%_
                            _%$%e188562188657%_
                            _%$%hd188563188661%_
                            _%$%tl188564188664%_
                            _%$%e188565188667%_
                            _%$%hd188566188671%_
                            _%$%tl188567188674%_)
                     (let ((_%$%g188557188677%_ _%$%hd188566188671%_)
                           (_%$%g188558188679%_ _%$%hd188563188661%_))
                       (if (or (gx#identifier? _%$%g188557188677%_)
                               (gx#stx-fixnum? _%$%g188557188677%_))
                           (_%__kont199495199496%_
                            _%$%g188557188677%_
                            _%$%g188558188679%_)
                           (_%__kont199497199498%_
                            _%$%hd188566188671%_
                            _%$%hd188563188661%_))))))
              (if (gx#stx-pair? _%__stx199492199494%_)
                  (let ((_%$%e188559188647%_
                         (gx#syntax-e _%__stx199492199494%_)))
                    (let ((_%$%tl188561188654%_ (##cdr _%$%e188559188647%_))
                          (_%$%hd188560188651%_ (##car _%$%e188559188647%_)))
                      (if (gx#stx-pair? _%$%tl188561188654%_)
                          (let ((_%$%e188562188657%_
                                 (gx#syntax-e _%$%tl188561188654%_)))
                            (let ((_%$%tl188564188664%_
                                   (##cdr _%$%e188562188657%_))
                                  (_%$%hd188563188661%_
                                   (##car _%$%e188562188657%_)))
                              (if (gx#stx-pair? _%$%tl188564188664%_)
                                  (let ((_%$%e188565188667%_
                                         (gx#syntax-e _%$%tl188564188664%_)))
                                    (let ((_%$%tl188567188674%_
                                           (##cdr _%$%e188565188667%_))
                                          (_%$%hd188566188671%_
                                           (##car _%$%e188565188667%_)))
                                      (if (gx#stx-null? _%$%tl188567188674%_)
                                          (_%__match199519199520%_
                                           _%$%e188559188647%_
                                           _%$%hd188560188651%_
                                           _%$%tl188561188654%_
                                           _%$%e188562188657%_
                                           _%$%hd188563188661%_
                                           _%$%tl188564188664%_
                                           _%$%e188565188667%_
                                           _%$%hd188566188671%_
                                           _%$%tl188567188674%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g188555188584%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g188555188584%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g188555188584%_)))))
                  (let () (declare (not safe)) (_%$%g188555188584%_))))))))
    (define |[:0:]#fxflag-unset?|
      (lambda (_%$stx188702%_)
        (let* ((_%__stx199542199544%_ _%$stx188702%_)
               (_%$%g188707188736%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx199542199544%_))))
          (let ((_%__kont199545199546%_
                 (lambda (_%$%g188709188828%_ _%$%g188710188830%_)
                   (cons (gx#datum->syntax '#f '##fx=)
                         (cons (cons (gx#datum->syntax '#f '##fxand)
                                     (cons _%$%g188710188830%_
                                           (cons _%$%g188709188828%_ '())))
                               (cons '0 '())))))
                (_%__kont199547199548%_
                 (lambda (_%$%g188720188773%_ _%$%g188721188775%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons (cons _%$%g188720188773%_
                                     (cons _%$%g188720188773%_ '()))
                               (cons (cons (gx#datum->syntax '#f '##fx=)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '##fxand)
                                                       (cons _%$%g188721188775%_
                                                             (cons _%$%g188720188773%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons '0 '())))
                                     '()))))))
            (let ((_%__match199569199570%_
                   (lambda (_%$%e188711188798%_
                            _%$%hd188712188802%_
                            _%$%tl188713188805%_
                            _%$%e188714188808%_
                            _%$%hd188715188812%_
                            _%$%tl188716188815%_
                            _%$%e188717188818%_
                            _%$%hd188718188822%_
                            _%$%tl188719188825%_)
                     (let ((_%$%g188709188828%_ _%$%hd188718188822%_)
                           (_%$%g188710188830%_ _%$%hd188715188812%_))
                       (if (or (gx#identifier? _%$%g188709188828%_)
                               (gx#stx-fixnum? _%$%g188709188828%_))
                           (_%__kont199545199546%_
                            _%$%g188709188828%_
                            _%$%g188710188830%_)
                           (_%__kont199547199548%_
                            _%$%hd188718188822%_
                            _%$%hd188715188812%_))))))
              (if (gx#stx-pair? _%__stx199542199544%_)
                  (let ((_%$%e188711188798%_
                         (gx#syntax-e _%__stx199542199544%_)))
                    (let ((_%$%tl188713188805%_ (##cdr _%$%e188711188798%_))
                          (_%$%hd188712188802%_ (##car _%$%e188711188798%_)))
                      (if (gx#stx-pair? _%$%tl188713188805%_)
                          (let ((_%$%e188714188808%_
                                 (gx#syntax-e _%$%tl188713188805%_)))
                            (let ((_%$%tl188716188815%_
                                   (##cdr _%$%e188714188808%_))
                                  (_%$%hd188715188812%_
                                   (##car _%$%e188714188808%_)))
                              (if (gx#stx-pair? _%$%tl188716188815%_)
                                  (let ((_%$%e188717188818%_
                                         (gx#syntax-e _%$%tl188716188815%_)))
                                    (let ((_%$%tl188719188825%_
                                           (##cdr _%$%e188717188818%_))
                                          (_%$%hd188718188822%_
                                           (##car _%$%e188717188818%_)))
                                      (if (gx#stx-null? _%$%tl188719188825%_)
                                          (_%__match199569199570%_
                                           _%$%e188711188798%_
                                           _%$%hd188712188802%_
                                           _%$%tl188713188805%_
                                           _%$%e188714188808%_
                                           _%$%hd188715188812%_
                                           _%$%tl188716188815%_
                                           _%$%e188717188818%_
                                           _%$%hd188718188822%_
                                           _%$%tl188719188825%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g188707188736%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g188707188736%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g188707188736%_)))))
                  (let () (declare (not safe)) (_%$%g188707188736%_))))))))
    (define |[:0:]#@type-opaque?|
      (let ((__tmp199900 (gx#datum->syntax '#f 'type-opaque?))
            (__tmp199899 (gx#datum->syntax '#f '__type-opaque?))
            (__tmp199898
             (cons (cons (gx#datum->syntax '#f 'type)
                         (cons (gx#datum->syntax '#f ':~)
                               (cons (gx#datum->syntax '#f '##type?)
                                     (cons (gx#datum->syntax '#f ':-)
                                           (cons (gx#datum->syntax '#f ':t)
                                                 '())))))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199900
         __tmp199899
         __tmp199898)))
    (define |[:0:]#@class-type-opaque?|
      (let ((__tmp199903 (gx#datum->syntax '#f 'class-type-opaque?))
            (__tmp199902 (gx#datum->syntax '#f '__class-type-opaque?))
            (__tmp199901
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199903
         __tmp199902
         __tmp199901)))
    (define |[:0:]#@type-extensible?|
      (let ((__tmp199906 (gx#datum->syntax '#f 'type-extensible?))
            (__tmp199905 (gx#datum->syntax '#f '__type-extensible?))
            (__tmp199904
             (cons (cons (gx#datum->syntax '#f 'type)
                         (cons (gx#datum->syntax '#f ':~)
                               (cons (gx#datum->syntax '#f '##type?)
                                     (cons (gx#datum->syntax '#f ':-)
                                           (cons (gx#datum->syntax '#f ':t)
                                                 '())))))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199906
         __tmp199905
         __tmp199904)))
    (define |[:0:]#@class-type-final?|
      (let ((__tmp199909 (gx#datum->syntax '#f 'class-type-final?))
            (__tmp199908 (gx#datum->syntax '#f '__class-type-final?))
            (__tmp199907
             (cons (cons (gx#datum->syntax '#f 'type)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199909
         __tmp199908
         __tmp199907)))
    (define |[:0:]#@class-type-abstract?|
      (let ((__tmp199915 (gx#datum->syntax '#f 'class-type-abstract?))
            (__tmp199914 (cons (gx#datum->syntax '#f 'klass) '()))
            (__tmp199910
             (cons (cons (gx#datum->syntax
                          |[1]#_g199912_|
                          'return-contract
                          '#f
                          '#f)
                         (cons (cons (gx#datum->syntax
                                      |[1]#_g199913_|
                                      'using
                                      '#f
                                      '#f)
                                     (cons (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'klass)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            ':class)
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'fxflag-unset?)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '##type-flags)
                           (cons (gx#datum->syntax '#f 'klass) '()))
                     (cons (gx#datum->syntax '#f 'type-flag-concrete) '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())))
                               (cons (gx#datum->syntax '#f ':boolean)
                                     (cons '#t '()))))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~Interface[1]#make-dispatch-expander|
         __tmp199915
         __tmp199914
         __tmp199910)))
    (define |[:0:]#@class-type-struct?|
      (let ((__tmp199918 (gx#datum->syntax '#f 'class-type-struct?))
            (__tmp199917 (gx#datum->syntax '#f '__class-type-struct?))
            (__tmp199916
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199918
         __tmp199917
         __tmp199916)))
    (define |[:0:]#@class-type-sealed?|
      (let ((__tmp199921 (gx#datum->syntax '#f 'class-type-sealed?))
            (__tmp199920 (gx#datum->syntax '#f '__class-type-sealed?))
            (__tmp199919
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199921
         __tmp199920
         __tmp199919)))
    (define |[:0:]#@class-type-metaclass?|
      (let ((__tmp199924 (gx#datum->syntax '#f 'class-type-metaclass?))
            (__tmp199923 (gx#datum->syntax '#f '__class-type-metaclass?))
            (__tmp199922
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199924
         __tmp199923
         __tmp199922)))
    (define |[:0:]#@class-type-system?|
      (let ((__tmp199927 (gx#datum->syntax '#f 'class-type-system?))
            (__tmp199926 (gx#datum->syntax '#f '__class-type-system?))
            (__tmp199925
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199927
         __tmp199926
         __tmp199925)))
    (define |[:0:]#@class-type-acyclic?|
      (let ((__tmp199930 (gx#datum->syntax '#f 'class-type-acyclic?))
            (__tmp199929 (gx#datum->syntax '#f '__class-type-acyclic?))
            (__tmp199928
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199930
         __tmp199929
         __tmp199928)))
    (define |[:0:]#defrefset|
      (lambda (_%stx188853%_)
        (let* ((_%$%g188856188877%_
                (lambda (_%$%g188857188873%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g188857188873%_)))
               (_%$%g188855189105%_
                (lambda (_%$%g188857188881%_)
                  (if (gx#stx-pair? _%$%g188857188881%_)
                      (let ((_%$%e188860188884%_
                             (gx#syntax-e _%$%g188857188881%_)))
                        (let ((_%$%hd188861188888%_
                               (##car _%$%e188860188884%_))
                              (_%$%tl188862188891%_
                               (##cdr _%$%e188860188884%_)))
                          (if (gx#stx-pair? _%$%tl188862188891%_)
                              (let ((_%$%e188863188894%_
                                     (gx#syntax-e _%$%tl188862188891%_)))
                                (let ((_%$%hd188864188898%_
                                       (##car _%$%e188863188894%_))
                                      (_%$%tl188865188901%_
                                       (##cdr _%$%e188863188894%_)))
                                  (if (gx#stx-pair? _%$%hd188864188898%_)
                                      (let ((_%$%e188866188904%_
                                             (gx#syntax-e
                                              _%$%hd188864188898%_)))
                                        (let ((_%$%hd188867188908%_
                                               (##car _%$%e188866188904%_))
                                              (_%$%tl188868188911%_
                                               (##cdr _%$%e188866188904%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl188868188911%_)
                                              (let ((_%$%e188869188914%_
                                                     (gx#syntax-e
                                                      _%$%tl188868188911%_)))
                                                (let ((_%$%hd188870188918%_
                                                       (##car _%$%e188869188914%_))
                                                      (_%$%tl188871188921%_
                                                       (##cdr _%$%e188869188914%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl188871188921%_)
                                                      (if (gx#stx-null?
                                                           _%$%tl188865188901%_)
                                                          (let* ((_%$%g188944188952%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%g188945188948%_)
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g188945188948%_)))
                         (_%$%g188943189101%_
                          (lambda (_%$%g188945188956%_)
                            (let* ((_%$%g188971188979%_
                                    (lambda (_%$%g188972188975%_)
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%$%g188972188975%_)))
                                   (_%$%g188970189097%_
                                    (lambda (_%$%g188972188983%_)
                                      (let* ((_%$%g188999189007%_
                                              (lambda (_%$%g189000189003%_)
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g189000189003%_)))
                                             (_%$%g188998189093%_
                                              (lambda (_%$%g189000189011%_)
                                                (let* ((_%$%g189027189035%_
                                                        (lambda (_%$%g189028189031%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g189028189031%_)))
                                                       (_%$%g189026189089%_
                                                        (lambda (_%$%g189028189039%_)
                                                          (let* ((_%$%g189055189063%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%g189056189059%_)
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g189056189059%_)))
                         (_%$%g189054189085%_
                          (lambda (_%$%g189056189067%_)
                            (cons (gx#datum->syntax '#f 'begin)
                                  (cons (cons (gx#datum->syntax '#f 'def)
                                              (cons _%$%g188972188983%_
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'begin-annotation)
                        (cons (cons (gx#datum->syntax '#f '@mop.accessor)
                                    (cons _%$%g188945188956%_
                                          (cons _%$%hd188867188908%_
                                                (cons '#t '()))))
                              (cons (cons (gx#datum->syntax '#f 'lambda)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'klass)
                                                      '())
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '##structure-ref)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'klass)
                          (cons _%$%hd188870188918%_
                                (cons (gx#datum->syntax '#f 'class::t)
                                      (cons (cons (gx#datum->syntax '#f 'quote)
                                                  (cons _%$%hd188867188908%_
                                                        '()))
                                            '())))))
              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '())))
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons (gx#datum->syntax '#f 'def)
                                                    (cons _%$%g189000189011%_
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'begin-annotation)
                              (cons (cons (gx#datum->syntax '#f '@mop.accessor)
                                          (cons _%$%g188945188956%_
                                                (cons _%$%hd188867188908%_
                                                      (cons '#f '()))))
                                    (cons (cons (gx#datum->syntax '#f 'lambda)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'klass)
                                                            '())
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           '##unchecked-structure-ref)
                          (cons (gx#datum->syntax '#f 'klass)
                                (cons _%$%hd188870188918%_
                                      (cons (gx#datum->syntax '#f 'class::t)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'quote)
                                                        (cons _%$%hd188867188908%_
                                                              '()))
                                                  '())))))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '())))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'def)
                                                          (cons _%$%g189028189039%_
                                                                (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     '#f
                                     'begin-annotation)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 '@mop.mutator)
                                                (cons _%$%g188945188956%_
                                                      (cons _%$%hd188867188908%_
                                                            (cons '#t '()))))
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'lambda)
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'klass)
                          (cons (gx#datum->syntax '#f 'val) '()))
                    (cons (cons (gx#datum->syntax '#f '##structure-set!)
                                (cons (gx#datum->syntax '#f 'klass)
                                      (cons (gx#datum->syntax '#f 'val)
                                            (cons _%$%hd188870188918%_
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'class::t)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'quote)
                            (cons _%$%hd188867188908%_ '()))
                      '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'def)
                        (cons _%$%g189056189067%_
                              (cons (cons (gx#datum->syntax
                                           '#f
                                           'begin-annotation)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '@mop.mutator)
                                                      (cons _%$%g188945188956%_
                                                            (cons _%$%hd188867188908%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons '#f '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'lambda)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'klass)
                                (cons (gx#datum->syntax '#f 'val) '()))
                          (cons (cons (gx#datum->syntax
                                       '#f
                                       '##unchecked-structure-set!)
                                      (cons (gx#datum->syntax '#f 'klass)
                                            (cons (gx#datum->syntax '#f 'val)
                                                  (cons _%$%hd188870188918%_
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'class::t)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'quote)
                                  (cons _%$%hd188867188908%_ '()))
                            '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                '())))
              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '())))
                  '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         (__tmp199931
                          (gx#stx-identifier
                           _%$%hd188867188908%_
                           '"&"
                           _%$%g189028189039%_)))
                    (declare (not safe))
                    (_%$%g189054189085%_ __tmp199931))))
               (__tmp199932
                (gx#stx-identifier
                 _%$%hd188867188908%_
                 _%$%g188972188983%_
                 '"-set!")))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g189026189089%_
                                                   __tmp199932))))
                                             (__tmp199933
                                              (gx#stx-identifier
                                               _%$%hd188867188908%_
                                               '"&"
                                               _%$%g188972188983%_)))
                                        (declare (not safe))
                                        (_%$%g188998189093%_ __tmp199933))))
                                   (__tmp199934
                                    (gx#stx-identifier
                                     _%$%hd188867188908%_
                                     '"class-type-"
                                     _%$%hd188867188908%_)))
                              (declare (not safe))
                              (_%$%g188970189097%_ __tmp199934))))
                         (__tmp199935 (gx#core-quote-syntax 'class::t)))
                    (declare (not safe))
                    (_%$%g188943189101%_ __tmp199935))
                  (let ()
                    (declare (not safe))
                    (_%$%g188856188877%_ _%$%g188857188881%_)))
              (let ()
                (declare (not safe))
                (_%$%g188856188877%_ _%$%g188857188881%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g188856188877%_
                                                 _%$%g188857188881%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g188856188877%_
                                         _%$%g188857188881%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g188856188877%_ _%$%g188857188881%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g188856188877%_ _%$%g188857188881%_))))))
          (declare (not safe))
          (_%$%g188855189105%_ _%stx188853%_))))
    (define |[:0:]#defrefset*|
      (lambda (_%$stx189109%_)
        (let* ((_%$%g189113189142%_
                (lambda (_%$%g189114189138%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g189114189138%_)))
               (_%$%g189112189238%_
                (lambda (_%$%g189114189146%_)
                  (if (gx#stx-pair? _%$%g189114189146%_)
                      (let ((_%$%e189117189149%_
                             (gx#syntax-e _%$%g189114189146%_)))
                        (let ((_%$%hd189118189153%_
                               (##car _%$%e189117189149%_))
                              (_%$%tl189119189156%_
                               (##cdr _%$%e189117189149%_)))
                          (if (gx#stx-pair/null? _%$%tl189119189156%_)
                              (let ((_g199936_
                                     (gx#syntax-split-splice
                                      _%$%tl189119189156%_
                                      '0)))
                                (begin
                                  (let ((_g199937_
                                         (if (##values? _g199936_)
                                             (##values-length _g199936_)
                                             1)))
                                    (if (not (##fx= _g199937_ 2))
                                        (error "Context expects 2 values"
                                               _g199937_)))
                                  (let ((_%$%target189120189159%_
                                         (##values-ref _g199936_ 0))
                                        (_%$%tl189122189162%_
                                         (##values-ref _g199936_ 1)))
                                    (if (gx#stx-null? _%$%tl189122189162%_)
                                        (letrec ((_%$%loop189123189165%_
                                                  (lambda (_%$%hd189121189169%_
                                                           _%$%field189127189172%_
                                                           _%$%slot189128189173%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd189121189169%_)
                                                        (let ((_%$%e189124189175%_
                                                               (gx#syntax-e
                                                                _%$%hd189121189169%_)))
                                                          (let ((_%$%lp-hd189125189179%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e189124189175%_))
                        (_%$%lp-tl189126189182%_ (##cdr _%$%e189124189175%_)))
                    (if (gx#stx-pair? _%$%lp-hd189125189179%_)
                        (let ((_%$%e189131189185%_
                               (gx#syntax-e _%$%lp-hd189125189179%_)))
                          (let ((_%$%hd189132189189%_
                                 (##car _%$%e189131189185%_))
                                (_%$%tl189133189192%_
                                 (##cdr _%$%e189131189185%_)))
                            (if (gx#stx-pair? _%$%tl189133189192%_)
                                (let ((_%$%e189134189195%_
                                       (gx#syntax-e _%$%tl189133189192%_)))
                                  (let ((_%$%hd189135189199%_
                                         (##car _%$%e189134189195%_))
                                        (_%$%tl189136189202%_
                                         (##cdr _%$%e189134189195%_)))
                                    (if (gx#stx-null? _%$%tl189136189202%_)
                                        (let ((__tmp199939
                                               (cons _%$%hd189135189199%_
                                                     _%$%field189127189172%_))
                                              (__tmp199938
                                               (cons _%$%hd189132189189%_
                                                     _%$%slot189128189173%_)))
                                          (declare (not safe))
                                          (_%$%loop189123189165%_
                                           _%$%lp-tl189126189182%_
                                           __tmp199939
                                           __tmp199938))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g189113189142%_
                                           _%$%g189114189146%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g189113189142%_ _%$%g189114189146%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g189113189142%_ _%$%g189114189146%_)))))
                (let ((_%$%field189129189205%_
                       (reverse _%$%field189127189172%_))
                      (_%$%slot189130189207%_
                       (reverse _%$%slot189128189173%_)))
                  (cons (gx#datum->syntax '#f 'begin)
                        (begin
                          (gx#syntax-check-splice-targets
                           _%$%field189129189205%_
                           _%$%slot189130189207%_)
                          (let ((__tmp199940
                                 (lambda (_%$%g189226189230%_
                                          _%$%g189227189233%_
                                          _%$%g189228189235%_)
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                'defrefset)
                                               (cons (cons _%$%g189227189233%_
                                                           (cons _%$%g189226189230%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()))
                                         _%$%g189228189235%_))))
                            (declare (not safe))
                            (foldr__1
                             __tmp199940
                             '()
                             _%$%field189129189205%_
                             _%$%slot189130189207%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop189123189165%_
                                             _%$%target189120189159%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g189113189142%_
                                           _%$%g189114189146%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g189113189142%_ _%$%g189114189146%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g189113189142%_ _%$%g189114189146%_))))))
          (declare (not safe))
          (_%$%g189112189238%_ _%$stx189109%_))))
    (define |[:0:]#@class-type-field-list|
      (let ((__tmp199943 (gx#datum->syntax '#f 'class-type-field-list))
            (__tmp199942 (gx#datum->syntax '#f '__class-type-field-list))
            (__tmp199941
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199943
         __tmp199942
         __tmp199941)))
    (define |[:0:]#@class-type-slot-list|
      (let ((__tmp199946 (gx#datum->syntax '#f 'class-type-slot-list))
            (__tmp199945 (gx#datum->syntax '#f '__class-type-slot-list))
            (__tmp199944
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199946
         __tmp199945
         __tmp199944)))
    (define |[:0:]#@class-type-field-count|
      (let ((__tmp199949 (gx#datum->syntax '#f 'class-type-field-count))
            (__tmp199948 (gx#datum->syntax '#f '__class-type-field-count))
            (__tmp199947
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199949
         __tmp199948
         __tmp199947)))
    (define |[:0:]#@class-type-seal!|
      (let ((__tmp199952 (gx#datum->syntax '#f 'class-type-seal!))
            (__tmp199951 (gx#datum->syntax '#f '__class-type-seal!))
            (__tmp199950
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199952
         __tmp199951
         __tmp199950)))
    (define |[:0:]#@class-type-properties-put!|
      (let ((__tmp199955 (gx#datum->syntax '#f 'class-type-properties-put!))
            (__tmp199954 (gx#datum->syntax '#f '__class-type-properties-put!))
            (__tmp199953
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'key)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':keyword)
                                           '())))
                         (cons (gx#datum->syntax '#f 'val) '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199955
         __tmp199954
         __tmp199953)))
    (define |[:0:]#@class-type-printable-slots|
      (let ((__tmp199958 (gx#datum->syntax '#f 'class-type-printable-slots))
            (__tmp199957 (gx#datum->syntax '#f '__class-type-printable-slots))
            (__tmp199956
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199958
         __tmp199957
         __tmp199956)))
    (define |[:0:]#@substruct?|
      (let ((__tmp199961 (gx#datum->syntax '#f 'substruct?))
            (__tmp199960 (gx#datum->syntax '#f '__substruct?))
            (__tmp199959
             (cons (cons (gx#datum->syntax '#f 'maybe-sub-struct)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'maybe-super-struct)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':class)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199961
         __tmp199960
         __tmp199959)))
    (define |[:0:]#@make-class-type|
      (let ((__tmp199964 (gx#datum->syntax '#f 'make-class-type))
            (__tmp199963 (gx#datum->syntax '#f '__make-class-type))
            (__tmp199962
             (cons (cons (gx#datum->syntax '#f 'id)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':symbol) '())))
                   (cons (cons (gx#datum->syntax '#f 'name)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (cons (cons (gx#datum->syntax '#f 'direct-supers)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'List)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':class)
                                                             '()))
                                                 '())))
                               (cons (cons (gx#datum->syntax '#f 'direct-slots)
                                           (cons (gx#datum->syntax '#f ':)
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'List)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            ':symbol)
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'properties)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'AList)
                           (cons (gx#datum->syntax '#f ':t)
                                 (cons (gx#datum->syntax '#f ':t) '())))
                     '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'constructor)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':~)
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  '?)
                                 (cons (cons (gx#datum->syntax '#f 'or)
                                             (cons (gx#datum->syntax '#f 'not)
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'symbol?)
                                                         '())))
                                       '()))
                           (cons (gx#datum->syntax '#f ':-)
                                 (cons (gx#datum->syntax '#f ':symbol) '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()))))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199964
         __tmp199963
         __tmp199962)))
    (define |[:0:]#@class-precedence-list|
      (let ((__tmp199967 (gx#datum->syntax '#f 'class-precedence-list))
            (__tmp199966 (gx#datum->syntax '#f '__class-precedence-list))
            (__tmp199965
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199967
         __tmp199966
         __tmp199965)))
    (define |[:0:]#@make-class-predicate|
      (let ((__tmp199970 (gx#datum->syntax '#f 'make-class-predicate))
            (__tmp199969 (gx#datum->syntax '#f '__make-class-predicate))
            (__tmp199968
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199970
         __tmp199969
         __tmp199968)))
    (define |[:0:]#if-class-slot-field|
      (lambda (_%$stx189243%_)
        (let* ((_%$%g189247189281%_
                (lambda (_%$%g189248189277%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g189248189277%_)))
               (_%$%g189246189392%_
                (lambda (_%$%g189248189285%_)
                  (if (gx#stx-pair? _%$%g189248189285%_)
                      (let ((_%$%e189255189288%_
                             (gx#syntax-e _%$%g189248189285%_)))
                        (let ((_%$%hd189256189292%_
                               (##car _%$%e189255189288%_))
                              (_%$%tl189257189295%_
                               (##cdr _%$%e189255189288%_)))
                          (if (gx#stx-pair? _%$%tl189257189295%_)
                              (let ((_%$%e189258189298%_
                                     (gx#syntax-e _%$%tl189257189295%_)))
                                (let ((_%$%hd189259189302%_
                                       (##car _%$%e189258189298%_))
                                      (_%$%tl189260189305%_
                                       (##cdr _%$%e189258189298%_)))
                                  (if (gx#stx-pair? _%$%tl189260189305%_)
                                      (let ((_%$%e189261189308%_
                                             (gx#syntax-e
                                              _%$%tl189260189305%_)))
                                        (let ((_%$%hd189262189312%_
                                               (##car _%$%e189261189308%_))
                                              (_%$%tl189263189315%_
                                               (##cdr _%$%e189261189308%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl189263189315%_)
                                              (let ((_%$%e189264189318%_
                                                     (gx#syntax-e
                                                      _%$%tl189263189315%_)))
                                                (let ((_%$%hd189265189322%_
                                                       (##car _%$%e189264189318%_))
                                                      (_%$%tl189266189325%_
                                                       (##cdr _%$%e189264189318%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl189266189325%_)
                                                      (let ((_%$%e189267189328%_
                                                             (gx#syntax-e
                                                              _%$%tl189266189325%_)))
                                                        (let ((_%$%hd189268189332%_
                                                               (##car _%$%e189267189328%_))
                                                              (_%$%tl189269189335%_
                                                               (##cdr _%$%e189267189328%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl189269189335%_)
                                                              (let ((_%$%e189270189338%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl189269189335%_)))
                        (let ((_%$%hd189271189342%_
                               (##car _%$%e189270189338%_))
                              (_%$%tl189272189345%_
                               (##cdr _%$%e189270189338%_)))
                          (if (gx#stx-pair? _%$%tl189272189345%_)
                              (let ((_%$%e189273189348%_
                                     (gx#syntax-e _%$%tl189272189345%_)))
                                (let ((_%$%hd189274189352%_
                                       (##car _%$%e189273189348%_))
                                      (_%$%tl189275189355%_
                                       (##cdr _%$%e189273189348%_)))
                                  (if (gx#stx-null? _%$%tl189275189355%_)
                                      (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'field)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'symbolic-table-ref)
                            (cons (cons (gx#datum->syntax
                                         '#f
                                         '&class-type-slot-table)
                                        (cons _%$%hd189259189302%_ '()))
                                  (cons _%$%hd189262189312%_ (cons '#f '()))))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'cond)
                                                              (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                         '#f
                                         'not)
                                        (cons (gx#datum->syntax '#f 'field)
                                              '()))
                                  (cons (cons (gx#datum->syntax '#f 'abort!)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'error)
                                                          (cons '"unknown slot"
                                                                (cons 'class:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%hd189259189302%_
                                    (cons 'slot:
                                          (cons _%$%hd189262189312%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                        '()))
                            (cons (cons (cons (gx#datum->syntax
                                               '#f
                                               'class-type-final?)
                                              (cons _%$%hd189259189302%_ '()))
                                        (cons (cons _%$%hd189265189322%_
                                                    (cons _%$%hd189259189302%_
                                                          (cons _%$%hd189262189312%_
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'field)
                              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  (cons (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'class-type-struct?)
                                                    (cons _%$%hd189259189302%_
                                                          '()))
                                              (cons (cons _%$%hd189268189332%_
                                                          (cons _%$%hd189259189302%_
                                                                (cons _%$%hd189262189312%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons (gx#datum->syntax '#f 'field) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                        (cons (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'let)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'strukt)
                              (cons (cons (gx#datum->syntax '#f 'base-struct/1)
                                          (cons _%$%hd189259189302%_ '()))
                                    '()))
                        (cons (cons (gx#datum->syntax '#f 'and)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'class-type?)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'strukt)
                                                      '()))
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '##fx<)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'field)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 '##vector-length)
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             '&class-type-slot-vector)
                                            (cons (gx#datum->syntax
                                                   '#f
                                                   'strukt)
                                                  '()))
                                      '()))
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons _%$%hd189271189342%_
                                                                (cons _%$%hd189259189302%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%hd189262189312%_
                                    (cons (gx#datum->syntax '#f 'field) '()))))
                  '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'else)
                                                          (cons (cons _%$%hd189274189352%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%hd189259189302%_
                                    (cons _%$%hd189262189312%_
                                          (cons (gx#datum->syntax '#f 'field)
                                                '()))))
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))))))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g189247189281%_
                                         _%$%g189248189285%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g189247189281%_ _%$%g189248189285%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g189247189281%_ _%$%g189248189285%_)))))
              (let ()
                (declare (not safe))
                (_%$%g189247189281%_ _%$%g189248189285%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g189247189281%_
                                                 _%$%g189248189285%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g189247189281%_
                                         _%$%g189248189285%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g189247189281%_ _%$%g189248189285%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g189247189281%_ _%$%g189248189285%_))))))
          (declare (not safe))
          (_%$%g189246189392%_ _%$stx189243%_))))
    (define |[:0:]#@make-class-slot-accessor|
      (let ((__tmp199973 (gx#datum->syntax '#f 'make-class-slot-accessor))
            (__tmp199972 (gx#datum->syntax '#f '__make-class-slot-accessor))
            (__tmp199971
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199973
         __tmp199972
         __tmp199971)))
    (define |[:0:]#@make-class-slot-mutator|
      (let ((__tmp199976 (gx#datum->syntax '#f 'make-class-slot-mutator))
            (__tmp199975 (gx#datum->syntax '#f '__make-class-slot-mutator))
            (__tmp199974
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199976
         __tmp199975
         __tmp199974)))
    (define |[:0:]#@make-class-slot-unchecked-accessor|
      (let ((__tmp199979
             (gx#datum->syntax '#f 'make-class-slot-unchecked-accessor))
            (__tmp199978
             (gx#datum->syntax '#f '__make-class-slot-unchecked-accessor))
            (__tmp199977
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199979
         __tmp199978
         __tmp199977)))
    (define |[:0:]#@make-class-slot-unchecked-mutator|
      (let ((__tmp199982
             (gx#datum->syntax '#f 'make-class-slot-unchecked-mutator))
            (__tmp199981
             (gx#datum->syntax '#f '__make-class-slot-unchecked-mutator))
            (__tmp199980
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199982
         __tmp199981
         __tmp199980)))
    (define |[:0:]#@class-slot-offset|
      (let ((__tmp199985 (gx#datum->syntax '#f 'class-slot-offset))
            (__tmp199984 (gx#datum->syntax '#f '__class-slot-offset))
            (__tmp199983
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbolic)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199985
         __tmp199984
         __tmp199983)))
    (define |[:0:]#__checked-class-slot-offset|
      (lambda (_%$stx189396%_)
        (let* ((_%$%g189400189422%_
                (lambda (_%$%g189401189418%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g189401189418%_)))
               (_%$%g189399189491%_
                (lambda (_%$%g189401189426%_)
                  (if (gx#stx-pair? _%$%g189401189426%_)
                      (let ((_%$%e189405189429%_
                             (gx#syntax-e _%$%g189401189426%_)))
                        (let ((_%$%hd189406189433%_
                               (##car _%$%e189405189429%_))
                              (_%$%tl189407189436%_
                               (##cdr _%$%e189405189429%_)))
                          (if (gx#stx-pair? _%$%tl189407189436%_)
                              (let ((_%$%e189408189439%_
                                     (gx#syntax-e _%$%tl189407189436%_)))
                                (let ((_%$%hd189409189443%_
                                       (##car _%$%e189408189439%_))
                                      (_%$%tl189410189446%_
                                       (##cdr _%$%e189408189439%_)))
                                  (if (gx#stx-pair? _%$%tl189410189446%_)
                                      (let ((_%$%e189411189449%_
                                             (gx#syntax-e
                                              _%$%tl189410189446%_)))
                                        (let ((_%$%hd189412189453%_
                                               (##car _%$%e189411189449%_))
                                              (_%$%tl189413189456%_
                                               (##cdr _%$%e189411189449%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl189413189456%_)
                                              (let ((_%$%e189414189459%_
                                                     (gx#syntax-e
                                                      _%$%tl189413189456%_)))
                                                (let ((_%$%hd189415189463%_
                                                       (##car _%$%e189414189459%_))
                                                      (_%$%tl189416189466%_
                                                       (##cdr _%$%e189414189459%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl189416189466%_)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'let)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'actual)
                                (cons (cons (gx#datum->syntax '#f 'and)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '##structure?)
                                                        (cons _%$%hd189412189453%_
                                                              '()))
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '##structure-type)
                                                              (cons _%$%hd189412189453%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'if)
                                      (cons (cons (gx#datum->syntax '#f 'and)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'class-type?)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'actual)
                            '()))
                (cons (cons (gx#datum->syntax '#f 'subclass?)
                            (cons (gx#datum->syntax '#f 'actual)
                                  (cons _%$%hd189409189443%_ '())))
                      '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'or)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'class-slot-offset)
                            (cons (gx#datum->syntax '#f 'actual)
                                  (cons _%$%hd189415189463%_ '())))
                      (cons (cons (gx#datum->syntax '#f '__slot-error)
                                  (cons _%$%hd189412189453%_
                                        (cons _%$%hd189415189463%_ '())))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'not-an-instance)
                                                              (cons _%$%hd189412189453%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%hd189409189443%_ '())))
                '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                '())))
              (let ()
                (declare (not safe))
                (_%$%g189400189422%_ _%$%g189401189426%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g189400189422%_
                                                 _%$%g189401189426%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g189400189422%_
                                         _%$%g189401189426%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g189400189422%_ _%$%g189401189426%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g189400189422%_ _%$%g189401189426%_))))))
          (declare (not safe))
          (_%$%g189399189491%_ _%$stx189396%_))))
    (define |[:0:]#@class-slot-ref|
      (let ((__tmp199988 (gx#datum->syntax '#f 'class-slot-ref))
            (__tmp199987 (gx#datum->syntax '#f '__class-slot-ref))
            (__tmp199986
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'slot)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbolic)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199988
         __tmp199987
         __tmp199986)))
    (define |[:0:]#@class-slot-set!|
      (let ((__tmp199991 (gx#datum->syntax '#f 'class-slot-set!))
            (__tmp199990 (gx#datum->syntax '#f '__class-slot-set!))
            (__tmp199989
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'slot)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbolic)
                                                 '())))
                               (cons (gx#datum->syntax '#f 'val) '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199991
         __tmp199990
         __tmp199989)))
    (define |[:0:]#__slot-e|
      (lambda (_%$stx189495%_)
        (let* ((_%$%g189499189525%_
                (lambda (_%$%g189500189521%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g189500189521%_)))
               (_%$%g189498189608%_
                (lambda (_%$%g189500189529%_)
                  (if (gx#stx-pair? _%$%g189500189529%_)
                      (let ((_%$%e189505189532%_
                             (gx#syntax-e _%$%g189500189529%_)))
                        (let ((_%$%hd189506189536%_
                               (##car _%$%e189505189532%_))
                              (_%$%tl189507189539%_
                               (##cdr _%$%e189505189532%_)))
                          (if (gx#stx-pair? _%$%tl189507189539%_)
                              (let ((_%$%e189508189542%_
                                     (gx#syntax-e _%$%tl189507189539%_)))
                                (let ((_%$%hd189509189546%_
                                       (##car _%$%e189508189542%_))
                                      (_%$%tl189510189549%_
                                       (##cdr _%$%e189508189542%_)))
                                  (if (gx#stx-pair? _%$%tl189510189549%_)
                                      (let ((_%$%e189511189552%_
                                             (gx#syntax-e
                                              _%$%tl189510189549%_)))
                                        (let ((_%$%hd189512189556%_
                                               (##car _%$%e189511189552%_))
                                              (_%$%tl189513189559%_
                                               (##cdr _%$%e189511189552%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl189513189559%_)
                                              (let ((_%$%e189514189562%_
                                                     (gx#syntax-e
                                                      _%$%tl189513189559%_)))
                                                (let ((_%$%hd189515189566%_
                                                       (##car _%$%e189514189562%_))
                                                      (_%$%tl189516189569%_
                                                       (##cdr _%$%e189514189562%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl189516189569%_)
                                                      (let ((_%$%e189517189572%_
                                                             (gx#syntax-e
                                                              _%$%tl189516189569%_)))
                                                        (let ((_%$%hd189518189576%_
                                                               (##car _%$%e189517189572%_))
                                                              (_%$%tl189519189579%_
                                                               (##cdr _%$%e189517189572%_)))
                                                          (if (gx#stx-null?
                                                               _%$%tl189519189579%_)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'let)
                            (cons (cons (gx#datum->syntax '#f 'klass)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'class-of)
                                                    (cons _%$%hd189509189546%_
                                                          '()))
                                              '()))
                                  (cons (cons (gx#datum->syntax '#f 'cond)
                                              (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'class-slot-offset)
                        (cons (gx#datum->syntax '#f 'klass)
                              (cons _%$%hd189512189556%_ '())))
                  (cons (gx#datum->syntax '#f '=>)
                        (cons _%$%hd189515189566%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'else)
                        (cons (cons _%$%hd189518189576%_
                                    (cons _%$%hd189509189546%_
                                          (cons _%$%hd189512189556%_ '())))
                              '()))
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g189499189525%_ _%$%g189500189529%_)))))
              (let ()
                (declare (not safe))
                (_%$%g189499189525%_ _%$%g189500189529%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g189499189525%_
                                                 _%$%g189500189529%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g189499189525%_
                                         _%$%g189500189529%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g189499189525%_ _%$%g189500189529%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g189499189525%_ _%$%g189500189529%_))))))
          (declare (not safe))
          (_%$%g189498189608%_ _%$stx189495%_))))
    (define |[:0:]#@slot-ref|
      (let ((__tmp199994 (gx#datum->syntax '#f 'slot-ref))
            (__tmp199993 (gx#datum->syntax '#f '__slot-ref))
            (__tmp199992
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (cons (cons (gx#datum->syntax '#f 'E)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':procedure)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':=)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              '__slot-error)
                                                             '())))))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199994
         __tmp199993
         __tmp199992)))
    (define |[:0:]#@slot-set!|
      (let ((__tmp199997 (gx#datum->syntax '#f 'slot-set!))
            (__tmp199996 (gx#datum->syntax '#f '__slot-set!))
            (__tmp199995
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (cons (gx#datum->syntax '#f 'val)
                               (cons (cons (gx#datum->syntax '#f 'E)
                                           (cons (gx#datum->syntax '#f ':)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':procedure)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':=)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '__slot-error)
                           '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199997
         __tmp199996
         __tmp199995)))
    (define |[:0:]#@subclass?|
      (let ((__tmp200000 (gx#datum->syntax '#f 'subclass?))
            (__tmp199999 (gx#datum->syntax '#f '__subclass?))
            (__tmp199998
             (cons (cons (gx#datum->syntax '#f 'maybe-sub-class)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'maybe-super-class)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':class)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200000
         __tmp199999
         __tmp199998)))
    (define |[:0:]#@direct-instance?|
      (let ((__tmp200003 (gx#datum->syntax '#f 'direct-instance?))
            (__tmp200002 (gx#datum->syntax '#f '__direct-instance?))
            (__tmp200001
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj) '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200003
         __tmp200002
         __tmp200001)))
    (define |[:0:]#@struct-instance?|
      (let ((__tmp200006 (gx#datum->syntax '#f 'struct-instance?))
            (__tmp200005 (gx#datum->syntax '#f '__struct-instance?))
            (__tmp200004
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj) '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200006
         __tmp200005
         __tmp200004)))
    (define |[:0:]#@class-instance?|
      (let ((__tmp200009 (gx#datum->syntax '#f 'class-instance?))
            (__tmp200008 (gx#datum->syntax '#f '__class-instance?))
            (__tmp200007
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj) '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200009
         __tmp200008
         __tmp200007)))
    (define |[:0:]#@object-class|
      (let ((__tmp200012 (gx#datum->syntax '#f 'object-class))
            (__tmp200011 (gx#datum->syntax '#f '__object-class))
            (__tmp200010
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200012
         __tmp200011
         __tmp200010)))
    (define |[:0:]#@object-fill!|
      (let ((__tmp200015 (gx#datum->syntax '#f 'object-fill!))
            (__tmp200014 (gx#datum->syntax '#f '__object-fill!))
            (__tmp200013
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   (cons (gx#datum->syntax '#f 'fill) '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200015
         __tmp200014
         __tmp200013)))
    (define |[:0:]#check-concrete-class!|
      (lambda (_%$stx189612%_)
        (let* ((_%$%g189616189630%_
                (lambda (_%$%g189617189626%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g189617189626%_)))
               (_%$%g189615189671%_
                (lambda (_%$%g189617189634%_)
                  (if (gx#stx-pair? _%$%g189617189634%_)
                      (let ((_%$%e189619189637%_
                             (gx#syntax-e _%$%g189617189634%_)))
                        (let ((_%$%hd189620189641%_
                               (##car _%$%e189619189637%_))
                              (_%$%tl189621189644%_
                               (##cdr _%$%e189619189637%_)))
                          (if (gx#stx-pair? _%$%tl189621189644%_)
                              (let ((_%$%e189622189647%_
                                     (gx#syntax-e _%$%tl189621189644%_)))
                                (let ((_%$%hd189623189651%_
                                       (##car _%$%e189622189647%_))
                                      (_%$%tl189624189654%_
                                       (##cdr _%$%e189622189647%_)))
                                  (if (gx#stx-null? _%$%tl189624189654%_)
                                      (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'type)
                                                        (cons _%$%hd189623189651%_
                                                              '()))
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'when)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'class-type-abstract?)
                                  (cons (gx#datum->syntax '#f 'type) '()))
                            (cons (cons (gx#datum->syntax '#f 'error)
                                        (cons '"cannot instantiate abstract class"
                                              (cons 'class:
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'type)
                                                          '()))))
                                  '())))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g189616189630%_
                                         _%$%g189617189634%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g189616189630%_ _%$%g189617189634%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g189616189630%_ _%$%g189617189634%_))))))
          (declare (not safe))
          (_%$%g189615189671%_ _%$stx189612%_))))
    (define |[:0:]#@struct-instance-init!|
      (let ((__tmp200018 (gx#datum->syntax '#f 'struct-instance-init!))
            (__tmp200017 (gx#datum->syntax '#f '__struct-instance-init!))
            (__tmp200016
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   (gx#datum->syntax '#f 'args))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200018
         __tmp200017
         __tmp200016)))
    (define |[:0:]#@class-instance-init!|
      (let ((__tmp200021 (gx#datum->syntax '#f 'class-instance-init!))
            (__tmp200020 (gx#datum->syntax '#f '__class-instance-init!))
            (__tmp200019
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   (gx#datum->syntax '#f 'args))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200021
         __tmp200020
         __tmp200019)))
    (define |[:0:]#@constructor-init!|
      (let ((__tmp200024 (gx#datum->syntax '#f 'constructor-init!))
            (__tmp200023 (gx#datum->syntax '#f '__constructor-init!))
            (__tmp200022
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'kons-id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (cons (cons (gx#datum->syntax '#f 'obj)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':object)
                                                 '())))
                               (gx#datum->syntax '#f 'args))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200024
         __tmp200023
         __tmp200022)))
    (define |[:0:]#@struct-copy|
      (let ((__tmp200027 (gx#datum->syntax '#f 'struct-copy))
            (__tmp200026 (gx#datum->syntax '#f '__struct-copy))
            (__tmp200025
             (cons (cons (gx#datum->syntax '#f 'struct)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200027
         __tmp200026
         __tmp200025)))
    (define |[:0:]#@struct->list|
      (let ((__tmp200030 (gx#datum->syntax '#f 'struct->list))
            (__tmp200029 (gx#datum->syntax '#f '__struct->list))
            (__tmp200028
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200030
         __tmp200029
         __tmp200028)))
    (define |[:0:]#@class->list|
      (let ((__tmp200033 (gx#datum->syntax '#f 'class->list))
            (__tmp200032 (gx#datum->syntax '#f '__class->list))
            (__tmp200031
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200033
         __tmp200032
         __tmp200031)))
    (define |[:0:]#@call-method|
      (let ((__tmp200036 (gx#datum->syntax '#f 'call-method))
            (__tmp200035 (gx#datum->syntax '#f '__call-method))
            (__tmp200034
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (gx#datum->syntax '#f 'args)))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200036
         __tmp200035
         __tmp200034)))
    (define |[:0:]#@method-ref|
      (let ((__tmp200039 (gx#datum->syntax '#f 'method-ref))
            (__tmp200038 (gx#datum->syntax '#f '__method-ref))
            (__tmp200037
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200039
         __tmp200038
         __tmp200037)))
    (define |[:0:]#@bound-method-ref|
      (let ((__tmp200042 (gx#datum->syntax '#f 'bound-method-ref))
            (__tmp200041 (gx#datum->syntax '#f '__bound-method-ref))
            (__tmp200040
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200042
         __tmp200041
         __tmp200040)))
    (define |[:0:]#@checked-bound-method-ref|
      (let ((__tmp200045 (gx#datum->syntax '#f 'checked-bound-method-ref))
            (__tmp200044 (gx#datum->syntax '#f '__checked-bound-method-ref))
            (__tmp200043
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200045
         __tmp200044
         __tmp200043)))
    (define |[:0:]#@find-method|
      (let ((__tmp200048 (gx#datum->syntax '#f 'find-method))
            (__tmp200047 (gx#datum->syntax '#f '__find-method))
            (__tmp200046
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200048
         __tmp200047
         __tmp200046)))
    (define |[:0:]#@__class-initializer|
      (let ((__tmp200054 (gx#datum->syntax '#f '__class-initializer))
            (__tmp200053
             (cons (gx#datum->syntax '#f 'klass)
                   (cons (gx#datum->syntax '#f 'obj) '())))
            (__tmp200049
             (cons (cons (gx#datum->syntax
                          |[1]#_g200051_|
                          'return-contract
                          '#f
                          '#f)
                         (cons (cons (gx#datum->syntax
                                      |[1]#_g200052_|
                                      'using
                                      '#f
                                      '#f)
                                     (cons '()
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'or)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '&class-type-initializer)
                           (cons (gx#datum->syntax '#f 'klass) '()))
                     (cons (cons (gx#datum->syntax
                                  '#f
                                  '__resolve-class-initializer)
                                 (cons (gx#datum->syntax '#f 'klass)
                                       (cons (gx#datum->syntax '#f 'obj) '())))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())))
                               (cons (cons (gx#datum->syntax '#f ':-)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'Maybe)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':procedure)
                                                             '()))
                                                 '()))
                                     (cons '#t '()))))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~Interface[1]#make-dispatch-expander|
         __tmp200054
         __tmp200053
         __tmp200049)))
    (define |[:0:]#@mixin-find-method|
      (let ((__tmp200057 (gx#datum->syntax '#f 'mixin-find-method))
            (__tmp200056 (gx#datum->syntax '#f '__mixin-find-method))
            (__tmp200055
             (cons (gx#datum->syntax '#f 'mixins)
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200057
         __tmp200056
         __tmp200055)))
    (define |[:0:]#@direct-method-ref|
      (let ((__tmp200060 (gx#datum->syntax '#f 'direct-method-ref))
            (__tmp200059 (gx#datum->syntax '#f '__direct-method-ref))
            (__tmp200058
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200060
         __tmp200059
         __tmp200058)))
    (define |[:0:]#@mixin-method-ref|
      (let ((__tmp200063 (gx#datum->syntax '#f 'mixin-method-ref))
            (__tmp200062 (gx#datum->syntax '#f '__mixin-method-ref))
            (__tmp200061
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200063
         __tmp200062
         __tmp200061)))
    (define |[:0:]#@bind-method!|
      (let ((__tmp200066 (gx#datum->syntax '#f 'bind-method!))
            (__tmp200065 (gx#datum->syntax '#f '__bind-method!))
            (__tmp200064
             (cons (gx#datum->syntax '#f 'klass)
                   (cons (cons (gx#datum->syntax '#f 'id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (cons (cons (gx#datum->syntax '#f 'proc)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':procedure)
                                                 '())))
                               (cons (cons (gx#datum->syntax '#f 'rebind?)
                                           (cons '#f '()))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200066
         __tmp200065
         __tmp200064)))
    (define |[:0:]#@specialize-class|
      (let ((__tmp200069 (gx#datum->syntax '#f 'specialize-class))
            (__tmp200068 (gx#datum->syntax '#f '__specialize-class))
            (__tmp200067
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200069
         __tmp200068
         __tmp200067)))
    (define |[:0:]#@seal-class!|
      (let ((__tmp200072 (gx#datum->syntax '#f 'seal-class!))
            (__tmp200071 (gx#datum->syntax '#f '__seal-class!))
            (__tmp200070
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200072
         __tmp200071
         __tmp200070)))
    (define |[:0:]#@next-method|
      (let ((__tmp200075 (gx#datum->syntax '#f 'next-method))
            (__tmp200074 (gx#datum->syntax '#f '__next-method))
            (__tmp200073
             (cons (cons (gx#datum->syntax '#f 'subklass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200075
         __tmp200074
         __tmp200073)))
    (define |[:0:]#@call-next-method|
      (let ((__tmp200078 (gx#datum->syntax '#f 'call-next-method))
            (__tmp200077 (gx#datum->syntax '#f '__call-next-method))
            (__tmp200076
             (cons (cons (gx#datum->syntax '#f 'subklass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               (gx#datum->syntax '#f 'args))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp200078
         __tmp200077
         __tmp200076)))
    (define |[:0:]#@primclass|
      (lambda (_%$stx189675%_)
        (let* ((_%$%g189679189697%_
                (lambda (_%$%g189680189693%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g189680189693%_)))
               (_%$%g189678189752%_
                (lambda (_%$%g189680189701%_)
                  (if (gx#stx-pair? _%$%g189680189701%_)
                      (let ((_%$%e189683189704%_
                             (gx#syntax-e _%$%g189680189701%_)))
                        (let ((_%$%hd189684189708%_
                               (##car _%$%e189683189704%_))
                              (_%$%tl189685189711%_
                               (##cdr _%$%e189683189704%_)))
                          (if (gx#stx-pair? _%$%tl189685189711%_)
                              (let ((_%$%e189686189714%_
                                     (gx#syntax-e _%$%tl189685189711%_)))
                                (let ((_%$%hd189687189718%_
                                       (##car _%$%e189686189714%_))
                                      (_%$%tl189688189721%_
                                       (##cdr _%$%e189686189714%_)))
                                  (if (gx#stx-pair? _%$%tl189688189721%_)
                                      (let ((_%$%e189689189724%_
                                             (gx#syntax-e
                                              _%$%tl189688189721%_)))
                                        (let ((_%$%hd189690189728%_
                                               (##car _%$%e189689189724%_))
                                              (_%$%tl189691189731%_
                                               (##cdr _%$%e189689189724%_)))
                                          (if (gx#stx-null?
                                               _%$%tl189691189731%_)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'cond)
                                                    (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '##vector-ref)
                              (cons (gx#datum->syntax '#f '__primitive-class)
                                    (cons _%$%hd189687189718%_ '())))
                        '())
                  (cons (cons (gx#datum->syntax '#f 'else)
                              (cons (cons (gx#datum->syntax '#f 'let)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'klass)
                                                      (cons _%$%hd189690189728%_
                                                            '()))
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '##vector-set!)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           '__primitive-class)
                          (cons _%$%hd189687189718%_
                                (cons (gx#datum->syntax '#f 'klass) '()))))
              (cons (gx#datum->syntax '#f 'klass) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g189679189697%_
                                                 _%$%g189680189701%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g189679189697%_
                                         _%$%g189680189701%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g189679189697%_ _%$%g189680189701%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g189679189697%_ _%$%g189680189701%_))))))
          (declare (not safe))
          (_%$%g189678189752%_ _%$stx189675%_))))
    (define |[:0:]#@boxvalues|
      (lambda (_%$stx189756%_)
        (let* ((_%$%g189760189782%_
                (lambda (_%$%g189761189778%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g189761189778%_)))
               (_%$%g189759189851%_
                (lambda (_%$%g189761189786%_)
                  (if (gx#stx-pair? _%$%g189761189786%_)
                      (let ((_%$%e189765189789%_
                             (gx#syntax-e _%$%g189761189786%_)))
                        (let ((_%$%hd189766189793%_
                               (##car _%$%e189765189789%_))
                              (_%$%tl189767189796%_
                               (##cdr _%$%e189765189789%_)))
                          (if (gx#stx-pair? _%$%tl189767189796%_)
                              (let ((_%$%e189768189799%_
                                     (gx#syntax-e _%$%tl189767189796%_)))
                                (let ((_%$%hd189769189803%_
                                       (##car _%$%e189768189799%_))
                                      (_%$%tl189770189806%_
                                       (##cdr _%$%e189768189799%_)))
                                  (if (gx#stx-pair? _%$%tl189770189806%_)
                                      (let ((_%$%e189771189809%_
                                             (gx#syntax-e
                                              _%$%tl189770189806%_)))
                                        (let ((_%$%hd189772189813%_
                                               (##car _%$%e189771189809%_))
                                              (_%$%tl189773189816%_
                                               (##cdr _%$%e189771189809%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl189773189816%_)
                                              (let ((_%$%e189774189819%_
                                                     (gx#syntax-e
                                                      _%$%tl189773189816%_)))
                                                (let ((_%$%hd189775189823%_
                                                       (##car _%$%e189774189819%_))
                                                      (_%$%tl189776189826%_
                                                       (##cdr _%$%e189774189819%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl189776189826%_)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'if)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'fx=)
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             '##values-length)
                                            (cons _%$%hd189769189803%_ '()))
                                      (cons '1 '())))
                          (cons (cons (gx#datum->syntax '#f 'cond)
                                      (cons (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '##vector-ref)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               '__boxvalues-class)
                                                              (cons '0 '())))
                                                  '())
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'else)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'let)
                            (cons (cons (gx#datum->syntax '#f 'klass)
                                        (cons _%$%hd189772189813%_ '()))
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '##vector-set!)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     '__boxvalues-class)
                                                    (cons '0
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'klass)
                        '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (gx#datum->syntax '#f 'klass)
                                              '()))))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                (cons (cons (gx#datum->syntax '#f 'cond)
                                            (cons (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '##vector-ref)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             '__boxvalues-class)
                            (cons '1 '())))
                '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'else)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'let)
                                  (cons (cons (gx#datum->syntax '#f 'klass)
                                              (cons _%$%hd189775189823%_ '()))
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '##vector-set!)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           '__boxvalues-class)
                                                          (cons '1
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'klass)
                              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'klass)
                                                    '()))))
                            '()))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))))
              (let ()
                (declare (not safe))
                (_%$%g189760189782%_ _%$%g189761189786%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g189760189782%_
                                                 _%$%g189761189786%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g189760189782%_
                                         _%$%g189761189786%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g189760189782%_ _%$%g189761189786%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g189760189782%_ _%$%g189761189786%_))))))
          (declare (not safe))
          (_%$%g189759189851%_ _%$stx189756%_))))
    (define |[:0:]#@subclass|
      (lambda (_%$stx189855%_)
        (let* ((_%$%g189859189877%_
                (lambda (_%$%g189860189873%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g189860189873%_)))
               (_%$%g189858189932%_
                (lambda (_%$%g189860189881%_)
                  (if (gx#stx-pair? _%$%g189860189881%_)
                      (let ((_%$%e189863189884%_
                             (gx#syntax-e _%$%g189860189881%_)))
                        (let ((_%$%hd189864189888%_
                               (##car _%$%e189863189884%_))
                              (_%$%tl189865189891%_
                               (##cdr _%$%e189863189884%_)))
                          (if (gx#stx-pair? _%$%tl189865189891%_)
                              (let ((_%$%e189866189894%_
                                     (gx#syntax-e _%$%tl189865189891%_)))
                                (let ((_%$%hd189867189898%_
                                       (##car _%$%e189866189894%_))
                                      (_%$%tl189868189901%_
                                       (##cdr _%$%e189866189894%_)))
                                  (if (gx#stx-pair? _%$%tl189868189901%_)
                                      (let ((_%$%e189869189904%_
                                             (gx#syntax-e
                                              _%$%tl189868189901%_)))
                                        (let ((_%$%hd189870189908%_
                                               (##car _%$%e189869189904%_))
                                              (_%$%tl189871189911%_
                                               (##cdr _%$%e189869189904%_)))
                                          (if (gx#stx-null?
                                               _%$%tl189871189911%_)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'cond)
                                                    (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '##vector-ref)
                              (cons (gx#datum->syntax '#f '__subtype-class)
                                    (cons _%$%hd189867189898%_ '())))
                        '())
                  (cons (cons (gx#datum->syntax '#f 'else)
                              (cons (cons (gx#datum->syntax '#f 'let)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'klass)
                                                      (cons _%$%hd189870189908%_
                                                            '()))
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '##vector-set!)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           '__subtype-class)
                          (cons _%$%hd189867189898%_
                                (cons (gx#datum->syntax '#f 'klass) '()))))
              (cons (gx#datum->syntax '#f 'klass) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g189859189877%_
                                                 _%$%g189860189881%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g189859189877%_
                                         _%$%g189860189881%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g189859189877%_ _%$%g189860189881%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g189859189877%_ _%$%g189860189881%_))))))
          (declare (not safe))
          (_%$%g189858189932%_ _%$stx189855%_))))
    (define |[:0:]#@special|
      (lambda (_%$stx189936%_)
        (let* ((_%$%g189940189962%_
                (lambda (_%$%g189941189958%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g189941189958%_)))
               (_%$%g189939190031%_
                (lambda (_%$%g189941189966%_)
                  (if (gx#stx-pair? _%$%g189941189966%_)
                      (let ((_%$%e189945189969%_
                             (gx#syntax-e _%$%g189941189966%_)))
                        (let ((_%$%hd189946189973%_
                               (##car _%$%e189945189969%_))
                              (_%$%tl189947189976%_
                               (##cdr _%$%e189945189969%_)))
                          (if (gx#stx-pair? _%$%tl189947189976%_)
                              (let ((_%$%e189948189979%_
                                     (gx#syntax-e _%$%tl189947189976%_)))
                                (let ((_%$%hd189949189983%_
                                       (##car _%$%e189948189979%_))
                                      (_%$%tl189950189986%_
                                       (##cdr _%$%e189948189979%_)))
                                  (if (gx#stx-pair? _%$%tl189950189986%_)
                                      (let ((_%$%e189951189989%_
                                             (gx#syntax-e
                                              _%$%tl189950189986%_)))
                                        (let ((_%$%hd189952189993%_
                                               (##car _%$%e189951189989%_))
                                              (_%$%tl189953189996%_
                                               (##cdr _%$%e189951189989%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl189953189996%_)
                                              (let ((_%$%e189954189999%_
                                                     (gx#syntax-e
                                                      _%$%tl189953189996%_)))
                                                (let ((_%$%hd189955190003%_
                                                       (##car _%$%e189954189999%_))
                                                      (_%$%tl189956190006%_
                                                       (##cdr _%$%e189954189999%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl189956190006%_)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'let)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'x)
                                (cons (cons (gx#datum->syntax '#f '##type-cast)
                                            (cons _%$%hd189949189983%_
                                                  (cons '0 '())))
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'if)
                                      (cons (cons (gx#datum->syntax '#f 'fx>)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'x)
                                                        (cons '0 '())))
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'cond)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             '__char-class)
                            '())
                      (cons (cons (gx#datum->syntax '#f 'else)
                                  (cons (cons (gx#datum->syntax '#f 'let)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'klass)
                                                          (cons _%$%hd189952189993%_
                                                                '()))
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'set!)
                        (cons (gx#datum->syntax '#f '__char-class)
                              (cons (gx#datum->syntax '#f 'klass) '())))
                  (cons (gx#datum->syntax '#f 'klass) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '()))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'let)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   't)
                                  (cons (cons (gx#datum->syntax '#f 'fx-)
                                              (cons (gx#datum->syntax '#f 'x)
                                                    '()))
                                        '()))
                            (cons (cons (gx#datum->syntax '#f 'cond)
                                        (cons (cons (cons (gx#datum->syntax
                                                           '#f
                                                           '##vector-ref)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '__special-class)
                        (cons (gx#datum->syntax '#f 't) '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'else)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'let)
                              (cons (cons (gx#datum->syntax '#f 'klass)
                                          (cons _%$%hd189955190003%_ '()))
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 '##vector-set!)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       '__special-class)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             't)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'klass)
                          '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (gx#datum->syntax '#f 'klass)
                                                '()))))
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))
                                  '())))
                '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                '())))
              (let ()
                (declare (not safe))
                (_%$%g189940189962%_ _%$%g189941189966%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g189940189962%_
                                                 _%$%g189941189966%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g189940189962%_
                                         _%$%g189941189966%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g189940189962%_ _%$%g189941189966%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g189940189962%_ _%$%g189941189966%_))))))
          (declare (not safe))
          (_%$%g189939190031%_ _%$stx189936%_))))
    (define |[:0:]#defsubtype|
      (lambda (_%$stx190035%_)
        (let* ((_%$%g190039190068%_
                (lambda (_%$%g190040190064%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g190040190064%_)))
               (_%$%g190038190164%_
                (lambda (_%$%g190040190072%_)
                  (if (gx#stx-pair? _%$%g190040190072%_)
                      (let ((_%$%e190043190075%_
                             (gx#syntax-e _%$%g190040190072%_)))
                        (let ((_%$%hd190044190079%_
                               (##car _%$%e190043190075%_))
                              (_%$%tl190045190082%_
                               (##cdr _%$%e190043190075%_)))
                          (if (gx#stx-pair/null? _%$%tl190045190082%_)
                              (let ((_g200079_
                                     (gx#syntax-split-splice
                                      _%$%tl190045190082%_
                                      '0)))
                                (begin
                                  (let ((_g200080_
                                         (if (##values? _g200079_)
                                             (##values-length _g200079_)
                                             1)))
                                    (if (not (##fx= _g200080_ 2))
                                        (error "Context expects 2 values"
                                               _g200080_)))
                                  (let ((_%$%target190046190085%_
                                         (##values-ref _g200079_ 0))
                                        (_%$%tl190048190088%_
                                         (##values-ref _g200079_ 1)))
                                    (if (gx#stx-null? _%$%tl190048190088%_)
                                        (letrec ((_%$%loop190049190091%_
                                                  (lambda (_%$%hd190047190095%_
                                                           _%$%name190053190098%_
                                                           _%$%t190054190099%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd190047190095%_)
                                                        (let ((_%$%e190050190101%_
                                                               (gx#syntax-e
                                                                _%$%hd190047190095%_)))
                                                          (let ((_%$%lp-hd190051190105%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e190050190101%_))
                        (_%$%lp-tl190052190108%_ (##cdr _%$%e190050190101%_)))
                    (if (gx#stx-pair? _%$%lp-hd190051190105%_)
                        (let ((_%$%e190057190111%_
                               (gx#syntax-e _%$%lp-hd190051190105%_)))
                          (let ((_%$%hd190058190115%_
                                 (##car _%$%e190057190111%_))
                                (_%$%tl190059190118%_
                                 (##cdr _%$%e190057190111%_)))
                            (if (gx#stx-pair? _%$%tl190059190118%_)
                                (let ((_%$%e190060190121%_
                                       (gx#syntax-e _%$%tl190059190118%_)))
                                  (let ((_%$%hd190061190125%_
                                         (##car _%$%e190060190121%_))
                                        (_%$%tl190062190128%_
                                         (##cdr _%$%e190060190121%_)))
                                    (if (gx#stx-null? _%$%tl190062190128%_)
                                        (let ((__tmp200082
                                               (cons _%$%hd190061190125%_
                                                     _%$%name190053190098%_))
                                              (__tmp200081
                                               (cons _%$%hd190058190115%_
                                                     _%$%t190054190099%_)))
                                          (declare (not safe))
                                          (_%$%loop190049190091%_
                                           _%$%lp-tl190052190108%_
                                           __tmp200082
                                           __tmp200081))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g190039190068%_
                                           _%$%g190040190072%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g190039190068%_ _%$%g190040190072%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g190039190068%_ _%$%g190040190072%_)))))
                (let ((_%$%name190055190131%_ (reverse _%$%name190053190098%_))
                      (_%$%t190056190133%_ (reverse _%$%t190054190099%_)))
                  (cons (gx#datum->syntax '#f 'begin)
                        (begin
                          (gx#syntax-check-splice-targets
                           _%$%name190055190131%_
                           _%$%t190056190133%_)
                          (let ((__tmp200083
                                 (lambda (_%$%g190152190156%_
                                          _%$%g190153190159%_
                                          _%$%g190154190161%_)
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                'vector-set!)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      '__subtype-id)
                                                     (cons _%$%g190153190159%_
                                                           (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f
                                'quote)
                               (cons _%$%g190152190156%_ '()))
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         _%$%g190154190161%_))))
                            (declare (not safe))
                            (foldr__1
                             __tmp200083
                             '()
                             _%$%name190055190131%_
                             _%$%t190056190133%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop190049190091%_
                                             _%$%target190046190085%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g190039190068%_
                                           _%$%g190040190072%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g190039190068%_ _%$%g190040190072%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g190039190068%_ _%$%g190040190072%_))))))
          (declare (not safe))
          (_%$%g190038190164%_ _%$stx190035%_))))
    (define |[:0:]#defsystem-class|
      (lambda (_%$stx190169%_)
        (let* ((_%__stx199617199619%_ _%$stx190169%_)
               (_%$%g190174190233%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx199617199619%_))))
          (let ((_%__kont199620199621%_
                 (lambda (_%$%g190176190427%_
                          _%$%g190177190429%_
                          _%$%g190178190430%_
                          _%$%g190179190431%_)
                   (cons (gx#datum->syntax '#f 'def)
                         (cons _%$%g190179190431%_
                               (cons (cons (gx#datum->syntax
                                            '#f
                                            'begin-annotation)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '@mop.system)
                                                       (cons _%$%g190178190430%_
                                                             (cons (let ((__tmp200084
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (lambda (_%$%g190455190460%_
                                           _%$%g190456190463%_)
                                    (cons _%$%g190455190460%_
                                          _%$%g190456190463%_))))
                             (declare (not safe))
                             (foldr__0 __tmp200084 '() _%$%g190177190429%_))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              '__make-system-class)
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'quote)
                                 (cons _%$%g190178190430%_ '()))
                           (cons (cons (gx#datum->syntax '#f '@list)
                                       (let ((__tmp200085
                                              (lambda (_%$%g190457190466%_
                                                       _%$%g190458190469%_)
                                                (cons _%$%g190457190466%_
                                                      _%$%g190458190469%_))))
                                         (declare (not safe))
                                         (foldr__0
                                          __tmp200085
                                          '()
                                          _%$%g190177190429%_)))
                                 (cons (cons (gx#datum->syntax '#f 'quote)
                                             (cons _%$%g190176190427%_ '()))
                                       '()))))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont199624199625%_
                 (lambda (_%$%g190204190308%_
                          _%$%g190205190310%_
                          _%$%g190206190311%_)
                   (cons (gx#datum->syntax '#f 'defsystem-class)
                         (cons _%$%g190206190311%_
                               (cons _%$%g190205190310%_
                                     (cons (let ((__tmp200086
                                                  (lambda (_%$%g190333190336%_
                                                           _%$%g190334190339%_)
                                                    (cons _%$%g190333190336%_
                                                          _%$%g190334190339%_))))
                                             (declare (not safe))
                                             (foldr__0
                                              __tmp200086
                                              '()
                                              _%$%g190204190308%_))
                                           (cons '() '()))))))))
            (let* ((_%__match199692199693%_
                    (lambda (_%$%e190207190240%_
                             _%$%hd190208190244%_
                             _%$%tl190209190247%_
                             _%$%e190210190250%_
                             _%$%hd190211190254%_
                             _%$%tl190212190257%_
                             _%$%e190213190260%_
                             _%$%hd190214190264%_
                             _%$%tl190215190267%_
                             _%$%e190216190270%_
                             _%$%hd190217190274%_
                             _%$%tl190218190277%_
                             _%__splice199626199627%_
                             _%$%target190219190280%_
                             _%$%tl190221190283%_)
                      (letrec ((_%$%loop190222190286%_
                                (lambda (_%$%hd190220190290%_
                                         _%$%super190226190293%_)
                                  (if (gx#stx-pair? _%$%hd190220190290%_)
                                      (let ((_%$%e190223190295%_
                                             (gx#syntax-e
                                              _%$%hd190220190290%_)))
                                        (let ((_%$%lp-tl190225190302%_
                                               (##cdr _%$%e190223190295%_))
                                              (_%$%lp-hd190224190299%_
                                               (##car _%$%e190223190295%_)))
                                          (let ((__tmp200087
                                                 (cons _%$%lp-hd190224190299%_
                                                       _%$%super190226190293%_)))
                                            (declare (not safe))
                                            (_%$%loop190222190286%_
                                             _%$%lp-tl190225190302%_
                                             __tmp200087))))
                                      (let ((_%$%super190227190305%_
                                             (reverse _%$%super190226190293%_)))
                                        (if (gx#stx-null? _%$%tl190218190277%_)
                                            (_%__kont199624199625%_
                                             _%$%super190227190305%_
                                             _%$%hd190214190264%_
                                             _%$%hd190211190254%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g190174190233%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop190222190286%_
                           _%$%target190219190280%_
                           '())))))
                   (_%__match199660199661%_
                    (lambda (_%$%e190180190349%_
                             _%$%hd190181190353%_
                             _%$%tl190182190356%_
                             _%$%e190183190359%_
                             _%$%hd190184190363%_
                             _%$%tl190185190366%_
                             _%$%e190186190369%_
                             _%$%hd190187190373%_
                             _%$%tl190188190376%_
                             _%$%e190189190379%_
                             _%$%hd190190190383%_
                             _%$%tl190191190386%_
                             _%__splice199622199623%_
                             _%$%target190192190389%_
                             _%$%tl190194190392%_)
                      (letrec ((_%$%loop190195190395%_
                                (lambda (_%$%hd190193190399%_
                                         _%$%super190199190402%_)
                                  (if (gx#stx-pair? _%$%hd190193190399%_)
                                      (let ((_%$%e190196190404%_
                                             (gx#syntax-e
                                              _%$%hd190193190399%_)))
                                        (let ((_%$%lp-tl190198190411%_
                                               (##cdr _%$%e190196190404%_))
                                              (_%$%lp-hd190197190408%_
                                               (##car _%$%e190196190404%_)))
                                          (let ((__tmp200088
                                                 (cons _%$%lp-hd190197190408%_
                                                       _%$%super190199190402%_)))
                                            (declare (not safe))
                                            (_%$%loop190195190395%_
                                             _%$%lp-tl190198190411%_
                                             __tmp200088))))
                                      (let ((_%$%super190200190414%_
                                             (reverse _%$%super190199190402%_)))
                                        (if (gx#stx-pair? _%$%tl190191190386%_)
                                            (let ((_%$%e190201190417%_
                                                   (gx#syntax-e
                                                    _%$%tl190191190386%_)))
                                              (let ((_%$%tl190203190424%_
                                                     (##cdr _%$%e190201190417%_))
                                                    (_%$%hd190202190421%_
                                                     (##car _%$%e190201190417%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl190203190424%_)
                                                    (_%__kont199620199621%_
                                                     _%$%hd190202190421%_
                                                     _%$%super190200190414%_
                                                     _%$%hd190187190373%_
                                                     _%$%hd190184190363%_)
                                                    (_%__match199692199693%_
                                                     _%$%e190180190349%_
                                                     _%$%hd190181190353%_
                                                     _%$%tl190182190356%_
                                                     _%$%e190183190359%_
                                                     _%$%hd190184190363%_
                                                     _%$%tl190185190366%_
                                                     _%$%e190186190369%_
                                                     _%$%hd190187190373%_
                                                     _%$%tl190188190376%_
                                                     _%$%e190189190379%_
                                                     _%$%hd190190190383%_
                                                     _%$%tl190191190386%_
                                                     _%__splice199622199623%_
                                                     _%$%target190192190389%_
                                                     _%$%tl190194190392%_))))
                                            (_%__match199692199693%_
                                             _%$%e190180190349%_
                                             _%$%hd190181190353%_
                                             _%$%tl190182190356%_
                                             _%$%e190183190359%_
                                             _%$%hd190184190363%_
                                             _%$%tl190185190366%_
                                             _%$%e190186190369%_
                                             _%$%hd190187190373%_
                                             _%$%tl190188190376%_
                                             _%$%e190189190379%_
                                             _%$%hd190190190383%_
                                             _%$%tl190191190386%_
                                             _%__splice199622199623%_
                                             _%$%target190192190389%_
                                             _%$%tl190194190392%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop190195190395%_
                           _%$%target190192190389%_
                           '()))))))
              (if (gx#stx-pair? _%__stx199617199619%_)
                  (let ((_%$%e190180190349%_
                         (gx#syntax-e _%__stx199617199619%_)))
                    (let ((_%$%tl190182190356%_ (##cdr _%$%e190180190349%_))
                          (_%$%hd190181190353%_ (##car _%$%e190180190349%_)))
                      (if (gx#stx-pair? _%$%tl190182190356%_)
                          (let ((_%$%e190183190359%_
                                 (gx#syntax-e _%$%tl190182190356%_)))
                            (let ((_%$%tl190185190366%_
                                   (##cdr _%$%e190183190359%_))
                                  (_%$%hd190184190363%_
                                   (##car _%$%e190183190359%_)))
                              (if (gx#stx-pair? _%$%tl190185190366%_)
                                  (let ((_%$%e190186190369%_
                                         (gx#syntax-e _%$%tl190185190366%_)))
                                    (let ((_%$%tl190188190376%_
                                           (##cdr _%$%e190186190369%_))
                                          (_%$%hd190187190373%_
                                           (##car _%$%e190186190369%_)))
                                      (if (gx#stx-pair? _%$%tl190188190376%_)
                                          (let ((_%$%e190189190379%_
                                                 (gx#syntax-e
                                                  _%$%tl190188190376%_)))
                                            (let ((_%$%tl190191190386%_
                                                   (##cdr _%$%e190189190379%_))
                                                  (_%$%hd190190190383%_
                                                   (##car _%$%e190189190379%_)))
                                              (if (gx#stx-pair/null?
                                                   _%$%hd190190190383%_)
                                                  (let ((_%__splice199622199623%_
                                                         (gx#syntax-split-splice->vector
                                                          _%$%hd190190190383%_
                                                          '0)))
                                                    (let ((_%$%tl190194190392%_
                                                           (##vector-ref
                                                            _%__splice199622199623%_
                                                            '1))
                                                          (_%$%target190192190389%_
                                                           (##vector-ref
                                                            _%__splice199622199623%_
                                                            '0)))
                                                      (if (gx#stx-null?
                                                           _%$%tl190194190392%_)
                                                          (_%__match199660199661%_
                                                           _%$%e190180190349%_
                                                           _%$%hd190181190353%_
                                                           _%$%tl190182190356%_
                                                           _%$%e190183190359%_
                                                           _%$%hd190184190363%_
                                                           _%$%tl190185190366%_
                                                           _%$%e190186190369%_
                                                           _%$%hd190187190373%_
                                                           _%$%tl190188190376%_
                                                           _%$%e190189190379%_
                                                           _%$%hd190190190383%_
                                                           _%$%tl190191190386%_
                                                           _%__splice199622199623%_
                                                           _%$%target190192190389%_
                                                           _%$%tl190194190392%_)
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%g190174190233%_)))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g190174190233%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g190174190233%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g190174190233%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g190174190233%_)))))
                  (let () (declare (not safe)) (_%$%g190174190233%_))))))))
    (define |[:0:]#defshadow-class|
      (lambda (_%$stx190478%_)
        (let* ((_%__stx199695199697%_ _%$stx190478%_)
               (_%$%g190483190542%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx199695199697%_))))
          (let ((_%__kont199698199699%_
                 (lambda (_%$%g190485190736%_
                          _%$%g190486190738%_
                          _%$%g190487190739%_
                          _%$%g190488190740%_)
                   (cons (gx#datum->syntax '#f 'def)
                         (cons _%$%g190488190740%_
                               (cons (cons (gx#datum->syntax
                                            '#f
                                            'begin-annotation)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '@mop.system)
                                                       (cons _%$%g190488190740%_
                                                             (cons (let ((__tmp200089
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (lambda (_%$%g190764190767%_
                                           _%$%g190765190770%_)
                                    (cons _%$%g190764190767%_
                                          _%$%g190765190770%_))))
                             (declare (not safe))
                             (foldr__0 __tmp200089 '() _%$%g190487190739%_))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              '__shadow-class)
                                                             (cons _%$%g190486190738%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons (cons (gx#datum->syntax '#f 'quote)
                                       (cons _%$%g190485190736%_ '()))
                                 '())))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont199702199703%_
                 (lambda (_%$%g190513190617%_
                          _%$%g190514190619%_
                          _%$%g190515190620%_)
                   (cons (gx#datum->syntax '#f 'defshadow-class)
                         (cons _%$%g190515190620%_
                               (cons (let ((__tmp200090
                                            (lambda (_%$%g190642190645%_
                                                     _%$%g190643190648%_)
                                              (cons _%$%g190642190645%_
                                                    _%$%g190643190648%_))))
                                       (declare (not safe))
                                       (foldr__0
                                        __tmp200090
                                        '()
                                        _%$%g190514190619%_))
                                     (cons _%$%g190513190617%_
                                           (cons '() '()))))))))
            (let* ((_%__match199758199759%_
                    (lambda (_%$%e190516190549%_
                             _%$%hd190517190553%_
                             _%$%tl190518190556%_
                             _%$%e190519190559%_
                             _%$%hd190520190563%_
                             _%$%tl190521190566%_
                             _%$%e190522190569%_
                             _%$%hd190523190573%_
                             _%$%tl190524190576%_
                             _%__splice199704199705%_
                             _%$%target190525190579%_
                             _%$%tl190527190582%_)
                      (letrec ((_%$%loop190528190585%_
                                (lambda (_%$%hd190526190589%_
                                         _%$%super190532190592%_)
                                  (if (gx#stx-pair? _%$%hd190526190589%_)
                                      (let ((_%$%e190529190594%_
                                             (gx#syntax-e
                                              _%$%hd190526190589%_)))
                                        (let ((_%$%lp-tl190531190601%_
                                               (##cdr _%$%e190529190594%_))
                                              (_%$%lp-hd190530190598%_
                                               (##car _%$%e190529190594%_)))
                                          (let ((__tmp200091
                                                 (cons _%$%lp-hd190530190598%_
                                                       _%$%super190532190592%_)))
                                            (declare (not safe))
                                            (_%$%loop190528190585%_
                                             _%$%lp-tl190531190601%_
                                             __tmp200091))))
                                      (let ((_%$%super190533190604%_
                                             (reverse _%$%super190532190592%_)))
                                        (if (gx#stx-pair? _%$%tl190524190576%_)
                                            (let ((_%$%e190534190607%_
                                                   (gx#syntax-e
                                                    _%$%tl190524190576%_)))
                                              (let ((_%$%tl190536190614%_
                                                     (##cdr _%$%e190534190607%_))
                                                    (_%$%hd190535190611%_
                                                     (##car _%$%e190534190607%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl190536190614%_)
                                                    (_%__kont199702199703%_
                                                     _%$%hd190535190611%_
                                                     _%$%super190533190604%_
                                                     _%$%hd190520190563%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g190483190542%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g190483190542%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop190528190585%_
                           _%$%target190525190579%_
                           '())))))
                   (_%__match199732199733%_
                    (lambda (_%$%e190489190658%_
                             _%$%hd190490190662%_
                             _%$%tl190491190665%_
                             _%$%e190492190668%_
                             _%$%hd190493190672%_
                             _%$%tl190494190675%_
                             _%$%e190495190678%_
                             _%$%hd190496190682%_
                             _%$%tl190497190685%_
                             _%__splice199700199701%_
                             _%$%target190498190688%_
                             _%$%tl190500190691%_)
                      (letrec ((_%$%loop190501190694%_
                                (lambda (_%$%hd190499190698%_
                                         _%$%super190505190701%_)
                                  (if (gx#stx-pair? _%$%hd190499190698%_)
                                      (let ((_%$%e190502190703%_
                                             (gx#syntax-e
                                              _%$%hd190499190698%_)))
                                        (let ((_%$%lp-tl190504190710%_
                                               (##cdr _%$%e190502190703%_))
                                              (_%$%lp-hd190503190707%_
                                               (##car _%$%e190502190703%_)))
                                          (let ((__tmp200092
                                                 (cons _%$%lp-hd190503190707%_
                                                       _%$%super190505190701%_)))
                                            (declare (not safe))
                                            (_%$%loop190501190694%_
                                             _%$%lp-tl190504190710%_
                                             __tmp200092))))
                                      (let ((_%$%super190506190713%_
                                             (reverse _%$%super190505190701%_)))
                                        (if (gx#stx-pair? _%$%tl190497190685%_)
                                            (let ((_%$%e190507190716%_
                                                   (gx#syntax-e
                                                    _%$%tl190497190685%_)))
                                              (let ((_%$%tl190509190723%_
                                                     (##cdr _%$%e190507190716%_))
                                                    (_%$%hd190508190720%_
                                                     (##car _%$%e190507190716%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl190509190723%_)
                                                    (let ((_%$%e190510190726%_
                                                           (gx#syntax-e
                                                            _%$%tl190509190723%_)))
                                                      (let ((_%$%tl190512190733%_
                                                             (##cdr _%$%e190510190726%_))
                                                            (_%$%hd190511190730%_
                                                             (##car _%$%e190510190726%_)))
                                                        (if (gx#stx-null?
                                                             _%$%tl190512190733%_)
                                                            (_%__kont199698199699%_
                                                             _%$%hd190511190730%_
                                                             _%$%hd190508190720%_
                                                             _%$%super190506190713%_
                                                             _%$%hd190493190672%_)
                                                            (_%__match199758199759%_
                                                             _%$%e190489190658%_
                                                             _%$%hd190490190662%_
                                                             _%$%tl190491190665%_
                                                             _%$%e190492190668%_
                                                             _%$%hd190493190672%_
                                                             _%$%tl190494190675%_
                                                             _%$%e190495190678%_
                                                             _%$%hd190496190682%_
                                                             _%$%tl190497190685%_
                                                             _%__splice199700199701%_
                                                             _%$%target190498190688%_
                                                             _%$%tl190500190691%_))))
                                                    (_%__match199758199759%_
                                                     _%$%e190489190658%_
                                                     _%$%hd190490190662%_
                                                     _%$%tl190491190665%_
                                                     _%$%e190492190668%_
                                                     _%$%hd190493190672%_
                                                     _%$%tl190494190675%_
                                                     _%$%e190495190678%_
                                                     _%$%hd190496190682%_
                                                     _%$%tl190497190685%_
                                                     _%__splice199700199701%_
                                                     _%$%target190498190688%_
                                                     _%$%tl190500190691%_))))
                                            (_%__match199758199759%_
                                             _%$%e190489190658%_
                                             _%$%hd190490190662%_
                                             _%$%tl190491190665%_
                                             _%$%e190492190668%_
                                             _%$%hd190493190672%_
                                             _%$%tl190494190675%_
                                             _%$%e190495190678%_
                                             _%$%hd190496190682%_
                                             _%$%tl190497190685%_
                                             _%__splice199700199701%_
                                             _%$%target190498190688%_
                                             _%$%tl190500190691%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop190501190694%_
                           _%$%target190498190688%_
                           '()))))))
              (if (gx#stx-pair? _%__stx199695199697%_)
                  (let ((_%$%e190489190658%_
                         (gx#syntax-e _%__stx199695199697%_)))
                    (let ((_%$%tl190491190665%_ (##cdr _%$%e190489190658%_))
                          (_%$%hd190490190662%_ (##car _%$%e190489190658%_)))
                      (if (gx#stx-pair? _%$%tl190491190665%_)
                          (let ((_%$%e190492190668%_
                                 (gx#syntax-e _%$%tl190491190665%_)))
                            (let ((_%$%tl190494190675%_
                                   (##cdr _%$%e190492190668%_))
                                  (_%$%hd190493190672%_
                                   (##car _%$%e190492190668%_)))
                              (if (gx#stx-pair? _%$%tl190494190675%_)
                                  (let ((_%$%e190495190678%_
                                         (gx#syntax-e _%$%tl190494190675%_)))
                                    (let ((_%$%tl190497190685%_
                                           (##cdr _%$%e190495190678%_))
                                          (_%$%hd190496190682%_
                                           (##car _%$%e190495190678%_)))
                                      (if (gx#stx-pair/null?
                                           _%$%hd190496190682%_)
                                          (let ((_%__splice199700199701%_
                                                 (gx#syntax-split-splice->vector
                                                  _%$%hd190496190682%_
                                                  '0)))
                                            (let ((_%$%tl190500190691%_
                                                   (##vector-ref
                                                    _%__splice199700199701%_
                                                    '1))
                                                  (_%$%target190498190688%_
                                                   (##vector-ref
                                                    _%__splice199700199701%_
                                                    '0)))
                                              (if (gx#stx-null?
                                                   _%$%tl190500190691%_)
                                                  (_%__match199732199733%_
                                                   _%$%e190489190658%_
                                                   _%$%hd190490190662%_
                                                   _%$%tl190491190665%_
                                                   _%$%e190492190668%_
                                                   _%$%hd190493190672%_
                                                   _%$%tl190494190675%_
                                                   _%$%e190495190678%_
                                                   _%$%hd190496190682%_
                                                   _%$%tl190497190685%_
                                                   _%__splice199700199701%_
                                                   _%$%target190498190688%_
                                                   _%$%tl190500190691%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g190483190542%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g190483190542%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g190483190542%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g190483190542%_)))))
                  (let () (declare (not safe)) (_%$%g190483190542%_))))))))))
