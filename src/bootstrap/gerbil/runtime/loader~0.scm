(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define __scheme-source (make-parameter '#f))
  (define load-scheme
    (lambda (_%path228658%_)
      (let ((__tmp228668 (lambda () (load _%path228658%_))))
        (##fast-call
         call-with-parameters__1
         __tmp228668
         __scheme-source
         _%path228658%_))))
  (define __modules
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
       absent-value)))
  (define __load-mx (make-mutex 'loader))
  (define __load-cv (make-condition-variable 'loader))
  (define __load-path '())
  (define __load-order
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
       absent-value)))
  (define __load-order-next (let ((_%val228650%_ '1)) _%val228650%_))
  (define __fetch-library-module '#f)
  (define set-fetch-library-module!
    (lambda (_%proc228648%_) (set! __fetch-library-module _%proc228648%_)))
  (define fetch-library-module
    (lambda (_%modpath228645%_ _%expander?228646%_)
      (if __fetch-library-module
          (__fetch-library-module _%modpath228645%_ _%expander?228646%_)
          '#f)))
  (define load-path (lambda () __load-path))
  (define add-load-path!
    (lambda _%paths228631%_
      (set! __load-path
            (let ((_%val228633%_ (append _%paths228631%_ __load-path)))
              (if (let () (##fast-call list-of?__1 string? _%paths228631%_))
                  _%val228633%_
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       '"\"gerbil/runtime/loader.ss\"@59.21-59.47"
                       'contract:
                       '((lambda (val) (and (true val) (list-of? string? val)))
                         val)
                       'value:
                       _%val228633%_))
                    '#!void))))))
  (define __set-load-path!
    (lambda (_%paths228605%_)
      (let ((_%paths228614%_ _%paths228605%_))
        (set! __load-path _%paths228614%_))))
  (define set-load-path!
    (lambda (_%paths228579%_)
      (let ((_%paths228593%_
             (let ((_%val228588%_ _%paths228579%_))
               (if (let () (##fast-call list-of?__1 string? _%val228588%_))
                   _%val228588%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/loader.ss\"@61.23-61.28"
                        'contract:
                        '((lambda (val)
                            (and (true val) (list-of? string? val)))
                          val)
                        'value:
                        _%val228588%_))
                     '#!void)))))
        (__set-load-path! _%paths228593%_))))
  (define __load-module
    (lambda (_%modpath228558%_)
      (let ((_%modpath228567%_ _%modpath228558%_))
        (__load-module-from-path__% _%modpath228567%_ '#f '#f '#f '#t))))
  (define load-module
    (lambda (_%modpath228534%_)
      (let ((_%modpath228546%_
             (let ((_%val228543%_ _%modpath228534%_))
               (if (string? _%val228543%_)
                   _%val228543%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/loader.ss\"@64.20-64.27"
                        'contract:
                        '(string? val)
                        'value:
                        _%val228543%_))
                     '#!void)))))
        (__load-module _%modpath228546%_))))
  (define __load-module-from-file__%
    (lambda (_%@@keywords228488%_
             _%$%linker228485228489%_
             _%modpath228490%_
             _%path228491%_)
      (let* ((_%linker228493%_
              (if (eq? _%$%linker228485228489%_ absent-value)
                  '#f
                  _%$%linker228485228489%_))
             (_%modpath228503%_ _%modpath228490%_)
             (_%path228508%_ _%path228491%_)
             (_%linker228511%_ _%linker228493%_))
        (__load-module-from-path__0
         _%modpath228503%_
         (path-expand _%path228508%_)
         _%linker228511%_))))
  (define __load-module-from-file__@
    (letrec ((_g228670_
              (lambda (_g228671_
                       #!optional
                       (_g228673_ '#!missing-argument)
                       #!rest
                       _g228672_)
                (if (##vector? _g228671_)
                    (let _g228674_ ((_g228676_ _g228673_) (_g228677_ #f))
                      (cond ((##not (##pair? _g228676_))
                             (##apply __load-module-from-file__%
                                      #f
                                      absent-value
                                      _g228673_))
                            ((##keyword? (##car _g228676_))
                             (let _g228675_ ((_g228676_ _g228676_)
                                             (_g228669_ absent-value))
                               (if (##pair? _g228676_)
                                   (let ((_g228678_ (##car _g228676_))
                                         (_g228679_ (##cdr _g228676_)))
                                     (cond ((##not (##pair? _g228679_))
                                            (##apply keyword-dispatch
                                                     _g228671_
                                                     _g228670_
                                                     _g228673_))
                                           ((and (##eq? _g228678_ 'linker:)
                                                 (##eq? _g228669_
                                                        absent-value))
                                            (_g228675_
                                             (##cdr _g228679_)
                                             (##car _g228679_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g228671_
                                                     _g228670_
                                                     _g228673_))))
                                   (if _g228677_
                                       (begin
                                         (##set-cdr! _g228677_ '())
                                         (##apply __load-module-from-file__%
                                                  #f
                                                  _g228669_
                                                  _g228673_))
                                       (__load-module-from-file__%
                                        #f
                                        _g228669_)))))
                            ((or (##eq? (##car _g228676_) '#!key)
                                 (##eq? (##car _g228676_) '#!rest))
                             (##apply keyword-dispatch
                                      _g228671_
                                      _g228670_
                                      _g228673_))
                            (else (_g228674_ (##cdr _g228676_) _g228676_))))
                    (##apply __load-module-from-file__%
                             _g228671_
                             (symbolic-table-ref
                              _g228671_
                              'linker:
                              absent-value)
                             (if (##eq? _g228673_ '#!missing-argument)
                                 _g228672_
                                 (##cons _g228673_ _g228672_)))))))
      _g228670_))
  (define __load-module-from-file
    (lambda _%$%args228486228531%_
      (__load-module-from-file__@ '#(linker:) _%$%args228486228531%_)))
  (define load-module-from-file__%
    (lambda (_%@@keywords228424%_
             _%$%linker228421228425%_
             _%modpath228426%_
             _%path228427%_)
      (let* ((_%linker228429%_
              (if (eq? _%$%linker228421228425%_ absent-value)
                  '#f
                  _%$%linker228421228425%_))
             (_%modpath228442%_
              (let ((_%val228439%_ _%modpath228426%_))
                (if (string? _%val228439%_)
                    _%val228439%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/loader.ss\"@70.30-70.37"
                         'contract:
                         '(string? val)
                         'value:
                         _%val228439%_))
                      '#!void))))
             (_%path228450%_
              (let ((_%val228447%_ _%path228427%_))
                (if (string? _%val228447%_)
                    _%val228447%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/loader.ss\"@71.30-71.34"
                         'contract:
                         '(string? val)
                         'value:
                         _%val228447%_))
                      '#!void))))
             (_%linker228461%_
              (let ((_%val228453%_ _%linker228429%_))
                (if (or (not _%val228453%_) (string? _%val228453%_))
                    _%val228453%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/loader.ss\"@72.38-72.44"
                         'contract:
                         '((lambda (val) (or (not val) (string? val))) val)
                         'value:
                         _%val228453%_))
                      '#!void)))))
        (__load-module-from-file__%
         '#f
         _%linker228461%_
         _%modpath228442%_
         _%path228450%_))))
  (define load-module-from-file__@
    (letrec ((_g228681_
              (lambda (_g228682_
                       #!optional
                       (_g228684_ '#!missing-argument)
                       #!rest
                       _g228683_)
                (if (##vector? _g228682_)
                    (let _g228685_ ((_g228687_ _g228684_) (_g228688_ #f))
                      (cond ((##not (##pair? _g228687_))
                             (##apply load-module-from-file__%
                                      #f
                                      absent-value
                                      _g228684_))
                            ((##keyword? (##car _g228687_))
                             (let _g228686_ ((_g228687_ _g228687_)
                                             (_g228680_ absent-value))
                               (if (##pair? _g228687_)
                                   (let ((_g228689_ (##car _g228687_))
                                         (_g228690_ (##cdr _g228687_)))
                                     (cond ((##not (##pair? _g228690_))
                                            (##apply keyword-dispatch
                                                     _g228682_
                                                     _g228681_
                                                     _g228684_))
                                           ((and (##eq? _g228689_ 'linker:)
                                                 (##eq? _g228680_
                                                        absent-value))
                                            (_g228686_
                                             (##cdr _g228690_)
                                             (##car _g228690_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g228682_
                                                     _g228681_
                                                     _g228684_))))
                                   (if _g228688_
                                       (begin
                                         (##set-cdr! _g228688_ '())
                                         (##apply load-module-from-file__%
                                                  #f
                                                  _g228680_
                                                  _g228684_))
                                       (load-module-from-file__%
                                        #f
                                        _g228680_)))))
                            ((or (##eq? (##car _g228687_) '#!key)
                                 (##eq? (##car _g228687_) '#!rest))
                             (##apply keyword-dispatch
                                      _g228682_
                                      _g228681_
                                      _g228684_))
                            (else (_g228685_ (##cdr _g228687_) _g228687_))))
                    (##apply load-module-from-file__%
                             _g228682_
                             (symbolic-table-ref
                              _g228682_
                              'linker:
                              absent-value)
                             (if (##eq? _g228684_ '#!missing-argument)
                                 _g228683_
                                 (##cons _g228684_ _g228683_)))))))
      _g228681_))
  (define load-module-from-file
    (lambda _%$%args228422228481%_
      (load-module-from-file__@ '#(linker:) _%$%args228422228481%_)))
  (define __reload-module-from-file__%
    (lambda (_%@@keywords228374%_
             _%$%linker228371228375%_
             _%modpath228376%_
             _%path228377%_)
      (let* ((_%linker228379%_
              (if (eq? _%$%linker228371228375%_ absent-value)
                  '#f
                  _%$%linker228371228375%_))
             (_%modpath228389%_ _%modpath228376%_)
             (_%path228394%_ _%path228377%_)
             (_%linker228397%_ _%linker228379%_))
        (__load-module-from-path__1
         _%modpath228389%_
         (path-normalize _%path228394%_)
         _%linker228397%_
         '#t))))
  (define __reload-module-from-file__@
    (letrec ((_g228692_
              (lambda (_g228693_
                       #!optional
                       (_g228695_ '#!missing-argument)
                       #!rest
                       _g228694_)
                (if (##vector? _g228693_)
                    (let _g228696_ ((_g228698_ _g228695_) (_g228699_ #f))
                      (cond ((##not (##pair? _g228698_))
                             (##apply __reload-module-from-file__%
                                      #f
                                      absent-value
                                      _g228695_))
                            ((##keyword? (##car _g228698_))
                             (let _g228697_ ((_g228698_ _g228698_)
                                             (_g228691_ absent-value))
                               (if (##pair? _g228698_)
                                   (let ((_g228700_ (##car _g228698_))
                                         (_g228701_ (##cdr _g228698_)))
                                     (cond ((##not (##pair? _g228701_))
                                            (##apply keyword-dispatch
                                                     _g228693_
                                                     _g228692_
                                                     _g228695_))
                                           ((and (##eq? _g228700_ 'linker:)
                                                 (##eq? _g228691_
                                                        absent-value))
                                            (_g228697_
                                             (##cdr _g228701_)
                                             (##car _g228701_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g228693_
                                                     _g228692_
                                                     _g228695_))))
                                   (if _g228699_
                                       (begin
                                         (##set-cdr! _g228699_ '())
                                         (##apply __reload-module-from-file__%
                                                  #f
                                                  _g228691_
                                                  _g228695_))
                                       (__reload-module-from-file__%
                                        #f
                                        _g228691_)))))
                            ((or (##eq? (##car _g228698_) '#!key)
                                 (##eq? (##car _g228698_) '#!rest))
                             (##apply keyword-dispatch
                                      _g228693_
                                      _g228692_
                                      _g228695_))
                            (else (_g228696_ (##cdr _g228698_) _g228698_))))
                    (##apply __reload-module-from-file__%
                             _g228693_
                             (symbolic-table-ref
                              _g228693_
                              'linker:
                              absent-value)
                             (if (##eq? _g228695_ '#!missing-argument)
                                 _g228694_
                                 (##cons _g228695_ _g228694_)))))))
      _g228692_))
  (define __reload-module-from-file
    (lambda _%$%args228372228417%_
      (__reload-module-from-file__@ '#(linker:) _%$%args228372228417%_)))
  (define reload-module-from-file__%
    (lambda (_%@@keywords228310%_
             _%$%linker228307228311%_
             _%modpath228312%_
             _%path228313%_)
      (let* ((_%linker228315%_
              (if (eq? _%$%linker228307228311%_ absent-value)
                  '#f
                  _%$%linker228307228311%_))
             (_%modpath228328%_
              (let ((_%val228325%_ _%modpath228312%_))
                (if (string? _%val228325%_)
                    _%val228325%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/loader.ss\"@79.32-79.39"
                         'contract:
                         '(string? val)
                         'value:
                         _%val228325%_))
                      '#!void))))
             (_%path228336%_
              (let ((_%val228333%_ _%path228313%_))
                (if (string? _%val228333%_)
                    _%val228333%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/loader.ss\"@80.32-80.36"
                         'contract:
                         '(string? val)
                         'value:
                         _%val228333%_))
                      '#!void))))
             (_%linker228347%_
              (let ((_%val228339%_ _%linker228315%_))
                (if (or (not _%val228339%_) (string? _%val228339%_))
                    _%val228339%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/loader.ss\"@81.40-81.46"
                         'contract:
                         '((lambda (val) (or (not val) (string? val))) val)
                         'value:
                         _%val228339%_))
                      '#!void)))))
        (__reload-module-from-file__%
         '#f
         _%linker228347%_
         _%modpath228328%_
         _%path228336%_))))
  (define reload-module-from-file__@
    (letrec ((_g228703_
              (lambda (_g228704_
                       #!optional
                       (_g228706_ '#!missing-argument)
                       #!rest
                       _g228705_)
                (if (##vector? _g228704_)
                    (let _g228707_ ((_g228709_ _g228706_) (_g228710_ #f))
                      (cond ((##not (##pair? _g228709_))
                             (##apply reload-module-from-file__%
                                      #f
                                      absent-value
                                      _g228706_))
                            ((##keyword? (##car _g228709_))
                             (let _g228708_ ((_g228709_ _g228709_)
                                             (_g228702_ absent-value))
                               (if (##pair? _g228709_)
                                   (let ((_g228711_ (##car _g228709_))
                                         (_g228712_ (##cdr _g228709_)))
                                     (cond ((##not (##pair? _g228712_))
                                            (##apply keyword-dispatch
                                                     _g228704_
                                                     _g228703_
                                                     _g228706_))
                                           ((and (##eq? _g228711_ 'linker:)
                                                 (##eq? _g228702_
                                                        absent-value))
                                            (_g228708_
                                             (##cdr _g228712_)
                                             (##car _g228712_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g228704_
                                                     _g228703_
                                                     _g228706_))))
                                   (if _g228710_
                                       (begin
                                         (##set-cdr! _g228710_ '())
                                         (##apply reload-module-from-file__%
                                                  #f
                                                  _g228702_
                                                  _g228706_))
                                       (reload-module-from-file__%
                                        #f
                                        _g228702_)))))
                            ((or (##eq? (##car _g228709_) '#!key)
                                 (##eq? (##car _g228709_) '#!rest))
                             (##apply keyword-dispatch
                                      _g228704_
                                      _g228703_
                                      _g228706_))
                            (else (_g228707_ (##cdr _g228709_) _g228709_))))
                    (##apply reload-module-from-file__%
                             _g228704_
                             (symbolic-table-ref
                              _g228704_
                              'linker:
                              absent-value)
                             (if (##eq? _g228706_ '#!missing-argument)
                                 _g228705_
                                 (##cons _g228706_ _g228705_)))))))
      _g228703_))
  (define reload-module-from-file
    (lambda _%$%args228308228367%_
      (reload-module-from-file__@ '#(linker:) _%$%args228308228367%_)))
  (define __load-module-from-path__%
    (lambda (_%modpath227910%_
             _%path227911%_
             _%linker227912%_
             _%reload?227913%_
             _%fetch?227914%_)
      (mutex-lock! __load-mx)
      (if _%reload?227913%_
          (let ((_%state227948%_
                 (let* ((_%h227922%_ __modules)
                        (_%key227925%_ _%modpath227910%_)
                        (_%key227946%_
                         (let ((_%owner227938%_ _%h227922%_)
                               (_%candidate227940%_ _%key227925%_))
                           _%candidate227940%_)))
                   (##fast-call __hash-get _%h227922%_ _%key227946%_))))
            (if (eq? _%state227948%_ 'builtin)
                (let ()
                  (mutex-unlock! __load-mx)
                  (let ()
                    (declare (not safe))
                    (error '"cannot reload builtin module" _%modpath227910%_)))
                (if (if (eq? _%state227948%_ 'loading)
                        '#f
                        (or (not (string? _%state227948%_))
                            (equal? (path-extension _%state227948%_) '".scm")
                            (not (equal? _%state227948%_ _%path227911%_))))
                    (let* ((_%h227965%_ __modules)
                           (_%key227968%_ _%modpath227910%_)
                           (_%key227989%_
                            (let ((_%owner227981%_ _%h227965%_)
                                  (_%candidate227983%_ _%key227968%_))
                              _%candidate227983%_)))
                      (##fast-call __hash-remove! _%h227965%_ _%key227989%_))
                    '#!void)))
          '#!void)
      (let ((_%$e228022%_
             (let* ((_%h227996%_ __modules)
                    (_%key227999%_ _%modpath227910%_)
                    (_%key228020%_
                     (let ((_%owner228012%_ _%h227996%_)
                           (_%candidate228014%_ _%key227999%_))
                       _%candidate228014%_)))
               (##fast-call __hash-get _%h227996%_ _%key228020%_))))
        (if _%$e228022%_
            (let ((_%state228026%_ _%$e228022%_))
              (if (or (eq? 'builtin _%state228026%_) (string? _%state228026%_))
                  (let () (mutex-unlock! __load-mx) _%state228026%_)
                  (if (eq? 'loading _%state228026%_)
                      (let ()
                        (mutex-unlock! __load-mx __load-cv)
                        (__load-module-from-path__%
                         _%modpath227910%_
                         _%path227911%_
                         _%linker227912%_
                         _%reload?227913%_
                         _%fetch?227914%_))
                      (if (and (pair? _%state228026%_)
                               (eq? (##car _%state228026%_) 'error))
                          (let ()
                            (mutex-unlock! __load-mx)
                            (let ((__tmp228713 (cadr _%state228026%_)))
                              (##fast-call raise __tmp228713)))
                          (let ()
                            (mutex-unlock! __load-mx)
                            (let ()
                              (declare (not safe))
                              (error '"inernal error; unexpected loading state"
                                     _%state228026%_)))))))
            (let ((_%$e228039%_
                   (let ((_%$e228036%_ _%path227911%_))
                     (if _%$e228036%_
                         _%$e228036%_
                         (__find-library-module _%modpath227910%_)))))
              (if _%$e228039%_
                  (let ((_%path228042%_ _%$e228039%_))
                    (let* ((_%h228051%_ __modules)
                           (_%key228054%_ _%modpath227910%_)
                           (_%value228057%_ 'loading)
                           (_%key228079%_
                            (let ((_%owner228071%_ _%h228051%_)
                                  (_%candidate228073%_ _%key228054%_))
                              _%candidate228073%_))
                           (_%value228089%_
                            (let ((_%owner228081%_ _%h228051%_)
                                  (_%candidate228083%_ _%value228057%_))
                              _%candidate228083%_)))
                      (##fast-call
                       __hash-put!
                       _%h228051%_
                       _%key228079%_
                       _%value228089%_))
                    (mutex-unlock! __load-mx)
                    (let ((__tmp228715
                           (lambda (_%exn228091%_)
                             (mutex-lock! __load-mx)
                             (let* ((_%h228099%_ __modules)
                                    (_%key228102%_ _%modpath227910%_)
                                    (_%value228105%_
                                     (list 'error _%exn228091%_))
                                    (_%key228127%_
                                     (let ((_%owner228119%_ _%h228099%_)
                                           (_%candidate228121%_ _%key228102%_))
                                       _%candidate228121%_))
                                    (_%value228137%_
                                     (let ((_%owner228129%_ _%h228099%_)
                                           (_%candidate228131%_
                                            _%value228105%_))
                                       _%candidate228131%_)))
                               (##fast-call
                                __hash-put!
                                _%h228099%_
                                _%key228127%_
                                _%value228137%_))
                             (condition-variable-broadcast! __load-cv)
                             (mutex-unlock! __load-mx)
                             (let () (##fast-call raise _%exn228091%_))))
                          (__tmp228714
                           (lambda ()
                             (let ((_%loaded-path228140%_
                                    (if _%linker227912%_
                                        (##load _%path228042%_
                                                void
                                                '#t
                                                '#t
                                                _%linker227912%_
                                                '#f)
                                        (load-scheme _%path228042%_))))
                               (mutex-lock! __load-mx)
                               (let* ((_%h228149%_ __modules)
                                      (_%key228152%_ _%modpath227910%_)
                                      (_%value228155%_ _%loaded-path228140%_)
                                      (_%key228177%_
                                       (let ((_%owner228169%_ _%h228149%_)
                                             (_%candidate228171%_
                                              _%key228152%_))
                                         _%candidate228171%_))
                                      (_%value228187%_
                                       (let ((_%owner228179%_ _%h228149%_)
                                             (_%candidate228181%_
                                              _%value228155%_))
                                         _%candidate228181%_)))
                                 (##fast-call
                                  __hash-put!
                                  _%h228149%_
                                  _%key228177%_
                                  _%value228187%_))
                               (if (let* ((_%h228194%_ __load-order)
                                          (_%key228197%_ _%modpath227910%_)
                                          (_%key228218%_
                                           (let ((_%owner228210%_ _%h228194%_)
                                                 (_%candidate228212%_
                                                  _%key228197%_))
                                             _%candidate228212%_)))
                                     (##fast-call
                                      __hash-get
                                      _%h228194%_
                                      _%key228218%_))
                                   '#!void
                                   (begin
                                     (let* ((_%h228225%_ __load-order)
                                            (_%key228228%_ _%modpath227910%_)
                                            (_%value228231%_ __load-order-next)
                                            (_%key228253%_
                                             (let ((_%owner228245%_
                                                    _%h228225%_)
                                                   (_%candidate228247%_
                                                    _%key228228%_))
                                               _%candidate228247%_))
                                            (_%value228263%_
                                             (let ((_%owner228255%_
                                                    _%h228225%_)
                                                   (_%candidate228257%_
                                                    _%value228231%_))
                                               _%candidate228257%_)))
                                       (##fast-call
                                        __hash-put!
                                        _%h228225%_
                                        _%key228253%_
                                        _%value228263%_))
                                     (set! __load-order-next
                                           (let ((_%val228278%_
                                                  (let* ((_%x228265%_
                                                          __load-order-next)
                                                         (_%x228272%_
                                                          (let ((_%val228269%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%x228265%_))
                    _%val228269%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     __1+
                                                     _%x228272%_))))
                                             (if (exact-integer? _%val228278%_)
                                                 _%val228278%_
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (raise-contract-violation-error
                                                      '"contract violation"
                                                      'context:
                                                      '"\"gerbil/runtime/loader.ss\"@135.42-135.64"
                                                      'contract:
                                                      '(exact-integer? val)
                                                      'value:
                                                      _%val228278%_))
                                                   '#!void))))))
                               (condition-variable-broadcast! __load-cv)
                               (mutex-unlock! __load-mx)
                               _%loaded-path228140%_))))
                      (##fast-call with-catch __tmp228715 __tmp228714)))
                  (let ()
                    (mutex-unlock! __load-mx)
                    (if (and _%fetch?227914%_
                             (fetch-library-module _%modpath227910%_ '#f))
                        (__load-module-from-path__%
                         _%modpath227910%_
                         _%path227911%_
                         _%linker227912%_
                         _%reload?227913%_
                         '#f)
                        (let ()
                          (declare (not safe))
                          (error '"module not found"
                                 _%modpath227910%_))))))))))
  (define __load-module-from-path__0
    (lambda (_%modpath228285%_ _%path228286%_ _%linker228287%_)
      (let* ((_%reload?228289%_ '#f) (_%fetch?228291%_ '#f))
        (__load-module-from-path__%
         _%modpath228285%_
         _%path228286%_
         _%linker228287%_
         _%reload?228289%_
         _%fetch?228291%_))))
  (define __load-module-from-path__1
    (lambda (_%modpath228293%_
             _%path228294%_
             _%linker228295%_
             _%reload?228296%_)
      (let ((_%fetch?228298%_ '#f))
        (__load-module-from-path__%
         _%modpath228293%_
         _%path228294%_
         _%linker228295%_
         _%reload?228296%_
         _%fetch?228298%_))))
  (define __load-module-from-path
    (lambda (_g228716_
             _g228717_
             _g228718_
             #!optional
             (_g228719_ '#!missing-argument)
             (_g228720_ '#!missing-argument))
      (cond ((##eq? _g228719_ '#!missing-argument)
             (__load-module-from-path__0 _g228716_ _g228717_ _g228718_))
            ((##eq? _g228720_ '#!missing-argument)
             (__load-module-from-path__1
              _g228716_
              _g228717_
              _g228718_
              _g228719_))
            (else
             (__load-module-from-path__%
              _g228716_
              _g228717_
              _g228718_
              _g228719_
              _g228720_)))))
  (define __reload-module!
    (lambda (_%modpath227733%_)
      (let ((_%modpath227742%_ _%modpath227733%_))
        (mutex-lock! __load-mx)
        (let ((_%$e227786%_
               (let* ((_%h227760%_ __modules)
                      (_%key227763%_ _%modpath227742%_)
                      (_%key227784%_
                       (let ((_%owner227776%_ _%h227760%_)
                             (_%candidate227778%_ _%key227763%_))
                         _%candidate227778%_)))
                 (##fast-call __hash-get _%h227760%_ _%key227784%_))))
          (if _%$e227786%_
              (let ((_%state227790%_ _%$e227786%_))
                (if (eq? _%state227790%_ 'builtin)
                    (let ()
                      (mutex-unlock! __load-mx)
                      (let ()
                        (declare (not safe))
                        (error '"cannot reload builtin module"
                               _%modpath227742%_)))
                    (if (eq? 'loading _%state227790%_)
                        (let ()
                          (mutex-unlock! __load-mx __load-cv)
                          (let ()
                            (declare (not safe))
                            (error '"module is still loading")))
                        (if (string? _%state227790%_)
                            (let ((_%latest-path227796%_
                                   (__find-library-module _%modpath227742%_)))
                              (if (or (equal? (path-extension _%state227790%_)
                                              '".scm")
                                      (not (equal? _%state227790%_
                                                   _%latest-path227796%_)))
                                  (begin
                                    (let* ((_%h227808%_ __modules)
                                           (_%key227811%_ _%modpath227742%_)
                                           (_%key227832%_
                                            (let ((_%owner227824%_ _%h227808%_)
                                                  (_%candidate227826%_
                                                   _%key227811%_))
                                              _%candidate227826%_)))
                                      (##fast-call
                                       __hash-remove!
                                       _%h227808%_
                                       _%key227832%_))
                                    (mutex-unlock! __load-mx)
                                    (let* ((_%modpath227834%_
                                            _%modpath227742%_)
                                           (_%modpath227841%_
                                            (let ((_%val227838%_
                                                   _%modpath227834%_))
                                              _%val227838%_)))
                                      (__load-module _%modpath227841%_)))
                                  (mutex-unlock! __load-mx)))
                            (if (and (pair? _%state227790%_)
                                     (eq? (##car _%state227790%_) 'error))
                                (let ()
                                  (let* ((_%h227854%_ __modules)
                                         (_%key227857%_ _%modpath227742%_)
                                         (_%key227878%_
                                          (let ((_%owner227870%_ _%h227854%_)
                                                (_%candidate227872%_
                                                 _%key227857%_))
                                            _%candidate227872%_)))
                                    (##fast-call
                                     __hash-remove!
                                     _%h227854%_
                                     _%key227878%_))
                                  (mutex-unlock! __load-mx)
                                  (let* ((_%modpath227880%_ _%modpath227742%_)
                                         (_%modpath227887%_
                                          (let ((_%val227884%_
                                                 _%modpath227880%_))
                                            _%val227884%_)))
                                    (__load-module _%modpath227887%_)))
                                (let ()
                                  (mutex-unlock! __load-mx)
                                  (let ()
                                    (declare (not safe))
                                    (error '"inernal error; unexpected loading state"
                                           _%state227790%_))))))))
              (let ()
                (mutex-unlock! __load-mx)
                (let* ((_%modpath227895%_ _%modpath227742%_)
                       (_%modpath227902%_
                        (let ((_%val227899%_ _%modpath227895%_))
                          _%val227899%_)))
                  (__load-module _%modpath227902%_))))))))
  (define reload-module!
    (lambda (_%modpath227709%_)
      (let ((_%modpath227721%_
             (let ((_%val227718%_ _%modpath227709%_))
               (if (string? _%val227718%_)
                   _%val227718%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/loader.ss\"@145.23-145.30"
                        'contract:
                        '(string? val)
                        'value:
                        _%val227718%_))
                     '#!void)))))
        (__reload-module! _%modpath227721%_))))
  (define __find-library-module
    (lambda (_%modpath227581%_)
      (letrec ((_%find-compiled-file227583%_
                (lambda (_%npath227676%_)
                  (let ((_%basepath227678%_
                         (##string-append _%npath227676%_ '".o")))
                    (let _%lp227680%_ ((_%n227682%_ '1)
                                       (_%current227683%_ '#f))
                      (let* ((_%n227695%_ _%n227682%_)
                             (_%next227707%_
                              (##string-append
                               _%basepath227678%_
                               (##number->string _%n227695%_))))
                        (if (##file-exists? _%next227707%_)
                            (let ((__tmp228721 (##fx+ _%n227695%_ '1)))
                              (declare (not safe))
                              (_%lp227680%_ __tmp228721 _%next227707%_))
                            _%current227683%_))))))
               (_%find-source-file227584%_
                (lambda (_%npath227672%_)
                  (let ((_%spath227674%_
                         (##string-append _%npath227672%_ '".scm")))
                    (if (##file-exists? _%spath227674%_)
                        _%spath227674%_
                        '#f)))))
        (let _%lp227586%_ ((_%rest227588%_ (load-path)))
          (let* ((_%$%rest227589227597%_ _%rest227588%_)
                 (_%$%else227591227605%_ (lambda () '#f))
                 (_%$%K227593227660%_
                  (lambda (_%rest227608%_ _%dir227609%_)
                    (let* ((_%npath227611%_
                            (path-expand
                             _%modpath227581%_
                             (path-expand _%dir227609%_)))
                           (_%native227613%_
                            (let ()
                              (declare (not safe))
                              (_%find-compiled-file227583%_ _%npath227611%_)))
                           (_%source227615%_
                            (let ()
                              (declare (not safe))
                              (_%find-source-file227584%_ _%npath227611%_))))
                      (if (and _%source227615%_
                               (or (not _%native227613%_)
                                   (let* ((_%file1227621%_ _%source227615%_)
                                          (_%file2227624%_ _%native227613%_)
                                          (_%file1227631%_
                                           (let ((_%val227628%_
                                                  _%file1227621%_))
                                             _%val227628%_))
                                          (_%file2227653%_
                                           (let ((_%val227650%_
                                                  _%file2227624%_))
                                             (if (string? _%val227650%_)
                                                 _%val227650%_
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (raise-contract-violation-error
                                                      '"contract violation"
                                                      'context:
                                                      'gerbil/runtime/loader
                                                      'contract:
                                                      '(string? val)
                                                      'value:
                                                      _%val227650%_))
                                                   '#!void)))))
                                     (##fast-call
                                      __file-newer?
                                      _%file1227631%_
                                      _%file2227653%_))))
                          (path-normalize _%source227615%_)
                          (if _%native227613%_
                              (path-normalize _%native227613%_)
                              (let ()
                                (declare (not safe))
                                (_%lp227586%_ _%rest227608%_))))))))
            (if (pair? _%$%rest227589227597%_)
                (let ((_%$%hd227594227663%_ (##car _%$%rest227589227597%_))
                      (_%$%tl227595227665%_ (##cdr _%$%rest227589227597%_)))
                  (let* ((_%dir227668%_ _%$%hd227594227663%_)
                         (_%rest227670%_ _%$%tl227595227665%_))
                    (declare (not safe))
                    (_%$%K227593227660%_ _%rest227670%_ _%dir227668%_)))
                (let () (declare (not safe)) (_%$%else227591227605%_))))))))
  (define list-modules
    (lambda ()
      (let ()
        (mutex-lock! __load-mx)
        (let ((_%result227578%_
               (let ((_%h227566%_ __modules))
                 (##fast-call __hash->list _%h227566%_))))
          (mutex-unlock! __load-mx)
          _%result227578%_))))
  (define __module-load-order
    (lambda (_%modpath227466%_)
      (let ((_%modpath227475%_ _%modpath227466%_))
        (mutex-lock! __load-mx)
        (let ((_%ord227555%_
               (if (eq? (let* ((_%h227493%_ __modules)
                               (_%key227496%_ _%modpath227475%_)
                               (_%key227517%_
                                (let ((_%owner227509%_ _%h227493%_)
                                      (_%candidate227511%_ _%key227496%_))
                                  _%candidate227511%_)))
                          (##fast-call __hash-get _%h227493%_ _%key227517%_))
                        'builtin)
                   '0
                   (let ((_%$e227551%_
                          (let* ((_%h227525%_ __load-order)
                                 (_%key227528%_ _%modpath227475%_)
                                 (_%key227549%_
                                  (let ((_%owner227541%_ _%h227525%_)
                                        (_%candidate227543%_ _%key227528%_))
                                    _%candidate227543%_)))
                            (##fast-call
                             __hash-get
                             _%h227525%_
                             _%key227549%_))))
                     (if _%$e227551%_ _%$e227551%_ '#f)))))
          (mutex-unlock! __load-mx)
          (if (exact-integer? _%ord227555%_)
              _%ord227555%_
              (begin
                (let ()
                  (declare (not safe))
                  (error '"unknown module load order"
                         'module:
                         _%modpath227475%_))
                '#!void))))))
  (define module-load-order
    (lambda (_%modpath227442%_)
      (let ((_%modpath227454%_
             (let ((_%val227451%_ _%modpath227442%_))
               (if (string? _%val227451%_)
                   _%val227451%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/loader.ss\"@210.26-210.33"
                        'contract:
                        '(string? val)
                        'value:
                        _%val227451%_))
                     '#!void)))))
        (__module-load-order _%modpath227454%_)))))
