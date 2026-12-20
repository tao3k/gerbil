(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil-version-string (lambda () '"v0.19-dev-545-gf6408e615"))
  (define gerbil-system-manifest
    (cons (cons '"Gerbil" (gerbil-version-string))
          (cons (cons '"Mighty Gerbils Gambit" (system-version-string)) '())))
  (define __build-manifest
    (let ((_%val187229%_ gerbil-system-manifest))
      (if (let ((__tmp187236
                 (lambda (_%val187234%_)
                   (and (pair? _%val187234%_)
                        (string? (##car _%val187234%_))
                        (string? (##cdr _%val187234%_))))))
            (##fast-call list-of?__1 __tmp187236 _%val187229%_))
          _%val187229%_
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/system.ss\"@16.29-16.51"
               'contract:
               '((lambda (val)
                   (and (true val)
                        (list-of?
                         (lambda (val)
                           (and (pair? val)
                                (pair-fields? string? string? val)))
                         val)))
                 val)
               'value:
               _%val187229%_))
            '#!void))))
  (define build-manifest (lambda () __build-manifest))
  (define __build-manifest-set!
    (lambda (_%new-value187200%_)
      (let ((_%new-value187209%_ _%new-value187200%_))
        (set! __build-manifest _%new-value187209%_))))
  (define build-manifest-set!
    (lambda (_%new-value187171%_)
      (let ((_%new-value187188%_
             (let ((_%val187181%_ _%new-value187171%_))
               (if (let ((__tmp187237
                          (lambda (_%val187186%_)
                            (and (pair? _%val187186%_)
                                 (string? (##car _%val187186%_))
                                 (string? (##cdr _%val187186%_))))))
                     (##fast-call list-of?__1 __tmp187237 _%val187181%_))
                   _%val187181%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/runtime/system
                        'contract:
                        '((lambda (val)
                            (and (true val)
                                 (list-of?
                                  (lambda (val)
                                    (and (pair? val)
                                         (pair-fields? string? string? val)))
                                  val)))
                          val)
                        'value:
                        _%val187181%_))
                     '#!void)))))
        (__build-manifest-set! _%new-value187188%_))))
  (define __display-build-manifest__%
    (lambda (_%manifest187086%_ _%port187087%_)
      (let* ((_%manifest187096%_ _%manifest187086%_)
             (_%port187101%_ _%port187087%_))
        (let ((_%p187115%_
               (lambda (_%$%g187110187112%_)
                 (display _%$%g187110187112%_ _%port187101%_)))
              (_%i187116%_ '0))
          (for-each
           (lambda (_%layer187118%_)
             (if (zero? _%i187116%_)
                 '#!void
                 (if (= _%i187116%_ '1)
                     (let () (declare (not safe)) (_%p187115%_ '" on "))
                     (let () (declare (not safe)) (_%p187115%_ '", "))))
             (let* ((_%$%layer187127187134%_ _%layer187118%_)
                    (_%$%E187129187138%_
                     (lambda ()
                       (error '"No clause matching"
                              _%$%layer187127187134%_
                              '([name . version]))
                       '#!void))
                    (_%$%K187130187144%_
                     (lambda (_%version187141%_ _%name187142%_)
                       (let ()
                         (declare (not safe))
                         (_%p187115%_ _%name187142%_))
                       (let () (declare (not safe)) (_%p187115%_ '" "))
                       (let ()
                         (declare (not safe))
                         (_%p187115%_ _%version187141%_)))))
               (let ((_%$%hd187131187147%_ (##car _%$%layer187127187134%_))
                     (_%$%tl187132187149%_ (##cdr _%$%layer187127187134%_)))
                 (let* ((_%name187152%_ _%$%hd187131187147%_)
                        (_%version187154%_ _%$%tl187132187149%_))
                   (declare (not safe))
                   (_%$%K187130187144%_ _%version187154%_ _%name187152%_))))
             (set! _%i187116%_ (+ _%i187116%_ '1)))
           _%manifest187096%_)))))
  (define __display-build-manifest__0
    (lambda ()
      (let* ((_%manifest187160%_ __build-manifest)
             (_%port187162%_ (current-output-port)))
        (__display-build-manifest__% _%manifest187160%_ _%port187162%_))))
  (define __display-build-manifest__1
    (lambda (_%manifest187164%_)
      (let ((_%port187166%_ (current-output-port)))
        (__display-build-manifest__% _%manifest187164%_ _%port187166%_))))
  (define __display-build-manifest
    (lambda (#!optional
             (_g187238_ '#!missing-argument)
             (_g187239_ '#!missing-argument))
      (cond ((##eq? _g187238_ '#!missing-argument)
             (__display-build-manifest__0))
            ((##eq? _g187239_ '#!missing-argument)
             (__display-build-manifest__1 _g187238_))
            (else (__display-build-manifest__% _g187238_ _g187239_)))))
  (define display-build-manifest__%
    (lambda (_%manifest187035%_ _%port187036%_)
      (let* ((_%manifest187052%_
              (let ((_%val187045%_ _%manifest187035%_))
                (if (let ((__tmp187240
                           (lambda (_%val187050%_)
                             (and (pair? _%val187050%_)
                                  (string? (##car _%val187050%_))
                                  (string? (##cdr _%val187050%_))))))
                      (##fast-call list-of?__1 __tmp187240 _%val187045%_))
                    _%val187045%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/system.ss\"@19.31-19.39"
                         'contract:
                         '((lambda (val)
                             (and (true val)
                                  (list-of?
                                   (lambda (val)
                                     (and (pair? val)
                                          (pair-fields? string? string? val)))
                                   val)))
                           val)
                         'value:
                         _%val187045%_))
                      '#!void))))
             (_%port187060%_
              (let ((_%val187057%_ _%port187036%_))
                (if (port? _%val187057%_)
                    _%val187057%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/system.ss\"@20.31-20.35"
                         'contract:
                         '(port? val)
                         'value:
                         _%val187057%_))
                      '#!void)))))
        (__display-build-manifest__% _%manifest187052%_ _%port187060%_))))
  (define display-build-manifest__0
    (lambda ()
      (let* ((_%manifest187074%_ __build-manifest)
             (_%port187076%_ (current-output-port)))
        (display-build-manifest__% _%manifest187074%_ _%port187076%_))))
  (define display-build-manifest__1
    (lambda (_%manifest187078%_)
      (let ((_%port187080%_ (current-output-port)))
        (display-build-manifest__% _%manifest187078%_ _%port187080%_))))
  (define display-build-manifest
    (lambda (#!optional
             (_g187241_ '#!missing-argument)
             (_g187242_ '#!missing-argument))
      (cond ((##eq? _g187241_ '#!missing-argument) (display-build-manifest__0))
            ((##eq? _g187242_ '#!missing-argument)
             (display-build-manifest__1 _g187241_))
            (else (display-build-manifest__% _g187241_ _g187242_)))))
  (define build-manifest/layer
    (lambda (_%layer187029%_)
      (let ((_%l187032%_ (assoc _%layer187029%_ __build-manifest)))
        (if _%l187032%_ (cons _%l187032%_ '()) '()))))
  (define build-manifest/head (lambda () (cons (car __build-manifest) '())))
  (define __build-manifest-string__%
    (lambda (_%manifest186970%_)
      (call-with-output-string
       '()
       (lambda (_%p186988%_)
         (let* ((_%manifest186990%_ _%manifest186970%_)
                (_%port186993%_ _%p186988%_)
                (_%manifest187004%_
                 (let ((_%val186997%_ _%manifest186990%_))
                   (if (let ((__tmp187243
                              (lambda (_%val187002%_)
                                (and (pair? _%val187002%_)
                                     (string? (##car _%val187002%_))
                                     (string? (##cdr _%val187002%_))))))
                         (##fast-call list-of?__1 __tmp187243 _%val186997%_))
                       _%val186997%_
                       (begin
                         (let ()
                           (declare (not safe))
                           (raise-contract-violation-error
                            '"contract violation"
                            'context:
                            'gerbil/runtime/system
                            'contract:
                            '((lambda (val)
                                (and (true val)
                                     (list-of?
                                      (lambda (val)
                                        (and (pair? val)
                                             (pair-fields?
                                              string?
                                              string?
                                              val)))
                                      val)))
                              val)
                            'value:
                            _%val186997%_))
                         '#!void))))
                (_%port187015%_
                 (let ((_%val187012%_ _%port186993%_))
                   (if (port? _%val187012%_)
                       _%val187012%_
                       (begin
                         (let ()
                           (declare (not safe))
                           (raise-contract-violation-error
                            '"contract violation"
                            'context:
                            'gerbil/runtime/system
                            'contract:
                            '(port? val)
                            'value:
                            _%val187012%_))
                         '#!void)))))
           (__display-build-manifest__% _%manifest187004%_ _%port187015%_))))))
  (define __build-manifest-string__0
    (lambda ()
      (let ((_%manifest187023%_ __build-manifest))
        (__build-manifest-string__% _%manifest187023%_))))
  (define __build-manifest-string
    (lambda (#!optional (_g187244_ '#!missing-argument))
      (cond ((##eq? _g187244_ '#!missing-argument)
             (__build-manifest-string__0))
            (else (__build-manifest-string__% _g187244_)))))
  (define build-manifest-string__%
    (lambda (_%manifest186943%_)
      (__build-manifest-string__% _%manifest186943%_)))
  (define build-manifest-string__0
    (lambda ()
      (let ((_%manifest186965%_ __build-manifest))
        (__build-manifest-string__% _%manifest186965%_))))
  (define build-manifest-string
    (lambda (#!optional (_g187245_ '#!missing-argument))
      (cond ((##eq? _g187245_ '#!missing-argument) (build-manifest-string__0))
            (else (__build-manifest-string__% _g187245_)))))
  (define gerbil-system-version-string
    (lambda ()
      (let ((_%manifest186937%_ gerbil-system-manifest))
        (__build-manifest-string__% _%manifest186937%_))))
  (define __gerbil-greeting
    (let ((_%val186932%_ (gerbil-system-version-string))) _%val186932%_))
  (define gerbil-greeting (lambda () __gerbil-greeting))
  (define __gerbil-greeting-set!
    (lambda (_%new-value186907%_)
      (let ((_%new-value186916%_ _%new-value186907%_))
        (set! __gerbil-greeting
              (let ((_%val186928%_ _%new-value186916%_)) _%val186928%_)))))
  (define gerbil-greeting-set!
    (lambda (_%new-value186882%_)
      (let ((_%new-value186895%_
             (let ((_%val186892%_ _%new-value186882%_))
               (if (string? _%val186892%_)
                   _%val186892%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/runtime/system
                        'contract:
                        '(string? val)
                        'value:
                        _%val186892%_))
                     '#!void)))))
        (__gerbil-greeting-set! _%new-value186895%_))))
  (define gerbil-system (lambda () 'gerbil-gambit))
  (define gerbil-home
    (lambda ()
      (let ((_%$e186878%_ (##getenv '"GERBIL_HOME" '#f)))
        (if _%$e186878%_ _%$e186878%_ (path-expand '"~~")))))
  (define gerbil-path
    (lambda ()
      (let ((_%$e186874%_ (##getenv '"GERBIL_PATH" '#f)))
        (if _%$e186874%_ _%$e186874%_ (path-expand '"~/.gerbil")))))
  (define __smp?
    (let ((__tmp187246
           (lambda ()
             (if (member '"--enable-smp"
                         (let* ((_%str186849%_ (configure-command-string))
                                (_%char186852%_ '#\')
                                (_%str186859%_
                                 (let ((_%val186856%_ _%str186849%_))
                                   _%val186856%_))
                                (_%char186869%_
                                 (let ((_%val186866%_ _%char186852%_))
                                   _%val186866%_)))
                           (##fast-call
                            __string-split
                            _%str186859%_
                            _%char186869%_)))
                 '#t
                 '#f))))
      (##fast-call make-atomic-promise __tmp187246)))
  (define gerbil-runtime-smp? (lambda () (force __smp?)))
  (define __DEBUG (##getenv '"GERBIL_DEBUG" '#f)))
