(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil-version-string (lambda () '"v0.19-dev-96-g25deeb5cf"))
  (define gerbil-system-manifest
    (cons (cons '"Gerbil" (gerbil-version-string))
          (cons (cons '"Mighty Gerbils Gambit" (system-version-string)) '())))
  (define __build-manifest
    (let ((_%val187472%_ gerbil-system-manifest))
      (if (let ((__tmp187479
                 (lambda (_%val187477%_)
                   (and (pair? _%val187477%_)
                        (string? (##car _%val187477%_))
                        (string? (##cdr _%val187477%_))))))
            (##fast-call list-of?__1 __tmp187479 _%val187472%_))
          _%val187472%_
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
               _%val187472%_))
            '#!void))))
  (define build-manifest (lambda () __build-manifest))
  (define __build-manifest-set!
    (lambda (_%new-value187443%_)
      (let ((_%new-value187452%_ _%new-value187443%_))
        (set! __build-manifest _%new-value187452%_))))
  (define build-manifest-set!
    (lambda (_%new-value187414%_)
      (let ((_%new-value187431%_
             (let ((_%val187424%_ _%new-value187414%_))
               (if (let ((__tmp187480
                          (lambda (_%val187429%_)
                            (and (pair? _%val187429%_)
                                 (string? (##car _%val187429%_))
                                 (string? (##cdr _%val187429%_))))))
                     (##fast-call list-of?__1 __tmp187480 _%val187424%_))
                   _%val187424%_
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
                        _%val187424%_))
                     '#!void)))))
        (__build-manifest-set! _%new-value187431%_))))
  (define __display-build-manifest__%
    (lambda (_%manifest187329%_ _%port187330%_)
      (let* ((_%manifest187339%_ _%manifest187329%_)
             (_%port187344%_ _%port187330%_))
        (let ((_%p187358%_
               (lambda (_%$%g187353187355%_)
                 (display _%$%g187353187355%_ _%port187344%_)))
              (_%i187359%_ '0))
          (for-each
           (lambda (_%layer187361%_)
             (if (zero? _%i187359%_)
                 '#!void
                 (if (= _%i187359%_ '1)
                     (let () (declare (not safe)) (_%p187358%_ '" on "))
                     (let () (declare (not safe)) (_%p187358%_ '", "))))
             (let* ((_%$%layer187370187377%_ _%layer187361%_)
                    (_%$%E187372187381%_
                     (lambda ()
                       (error '"No clause matching"
                              _%$%layer187370187377%_
                              '([name . version]))
                       '#!void))
                    (_%$%K187373187387%_
                     (lambda (_%version187384%_ _%name187385%_)
                       (let ()
                         (declare (not safe))
                         (_%p187358%_ _%name187385%_))
                       (let () (declare (not safe)) (_%p187358%_ '" "))
                       (let ()
                         (declare (not safe))
                         (_%p187358%_ _%version187384%_)))))
               (let ((_%$%hd187374187390%_ (##car _%$%layer187370187377%_))
                     (_%$%tl187375187392%_ (##cdr _%$%layer187370187377%_)))
                 (let* ((_%name187395%_ _%$%hd187374187390%_)
                        (_%version187397%_ _%$%tl187375187392%_))
                   (declare (not safe))
                   (_%$%K187373187387%_ _%version187397%_ _%name187395%_))))
             (set! _%i187359%_ (+ _%i187359%_ '1)))
           _%manifest187339%_)))))
  (define __display-build-manifest__0
    (lambda ()
      (let* ((_%manifest187403%_ __build-manifest)
             (_%port187405%_ (current-output-port)))
        (__display-build-manifest__% _%manifest187403%_ _%port187405%_))))
  (define __display-build-manifest__1
    (lambda (_%manifest187407%_)
      (let ((_%port187409%_ (current-output-port)))
        (__display-build-manifest__% _%manifest187407%_ _%port187409%_))))
  (define __display-build-manifest
    (lambda (#!optional
             (_g187481_ '#!missing-argument)
             (_g187482_ '#!missing-argument))
      (cond ((##eq? _g187481_ '#!missing-argument)
             (__display-build-manifest__0))
            ((##eq? _g187482_ '#!missing-argument)
             (__display-build-manifest__1 _g187481_))
            (else (__display-build-manifest__% _g187481_ _g187482_)))))
  (define display-build-manifest__%
    (lambda (_%manifest187278%_ _%port187279%_)
      (let* ((_%manifest187295%_
              (let ((_%val187288%_ _%manifest187278%_))
                (if (let ((__tmp187483
                           (lambda (_%val187293%_)
                             (and (pair? _%val187293%_)
                                  (string? (##car _%val187293%_))
                                  (string? (##cdr _%val187293%_))))))
                      (##fast-call list-of?__1 __tmp187483 _%val187288%_))
                    _%val187288%_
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
                         _%val187288%_))
                      '#!void))))
             (_%port187303%_
              (let ((_%val187300%_ _%port187279%_))
                (if (port? _%val187300%_)
                    _%val187300%_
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
                         _%val187300%_))
                      '#!void)))))
        (__display-build-manifest__% _%manifest187295%_ _%port187303%_))))
  (define display-build-manifest__0
    (lambda ()
      (let* ((_%manifest187317%_ __build-manifest)
             (_%port187319%_ (current-output-port)))
        (display-build-manifest__% _%manifest187317%_ _%port187319%_))))
  (define display-build-manifest__1
    (lambda (_%manifest187321%_)
      (let ((_%port187323%_ (current-output-port)))
        (display-build-manifest__% _%manifest187321%_ _%port187323%_))))
  (define display-build-manifest
    (lambda (#!optional
             (_g187484_ '#!missing-argument)
             (_g187485_ '#!missing-argument))
      (cond ((##eq? _g187484_ '#!missing-argument) (display-build-manifest__0))
            ((##eq? _g187485_ '#!missing-argument)
             (display-build-manifest__1 _g187484_))
            (else (display-build-manifest__% _g187484_ _g187485_)))))
  (define build-manifest/layer
    (lambda (_%layer187272%_)
      (let ((_%l187275%_ (assoc _%layer187272%_ __build-manifest)))
        (if _%l187275%_ (cons _%l187275%_ '()) '()))))
  (define build-manifest/head (lambda () (cons (car __build-manifest) '())))
  (define __build-manifest-string__%
    (lambda (_%manifest187213%_)
      (call-with-output-string
       '()
       (lambda (_%p187231%_)
         (let* ((_%manifest187233%_ _%manifest187213%_)
                (_%port187236%_ _%p187231%_)
                (_%manifest187247%_
                 (let ((_%val187240%_ _%manifest187233%_))
                   (if (let ((__tmp187486
                              (lambda (_%val187245%_)
                                (and (pair? _%val187245%_)
                                     (string? (##car _%val187245%_))
                                     (string? (##cdr _%val187245%_))))))
                         (##fast-call list-of?__1 __tmp187486 _%val187240%_))
                       _%val187240%_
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
                            _%val187240%_))
                         '#!void))))
                (_%port187258%_
                 (let ((_%val187255%_ _%port187236%_))
                   (if (port? _%val187255%_)
                       _%val187255%_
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
                            _%val187255%_))
                         '#!void)))))
           (__display-build-manifest__% _%manifest187247%_ _%port187258%_))))))
  (define __build-manifest-string__0
    (lambda ()
      (let ((_%manifest187266%_ __build-manifest))
        (__build-manifest-string__% _%manifest187266%_))))
  (define __build-manifest-string
    (lambda (#!optional (_g187487_ '#!missing-argument))
      (cond ((##eq? _g187487_ '#!missing-argument)
             (__build-manifest-string__0))
            (else (__build-manifest-string__% _g187487_)))))
  (define build-manifest-string__%
    (lambda (_%manifest187186%_)
      (__build-manifest-string__% _%manifest187186%_)))
  (define build-manifest-string__0
    (lambda ()
      (let ((_%manifest187208%_ __build-manifest))
        (__build-manifest-string__% _%manifest187208%_))))
  (define build-manifest-string
    (lambda (#!optional (_g187488_ '#!missing-argument))
      (cond ((##eq? _g187488_ '#!missing-argument) (build-manifest-string__0))
            (else (__build-manifest-string__% _g187488_)))))
  (define gerbil-system-version-string
    (lambda ()
      (let ((_%manifest187180%_ gerbil-system-manifest))
        (__build-manifest-string__% _%manifest187180%_))))
  (define __gerbil-greeting
    (let ((_%val187175%_ (gerbil-system-version-string))) _%val187175%_))
  (define gerbil-greeting (lambda () __gerbil-greeting))
  (define __gerbil-greeting-set!
    (lambda (_%new-value187150%_)
      (let ((_%new-value187159%_ _%new-value187150%_))
        (set! __gerbil-greeting
              (let ((_%val187171%_ _%new-value187159%_)) _%val187171%_)))))
  (define gerbil-greeting-set!
    (lambda (_%new-value187125%_)
      (let ((_%new-value187138%_
             (let ((_%val187135%_ _%new-value187125%_))
               (if (string? _%val187135%_)
                   _%val187135%_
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
                        _%val187135%_))
                     '#!void)))))
        (__gerbil-greeting-set! _%new-value187138%_))))
  (define gerbil-system (lambda () 'gerbil-gambit))
  (define gerbil-home
    (lambda ()
      (let ((_%$e187121%_ (##getenv '"GERBIL_HOME" '#f)))
        (if _%$e187121%_ _%$e187121%_ (path-expand '"~~")))))
  (define gerbil-path
    (lambda ()
      (let ((_%$e187117%_ (##getenv '"GERBIL_PATH" '#f)))
        (if _%$e187117%_ _%$e187117%_ (path-expand '"~/.gerbil")))))
  (define __smp?
    (let ((__tmp187489
           (lambda ()
             (if (member '"--enable-smp"
                         (let* ((_%str187092%_ (configure-command-string))
                                (_%char187095%_ '#\')
                                (_%str187102%_
                                 (let ((_%val187099%_ _%str187092%_))
                                   _%val187099%_))
                                (_%char187112%_
                                 (let ((_%val187109%_ _%char187095%_))
                                   _%val187109%_)))
                           (##fast-call
                            __string-split
                            _%str187102%_
                            _%char187112%_)))
                 '#t
                 '#f))))
      (##fast-call make-atomic-promise __tmp187489)))
  (define gerbil-runtime-smp? (lambda () (force __smp?)))
  (define __DEBUG (##getenv '"GERBIL_DEBUG" '#f)))
