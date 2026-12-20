(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#default-gerbil-gsc
    (path-expand '"gsc" (path-expand '"bin" (path-expand '"~~"))))
  (define gxc#default-gerbil-gcc '"gcc")
  (define gxc#default-gerbil-ar '"ar")
  (define gxc#+driver-mutex+ (make-mutex 'compiler/driver))
  (define gxc#compile-timestamp
    (lambda () (inexact->exact (floor (##time->seconds (current-time))))))
  (define gxc#compile-timestamp-nanos
    (lambda () (##time->seconds (current-time))))
  (define gxc#scheme-file-settings
    '(permissions: 420 char-encoding: UTF-8 eol-encoding: lf))
  (define gxc#current-compile-output-collector (make-parameter '#f))
  (define gxc#current-compile-native-job-collector (make-parameter '#f))
  (define gxc#collect-compile-output!
    (lambda (_%path466211%_)
      (if (let () (declare (not safe)) (gxc#current-compile-output-collector))
          ((let () (declare (not safe)) (gxc#current-compile-output-collector))
           _%path466211%_)
          '#!void)))
  (define gxc#with-output-to-scheme-file
    (lambda (_%path466208%_ _%fun466209%_)
      (with-output-to-file
       (cons 'path: (cons _%path466208%_ gxc#scheme-file-settings))
       _%fun466209%_)
      (gxc#collect-compile-output! _%path466208%_)))
  (define gxc#ModuleDependencies::t
    (let ((__tmp466380 (list))
          (__tmp466379
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#ModuleDependencies::t
       'ModuleDependencies
       __tmp466380
       '(id imports)
       __tmp466379
       '#f)))
  (define gxc#ModuleDependencies?
    (let () (##fast-call __make-class-predicate gxc#ModuleDependencies::t)))
  (define gxc#make-ModuleDependencies
    (lambda _%$args466205%_
      (##apply make-instance gxc#ModuleDependencies::t _%$args466205%_)))
  (define gxc#ModuleDependencies-id
    (let ()
      (##fast-call __make-class-slot-accessor gxc#ModuleDependencies::t 'id)))
  (define gxc#ModuleDependencies-imports
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#ModuleDependencies::t
       'imports)))
  (define gxc#ModuleDependencies-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#ModuleDependencies::t 'id)))
  (define gxc#ModuleDependencies-imports-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#ModuleDependencies::t
       'imports)))
  (define gxc#&ModuleDependencies-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#ModuleDependencies::t
       'id)))
  (define gxc#&ModuleDependencies-imports
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#ModuleDependencies::t
       'imports)))
  (define gxc#&ModuleDependencies-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#ModuleDependencies::t
       'id)))
  (define gxc#&ModuleDependencies-imports-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#ModuleDependencies::t
       'imports)))
  (define gxc#__module-file-id
    (lambda (_%id466176%_)
      (let* ((_%id466185%_ _%id466176%_)
             (_%name466197%_ (##symbol->string _%id466185%_))
             (_%$e466199%_
              (let () (##fast-call string-index__0 _%name466197%_ '#\~))))
        (if _%$e466199%_
            (let* ((_%ix466202%_ _%$e466199%_)
                   (__tmp466381 (substring _%name466197%_ '0 _%ix466202%_)))
              (##fast-call make-symbol__0 __tmp466381))
            _%id466185%_))))
  (define gxc#module-file-id
    (lambda (_%id466152%_)
      (let ((_%id466164%_
             (let ((_%val466161%_ _%id466152%_))
               (if (symbol? _%val466161%_)
                   _%val466161%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@57.23-57.25"
                        'contract:
                        '(symbol? val)
                        'value:
                        _%val466161%_))
                     '#!void)))))
        (gxc#__module-file-id _%id466164%_))))
  (define gxc#dependency-source-contents
    (let () (declare (not safe)) (make-hash-table-eq 'weak-keys: '#t)))
  (define gxc#for-each-module-dependency
    (lambda (_%ctx466008%_ _%proc466009%_)
      (let ((_%id466025%_
             (let* ((_%id466011%_
                     (##structure-ref
                      _%ctx466008%_
                      '1
                      gx#expander-context::t
                      '#f))
                    (_%id466018%_
                     (let ((_%val466015%_ _%id466011%_))
                       (if (symbol? _%val466015%_)
                           _%val466015%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (raise-contract-violation-error
                                '"contract violation"
                                'context:
                                'gerbil/compiler/driver
                                'contract:
                                '(symbol? val)
                                'value:
                                _%val466015%_))
                             '#!void)))))
               (gxc#__module-file-id _%id466018%_)))
            (_%seen466027%_
             (let () (declare (not safe)) (make-hash-table-eq))))
        (letrec ((_%visit-module466029%_
                  (lambda (_%mod466068%_)
                    (if (let* ((_%h466076%_ _%seen466027%_)
                               (_%key466079%_ _%mod466068%_)
                               (_%key466100%_
                                (let ((_%owner466092%_ _%h466076%_)
                                      (_%candidate466094%_ _%key466079%_))
                                  _%candidate466094%_)))
                          (##fast-call __hash-get _%h466076%_ _%key466100%_))
                        '#!void
                        (begin
                          (let* ((_%h466107%_ _%seen466027%_)
                                 (_%key466110%_ _%mod466068%_)
                                 (_%value466113%_ '#t)
                                 (_%key466135%_
                                  (let ((_%owner466127%_ _%h466107%_)
                                        (_%candidate466129%_ _%key466110%_))
                                    _%candidate466129%_))
                                 (_%value466145%_
                                  (let ((_%owner466137%_ _%h466107%_)
                                        (_%candidate466139%_ _%value466113%_))
                                    _%candidate466139%_)))
                            (##fast-call
                             __hash-put!
                             _%h466107%_
                             _%key466135%_
                             _%value466145%_))
                          (let ((_%$%prelude466146466148%_
                                 (let ()
                                   (##fast-call
                                    gx#core-context-prelude__%
                                    _%mod466068%_))))
                            (if _%$%prelude466146466148%_
                                (let ((_%prelude466150%_
                                       _%$%prelude466146466148%_))
                                  (declare (not safe))
                                  (_%visit466030%_ _%prelude466150%_))
                                '#f))
                          (for-each
                           _%visit466030%_
                           (##structure-ref
                            _%mod466068%_
                            '8
                            gx#module-context::t
                            '#f))
                          (for-each
                           _%visit-module466029%_
                           (##structure-ref
                            _%mod466068%_
                            '12
                            gx#module-context::t
                            '#f))))))
                 (_%visit466030%_
                  (lambda (_%in466032%_)
                    (if (or (##structure-instance-of?
                             _%in466032%_
                             'gx#module-context::t)
                            (##structure-instance-of?
                             _%in466032%_
                             'gx#prelude-context::t))
                        (let ((_%$%dependency466037466039%_
                               (##structure-ref
                                _%in466032%_
                                '1
                                gx#expander-context::t
                                '#f)))
                          (if _%$%dependency466037466039%_
                              (let* ((_%dependency466041%_
                                      _%$%dependency466037466039%_)
                                     (_%owner466061%_
                                      (let* ((_%id466043%_
                                              _%dependency466041%_)
                                             (_%id466050%_
                                              (let ((_%val466047%_
                                                     _%id466043%_))
                                                (if (symbol? _%val466047%_)
                                                    _%val466047%_
                                                    (begin
                                                      (let ()
                                                        (declare (not safe))
                                                        (raise-contract-violation-error
                                                         '"contract violation"
                                                         'context:
                                                         'gerbil/compiler/driver
                                                         'contract:
                                                         '(symbol? val)
                                                         'value:
                                                         _%val466047%_))
                                                      '#!void)))))
                                        (gxc#__module-file-id _%id466050%_))))
                                (if (eq? _%owner466061%_ _%id466025%_)
                                    (if (##structure-instance-of?
                                         _%in466032%_
                                         'gx#module-context::t)
                                        (let ()
                                          (declare (not safe))
                                          (_%visit-module466029%_
                                           _%in466032%_))
                                        '#!void)
                                    (_%proc466009%_
                                     _%owner466061%_
                                     _%in466032%_)))
                              '#f))
                        (if (##structure-direct-instance-of?
                             _%in466032%_
                             'gx#module-import::t)
                            (let ((__tmp466382
                                   (##unchecked-structure-ref
                                    _%in466032%_
                                    '1
                                    '#f
                                    '#f)))
                              (declare (not safe))
                              (_%visit466030%_ __tmp466382))
                            (if (##structure-direct-instance-of?
                                 _%in466032%_
                                 'gx#module-export::t)
                                (let ((__tmp466383
                                       (##unchecked-structure-ref
                                        _%in466032%_
                                        '1
                                        '#f
                                        '#f)))
                                  (declare (not safe))
                                  (_%visit466030%_ __tmp466383))
                                (if (##structure-direct-instance-of?
                                     _%in466032%_
                                     'gx#import-set::t)
                                    (let ((__tmp466384
                                           (##unchecked-structure-ref
                                            _%in466032%_
                                            '1
                                            '#f
                                            '#f)))
                                      (declare (not safe))
                                      (_%visit466030%_ __tmp466384))
                                    (let ()
                                      (declare (not safe))
                                      (gxc#raise-compile-error
                                       '"unexpected module import"
                                       _%in466032%_)))))))))
          (let ()
            (declare (not safe))
            (_%visit-module466029%_ _%ctx466008%_))))))
  (define gxc#__module-source-file?
    (lambda (_%path465982%_)
      (let* ((_%path465991%_ _%path465982%_)
             (_%ext466003%_ (path-extension _%path465991%_))
             (_%$e466005%_ (equal? _%ext466003%_ '".ss")))
        (if _%$e466005%_ _%$e466005%_ (equal? _%ext466003%_ '".sld")))))
  (define gxc#module-source-file?
    (lambda (_%path465958%_)
      (let ((_%path465970%_
             (let ((_%val465967%_ _%path465958%_))
               (if (string? _%val465967%_)
                   _%val465967%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@94.28-94.32"
                        'contract:
                        '(string? val)
                        'value:
                        _%val465967%_))
                     '#!void)))))
        (gxc#__module-source-file? _%path465970%_))))
  (define gxc#__module-source-changed?
    (lambda (_%ctx465843%_ _%file465844%_)
      (let* ((_%file465853%_ _%file465844%_)
             (_%text465869%_
              (if (##file-exists? _%file465853%_)
                  (let ((__tmp466385
                         (lambda (_%$%g465864465866%_)
                           (read-line _%$%g465864465866%_ '#f))))
                    (##fast-call
                     gx#call-with-input-source-file
                     _%file465853%_
                     __tmp466385))
                  '#f)))
        (if _%text465869%_
            (let ((_%$e465905%_
                   (let* ((_%h465879%_ gxc#dependency-source-contents)
                          (_%key465882%_ _%ctx465843%_)
                          (_%key465903%_
                           (let ((_%owner465895%_ _%h465879%_)
                                 (_%candidate465897%_ _%key465882%_))
                             _%candidate465897%_)))
                     (##fast-call __hash-get _%h465879%_ _%key465903%_))))
              (if _%$e465905%_
                  (let ((_%old465908%_ _%$e465905%_))
                    (not (equal? _%old465908%_ _%text465869%_)))
                  (let ()
                    (let* ((_%h465918%_ gxc#dependency-source-contents)
                           (_%key465921%_ _%ctx465843%_)
                           (_%value465924%_ _%text465869%_)
                           (_%key465946%_
                            (let ((_%owner465938%_ _%h465918%_)
                                  (_%candidate465940%_ _%key465921%_))
                              _%candidate465940%_))
                           (_%value465956%_
                            (let ((_%owner465948%_ _%h465918%_)
                                  (_%candidate465950%_ _%value465924%_))
                              _%candidate465950%_)))
                      (##fast-call
                       __hash-put!
                       _%h465918%_
                       _%key465946%_
                       _%value465956%_))
                    '#f)))
            '#t))))
  (define gxc#module-source-changed?
    (lambda (_%ctx465818%_ _%file465819%_)
      (let ((_%file465831%_
             (let ((_%val465828%_ _%file465819%_))
               (if (string? _%val465828%_)
                   _%val465828%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@101.35-101.39"
                        'contract:
                        '(string? val)
                        'value:
                        _%val465828%_))
                     '#!void)))))
        (gxc#__module-source-changed? _%ctx465818%_ _%file465831%_))))
  (define gxc#__module-stale-source
    (lambda (_%ctx465564%_
             _%path465565%_
             _%checked465566%_
             _%import-source465567%_)
      (let ((_%val465802%_
             (let ((_%path465576%_ _%path465565%_))
               (letrec ((_%visit465588%_
                         (lambda (_%ctx465590%_)
                           (if (let* ((_%h465600%_ _%checked465566%_)
                                      (_%key465603%_ _%ctx465590%_))
                                 (if (##structure-instance-of?
                                      _%h465600%_
                                      'Table::template::t)
                                     (let ((_%key465624%_
                                            (let ((_%owner465616%_ _%h465600%_)
                                                  (_%candidate465618%_
                                                   _%key465603%_))
                                              ((let* ((_%obj465621%_
                                                       _%owner465616%_)
                                                      (__method466365
                                                       (let ()
                                                         (##fast-call
                                                          method-ref
                                                          _%obj465621%_
                                                          '|[:0:]#Table::check-argument-0|))))
                                                 (if __method466365
                                                     (let ()
                                                       (declare (not safe))
                                                       (__method466365
                                                        _%obj465621%_))
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (error '"Missing method"
                                                                _%obj465621%_
                                                                '|[:0:]#Table::check-argument-0|))
                                                       '#!void)))
                                               _%candidate465618%_))))
                                       (##fast-call
                                        __hash-key?
                                        _%h465600%_
                                        _%key465624%_))
                                     (begin
                                       (let ()
                                         (declare (not safe))
                                         (raise-contract-violation-error
                                          '"contract violation"
                                          'context:
                                          'gerbil/compiler/driver
                                          'contract:
                                          '(Table::template? h)
                                          'value:
                                          _%h465600%_))
                                       '#!void)))
                               (let* ((_%h465633%_ _%checked465566%_)
                                      (_%key465636%_ _%ctx465590%_))
                                 (if (##structure-instance-of?
                                      _%h465633%_
                                      'Table::template::t)
                                     (let ((_%key465657%_
                                            (let ((_%owner465649%_ _%h465633%_)
                                                  (_%candidate465651%_
                                                   _%key465636%_))
                                              ((let* ((_%obj465654%_
                                                       _%owner465649%_)
                                                      (__method466370
                                                       (let ()
                                                         (##fast-call
                                                          method-ref
                                                          _%obj465654%_
                                                          '|[:0:]#Table::check-argument-0|))))
                                                 (if __method466370
                                                     (let ()
                                                       (declare (not safe))
                                                       (__method466370
                                                        _%obj465654%_))
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (error '"Missing method"
                                                                _%obj465654%_
                                                                '|[:0:]#Table::check-argument-0|))
                                                       '#!void)))
                                               _%candidate465651%_))))
                                       (##fast-call
                                        __hash-ref__case0
                                        _%h465633%_
                                        _%key465657%_))
                                     (begin
                                       (let ()
                                         (declare (not safe))
                                         (raise-contract-violation-error
                                          '"contract violation"
                                          'context:
                                          'gerbil/compiler/driver
                                          'contract:
                                          '(Table::template? h)
                                          'value:
                                          _%h465633%_))
                                       '#!void)))
                               (let ((_%file465659%_
                                      (if (##structure-instance-of?
                                           _%ctx465590%_
                                           'gx#prelude-context::t)
                                          (##unchecked-structure-ref
                                           _%ctx465590%_
                                           '6
                                           '#f
                                           '#f)
                                          (let ()
                                            (##fast-call
                                             gx#module-source-path
                                             _%ctx465590%_)))))
                                 (let* ((_%h465667%_ _%checked465566%_)
                                        (_%key465670%_ _%ctx465590%_)
                                        (_%value465673%_ '#f))
                                   (if (##structure-instance-of?
                                        _%h465667%_
                                        'Table::template::t)
                                       (let* ((_%key465695%_
                                               (let ((_%owner465687%_
                                                      _%h465667%_)
                                                     (_%candidate465689%_
                                                      _%key465670%_))
                                                 ((let* ((_%obj465692%_
                                                          _%owner465687%_)
                                                         (__method466366
                                                          (let ()
                                                            (##fast-call
                                                             method-ref
                                                             _%obj465692%_
                                                             '|[:0:]#Table::check-argument-0|))))
                                                    (if __method466366
                                                        (let ()
                                                          (declare (not safe))
                                                          (__method466366
                                                           _%obj465692%_))
                                                        (begin
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (error '"Missing method"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%obj465692%_
                           '|[:0:]#Table::check-argument-0|))
                  '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%candidate465689%_)))
                                              (_%value465705%_
                                               (let ((_%owner465697%_
                                                      _%h465667%_)
                                                     (_%candidate465699%_
                                                      _%value465673%_))
                                                 ((let* ((_%obj465702%_
                                                          _%owner465697%_)
                                                         (__method466367
                                                          (let ()
                                                            (##fast-call
                                                             method-ref
                                                             _%obj465702%_
                                                             '|[:0:]#Table::check-argument-1|))))
                                                    (if __method466367
                                                        (let ()
                                                          (declare (not safe))
                                                          (__method466367
                                                           _%obj465702%_))
                                                        (begin
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (error '"Missing method"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%obj465702%_
                           '|[:0:]#Table::check-argument-1|))
                  '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%candidate465699%_))))
                                         (##fast-call
                                          __hash-put!
                                          _%h465667%_
                                          _%key465695%_
                                          _%value465705%_))
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (raise-contract-violation-error
                                            '"contract violation"
                                            'context:
                                            'gerbil/compiler/driver
                                            'contract:
                                            '(Table::template? h)
                                            'value:
                                            _%h465667%_))
                                         '#!void)))
                                 (if (string? _%file465659%_)
                                     (if (or (equal? _%file465659%_
                                                     _%path465576%_)
                                             (let* ((_%path465710%_
                                                     _%file465659%_)
                                                    (_%path465717%_
                                                     (let ((_%val465714%_
                                                            _%path465710%_))
                                                       _%val465714%_)))
                                               (gxc#__module-source-file?
                                                _%path465717%_)))
                                         (let ((_%changed465754%_
                                                (if (let* ((_%ctx465724%_
                                                            _%ctx465590%_)
                                                           (_%file465727%_
                                                            _%file465659%_)
                                                           (_%file465734%_
                                                            (let ((_%val465731%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%file465727%_))
                      _%val465731%_)))
              (gxc#__module-source-changed? _%ctx465724%_ _%file465734%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%file465659%_
                                                    (if (##structure-instance-of?
                                                         _%ctx465590%_
                                                         'gx#prelude-context::t)
                                                        (let ((__tmp466386
                                                               (_%import-source465567%_
                                                                _%file465659%_
                                                                '#f)))
                                                          (declare (not safe))
                                                          (_%visit465588%_
                                                           __tmp466386))
                                                        (##call-with-current-continuation
                                                         (lambda (_%return465744%_)
                                                           (gxc#for-each-module-dependency
                                                            _%ctx465590%_
                                                            (lambda (_%_465746%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%dep465747%_)
                      (let ((_%$%source465748465750%_
                             (let ()
                               (declare (not safe))
                               (_%visit465588%_ _%dep465747%_))))
                        (if _%$%source465748465750%_
                            (let ((_%source465752%_ _%$%source465748465750%_))
                              (_%return465744%_ _%source465752%_))
                            '#f))))
                   '#f))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let* ((_%h465762%_
                                                   _%checked465566%_)
                                                  (_%key465765%_ _%ctx465590%_)
                                                  (_%value465768%_
                                                   _%changed465754%_))
                                             (if (##structure-instance-of?
                                                  _%h465762%_
                                                  'Table::template::t)
                                                 (let* ((_%key465790%_
                                                         (let ((_%owner465782%_
                                                                _%h465762%_)
                                                               (_%candidate465784%_
                                                                _%key465765%_))
                                                           ((let* ((_%obj465787%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%owner465782%_)
                           (__method466368
                            (let ()
                              (##fast-call
                               method-ref
                               _%obj465787%_
                               '|[:0:]#Table::check-argument-0|))))
                      (if __method466368
                          (let ()
                            (declare (not safe))
                            (__method466368 _%obj465787%_))
                          (begin
                            (let ()
                              (declare (not safe))
                              (error '"Missing method"
                                     _%obj465787%_
                                     '|[:0:]#Table::check-argument-0|))
                            '#!void)))
                    _%candidate465784%_)))
                (_%value465800%_
                 (let ((_%owner465792%_ _%h465762%_)
                       (_%candidate465794%_ _%value465768%_))
                   ((let* ((_%obj465797%_ _%owner465792%_)
                           (__method466369
                            (let ()
                              (##fast-call
                               method-ref
                               _%obj465797%_
                               '|[:0:]#Table::check-argument-1|))))
                      (if __method466369
                          (let ()
                            (declare (not safe))
                            (__method466369 _%obj465797%_))
                          (begin
                            (let ()
                              (declare (not safe))
                              (error '"Missing method"
                                     _%obj465797%_
                                     '|[:0:]#Table::check-argument-1|))
                            '#!void)))
                    _%candidate465794%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    __hash-put!
                                                    _%h465762%_
                                                    _%key465790%_
                                                    _%value465800%_))
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (raise-contract-violation-error
                                                      '"contract violation"
                                                      'context:
                                                      'gerbil/compiler/driver
                                                      'contract:
                                                      '(Table::template? h)
                                                      'value:
                                                      _%h465762%_))
                                                   '#!void)))
                                           _%changed465754%_)
                                         '#f)
                                     '#f))))))
                 (let ()
                   (declare (not safe))
                   (_%visit465588%_ _%ctx465564%_))))))
        (if (or (not _%val465802%_) (string? _%val465802%_))
            _%val465802%_
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/compiler/driver
                 'contract:
                 '((lambda (val) (or (not val) (string? val))) val)
                 'value:
                 _%val465802%_))
              '#!void)))))
  (define gxc#module-stale-source
    (lambda (_%ctx465529%_
             _%path465530%_
             _%checked465531%_
             _%import-source465532%_)
      (let ((_%path465544%_
             (let ((_%val465541%_ _%path465530%_))
               (if (string? _%val465541%_)
                   _%val465541%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@111.32-111.36"
                        'contract:
                        '(string? val)
                        'value:
                        _%val465541%_))
                     '#!void)))))
        (gxc#__module-stale-source
         _%ctx465529%_
         _%path465544%_
         _%checked465531%_
         _%import-source465532%_))))
  (define gxc#__module-build-dependencies__%
    (lambda (_%path465354%_ _%checked465355%_)
      (let* ((_%path465364%_ _%path465354%_)
             (_%checked465369%_ _%checked465355%_))
        (if (or (let* ((_%path465379%_ _%path465364%_)
                       (_%path465386%_
                        (let ((_%val465383%_ _%path465379%_)) _%val465383%_)))
                  (gxc#__module-source-file? _%path465386%_))
                (equal? (path-extension _%path465364%_) '".ssi"))
            (let ((_%import465396%_
                   (let ()
                     (declare (not safe))
                     (gx#current-expander-module-import)))
                  (_%imports465397%_
                   (let () (declare (not safe)) (make-hash-table-eq))))
              (letrec ((_%stale?465399%_
                        (lambda (_%ctx465491%_)
                          (let* ((_%ctx465493%_ _%ctx465491%_)
                                 (_%path465496%_ _%path465364%_)
                                 (_%checked465499%_ _%checked465369%_)
                                 (_%import-source465502%_ _%import465396%_)
                                 (_%path465509%_
                                  (let ((_%val465506%_ _%path465496%_))
                                    _%val465506%_)))
                            (gxc#__module-stale-source
                             _%ctx465493%_
                             _%path465509%_
                             _%checked465499%_
                             _%import-source465502%_))))
                       (_%fresh-import465400%_
                        (lambda (_%source465481%_ _%reload?465482%_)
                          (let ((_%ctx465484%_
                                 (_%import465396%_
                                  _%source465481%_
                                  _%reload?465482%_)))
                            (if (and (string? _%source465481%_)
                                     (if _%reload?465482%_
                                         '#f
                                         (let ()
                                           (declare (not safe))
                                           (_%stale?465399%_ _%ctx465484%_))))
                                (begin
                                  (let ((_%$%prelude465485465487%_
                                         (let ()
                                           (##fast-call
                                            gx#core-context-prelude__%
                                            _%ctx465484%_))))
                                    (if _%$%prelude465485465487%_
                                        (let ((_%prelude465489%_
                                               _%$%prelude465485465487%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (_%stale?465399%_
                                                 _%prelude465489%_))
                                              (let ((__tmp466387
                                                     (##unchecked-structure-ref
                                                      _%prelude465489%_
                                                      '6
                                                      '#f
                                                      '#f)))
                                                (declare (not safe))
                                                (_%fresh-import465400%_
                                                 __tmp466387
                                                 '#f))
                                              '#!void))
                                        '#f))
                                  (_%import465396%_ _%source465481%_ '#t))
                                _%ctx465484%_)))))
                (let ((_%id465458%_
                       (let ((__tmp466388
                              (lambda ()
                                (let ((_%ctx465403%_
                                       (let ()
                                         (##fast-call
                                          gx#import-module__0
                                          _%path465364%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%stale?465399%_ _%ctx465403%_))
                                  (gxc#for-each-module-dependency
                                   _%ctx465403%_
                                   (lambda (_%owner465405%_ _%_465406%_)
                                     (let* ((_%h465418%_ _%imports465397%_)
                                            (_%key465421%_ _%owner465405%_)
                                            (_%value465424%_ '#t)
                                            (_%key465446%_
                                             (let ((_%owner465438%_
                                                    _%h465418%_)
                                                   (_%candidate465440%_
                                                    _%key465421%_))
                                               _%candidate465440%_))
                                            (_%value465456%_
                                             (let ((_%owner465448%_
                                                    _%h465418%_)
                                                   (_%candidate465450%_
                                                    _%value465424%_))
                                               _%candidate465450%_)))
                                       (##fast-call
                                        __hash-put!
                                        _%h465418%_
                                        _%key465446%_
                                        _%value465456%_))))
                                  (##structure-ref
                                   _%ctx465403%_
                                   '1
                                   gx#expander-context::t
                                   '#f)))))
                         (##fast-call
                          call-with-parameters__1
                          __tmp466388
                          gx#current-expander-module-import
                          _%fresh-import465400%_))))
                  (##structure
                   gxc#ModuleDependencies::t
                   _%id465458%_
                   (list-sort
                    (lambda (_%a465460%_ _%b465461%_)
                      (##string<?
                       (symbol->string _%a465460%_)
                       (symbol->string _%b465461%_)))
                    (let ((_%h465469%_ _%imports465397%_))
                      (##fast-call __hash-keys _%h465469%_)))))))
            (##structure
             gxc#ModuleDependencies::t
             (let () (##fast-call make-symbol__0 _%path465364%_))
             '())))))
  (define gxc#__module-build-dependencies__0
    (lambda (_%path465522%_)
      (let ((_%checked465524%_
             (let () (declare (not safe)) (make-hash-table-eq))))
        (gxc#__module-build-dependencies__%
         _%path465522%_
         _%checked465524%_))))
  (define gxc#__module-build-dependencies
    (lambda (_g466389_ #!optional (_g466390_ '#!missing-argument))
      (cond ((##eq? _g466390_ '#!missing-argument)
             (gxc#__module-build-dependencies__0 _g466389_))
            (else (gxc#__module-build-dependencies__% _g466389_ _g466390_)))))
  (define gxc#module-build-dependencies__%
    (lambda (_%path465315%_ _%checked465316%_)
      (let* ((_%path465328%_
              (let ((_%val465325%_ _%path465315%_))
                (if (string? _%val465325%_)
                    _%val465325%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/driver.ss\"@133.34-133.38"
                         'contract:
                         '(string? val)
                         'value:
                         _%val465325%_))
                      '#!void))))
             (_%checked465333%_
              (let ((_g466371_ _%checked465316%_))
                (if (##structure-direct-instance-of? _g466371_ 'HashTable::t)
                    _g466371_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g466371_))))))
        (gxc#__module-build-dependencies__%
         _%path465328%_
         _%checked465333%_))))
  (define gxc#module-build-dependencies__0
    (lambda (_%path465346%_)
      (let ((_%checked465348%_
             (let () (declare (not safe)) (make-hash-table-eq))))
        (gxc#module-build-dependencies__% _%path465346%_ _%checked465348%_))))
  (define gxc#module-build-dependencies
    (lambda (_g466391_ #!optional (_g466392_ '#!missing-argument))
      (cond ((##eq? _g466392_ '#!missing-argument)
             (gxc#module-build-dependencies__0 _g466391_))
            (else (gxc#module-build-dependencies__% _g466391_ _g466392_)))))
  (define gxc#__module-dependencies->datum
    (lambda (_%dependencies465283%_)
      (let ((_%dependencies465292%_ _%dependencies465283%_))
        (cons 'module-dependencies
              (cons '1
                    (cons (##unchecked-structure-ref
                           _%dependencies465292%_
                           '1
                           '#f
                           '#f)
                          (cons (##unchecked-structure-ref
                                 _%dependencies465292%_
                                 '2
                                 '#f
                                 '#f)
                                '())))))))
  (define gxc#module-dependencies->datum
    (lambda (_%dependencies465254%_)
      (let ((_%dependencies465266%_
             (let ((_%val465263%_ _%dependencies465254%_))
               (if (##structure-direct-instance-of?
                    _%val465263%_
                    'gxc#ModuleDependencies::t)
                   _%val465263%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@157.35-157.47"
                        'contract:
                        '(ModuleDependencies? val)
                        'value:
                        _%val465263%_))
                     '#!void)))))
        (gxc#__module-dependencies->datum _%dependencies465266%_))))
  (define gxc#datum->module-dependencies
    (lambda (_%datum465198%_)
      (let* ((_%$%datum465199465213%_ _%datum465198%_)
             (_%$%else465201465221%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"invalid module dependencies" _%datum465198%_))))
             (_%$%K465203465227%_
              (lambda (_%imports465224%_ _%id465225%_)
                (if (let () (##fast-call andmap__0 symbol? _%imports465224%_))
                    '#!void
                    (let ()
                      (declare (not safe))
                      (error '"invalid module dependencies" _%datum465198%_)))
                (##structure
                 gxc#ModuleDependencies::t
                 _%id465225%_
                 _%imports465224%_))))
        (if (pair? _%$%datum465199465213%_)
            (let ((_%$%hd465204465230%_ (##car _%$%datum465199465213%_))
                  (_%$%tl465205465232%_ (##cdr _%$%datum465199465213%_)))
              (if (##eq? _%$%hd465204465230%_ 'module-dependencies)
                  (if (pair? _%$%tl465205465232%_)
                      (let ((_%$%hd465206465235%_ (##car _%$%tl465205465232%_))
                            (_%$%tl465207465237%_
                             (##cdr _%$%tl465205465232%_)))
                        (if (##eq? _%$%hd465206465235%_ '1)
                            (if (pair? _%$%tl465207465237%_)
                                (let ((_%$%hd465208465240%_
                                       (##car _%$%tl465207465237%_))
                                      (_%$%tl465209465242%_
                                       (##cdr _%$%tl465207465237%_)))
                                  (if (symbol? _%$%hd465208465240%_)
                                      (let ((_%id465245%_
                                             _%$%hd465208465240%_))
                                        (if (pair? _%$%tl465209465242%_)
                                            (let ((_%$%hd465210465247%_
                                                   (##car _%$%tl465209465242%_))
                                                  (_%$%tl465211465249%_
                                                   (##cdr _%$%tl465209465242%_)))
                                              (if (list? _%$%hd465210465247%_)
                                                  (let ((_%imports465252%_
                                                         _%$%hd465210465247%_))
                                                    (if (null? _%$%tl465211465249%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%K465203465227%_
                                                           _%imports465252%_
                                                           _%id465245%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%else465201465221%_))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else465201465221%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else465201465221%_))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else465201465221%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else465201465221%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else465201465221%_))))
                      (let () (declare (not safe)) (_%$%else465201465221%_)))
                  (let () (declare (not safe)) (_%$%else465201465221%_))))
            (let () (declare (not safe)) (_%$%else465201465221%_))))))
  (define gxc#__compile-dependency-graph__%
    (lambda (_%paths465107%_ _%opts465108%_)
      (let ((_%paths465117%_ _%paths465107%_))
        (cons 'dependency-graph
              (cons '1
                    (cons (let ((__tmp466394
                                 (lambda ()
                                   (let ((__tmp466395
                                          (lambda ()
                                            (let ((_%checked465131%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (make-hash-table-eq))))
                                              (map (lambda (_%path465133%_)
                                                     (let* ((_%dependencies465162%_
                                                             (let* ((_%path465142%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%path465133%_)
                            (_%checked465145%_ _%checked465131%_)
                            (_%path465152%_
                             (let ((_%val465149%_ _%path465142%_))
                               (if (string? _%val465149%_)
                                   _%val465149%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        'gerbil/compiler/driver
                                        'contract:
                                        '(string? val)
                                        'value:
                                        _%val465149%_))
                                     '#!void))))
                            (_%checked465158%_ _%checked465145%_))
                       (gxc#__module-build-dependencies__%
                        _%path465152%_
                        _%checked465158%_)))
                    (_%dependencies465169%_
                     (let ((_%val465166%_ _%dependencies465162%_))
                       _%val465166%_)))
               (gxc#__module-dependencies->datum _%dependencies465169%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%paths465117%_)))))
                                     (##fast-call
                                      call-with-parameters__1
                                      __tmp466395
                                      gx#current-expander-compiling?
                                      '#t))))
                                (__tmp466393
                                 (let ((_%$e465175%_
                                        (let ()
                                          (##fast-call
                                           pgetq__0
                                           'target:
                                           _%opts465108%_))))
                                   (if _%$e465175%_ _%$e465175%_ 'C))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp466394
                             gx#current-compilation-target
                             __tmp466393))
                          '()))))))
  (define gxc#__compile-dependency-graph__0
    (lambda (_%paths465191%_)
      (let ((_%opts465193%_ '()))
        (gxc#__compile-dependency-graph__% _%paths465191%_ _%opts465193%_))))
  (define gxc#__compile-dependency-graph
    (lambda (_g466396_ #!optional (_g466397_ '#!missing-argument))
      (cond ((##eq? _g466397_ '#!missing-argument)
             (gxc#__compile-dependency-graph__0 _g466396_))
            (else (gxc#__compile-dependency-graph__% _g466396_ _g466397_)))))
  (define gxc#compile-dependency-graph__%
    (lambda (_%paths465064%_ _%opts465065%_)
      (let ((_%paths465079%_
             (let ((_%val465074%_ _%paths465064%_))
               (if (let () (##fast-call list-of?__1 true _%val465074%_))
                   _%val465074%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@176.33-176.38"
                        'contract:
                        '((lambda (val) (and (true val) (list-of? true val)))
                          val)
                        'value:
                        _%val465074%_))
                     '#!void)))))
        (gxc#__compile-dependency-graph__% _%paths465079%_ _%opts465065%_))))
  (define gxc#compile-dependency-graph__0
    (lambda (_%paths465099%_)
      (let ((_%opts465101%_ '()))
        (gxc#compile-dependency-graph__% _%paths465099%_ _%opts465101%_))))
  (define gxc#compile-dependency-graph
    (lambda (_g466398_ #!optional (_g466399_ '#!missing-argument))
      (cond ((##eq? _g466399_ '#!missing-argument)
             (gxc#compile-dependency-graph__0 _g466398_))
            (else (gxc#compile-dependency-graph__% _g466398_ _g466399_)))))
  (define gxc#dependency-graph-modules
    (lambda (_%packet465017%_)
      (let* ((_%$%packet465018465030%_ _%packet465017%_)
             (_%$%else465020465038%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"invalid dependency graph from worker"
                         _%packet465017%_))))
             (_%$%K465022465043%_
              (lambda (_%records465041%_)
                (map gxc#datum->module-dependencies _%records465041%_))))
        (if (pair? _%$%packet465018465030%_)
            (let ((_%$%hd465023465046%_ (##car _%$%packet465018465030%_))
                  (_%$%tl465024465048%_ (##cdr _%$%packet465018465030%_)))
              (if (##eq? _%$%hd465023465046%_ 'dependency-graph)
                  (if (pair? _%$%tl465024465048%_)
                      (let ((_%$%hd465025465051%_ (##car _%$%tl465024465048%_))
                            (_%$%tl465026465053%_
                             (##cdr _%$%tl465024465048%_)))
                        (if (##eq? _%$%hd465025465051%_ '1)
                            (if (pair? _%$%tl465026465053%_)
                                (let ((_%$%hd465027465056%_
                                       (##car _%$%tl465026465053%_))
                                      (_%$%tl465028465058%_
                                       (##cdr _%$%tl465026465053%_)))
                                  (if (list? _%$%hd465027465056%_)
                                      (let ((_%records465061%_
                                             _%$%hd465027465056%_))
                                        (if (null? _%$%tl465028465058%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K465022465043%_
                                               _%records465061%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else465020465038%_))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else465020465038%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else465020465038%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else465020465038%_))))
                      (let () (declare (not safe)) (_%$%else465020465038%_)))
                  (let () (declare (not safe)) (_%$%else465020465038%_))))
            (let () (declare (not safe)) (_%$%else465020465038%_))))))
  (define gxc#__compile-module-source__%
    (lambda (_%srcpath464966%_ _%opts464967%_)
      (let ((_%val464997%_
             (let ((_%srcpath464976%_ _%srcpath464966%_))
               (let ((_%outputs464988%_ '()) (_%jobs464989%_ '()))
                 (let ((__tmp466401
                        (lambda ()
                          (let ((__tmp466403
                                 (lambda ()
                                   (gxc#compile-module__%
                                    _%srcpath464976%_
                                    (cons 'invoke-gsc:
                                          (cons '#f
                                                (cons 'keep-scm:
                                                      (cons '#t
                                                            _%opts464967%_)))))))
                                (__tmp466402
                                 (lambda (_%job464993%_)
                                   (set! _%jobs464989%_
                                         (cons _%job464993%_
                                               _%jobs464989%_)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp466403
                             gxc#current-compile-native-job-collector
                             __tmp466402))))
                       (__tmp466400
                        (lambda (_%path464995%_)
                          (set! _%outputs464988%_
                                (cons _%path464995%_ _%outputs464988%_)))))
                   (##fast-call
                    call-with-parameters__1
                    __tmp466401
                    gxc#current-compile-output-collector
                    __tmp466400))
                 (cons 'source-build
                       (cons '1
                             (cons (reverse _%outputs464988%_)
                                   (cons (reverse _%jobs464989%_) '()))))))))
        (if (let () (##fast-call list-of?__1 true _%val464997%_))
            _%val464997%_
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/compiler/driver
                 'contract:
                 '((lambda (val) (and (true val) (list-of? true val))) val)
                 'value:
                 _%val464997%_))
              '#!void)))))
  (define gxc#__compile-module-source__0
    (lambda (_%srcpath465010%_)
      (let ((_%opts465012%_ '()))
        (gxc#__compile-module-source__% _%srcpath465010%_ _%opts465012%_))))
  (define gxc#__compile-module-source
    (lambda (_g466404_ #!optional (_g466405_ '#!missing-argument))
      (cond ((##eq? _g466405_ '#!missing-argument)
             (gxc#__compile-module-source__0 _g466404_))
            (else (gxc#__compile-module-source__% _g466404_ _g466405_)))))
  (define gxc#compile-module-source__%
    (lambda (_%srcpath464925%_ _%opts464926%_)
      (let ((_%srcpath464938%_
             (let ((_%val464935%_ _%srcpath464925%_))
               (if (string? _%val464935%_)
                   _%val464935%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@193.30-193.37"
                        'contract:
                        '(string? val)
                        'value:
                        _%val464935%_))
                     '#!void)))))
        (gxc#__compile-module-source__% _%srcpath464938%_ _%opts464926%_))))
  (define gxc#compile-module-source__0
    (lambda (_%srcpath464958%_)
      (let ((_%opts464960%_ '()))
        (gxc#compile-module-source__% _%srcpath464958%_ _%opts464960%_))))
  (define gxc#compile-module-source
    (lambda (_g466406_ #!optional (_g466407_ '#!missing-argument))
      (cond ((##eq? _g466407_ '#!missing-argument)
             (gxc#compile-module-source__0 _g466406_))
            (else (gxc#compile-module-source__% _g466406_ _g466407_)))))
  (define gxc#source-build-outputs
    (lambda (_%result464868%_)
      (let* ((_%$%result464869464883%_ _%result464868%_)
             (_%$%else464871464891%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"invalid source build result" _%result464868%_))))
             (_%$%K464873464901%_
              (lambda (_%outputs464894%_)
                (let ((_%val464896%_ _%outputs464894%_))
                  (if (let () (##fast-call list-of?__1 true _%val464896%_))
                      _%val464896%_
                      (begin
                        (let ()
                          (declare (not safe))
                          (raise-contract-violation-error
                           '"contract violation"
                           'context:
                           '"\"gerbil/compiler/driver.ss\"@203.37-203.44"
                           'contract:
                           '((lambda (val)
                               (and (true val) (list-of? true val)))
                             val)
                           'value:
                           _%val464896%_))
                        '#!void))))))
        (if (pair? _%$%result464869464883%_)
            (let ((_%$%hd464874464904%_ (##car _%$%result464869464883%_))
                  (_%$%tl464875464906%_ (##cdr _%$%result464869464883%_)))
              (if (##eq? _%$%hd464874464904%_ 'source-build)
                  (if (pair? _%$%tl464875464906%_)
                      (let ((_%$%hd464876464909%_ (##car _%$%tl464875464906%_))
                            (_%$%tl464877464911%_
                             (##cdr _%$%tl464875464906%_)))
                        (if (##eq? _%$%hd464876464909%_ '1)
                            (if (pair? _%$%tl464877464911%_)
                                (let ((_%$%hd464878464914%_
                                       (##car _%$%tl464877464911%_))
                                      (_%$%tl464879464916%_
                                       (##cdr _%$%tl464877464911%_)))
                                  (let ((_%outputs464919%_
                                         _%$%hd464878464914%_))
                                    (if (pair? _%$%tl464879464916%_)
                                        (let ((_%$%tl464881464921%_
                                               (##cdr _%$%tl464879464916%_)))
                                          (if (null? _%$%tl464881464921%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K464873464901%_
                                                 _%outputs464919%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else464871464891%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else464871464891%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else464871464891%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else464871464891%_))))
                      (let () (declare (not safe)) (_%$%else464871464891%_)))
                  (let () (declare (not safe)) (_%$%else464871464891%_))))
            (let () (declare (not safe)) (_%$%else464871464891%_))))))
  (define gxc#source-build-native-jobs
    (lambda (_%result464812%_)
      (let* ((_%$%result464813464827%_ _%result464812%_)
             (_%$%else464815464835%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"invalid source build result" _%result464812%_))))
             (_%$%K464817464845%_
              (lambda (_%jobs464838%_)
                (let ((_%val464840%_ _%jobs464838%_))
                  (if (let () (##fast-call list-of?__1 true _%val464840%_))
                      _%val464840%_
                      (begin
                        (let ()
                          (declare (not safe))
                          (raise-contract-violation-error
                           '"contract violation"
                           'context:
                           '"\"gerbil/compiler/driver.ss\"@208.34-208.38"
                           'contract:
                           '((lambda (val)
                               (and (true val) (list-of? true val)))
                             val)
                           'value:
                           _%val464840%_))
                        '#!void))))))
        (if (pair? _%$%result464813464827%_)
            (let ((_%$%hd464818464848%_ (##car _%$%result464813464827%_))
                  (_%$%tl464819464850%_ (##cdr _%$%result464813464827%_)))
              (if (##eq? _%$%hd464818464848%_ 'source-build)
                  (if (pair? _%$%tl464819464850%_)
                      (let ((_%$%hd464820464853%_ (##car _%$%tl464819464850%_))
                            (_%$%tl464821464855%_
                             (##cdr _%$%tl464819464850%_)))
                        (if (##eq? _%$%hd464820464853%_ '1)
                            (if (pair? _%$%tl464821464855%_)
                                (let ((_%$%tl464823464858%_
                                       (##cdr _%$%tl464821464855%_)))
                                  (if (pair? _%$%tl464823464858%_)
                                      (let ((_%$%hd464824464861%_
                                             (##car _%$%tl464823464858%_))
                                            (_%$%tl464825464863%_
                                             (##cdr _%$%tl464823464858%_)))
                                        (let ((_%jobs464866%_
                                               _%$%hd464824464861%_))
                                          (if (null? _%$%tl464825464863%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K464817464845%_
                                                 _%jobs464866%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else464815464835%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else464815464835%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else464815464835%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else464815464835%_))))
                      (let () (declare (not safe)) (_%$%else464815464835%_)))
                  (let () (declare (not safe)) (_%$%else464815464835%_))))
            (let () (declare (not safe)) (_%$%else464815464835%_))))))
  (define gxc#+gerbil-gsc+ '#f)
  (define gxc#gerbil-gsc
    (lambda ()
      (if gxc#+gerbil-gsc+
          '#!void
          (set! gxc#+gerbil-gsc+
                (##getenv '"GERBIL_GSC" gxc#default-gerbil-gsc)))
      gxc#+gerbil-gsc+))
  (define gxc#+gerbil-gcc+ '#f)
  (define gxc#gerbil-gcc
    (lambda ()
      (if gxc#+gerbil-gcc+
          '#!void
          (set! gxc#+gerbil-gcc+
                (##getenv '"GERBIL_GCC" gxc#default-gerbil-gcc)))
      gxc#+gerbil-gcc+))
  (define gxc#+gerbil-ar+ '#f)
  (define gxc#gerbil-ar
    (lambda ()
      (if gxc#+gerbil-ar+
          '#!void
          (set! gxc#+gerbil-ar+ (##getenv '"GERBIL_AR" gxc#default-gerbil-ar)))
      gxc#+gerbil-ar+))
  (define gxc#gerbil-rpath
    (lambda (_%gerbil-libdir464807%_)
      (string-append '"-Wl,-rpath=" _%gerbil-libdir464807%_)))
  (define gxc#compiler-obj-suffix '".o")
  (define gxc#include-source
    (lambda (_%path464805%_)
      (##string-append '"(include " (object->string _%path464805%_) '")")))
  (define gxc#gerbil-runtime-modules
    '("gerbil/runtime/gambit"
      "gerbil/runtime/util"
      "gerbil/runtime/table"
      "gerbil/runtime/control"
      "gerbil/runtime/system"
      "gerbil/runtime/c3"
      "gerbil/runtime/mop"
      "gerbil/runtime/mop-system-classes"
      "gerbil/runtime/error"
      "gerbil/runtime/interface"
      "gerbil/runtime/hash"
      "gerbil/runtime/thread"
      "gerbil/runtime/readtable"
      "gerbil/runtime/repl"
      "gerbil/runtime/loader"
      "gerbil/runtime/init"
      "gerbil/runtime"))
  (define gxc#delete-directory*
    (lambda (_%dir464803%_) (delete-file-or-directory _%dir464803%_ '#t)))
  (define gxc#target-fixnum-bounds
    (lambda (_%target464797%_ _%opts464798%_)
      (if (and (eq? _%target464797%_ 'C)
               (not (or (let ()
                          (##fast-call pgetq__0 'portable: _%opts464798%_))
                        (let ()
                          (##fast-call
                           pgetq__0
                           'portable-fixnums:
                           _%opts464798%_)))))
          gxc#native-fixnum-bounds
          gxc#portable-fixnum-bounds)))
  (define gxc#compile-module__%
    (lambda (_%srcpath464739%_ _%opts464740%_)
      (if (string? _%srcpath464739%_)
          '#!void
          (let ()
            (declare (not safe))
            (gxc#raise-compile-error
             '"Invalid module source path"
             _%srcpath464739%_)))
      (let* ((_%outdir464742%_
              (let () (##fast-call pgetq__0 'output-dir: _%opts464740%_)))
             (_%invoke-gsc?464744%_
              (let () (##fast-call pgetq__0 'invoke-gsc: _%opts464740%_)))
             (_%target464749%_
              (let ((_%$e464746%_
                     (let () (##fast-call pgetq__0 'target: _%opts464740%_))))
                (if _%$e464746%_ _%$e464746%_ 'C)))
             (_%gsc-options464754%_
              (append (cons '"-target"
                            (cons (symbol->string _%target464749%_) '()))
                      (let ((_%$e464751%_
                             (let ()
                               (##fast-call
                                pgetq__0
                                'gsc-options:
                                _%opts464740%_))))
                        (if _%$e464751%_ _%$e464751%_ '()))))
             (_%keep-scm?464756%_
              (let () (##fast-call pgetq__0 'keep-scm: _%opts464740%_)))
             (_%verbosity464758%_
              (let () (##fast-call pgetq__0 'verbose: _%opts464740%_)))
             (_%optimize464760%_
              (let ()
                (##fast-call pgetq__case1 'optimize: _%opts464740%_ '#t)))
             (_%debug464762%_
              (let () (##fast-call pgetq__0 'debug: _%opts464740%_)))
             (_%parallel?464764%_
              (let () (##fast-call pgetq__0 'parallel: _%opts464740%_))))
        (if _%outdir464742%_
            (let ((__tmp466408
                   (lambda ()
                     (let ()
                       (##fast-call create-directory*__0 _%outdir464742%_)))))
              (##fast-call with-lock gxc#+driver-mutex+ __tmp466408))
            '#!void)
        (if _%optimize464760%_
            (let ((__tmp466409
                   (lambda ()
                     (let () (##fast-call gxc#optimizer-info-init!)))))
              (##fast-call with-lock gxc#+driver-mutex+ __tmp466409))
            '#!void)
        (let ((__tmp466410
               (lambda ()
                 (let ((__tmp466411
                        (lambda ()
                          (let ((__tmp466412
                                 (lambda ()
                                   (let ((__tmp466413
                                          (lambda ()
                                            (let ((__tmp466414
                                                   (lambda ()
                                                     (let ((__tmp466416
                                                            (lambda ()
                                                              (let ((__tmp466418
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (lambda ()
                               (let ((__tmp466420
                                      (lambda ()
                                        (let ((__tmp466421
                                               (lambda ()
                                                 (let ((__tmp466423
                                                        (lambda ()
                                                          (let ((__tmp466424
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda ()
                           (let ((__tmp466426
                                  (lambda ()
                                    (let ((__tmp466428
                                           (lambda ()
                                             (let ((__tmp466430
                                                    (lambda ()
                                                      (let ((__tmp466431
                                                             (lambda ()
                                                               (let ((__tmp466432
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (lambda ()
                                (let ((__tmp466433
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (gxc#verbose
                                            '"compile "
                                            _%srcpath464739%_))
                                         (gxc#compile-top-module
                                          (let ((__tmp466434
                                                 (lambda ()
                                                   (let ()
                                                     (##fast-call
                                                      gx#import-module__0
                                                      _%srcpath464739%_)))))
                                            (##fast-call
                                             with-lock
                                             gxc#+driver-mutex+
                                             __tmp466434))
                                          _%opts464740%_))))
                                  (##fast-call
                                   call-with-parameters__1
                                   __tmp466433
                                   gx#current-expander-compiling?
                                   '#t)))))
                         (##fast-call
                          call-with-parameters__1
                          __tmp466432
                          gx#current-compilation-target
                          _%target464749%_)))))
                (##fast-call
                 call-with-parameters__1
                 __tmp466431
                 gxc#current-compile-parallel
                 _%parallel?464764%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp466429
                                                    (let ()
                                                      (##fast-call
                                                       gxc#make-bound-identifier-table))))
                                               (##fast-call
                                                call-with-parameters__1
                                                __tmp466430
                                                gxc#current-compile-identifiers
                                                __tmp466429))))
                                          (__tmp466427
                                           (list (list 'compile-module
                                                       _%srcpath464739%_))))
                                      (##fast-call
                                       call-with-parameters__1
                                       __tmp466428
                                       gxc#current-compile-context
                                       __tmp466427))))
                                 (__tmp466425 (gxc#compile-timestamp)))
                             (##fast-call
                              call-with-parameters__1
                              __tmp466426
                              gxc#current-compile-timestamp
                              __tmp466425)))))
                    (##fast-call
                     call-with-parameters__1
                     __tmp466424
                     gxc#current-compile-debug
                     _%debug464762%_))))
               (__tmp466422
                (gxc#target-fixnum-bounds _%target464749%_ _%opts464740%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    call-with-parameters__1
                                                    __tmp466423
                                                    gxc#current-compile-fixnum-bounds
                                                    __tmp466422)))))
                                          (##fast-call
                                           call-with-parameters__1
                                           __tmp466421
                                           gxc#current-compile-optimize
                                           _%optimize464760%_))))
                                     (__tmp466419
                                      (append (map gxc#compiler-warning-option
                                                   (let ()
                                                     (##fast-call
                                                      pgetq__case1
                                                      'warning-groups:
                                                      _%opts464740%_
                                                      '())))
                                              gxc#compiler-warning-groups)))
                                 (##fast-call
                                  call-with-parameters__1
                                  __tmp466420
                                  gxc#current-compile-warning-groups
                                  __tmp466419))))
                            (__tmp466417
                             (let ()
                               (##fast-call
                                pgetq__0
                                'warnings-as-errors:
                                _%opts464740%_))))
                        (##fast-call
                         call-with-parameters__1
                         __tmp466418
                         gxc#current-compile-warnings-as-errors
                         __tmp466417))))
                   (__tmp466415
                    (let ()
                      (##fast-call gxc#compiler-budgets _%opts464740%_))))
               (##fast-call
                call-with-parameters__1
                __tmp466416
                gxc#current-compile-budgets
                __tmp466415)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp466414
                                               gxc#current-compile-verbose
                                               _%verbosity464758%_)))))
                                     (##fast-call
                                      call-with-parameters__1
                                      __tmp466413
                                      gxc#current-compile-keep-scm
                                      _%keep-scm?464756%_)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp466412
                             gxc#current-compile-gsc-options
                             _%gsc-options464754%_)))))
                   (##fast-call
                    call-with-parameters__1
                    __tmp466411
                    gxc#current-compile-invoke-gsc
                    _%invoke-gsc?464744%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp466410
           gxc#current-compile-output-dir
           _%outdir464742%_)))))
  (define gxc#compile-module__0
    (lambda (_%srcpath464790%_)
      (let ((_%opts464792%_ '()))
        (gxc#compile-module__% _%srcpath464790%_ _%opts464792%_))))
  (define gxc#compile-module
    (lambda (_g466435_ #!optional (_g466436_ '#!missing-argument))
      (cond ((##eq? _g466436_ '#!missing-argument)
             (gxc#compile-module__0 _g466435_))
            (else (gxc#compile-module__% _g466435_ _g466436_)))))
  (define gxc#compile-exe__%
    (lambda (_%srcpath464684%_ _%opts464685%_)
      (if (string? _%srcpath464684%_)
          '#!void
          (let ()
            (declare (not safe))
            (gxc#raise-compile-error
             '"Invalid module source path"
             _%srcpath464684%_)))
      (let* ((_%outdir464687%_
              (let () (##fast-call pgetq__0 'output-dir: _%opts464685%_)))
             (_%invoke-gsc?464689%_
              (let () (##fast-call pgetq__0 'invoke-gsc: _%opts464685%_)))
             (_%target464694%_
              (let ((_%$e464691%_
                     (let () (##fast-call pgetq__0 'target: _%opts464685%_))))
                (if _%$e464691%_ _%$e464691%_ 'C)))
             (_%gsc-options464699%_
              (append (cons '"-target"
                            (cons (symbol->string _%target464694%_) '()))
                      (let ((_%$e464696%_
                             (let ()
                               (##fast-call
                                pgetq__0
                                'gsc-options:
                                _%opts464685%_))))
                        (if _%$e464696%_ _%$e464696%_ '()))))
             (_%keep-scm?464701%_
              (let () (##fast-call pgetq__0 'keep-scm: _%opts464685%_)))
             (_%verbosity464703%_
              (let () (##fast-call pgetq__0 'verbose: _%opts464685%_)))
             (_%debug464705%_
              (let () (##fast-call pgetq__0 'debug: _%opts464685%_)))
             (_%parallel?464707%_
              (let () (##fast-call pgetq__0 'parallel: _%opts464685%_))))
        (if _%outdir464687%_
            (let ((__tmp466437
                   (lambda ()
                     (let ()
                       (##fast-call create-directory*__0 _%outdir464687%_)))))
              (##fast-call with-lock gxc#+driver-mutex+ __tmp466437))
            '#!void)
        (let ((__tmp466438
               (lambda ()
                 (let ((__tmp466439
                        (lambda ()
                          (let ((__tmp466440
                                 (lambda ()
                                   (let ((__tmp466442
                                          (lambda ()
                                            (let ((__tmp466443
                                                   (lambda ()
                                                     (let ((__tmp466444
                                                            (lambda ()
                                                              (let ((__tmp466445
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (lambda ()
                               (let ((__tmp466447
                                      (lambda ()
                                        (let ((__tmp466449
                                               (lambda ()
                                                 (let ((__tmp466451
                                                        (lambda ()
                                                          (let ((__tmp466452
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda ()
                           (let ((__tmp466454
                                  (lambda ()
                                    (let ((__tmp466456
                                           (lambda ()
                                             (let ((__tmp466458
                                                    (lambda ()
                                                      (let ((__tmp466459
                                                             (lambda ()
                                                               (let ((__tmp466460
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (gxc#verbose
                                   '"compile exe "
                                   _%srcpath464684%_))
                                (gxc#compile-executable-module
                                 (let ((__tmp466461
                                        (lambda ()
                                          (let ()
                                            (##fast-call
                                             gx#import-module__0
                                             _%srcpath464684%_)))))
                                   (##fast-call
                                    with-lock
                                    gxc#+driver-mutex+
                                    __tmp466461))
                                 _%opts464685%_))))
                         (##fast-call
                          call-with-parameters__1
                          __tmp466460
                          gx#current-expander-compiling?
                          '#t)))))
                (##fast-call
                 call-with-parameters__1
                 __tmp466459
                 gxc#current-compile-parallel
                 _%parallel?464707%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp466457
                                                    (let ()
                                                      (##fast-call
                                                       gxc#make-bound-identifier-table))))
                                               (##fast-call
                                                call-with-parameters__1
                                                __tmp466458
                                                gxc#current-compile-identifiers
                                                __tmp466457))))
                                          (__tmp466455
                                           (list (list 'compile-exe
                                                       _%srcpath464684%_))))
                                      (##fast-call
                                       call-with-parameters__1
                                       __tmp466456
                                       gxc#current-compile-context
                                       __tmp466455))))
                                 (__tmp466453 (gxc#compile-timestamp)))
                             (##fast-call
                              call-with-parameters__1
                              __tmp466454
                              gxc#current-compile-timestamp
                              __tmp466453)))))
                    (##fast-call
                     call-with-parameters__1
                     __tmp466452
                     gxc#current-compile-debug
                     _%debug464705%_))))
               (__tmp466450
                (append (map gxc#compiler-warning-option
                             (let ()
                               (##fast-call
                                pgetq__case1
                                'warning-groups:
                                _%opts464685%_
                                '())))
                        gxc#compiler-warning-groups)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    call-with-parameters__1
                                                    __tmp466451
                                                    gxc#current-compile-warning-groups
                                                    __tmp466450))))
                                              (__tmp466448
                                               (let ()
                                                 (##fast-call
                                                  pgetq__0
                                                  'warnings-as-errors:
                                                  _%opts464685%_))))
                                          (##fast-call
                                           call-with-parameters__1
                                           __tmp466449
                                           gxc#current-compile-warnings-as-errors
                                           __tmp466448))))
                                     (__tmp466446
                                      (let ()
                                        (##fast-call
                                         gxc#compiler-budgets
                                         _%opts464685%_))))
                                 (##fast-call
                                  call-with-parameters__1
                                  __tmp466447
                                  gxc#current-compile-budgets
                                  __tmp466446)))))
                        (##fast-call
                         call-with-parameters__1
                         __tmp466445
                         gxc#current-compile-verbose
                         _%verbosity464703%_)))))
               (##fast-call
                call-with-parameters__1
                __tmp466444
                gxc#current-compile-keep-scm
                _%keep-scm?464701%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp466443
                                               gxc#current-compile-gsc-options
                                               _%gsc-options464699%_))))
                                         (__tmp466441
                                          (gxc#target-fixnum-bounds
                                           _%target464694%_
                                           _%opts464685%_)))
                                     (##fast-call
                                      call-with-parameters__1
                                      __tmp466442
                                      gxc#current-compile-fixnum-bounds
                                      __tmp466441)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp466440
                             gx#current-compilation-target
                             _%target464694%_)))))
                   (##fast-call
                    call-with-parameters__1
                    __tmp466439
                    gxc#current-compile-invoke-gsc
                    _%invoke-gsc?464689%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp466438
           gxc#current-compile-output-dir
           _%outdir464687%_)))))
  (define gxc#compile-exe__0
    (lambda (_%srcpath464731%_)
      (let ((_%opts464733%_ '()))
        (gxc#compile-exe__% _%srcpath464731%_ _%opts464733%_))))
  (define gxc#compile-exe
    (lambda (_g466462_ #!optional (_g466463_ '#!missing-argument))
      (cond ((##eq? _g466463_ '#!missing-argument)
             (gxc#compile-exe__0 _g466462_))
            (else (gxc#compile-exe__% _g466462_ _g466463_)))))
  (define gxc#compile-executable-module
    (lambda (_%ctx464680%_ _%opts464681%_)
      (if (let ()
            (##fast-call pgetq__0 'full-program-optimization: _%opts464681%_))
          (gxc#compile-executable-module/full-program-optimization
           _%ctx464680%_
           _%opts464681%_)
          (gxc#compile-executable-module/separate
           _%ctx464680%_
           _%opts464681%_))))
  (define gxc#__module-link-options
    (lambda (_%modules464548%_)
      (let ((_%modules464557%_ _%modules464548%_))
        (letrec* ((_%system-options464569%_ (cons '"-ldl" (cons '"-lm" '()))))
          (let ((_%options464608%_
                 (let ((__tmp466464
                        (lambda (_%scm464573%_ _%options464574%_)
                          (let* ((_%scm464586%_
                                  (let ((_%val464583%_ _%scm464573%_))
                                    (if (string? _%val464583%_)
                                        _%val464583%_
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (raise-contract-violation-error
                                             '"contract violation"
                                             'context:
                                             '"\"gerbil/compiler/driver.ss\"@373.20-373.23"
                                             'contract:
                                             '(string? val)
                                             'value:
                                             _%val464583%_))
                                          '#!void))))
                                 (_%options464596%_
                                  (let ((_%val464591%_ _%options464574%_))
                                    (if (let ()
                                          (##fast-call
                                           list-of?__1
                                           true
                                           _%val464591%_))
                                        _%val464591%_
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (raise-contract-violation-error
                                             '"contract violation"
                                             'context:
                                             '"\"gerbil/compiler/driver.ss\"@373.36-373.43"
                                             'contract:
                                             '((lambda (val)
                                                 (and (true val)
                                                      (list-of? true val)))
                                               val)
                                             'value:
                                             _%val464591%_))
                                          '#!void))))
                                 (_%path464606%_
                                  (##string-append
                                   (path-strip-extension _%scm464586%_)
                                   '".ldd")))
                            (if (##file-exists? _%path464606%_)
                                (append (##call-with-input-file
                                         _%path464606%_
                                         read)
                                        _%options464596%_)
                                _%options464596%_)))))
                   (##fast-call
                    foldl__0
                    __tmp466464
                    _%system-options464569%_
                    _%modules464557%_))))
            (if (let ((__tmp466465
                       (lambda (_%opt464610%_)
                         (let ((_%opt464623%_
                                (let ((_%val464620%_ _%opt464610%_))
                                  (if (string? _%val464620%_)
                                      _%val464620%_
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (raise-contract-violation-error
                                           '"contract violation"
                                           'context:
                                           '"\"gerbil/compiler/driver.ss\"@380.27-380.30"
                                           'contract:
                                           '(string? val)
                                           'value:
                                           _%val464620%_))
                                        '#!void)))))
                           (or (##string-prefix? '"-l" _%opt464623%_)
                               (##string-prefix? '"-L" _%opt464623%_))))))
                  (##fast-call andmap__0 __tmp466465 _%options464608%_))
                (let _%loop464638%_ ((_%rest464640%_ _%options464608%_)
                                     (_%dirs464641%_ '())
                                     (_%result464642%_ '()))
                  (let* ((_%$%rest464643464651%_ _%rest464640%_)
                         (_%$%else464645464659%_
                          (lambda () (reverse _%result464642%_)))
                         (_%$%K464647464668%_
                          (lambda (_%rest464662%_ _%opt464663%_)
                            (if (string-prefix? '"-L" _%opt464663%_)
                                (if (member _%opt464663%_ _%dirs464641%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%loop464638%_
                                       _%rest464662%_
                                       _%dirs464641%_
                                       _%result464642%_))
                                    (let ((__tmp466467
                                           (cons _%opt464663%_ _%dirs464641%_))
                                          (__tmp466466
                                           (cons _%opt464663%_
                                                 _%result464642%_)))
                                      (declare (not safe))
                                      (_%loop464638%_
                                       _%rest464662%_
                                       __tmp466467
                                       __tmp466466)))
                                (if (member _%opt464663%_ _%rest464662%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%loop464638%_
                                       _%rest464662%_
                                       _%dirs464641%_
                                       _%result464642%_))
                                    (let ((__tmp466468
                                           (cons _%opt464663%_
                                                 _%result464642%_)))
                                      (declare (not safe))
                                      (_%loop464638%_
                                       _%rest464662%_
                                       _%dirs464641%_
                                       __tmp466468)))))))
                    (if (pair? _%$%rest464643464651%_)
                        (let ((_%$%hd464648464671%_
                               (##car _%$%rest464643464651%_))
                              (_%$%tl464649464673%_
                               (##cdr _%$%rest464643464651%_)))
                          (let* ((_%opt464676%_ _%$%hd464648464671%_)
                                 (_%rest464678%_ _%$%tl464649464673%_))
                            (declare (not safe))
                            (_%$%K464647464668%_
                             _%rest464678%_
                             _%opt464676%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%else464645464659%_)))))
                _%options464608%_))))))
  (define gxc#module-link-options
    (lambda (_%modules464522%_)
      (let ((_%modules464536%_
             (let ((_%val464531%_ _%modules464522%_))
               (if (let () (##fast-call list-of?__1 true _%val464531%_))
                   _%val464531%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@364.28-364.35"
                        'contract:
                        '((lambda (val) (and (true val) (list-of? true val)))
                          val)
                        'value:
                        _%val464531%_))
                     '#!void)))))
        (gxc#__module-link-options _%modules464536%_))))
  (define gxc#object-file-lock-command
    (let ((__tmp466469
           (lambda ()
             (if (zero? (##shell-command '"command -v flock >/dev/null 2>&1"))
                 '("flock")
                 (if (zero? (##shell-command
                             '"command -v lockf >/dev/null 2>&1"))
                     '("lockf" "-k")
                     (let ()
                       (declare (not safe))
                       (gxc#raise-compile-error
                        '"Object compilation requires flock or lockf on PATH"
                        '#f)))))))
      (##fast-call make-atomic-promise __tmp466469)))
  (define gxc#invoke-with-object-file-lock
    (lambda (_%object464508%_
             _%source464509%_
             _%program464510%_
             _%args464511%_)
      (let ((_%command464513%_ (force gxc#object-file-lock-command)))
        (gxc#invoke__%
         '#f
         absent-value
         absent-value
         (##car _%command464513%_)
         (append (##cdr _%command464513%_)
                 (cons (string-append _%object464508%_ '".lock")
                       (cons '"/bin/sh"
                             (cons '"-c"
                                   (cons '"[ -z \"$1\" ] || [ ! -f \"$2\" ] || [ \"$1\" -nt \"$2\" ] || exit 0; shift 2; exec \"$@\""
                                         (cons '"sh"
                                               (cons (let ((_%$e464515%_
                                                            _%source464509%_))
                                                       (if _%$e464515%_
                                                           _%$e464515%_
                                                           '""))
                                                     (cons _%object464508%_
                                                           (cons _%program464510%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%args464511%_)))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  (define gxc#compile-executable-module/separate
    (lambda (_%ctx464285%_ _%opts464286%_)
      (letrec ((_%generate-stub464288%_
                (lambda (_%builtin-modules464504%_)
                  (let ((_%mod-main464506%_
                         (gxc#find-runtime-symbol _%ctx464285%_ 'main)))
                    (##write (list 'define
                                   'builtin-modules
                                   (list 'quote _%builtin-modules464504%_)))
                    (##write (list 'define
                                   '(gerbil-main)
                                   (cons 'with-unwind-protect
                                         (cons (list 'lambda
                                                     '()
                                                     '(gerbil-runtime-init!
                                                       builtin-modules)
                                                     (cons 'apply
                                                           (cons _%mod-main464506%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '((cdr (command-line))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '((lambda ()
                                                   (with-catch
                                                    void
                                                    (lambda ()
                                                      (force-output
                                                       (current-output-port))))
                                                   (with-catch
                                                    void
                                                    (lambda ()
                                                      (force-output
                                                       (current-error-port))))))))))
                    (##write '(gerbil-main))
                    (newline))))
               (_%replace-extension464289%_
                (lambda (_%path464501%_ _%ext464502%_)
                  (string-append
                   (path-strip-extension _%path464501%_)
                   _%ext464502%_)))
               (_%replace-extension-with-c464290%_
                (lambda (_%path464499%_)
                  (let ()
                    (declare (not safe))
                    (_%replace-extension464289%_ _%path464499%_ '".c"))))
               (_%replace-extension-with-object464291%_
                (lambda (_%path464497%_)
                  (let ()
                    (declare (not safe))
                    (_%replace-extension464289%_
                     _%path464497%_
                     gxc#compiler-obj-suffix))))
               (_%userlib-module?464292%_
                (lambda (_%ctx464495%_)
                  (if (let ()
                        (declare (not safe))
                        (_%exclude-module?464294%_ _%ctx464495%_))
                      '#f
                      (not (let ()
                             (declare (not safe))
                             (_%libgerbil-module?464293%_ _%ctx464495%_))))))
               (_%libgerbil-module?464293%_
                (lambda (_%ctx464488%_)
                  (let ((_%id-str464490%_
                         (symbol->string
                          (##structure-ref
                           _%ctx464488%_
                           '1
                           gx#expander-context::t
                           '#f))))
                    (if (let ()
                          (declare (not safe))
                          (_%exclude-module?464294%_ _%id-str464490%_))
                        '#f
                        (let ((_%$e464492%_
                               (##string-prefix? '"gerbil/" _%id-str464490%_)))
                          (if _%$e464492%_
                              _%$e464492%_
                              (##string-prefix? '"std/" _%id-str464490%_)))))))
               (_%exclude-module?464294%_
                (lambda (_%ctx-or-str464484%_)
                  (let ((_%str464486%_
                         (if (string? _%ctx-or-str464484%_)
                             _%ctx-or-str464484%_
                             (symbol->string
                              (##structure-ref
                               _%ctx-or-str464484%_
                               '1
                               gx#expander-context::t
                               '#f)))))
                    (##string-prefix? '"gerbil/core" _%str464486%_))))
               (_%not-file-empty?464295%_
                (lambda (_%path464482%_)
                  (not (gxc#file-empty? _%path464482%_))))
               (_%fold-libgerbil-runtime-scm464296%_
                (lambda (_%gerbil-staticdir464475%_ _%libgerbil-scm464476%_)
                  (let* ((_%gerbil-runtime-scm464480%_
                          (map (lambda (_%rtm464478%_)
                                 (path-expand
                                  (##string-append
                                   (let ((__tmp466470
                                          (let ()
                                            (##fast-call
                                             string-split
                                             _%rtm464478%_
                                             '#\/))))
                                     (##fast-call
                                      __string-join
                                      __tmp466470
                                      '"__"))
                                   '".scm")
                                  _%gerbil-staticdir464475%_))
                               gxc#gerbil-runtime-modules))
                         (__tmp466471
                          (##append
                           _%gerbil-runtime-scm464480%_
                           _%libgerbil-scm464476%_)))
                    (declare (not safe))
                    (_%remove-duplicates464297%_ __tmp466471))))
               (_%remove-duplicates464297%_
                (lambda (_%strlst464435%_)
                  (let _%loop464437%_ ((_%rest464439%_ _%strlst464435%_)
                                       (_%result464440%_ '()))
                    (let* ((_%$%rest464441464449%_ _%rest464439%_)
                           (_%$%else464443464457%_
                            (lambda () (reverse! _%result464440%_)))
                           (_%$%K464445464463%_
                            (lambda (_%rest464460%_ _%path464461%_)
                              (if (member _%path464461%_ _%result464440%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%loop464437%_
                                     _%rest464460%_
                                     _%result464440%_))
                                  (let ((__tmp466472
                                         (cons _%path464461%_
                                               _%result464440%_)))
                                    (declare (not safe))
                                    (_%loop464437%_
                                     _%rest464460%_
                                     __tmp466472))))))
                      (if (pair? _%$%rest464441464449%_)
                          (let ((_%$%hd464446464466%_
                                 (##car _%$%rest464441464449%_))
                                (_%$%tl464447464468%_
                                 (##cdr _%$%rest464441464449%_)))
                            (let* ((_%path464471%_ _%$%hd464446464466%_)
                                   (_%rest464473%_ _%$%tl464447464468%_))
                              (declare (not safe))
                              (_%$%K464445464463%_
                               _%rest464473%_
                               _%path464471%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else464443464457%_)))))))
               (_%compile-stub464298%_
                (lambda (_%output-scm464305%_ _%output-bin464306%_)
                  (let* ((_%gerbil-home464308%_
                          (##getenv
                           '"GERBIL_BUILD_PREFIX"
                           (let () (##fast-call gerbil-home))))
                         (_%gerbil-libdir464310%_
                          (path-expand '"lib" _%gerbil-home464308%_))
                         (_%gerbil-staticdir464312%_
                          (path-expand '"static" _%gerbil-libdir464310%_))
                         (_%deps464314%_
                          (gxc#find-runtime-module-deps _%ctx464285%_))
                         (_%libgerbil-deps464316%_
                          (filter _%libgerbil-module?464293%_ _%deps464314%_))
                         (_%libgerbil-scm464318%_
                          (map gxc#find-static-module-file
                               _%libgerbil-deps464316%_))
                         (_%libgerbil-scm464320%_
                          (let ()
                            (declare (not safe))
                            (_%fold-libgerbil-runtime-scm464296%_
                             _%gerbil-staticdir464312%_
                             _%libgerbil-scm464318%_)))
                         (_%libgerbil-c464322%_
                          (map _%replace-extension-with-c464290%_
                               _%libgerbil-scm464320%_))
                         (_%libgerbil-o464324%_
                          (map _%replace-extension-with-object464291%_
                               _%libgerbil-scm464320%_))
                         (_%src-deps464326%_
                          (filter _%userlib-module?464292%_ _%deps464314%_))
                         (_%src-deps-scm464328%_
                          (map gxc#find-static-module-file _%src-deps464326%_))
                         (_%src-deps-scm464330%_
                          (filter _%not-file-empty?464295%_
                                  _%src-deps-scm464328%_))
                         (_%src-deps-scm464332%_
                          (map path-expand _%src-deps-scm464330%_))
                         (_%src-deps-c464334%_
                          (map _%replace-extension-with-c464290%_
                               _%src-deps-scm464332%_))
                         (_%src-deps-o464336%_
                          (map _%replace-extension-with-object464291%_
                               _%src-deps-scm464332%_))
                         (_%src-bin-scm464338%_
                          (gxc#find-static-module-file _%ctx464285%_))
                         (_%src-bin-scm464340%_
                          (path-expand _%src-bin-scm464338%_))
                         (_%src-bin-c464342%_
                          (let ()
                            (declare (not safe))
                            (_%replace-extension-with-c464290%_
                             _%src-bin-scm464340%_)))
                         (_%src-bin-o464344%_
                          (let ()
                            (declare (not safe))
                            (_%replace-extension-with-object464291%_
                             _%src-bin-scm464340%_)))
                         (_%output-bin464346%_
                          (path-expand _%output-bin464306%_))
                         (_%output-scm464348%_
                          (path-expand _%output-scm464305%_))
                         (_%output-c464350%_
                          (let ()
                            (declare (not safe))
                            (_%replace-extension-with-c464290%_
                             _%output-scm464348%_)))
                         (_%output-o464352%_
                          (let ()
                            (declare (not safe))
                            (_%replace-extension-with-object464291%_
                             _%output-scm464348%_)))
                         (_%output_-c464354%_
                          (let ()
                            (declare (not safe))
                            (_%replace-extension464289%_
                             _%output-scm464348%_
                             '"_.c")))
                         (_%output_-o464356%_
                          (let ((__tmp466473
                                 (##string-append
                                  '"_"
                                  gxc#compiler-obj-suffix)))
                            (declare (not safe))
                            (_%replace-extension464289%_
                             _%output-scm464348%_
                             __tmp466473)))
                         (_%gsc-link-opts464358%_ (gxc#gsc-link-options__0))
                         (_%gsc-cc-opts464360%_
                          (gxc#gsc-cc-options__%__0 '#f '#f))
                         (_%gsc-static-opts464362%_
                          (gxc#gsc-static-include-options
                           _%gerbil-staticdir464312%_))
                         (_%output-ld-opts464364%_ (gxc#gcc-ld-options))
                         (_%rpath464366%_
                          (gxc#gerbil-rpath _%gerbil-libdir464310%_))
                         (_%builtin-modules464370%_
                          (let ((__tmp466474
                                 (append gxc#gerbil-runtime-modules
                                         (map (lambda (_%mod464368%_)
                                                (symbol->string
                                                 (##structure-ref
                                                  _%mod464368%_
                                                  '1
                                                  gx#expander-context::t
                                                  '#f)))
                                              (cons _%ctx464285%_
                                                    _%deps464314%_)))))
                            (declare (not safe))
                            (_%remove-duplicates464297%_ __tmp466474))))
                    (letrec ((_%compile-obj464373%_
                              (lambda (_%scm-path464432%_ _%c-path464433%_)
                                (gxc#invoke-with-object-file-lock
                                 (let ()
                                   (declare (not safe))
                                   (_%replace-extension464289%_
                                    _%c-path464433%_
                                    gxc#compiler-obj-suffix))
                                 _%scm-path464432%_
                                 (gxc#gerbil-gsc)
                                 (cons '"-obj"
                                       (append _%gsc-cc-opts464360%_
                                               (append _%gsc-static-opts464362%_
                                                       (cons _%c-path464433%_
                                                             '()))))))))
                      (let ((__tmp466475
                             (lambda ()
                               (let ((__tmp466476
                                      (path-directory _%output-bin464346%_)))
                                 (##fast-call
                                  create-directory*__0
                                  __tmp466476)))))
                        (##fast-call with-lock gxc#+driver-mutex+ __tmp466475))
                      (gxc#with-output-to-scheme-file
                       _%output-scm464348%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (_%generate-stub464288%_
                            _%builtin-modules464370%_))))
                      (if (let ()
                            (declare (not safe))
                            (gxc#current-compile-invoke-gsc))
                          (let ((_%compile-it464430%_
                                 (lambda ()
                                   (gxc#invoke__%
                                    '#f
                                    absent-value
                                    absent-value
                                    (gxc#gerbil-gsc)
                                    (cons '"-link"
                                          (append _%gsc-link-opts464358%_
                                                  (append _%libgerbil-c464322%_
                                                          (append _%src-deps-scm464332%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%src-bin-scm464340%_
                                (cons _%output-scm464348%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (for-each
                                    _%compile-obj464373%_
                                    (append _%src-deps-scm464332%_
                                            (cons _%src-bin-scm464340%_
                                                  (cons _%output-scm464348%_
                                                        (cons '#f '()))))
                                    (append _%src-deps-c464334%_
                                            (cons _%src-bin-c464342%_
                                                  (cons _%output-c464350%_
                                                        (cons _%output_-c464354%_
                                                              '())))))
                                   (gxc#invoke__%
                                    '#f
                                    absent-value
                                    absent-value
                                    (gxc#gerbil-gcc)
                                    (cons '"-w"
                                          (cons '"-o"
                                                (cons _%output-bin464346%_
                                                      (append _%src-deps-o464336%_
                                                              (cons _%src-bin-o464344%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%output-o464352%_
                                  (cons _%output_-o464356%_
                                        (append _%libgerbil-o464324%_
                                                (append _%output-ld-opts464364%_
                                                        (append (if (gxc#gerbil-enable-shared?)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%rpath464366%_ '())
                            '())
                        (cons '"-L"
                              (cons _%gerbil-libdir464310%_
                                    (cons '"-lgambit"
                                          (let* ((_%modules464378%_
                                                  (append _%libgerbil-scm464320%_
                                                          (append _%src-deps-scm464332%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%src-bin-scm464340%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%modules464387%_
                                                  _%modules464378%_))
                                            (gxc#__module-link-options
                                             _%modules464387%_))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (for-each
                                    delete-file
                                    (cons _%output-c464350%_
                                          (cons _%output_-c464354%_
                                                (cons _%output-o464352%_
                                                      (cons _%output_-o464356%_
                                                            '()))))))))
                            (if (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-parallel))
                                (let ()
                                  (##fast-call
                                   gxc#add-compile-job!__0
                                   _%compile-it464430%_))
                                (let ()
                                  (declare (not safe))
                                  (_%compile-it464430%_))))
                          '#!void))))))
        (let* ((_%output-bin464300%_
                (gxc#compile-exe-output-file _%ctx464285%_ _%opts464286%_))
               (_%output-scm464302%_
                (string-append _%output-bin464300%_ '"__exe.scm")))
          (declare (not safe))
          (_%compile-stub464298%_
           _%output-scm464302%_
           _%output-bin464300%_)))))
  (define gxc#compile-executable-module/full-program-optimization
    (lambda (_%ctx464067%_ _%opts464068%_)
      (letrec ((_%reset-declare464070%_
                (lambda ()
                  '(declare
                     (gambit-scheme)
                     (block)
                     (core)
                     (inline)
                     (inline-primitives)
                     (inlining-limit 350)
                     (constant-fold)
                     (lambda-lift)
                     (standard-bindings)
                     (extended-bindings)
                     (run-time-bindings)
                     (safe)
                     (interrupts-enabled)
                     (proper-tail-calls)
                     (not generative-lambda)
                     (optimize-dead-local-variables)
                     (optimize-dead-definitions)
                     (generic)
                     (mostly-fixnum-flonum))))
               (_%generate-stub464071%_
                (lambda (_%deps464276%_)
                  (let ((_%mod-main464278%_
                         (gxc#find-runtime-symbol _%ctx464067%_ 'main))
                        (_%reset-decl464279%_
                         (let ()
                           (declare (not safe))
                           (_%reset-declare464070%_)))
                        (_%user-decl464280%_
                         (let ()
                           (declare (not safe))
                           (_%user-declare464072%_))))
                    (for-each
                     (lambda (_%dep464282%_)
                       (##write '(##namespace ("")))
                       (newline)
                       (##write _%reset-decl464279%_)
                       (newline)
                       (if _%user-decl464280%_
                           (begin (##write _%user-decl464280%_) (newline))
                           '#!void)
                       (##write (list 'include _%dep464282%_))
                       (newline))
                     _%deps464276%_)
                    (##write (list 'define
                                   '(gerbil-main)
                                   '(gerbil-runtime-init! '())
                                   (cons 'apply
                                         (cons _%mod-main464278%_
                                               '((cdr (command-line)))))))
                    (##write '(gerbil-main))
                    (newline))))
               (_%user-declare464072%_
                (lambda ()
                  (let* ((_%gsc-opts464181%_
                          (let ()
                            (##fast-call
                             pgetq__0
                             'gsc-options:
                             _%opts464068%_)))
                         (_%gsc-prelude464183%_
                          (if _%gsc-opts464181%_
                              (member '"-prelude" _%gsc-opts464181%_)
                              '#f))
                         (_%gsc-prelude464185%_
                          (if _%gsc-prelude464183%_
                              (read (open-input-string
                                     (cadr _%gsc-prelude464183%_)))
                              '#f)))
                    (let _%lp464188%_ ((_%rest464190%_
                                        (cons _%gsc-prelude464185%_ '()))
                                       (_%user-decls464191%_ '()))
                      (let* ((_%$%rest464192464200%_ _%rest464190%_)
                             (_%$%else464194464208%_
                              (lambda ()
                                (if (null? _%user-decls464191%_)
                                    '#f
                                    (cons 'declare
                                          (reverse _%user-decls464191%_)))))
                             (_%$%K464196464264%_
                              (lambda (_%rest464211%_ _%expr464212%_)
                                (let* ((_%$%expr464213464225%_ _%expr464212%_)
                                       (_%$%else464216464233%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (_%lp464188%_
                                             _%rest464211%_
                                             _%user-decls464191%_)))))
                                  (let ((_%$%K464221464254%_
                                         (lambda (_%decls464252%_)
                                           (let ((__tmp466477
                                                  (let ()
                                                    (##fast-call
                                                     foldl__0
                                                     cons
                                                     _%user-decls464191%_
                                                     _%decls464252%_))))
                                             (declare (not safe))
                                             (_%lp464188%_
                                              _%rest464211%_
                                              __tmp466477))))
                                        (_%$%K464218464239%_
                                         (lambda (_%exprs464237%_)
                                           (let ((__tmp466478
                                                  (append _%exprs464237%_
                                                          _%rest464211%_)))
                                             (declare (not safe))
                                             (_%lp464188%_
                                              __tmp466478
                                              _%user-decls464191%_)))))
                                    (if (pair? _%$%expr464213464225%_)
                                        (let ((_%$%tl464223464259%_
                                               (##cdr _%$%expr464213464225%_))
                                              (_%$%hd464222464257%_
                                               (##car _%$%expr464213464225%_)))
                                          (if (##eq? _%$%hd464222464257%_
                                                     'declare)
                                              (let ((_%decls464262%_
                                                     _%$%tl464223464259%_))
                                                (declare (not safe))
                                                (_%$%K464221464254%_
                                                 _%decls464262%_))
                                              (if (##eq? _%$%hd464222464257%_
                                                         'begin)
                                                  (let ((_%exprs464247%_
                                                         _%$%tl464223464259%_))
                                                    (declare (not safe))
                                                    (_%$%K464218464239%_
                                                     _%exprs464247%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else464216464233%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else464216464233%_))))))))
                        (if (pair? _%$%rest464192464200%_)
                            (let ((_%$%hd464197464267%_
                                   (##car _%$%rest464192464200%_))
                                  (_%$%tl464198464269%_
                                   (##cdr _%$%rest464192464200%_)))
                              (let* ((_%expr464272%_ _%$%hd464197464267%_)
                                     (_%rest464274%_ _%$%tl464198464269%_))
                                (declare (not safe))
                                (_%$%K464196464264%_
                                 _%rest464274%_
                                 _%expr464272%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else464194464208%_))))))))
               (_%compile-stub464073%_
                (lambda (_%output-scm464080%_ _%output-bin464081%_)
                  (let* ((_%gerbil-home464083%_
                          (##getenv
                           '"GERBIL_BUILD_PREFIX"
                           (let () (##fast-call gerbil-home))))
                         (_%gerbil-libdir464085%_
                          (path-expand '"lib" _%gerbil-home464083%_))
                         (_%runtime464087%_
                          (map gxc#find-static-module-file
                               gxc#gerbil-runtime-modules))
                         (_%gambit-sharp464089%_
                          (path-expand
                           '"lib/_gambit#.scm"
                           _%gerbil-home464083%_))
                         (_%include-gambit-sharp464091%_
                          (gxc#include-source _%gambit-sharp464089%_))
                         (_%bin-scm464093%_
                          (gxc#find-static-module-file _%ctx464067%_))
                         (_%deps464095%_
                          (gxc#find-runtime-module-deps _%ctx464067%_))
                         (_%deps464097%_
                          (map gxc#find-static-module-file _%deps464095%_))
                         (_%deps464102%_
                          (filter (lambda (_%$obj464099%_)
                                    (not (gxc#file-empty? _%$obj464099%_)))
                                  _%deps464097%_))
                         (_%deps464106%_
                          (filter (lambda (_%f464104%_)
                                    (not (member _%f464104%_
                                                 _%runtime464087%_)))
                                  _%deps464102%_))
                         (_%output-base464108%_
                          (##string-append
                           (path-strip-extension _%output-scm464080%_)))
                         (_%output-c464110%_
                          (##string-append _%output-base464108%_ '".c"))
                         (_%output-o464112%_
                          (##string-append
                           _%output-base464108%_
                           gxc#compiler-obj-suffix))
                         (_%output-c_464114%_
                          (##string-append _%output-base464108%_ '"_.c"))
                         (_%output-o_464116%_
                          (##string-append
                           _%output-base464108%_
                           (##string-append '"_" gxc#compiler-obj-suffix)))
                         (_%gsc-link-opts464118%_ (gxc#gsc-link-options__0))
                         (_%gsc-cc-opts464120%_
                          (gxc#gsc-cc-options__%__0 '#f '#t))
                         (_%gsc-static-opts464122%_
                          (gxc#gsc-static-include-options
                           (path-expand '"static" _%gerbil-libdir464085%_)))
                         (_%output-ld-opts464124%_ (gxc#gcc-ld-options))
                         (_%gsc-gx-macros464126%_
                          (if (let () (##fast-call gerbil-runtime-smp?))
                              (cons '"-e"
                                    (cons '"(define-cond-expand-feature|enable-smp|)"
                                          (cons '"-e"
                                                (cons _%include-gambit-sharp464091%_
                                                      '()))))
                              (cons '"-e"
                                    (cons _%include-gambit-sharp464091%_
                                          '()))))
                         (_%gsc-link-opts464128%_
                          (append _%gsc-link-opts464118%_
                                  _%gsc-gx-macros464126%_))
                         (_%rpath464130%_
                          (gxc#gerbil-rpath _%gerbil-libdir464085%_)))
                    (let ((__tmp466479
                           (lambda ()
                             (let ((__tmp466480
                                    (path-directory _%output-bin464081%_)))
                               (##fast-call
                                create-directory*__0
                                __tmp466480)))))
                      (##fast-call with-lock gxc#+driver-mutex+ __tmp466479))
                    (gxc#with-output-to-scheme-file
                     _%output-scm464080%_
                     (lambda ()
                       (let ((__tmp466481
                              (append _%runtime464087%_
                                      (append _%deps464106%_
                                              (cons _%bin-scm464093%_ '())))))
                         (declare (not safe))
                         (_%generate-stub464071%_ __tmp466481))))
                    (if (let ()
                          (declare (not safe))
                          (gxc#current-compile-invoke-gsc))
                        (let ((_%compile-it464178%_
                               (lambda ()
                                 (gxc#invoke__%
                                  '#f
                                  absent-value
                                  absent-value
                                  (gxc#gerbil-gsc)
                                  (cons '"-link"
                                        (cons '"-o"
                                              (cons _%output-c_464114%_
                                                    (append _%gsc-link-opts464128%_
                                                            (cons _%output-scm464080%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (gxc#invoke__%
                                  '#f
                                  absent-value
                                  absent-value
                                  (gxc#gerbil-gsc)
                                  (cons '"-obj"
                                        (append _%gsc-cc-opts464120%_
                                                (append _%gsc-static-opts464122%_
                                                        (cons _%output-c464110%_
                                                              (cons _%output-c_464114%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (gxc#invoke__%
                                  '#f
                                  absent-value
                                  absent-value
                                  (gxc#gerbil-gcc)
                                  (cons '"-w"
                                        (cons '"-o"
                                              (cons _%output-bin464081%_
                                                    (cons _%output-o464112%_
                                                          (cons _%output-o_464116%_
                                                                (append _%output-ld-opts464124%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (append (if (gxc#gerbil-enable-shared?)
                                            (cons _%rpath464130%_ '())
                                            '())
                                        (cons '"-L"
                                              (cons _%gerbil-libdir464085%_
                                                    (cons '"-lgambit"
                                                          (let* ((_%modules464136%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (append _%runtime464087%_
                                  (append _%deps464106%_
                                          (cons _%bin-scm464093%_ '()))))
                         (_%modules464145%_ _%modules464136%_))
                    (gxc#__module-link-options
                     _%modules464145%_))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                          (if (let ()
                                (declare (not safe))
                                (gxc#current-compile-parallel))
                              (let ()
                                (##fast-call
                                 gxc#add-compile-job!__0
                                 _%compile-it464178%_))
                              (let ()
                                (declare (not safe))
                                (_%compile-it464178%_))))
                        '#!void)))))
        (let* ((_%output-bin464075%_
                (gxc#compile-exe-output-file _%ctx464067%_ _%opts464068%_))
               (_%output-scm464077%_
                (string-append _%output-bin464075%_ '"__exe.scm")))
          (declare (not safe))
          (_%compile-stub464073%_
           _%output-scm464077%_
           _%output-bin464075%_)))))
  (define gxc#find-export-binding
    (lambda (_%ctx464016%_ _%id464017%_)
      (let ((_%$e464063%_
             (let ((__tmp466483
                    (lambda (_%$%e464018464020%_)
                      (let* ((_%$%$%e464018464022464032%_ _%$%e464018464020%_)
                             (_%$%else464024464040%_ (lambda () '#f))
                             (_%$%K464026464044%_ (lambda () '#t)))
                        (if (##structure-direct-instance-of?
                             _%$%$%e464018464022464032%_
                             'gx#module-export::t)
                            (let* ((_%$%e464027464047%_
                                    (##unchecked-structure-ref
                                     _%$%$%e464018464022464032%_
                                     '1
                                     '#f
                                     '#f))
                                   (_%$%e464028464050%_
                                    (##unchecked-structure-ref
                                     _%$%$%e464018464022464032%_
                                     '2
                                     '#f
                                     '#f))
                                   (_%$%e464029464053%_
                                    (##unchecked-structure-ref
                                     _%$%$%e464018464022464032%_
                                     '3
                                     '#f
                                     '#f)))
                              (if (##eq? _%$%e464029464053%_ '0)
                                  (let ((_%$%e464030464056%_
                                         (##unchecked-structure-ref
                                          _%$%$%e464018464022464032%_
                                          '4
                                          '#f
                                          '#f)))
                                    (if (eq? _%$%e464030464056%_ _%id464017%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K464026464044%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else464024464040%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else464024464040%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%else464024464040%_))))))
                   (__tmp466482
                    (##structure-ref
                     _%ctx464016%_
                     '9
                     gx#module-context::t
                     '#f)))
               (##fast-call find __tmp466483 __tmp466482))))
        (if _%$e464063%_
            (let () (##fast-call gx#core-resolve-module-export _%$e464063%_))
            '#f))))
  (define gxc#find-runtime-symbol
    (lambda (_%ctx464007%_ _%id464008%_)
      (let ((_%$e464010%_
             (gxc#find-export-binding _%ctx464007%_ _%id464008%_)))
        (if _%$e464010%_
            (let ((_%bind464013%_ _%$e464010%_))
              (if (##structure-instance-of?
                   _%bind464013%_
                   'gx#runtime-binding::t)
                  '#!void
                  (let ()
                    (declare (not safe))
                    (gxc#raise-compile-error
                     '"export is not a runtime binding"
                     _%id464008%_)))
              (##unchecked-structure-ref _%bind464013%_ '1 '#f '#f))
            (let ((__tmp466484
                   (##structure-ref
                    _%ctx464007%_
                    '1
                    gx#expander-context::t
                    '#f)))
              (declare (not safe))
              (gxc#raise-compile-error
               '"module does not export symbol"
               __tmp466484
               _%id464008%_))))))
  (define gxc#find-runtime-module-deps
    (lambda (_%ctx463627%_)
      (letrec* ((_%ht463629%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%import-set-template463632%_
                 (lambda (_%in463952%_ _%phi463953%_)
                   (let ((_%iphi463955%_
                          (fx+ _%phi463953%_
                               (##direct-structure-ref
                                _%in463952%_
                                '2
                                gx#import-set::t
                                '#f)))
                         (_%imports463956%_
                          (##structure-ref
                           (##direct-structure-ref
                            _%in463952%_
                            '1
                            gx#import-set::t
                            '#f)
                           '8
                           gx#module-context::t
                           '#f)))
                     (let _%lp463958%_ ((_%rest463960%_ _%imports463956%_)
                                        (_%r463961%_ '()))
                       (let* ((_%$%rest463962463970%_ _%rest463960%_)
                              (_%$%else463964463978%_ (lambda () _%r463961%_))
                              (_%$%K463966463995%_
                               (lambda (_%rest463981%_ _%in463982%_)
                                 (if (##structure-instance-of?
                                      _%in463982%_
                                      'gx#module-context::t)
                                     (if (##fxzero? _%iphi463955%_)
                                         (let ((__tmp466485
                                                (cons _%in463982%_
                                                      _%r463961%_)))
                                           (declare (not safe))
                                           (_%lp463958%_
                                            _%rest463981%_
                                            __tmp466485))
                                         (let ()
                                           (declare (not safe))
                                           (_%lp463958%_
                                            _%rest463981%_
                                            _%r463961%_)))
                                     (if (##structure-direct-instance-of?
                                          _%in463982%_
                                          'gx#module-import::t)
                                         (let ((_%iphi463986%_
                                                (fx+ _%phi463953%_
                                                     (##unchecked-structure-ref
                                                      _%in463982%_
                                                      '3
                                                      '#f
                                                      '#f))))
                                           (if (##fxzero? _%iphi463986%_)
                                               (let ((__tmp466486
                                                      (cons (##direct-structure-ref
                                                             (##unchecked-structure-ref
                                                              _%in463982%_
                                                              '1
                                                              '#f
                                                              '#f)
                                                             '1
                                                             gx#module-export::t
                                                             '#f)
                                                            _%r463961%_)))
                                                 (declare (not safe))
                                                 (_%lp463958%_
                                                  _%rest463981%_
                                                  __tmp466486))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%lp463958%_
                                                  _%rest463981%_
                                                  _%r463961%_))))
                                         (if (##structure-direct-instance-of?
                                              _%in463982%_
                                              'gx#import-set::t)
                                             (let ((_%xphi463989%_
                                                    (fx+ _%iphi463955%_
                                                         (##unchecked-structure-ref
                                                          _%in463982%_
                                                          '2
                                                          '#f
                                                          '#f))))
                                               (if (##fxzero? _%xphi463989%_)
                                                   (let ((__tmp466487
                                                          (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%in463982%_
                         '1
                         '#f
                         '#f)
                        _%r463961%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%lp463958%_
                                                      _%rest463981%_
                                                      __tmp466487))
                                                   (if (##fxpositive?
                                                        _%xphi463989%_)
                                                       (let ((__tmp466488
                                                              (let ((__tmp466489
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (let ()
                               (declare (not safe))
                               (_%import-set-template463632%_
                                _%in463982%_
                                _%iphi463955%_))))
                        (##fast-call foldl__0 cons _%r463961%_ __tmp466489))))
                 (declare (not safe))
                 (_%lp463958%_ _%rest463981%_ __tmp466488))
               (let ()
                 (declare (not safe))
                 (_%lp463958%_ _%rest463981%_ _%r463961%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%lp463958%_
                                                _%rest463981%_
                                                _%r463961%_))))))))
                         (if (pair? _%$%rest463962463970%_)
                             (let ((_%$%hd463967463998%_
                                    (##car _%$%rest463962463970%_))
                                   (_%$%tl463968464000%_
                                    (##cdr _%$%rest463962463970%_)))
                               (let* ((_%in464003%_ _%$%hd463967463998%_)
                                      (_%rest464005%_ _%$%tl463968464000%_))
                                 (declare (not safe))
                                 (_%$%K463966463995%_
                                  _%rest464005%_
                                  _%in464003%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%else463964463978%_))))))))
                (_%find-deps463633%_
                 (lambda (_%rest463641%_ _%deps463642%_)
                   (let* ((_%$%rest463643463651%_ _%rest463641%_)
                          (_%$%else463645463659%_ (lambda () _%deps463642%_))
                          (_%$%K463647463940%_
                           (lambda (_%rest463662%_ _%hd463663%_)
                             (if (##structure-instance-of?
                                  _%hd463663%_
                                  'gx#module-context::t)
                                 (let ((_%id463666%_
                                        (##unchecked-structure-ref
                                         _%hd463663%_
                                         '1
                                         '#f
                                         '#f))
                                       (_%imports463667%_
                                        (##unchecked-structure-ref
                                         _%hd463663%_
                                         '8
                                         '#f
                                         '#f)))
                                   (if (let* ((_%h463681%_ _%ht463629%_)
                                              (_%key463684%_ _%id463666%_)
                                              (_%key463705%_
                                               (let ((_%owner463697%_
                                                      _%h463681%_)
                                                     (_%candidate463699%_
                                                      _%key463684%_))
                                                 _%candidate463699%_)))
                                         (##fast-call
                                          __hash-get
                                          _%h463681%_
                                          _%key463705%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%find-deps463633%_
                                          _%rest463662%_
                                          _%deps463642%_))
                                       (let ((_%$e463708%_
                                              (let ()
                                                (##fast-call
                                                 gx#core-context-prelude__%
                                                 _%hd463663%_))))
                                         (if _%$e463708%_
                                             (let* ((_%pre463711%_
                                                     _%$e463708%_)
                                                    (_%xdeps463713%_
                                                     (let ((__tmp466490
                                                            (cons _%pre463711%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%imports463667%_)))
               (declare (not safe))
               (_%find-deps463633%_ __tmp466490 _%deps463642%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let* ((_%h463723%_
                                                       _%ht463629%_)
                                                      (_%key463726%_
                                                       _%id463666%_)
                                                      (_%value463729%_
                                                       _%hd463663%_)
                                                      (_%key463751%_
                                                       (let ((_%owner463743%_
                                                              _%h463723%_)
                                                             (_%candidate463745%_
                                                              _%key463726%_))
                                                         _%candidate463745%_))
                                                      (_%value463761%_
                                                       (let ((_%owner463753%_
                                                              _%h463723%_)
                                                             (_%candidate463755%_
                                                              _%value463729%_))
                                                         _%candidate463755%_)))
                                                 (##fast-call
                                                  __hash-put!
                                                  _%h463723%_
                                                  _%key463751%_
                                                  _%value463761%_))
                                               (let ((__tmp466491
                                                      (cons _%hd463663%_
                                                            _%xdeps463713%_)))
                                                 (declare (not safe))
                                                 (_%find-deps463633%_
                                                  _%rest463662%_
                                                  __tmp466491)))
                                             (let ((_%xdeps463764%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%find-deps463633%_
                                                       _%imports463667%_
                                                       _%deps463642%_))))
                                               (let* ((_%h463773%_
                                                       _%ht463629%_)
                                                      (_%key463776%_
                                                       _%id463666%_)
                                                      (_%value463779%_
                                                       _%hd463663%_)
                                                      (_%key463801%_
                                                       (let ((_%owner463793%_
                                                              _%h463773%_)
                                                             (_%candidate463795%_
                                                              _%key463776%_))
                                                         _%candidate463795%_))
                                                      (_%value463811%_
                                                       (let ((_%owner463803%_
                                                              _%h463773%_)
                                                             (_%candidate463805%_
                                                              _%value463779%_))
                                                         _%candidate463805%_)))
                                                 (##fast-call
                                                  __hash-put!
                                                  _%h463773%_
                                                  _%key463801%_
                                                  _%value463811%_))
                                               (let ((__tmp466492
                                                      (cons _%hd463663%_
                                                            _%xdeps463764%_)))
                                                 (declare (not safe))
                                                 (_%find-deps463633%_
                                                  _%rest463662%_
                                                  __tmp466492)))))))
                                 (if (##structure-instance-of?
                                      _%hd463663%_
                                      'gx#prelude-context::t)
                                     (let ((_%id463814%_
                                            (##unchecked-structure-ref
                                             _%hd463663%_
                                             '1
                                             '#f
                                             '#f)))
                                       (if (let* ((_%h463823%_ _%ht463629%_)
                                                  (_%key463826%_ _%id463814%_)
                                                  (_%key463847%_
                                                   (let ((_%owner463839%_
                                                          _%h463823%_)
                                                         (_%candidate463841%_
                                                          _%key463826%_))
                                                     _%candidate463841%_)))
                                             (##fast-call
                                              __hash-get
                                              _%h463823%_
                                              _%key463847%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%find-deps463633%_
                                              _%rest463662%_
                                              _%deps463642%_))
                                           (let ((_%xdeps463851%_
                                                  (let ((__tmp466493
                                                         (##unchecked-structure-ref
                                                          _%hd463663%_
                                                          '7
                                                          '#f
                                                          '#f)))
                                                    (declare (not safe))
                                                    (_%find-deps463633%_
                                                     __tmp466493
                                                     _%deps463642%_))))
                                             (if (let* ((_%h463860%_
                                                         _%ht463629%_)
                                                        (_%key463863%_
                                                         _%id463814%_)
                                                        (_%key463884%_
                                                         (let ((_%owner463876%_
                                                                _%h463860%_)
                                                               (_%candidate463878%_
                                                                _%key463863%_))
                                                           _%candidate463878%_)))
                                                   (##fast-call
                                                    __hash-get
                                                    _%h463860%_
                                                    _%key463884%_))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%find-deps463633%_
                                                    _%rest463662%_
                                                    _%xdeps463851%_))
                                                 (begin
                                                   (let* ((_%h463891%_
                                                           _%ht463629%_)
                                                          (_%key463894%_
                                                           _%id463814%_)
                                                          (_%value463897%_
                                                           _%hd463663%_)
                                                          (_%key463919%_
                                                           (let ((_%owner463911%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%h463891%_)
                         (_%candidate463913%_ _%key463894%_))
                     _%candidate463913%_))
                  (_%value463929%_
                   (let ((_%owner463921%_ _%h463891%_)
                         (_%candidate463923%_ _%value463897%_))
                     _%candidate463923%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      __hash-put!
                                                      _%h463891%_
                                                      _%key463919%_
                                                      _%value463929%_))
                                                   (let ((__tmp466494
                                                          (cons _%hd463663%_
                                                                _%xdeps463851%_)))
                                                     (declare (not safe))
                                                     (_%find-deps463633%_
                                                      _%rest463662%_
                                                      __tmp466494)))))))
                                     (if (##structure-direct-instance-of?
                                          _%hd463663%_
                                          'gx#module-import::t)
                                         (if (fxzero? (##unchecked-structure-ref
                                                       _%hd463663%_
                                                       '3
                                                       '#f
                                                       '#f))
                                             (let ((__tmp466495
                                                    (cons (##unchecked-structure-ref
                                                           _%hd463663%_
                                                           '1
                                                           '#f
                                                           '#f)
                                                          _%rest463662%_)))
                                               (declare (not safe))
                                               (_%find-deps463633%_
                                                __tmp466495
                                                _%deps463642%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%find-deps463633%_
                                                _%rest463662%_
                                                _%deps463642%_)))
                                         (if (##structure-direct-instance-of?
                                              _%hd463663%_
                                              'gx#module-export::t)
                                             (let ((__tmp466496
                                                    (cons (##unchecked-structure-ref
                                                           _%hd463663%_
                                                           '1
                                                           '#f
                                                           '#f)
                                                          _%rest463662%_)))
                                               (declare (not safe))
                                               (_%find-deps463633%_
                                                __tmp466496
                                                _%deps463642%_))
                                             (if (##structure-direct-instance-of?
                                                  _%hd463663%_
                                                  'gx#import-set::t)
                                                 (if (fxzero? (##unchecked-structure-ref
                                                               _%hd463663%_
                                                               '2
                                                               '#f
                                                               '#f))
                                                     (let ((__tmp466497
                                                            (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%hd463663%_
                           '1
                           '#f
                           '#f)
                          _%rest463662%_)))
               (declare (not safe))
               (_%find-deps463633%_ __tmp466497 _%deps463642%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (fxpositive?
                                                          (##unchecked-structure-ref
                                                           _%hd463663%_
                                                           '2
                                                           '#f
                                                           '#f))
                                                         (let* ((_%xdeps463936%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (_%import-set-template463632%_ _%hd463663%_ '0)))
                        (__tmp466498
                         (let ()
                           (##fast-call
                            foldl__0
                            cons
                            _%rest463662%_
                            _%xdeps463936%_))))
                   (declare (not safe))
                   (_%find-deps463633%_ __tmp466498 _%deps463642%_))
                 (let ()
                   (declare (not safe))
                   (_%find-deps463633%_ _%rest463662%_ _%deps463642%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (error '"Unexpected module import"
                                                          _%hd463663%_))))))))))
                     (if (pair? _%$%rest463643463651%_)
                         (let ((_%$%hd463648463943%_
                                (##car _%$%rest463643463651%_))
                               (_%$%tl463649463945%_
                                (##cdr _%$%rest463643463651%_)))
                           (let* ((_%hd463948%_ _%$%hd463648463943%_)
                                  (_%rest463950%_ _%$%tl463649463945%_))
                             (declare (not safe))
                             (_%$%K463647463940%_
                              _%rest463950%_
                              _%hd463948%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%else463645463659%_)))))))
        (reverse (filter gx#expander-context-id
                         (let ((__tmp466499
                                (let ((_%$e463635%_
                                       (let ()
                                         (##fast-call
                                          gx#core-context-prelude__%
                                          _%ctx463627%_))))
                                  (if _%$e463635%_
                                      (let ((_%pre463638%_ _%$e463635%_))
                                        (cons _%pre463638%_
                                              (##structure-ref
                                               _%ctx463627%_
                                               '8
                                               gx#module-context::t
                                               '#f)))
                                      (##structure-ref
                                       _%ctx463627%_
                                       '8
                                       gx#module-context::t
                                       '#f)))))
                           (declare (not safe))
                           (_%find-deps463633%_ __tmp466499 '())))))))
  (define gxc#find-static-module-file
    (lambda (_%ctx463557%_)
      (let* ((_%context-id463559%_
              (if (##structure-instance-of?
                   _%ctx463557%_
                   'gx#module-context::t)
                  (##unchecked-structure-ref _%ctx463557%_ '1 '#f '#f)
                  (string->symbol _%ctx463557%_)))
             (_%scm463561%_
              (##string-append
               (gxc#static-module-name _%context-id463559%_)
               '".scm"))
             (_%dirs463563%_ (let () (##fast-call load-path)))
             (_%dirs463569%_
              (let ((_%user-libpath463565%_ (##getenv '"GERBIL_PATH" '#f)))
                (if _%user-libpath463565%_
                    (let ((_%user-libpath463567%_
                           (path-expand '"lib" _%user-libpath463565%_)))
                      (if (member _%user-libpath463567%_ _%dirs463563%_)
                          _%dirs463563%_
                          (cons _%user-libpath463567%_ _%dirs463563%_)))
                    _%dirs463563%_)))
             (_%dirs463579%_
              (let ((_%$e463571%_
                     (let ()
                       (declare (not safe))
                       (gxc#current-compile-output-dir))))
                (if _%$e463571%_
                    (cons _%$e463571%_ _%dirs463569%_)
                    _%dirs463569%_)))
             (_%dirs463585%_
              (map (lambda (_%$%g463580463582%_)
                     (path-expand '"static" _%$%g463580463582%_))
                   _%dirs463579%_)))
        (let _%lp463588%_ ((_%rest463590%_ _%dirs463585%_))
          (let* ((_%$%rest463591463599%_ _%rest463590%_)
                 (_%$%else463593463607%_
                  (lambda ()
                    (let ((__tmp466500
                           (##structure-ref
                            _%ctx463557%_
                            '1
                            gx#expander-context::t
                            '#f)))
                      (declare (not safe))
                      (gxc#raise-compile-error
                       '"cannot find static module"
                       __tmp466500
                       _%scm463561%_))))
                 (_%$%K463595463615%_
                  (lambda (_%rest463610%_ _%dir463611%_)
                    (let ((_%path463613%_
                           (path-expand _%scm463561%_ _%dir463611%_)))
                      (if (##file-exists? _%path463613%_)
                          _%path463613%_
                          (let ()
                            (declare (not safe))
                            (_%lp463588%_ _%rest463610%_)))))))
            (if (pair? _%$%rest463591463599%_)
                (let ((_%$%hd463596463618%_ (##car _%$%rest463591463599%_))
                      (_%$%tl463597463620%_ (##cdr _%$%rest463591463599%_)))
                  (let* ((_%dir463623%_ _%$%hd463596463618%_)
                         (_%rest463625%_ _%$%tl463597463620%_))
                    (declare (not safe))
                    (_%$%K463595463615%_ _%rest463625%_ _%dir463623%_)))
                (let () (declare (not safe)) (_%$%else463593463607%_))))))))
  (define gxc#file-empty?
    (lambda (_%path463555%_)
      (zero? (##file-info-size (file-info _%path463555%_ '#t)))))
  (define gxc#compile-top-module
    (lambda (_%ctx463482%_ _%opts463483%_)
      (let ((__tmp466501
             (lambda ()
               (let ((__tmp466502
                      (lambda ()
                        (let ((__tmp466504
                               (lambda ()
                                 (let ((__tmp466505
                                        (lambda ()
                                          (let ((__tmp466507
                                                 (lambda ()
                                                   (let ((__tmp466509
                                                          (lambda ()
                                                            (let ((__tmp466511
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda ()
                             (let ((__tmp466513
                                    (lambda ()
                                      (letrec* ((_%method-modules463493%_
                                                 (if (eq? (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#current-compilation-target))
                                                          'C)
                                                     (if gxc#hybrid-hosts?
                                                         (if (let ()
                                                               (##fast-call
                                                                pgetq__0
                                                                'portable:
                                                                _%opts463483%_))
                                                             '#f
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (make-hash-table-eq)))
                 '#f)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '#f))
                                                (_%source-records463504%_
                                                 (begin
                                                   (let ((__tmp466514
                                                          (##structure-ref
                                                           _%ctx463482%_
                                                           '1
                                                           gx#expander-context::t
                                                           '#f)))
                                                     (declare (not safe))
                                                     (gxc#verbose
                                                      '"compile "
                                                      __tmp466514))
                                                   (let ((__tmp466515
                                                          (lambda ()
                                                            (let ((__tmp466516
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (declare (not safe))
                             (gxc#current-compile-optimize))))
                      (##fast-call
                       gxc#optimize!__%
                       _%ctx463482%_
                       __tmp466516
                       _%method-modules463493%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      with-lock
                                                      gxc#+driver-mutex+
                                                      __tmp466515)))))
                                        (gxc#collect-bindings _%ctx463482%_)
                                        (gxc#compile-runtime-code
                                         _%ctx463482%_
                                         _%method-modules463493%_)
                                        (let ((_%path463506%_
                                               (gxc#compile-output-file
                                                _%ctx463482%_
                                                '#f
                                                '".ssxi")))
                                          (let* ((_%h463514%_
                                                  gxc#compiled-ssxi-sources)
                                                 (_%key463517%_
                                                  (path-expand _%path463506%_))
                                                 (_%key463538%_
                                                  (let ((_%owner463530%_
                                                         _%h463514%_)
                                                        (_%candidate463532%_
                                                         _%key463517%_))
                                                    _%candidate463532%_)))
                                            (##fast-call
                                             __hash-remove!
                                             _%h463514%_
                                             _%key463538%_))
                                          (if (##file-exists? _%path463506%_)
                                              (##delete-file _%path463506%_)
                                              '#!void))
                                        (gxc#compile-meta-code _%ctx463482%_)
                                        (let* ((_%ctx463540%_ _%ctx463482%_)
                                               (_%records463543%_
                                                (cons 'begin
                                                      (cons (let ((__tmp466517
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##structure-ref
                            _%ctx463482%_
                            '11
                            gx#module-context::t
                            '#f)))
                      (##fast-call gxc#apply-generate-ssxi __tmp466517))
                    _%source-records463504%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%ctx463547%_ _%ctx463540%_))
                                          (gxc#__compile-ssxi-code
                                           _%ctx463547%_
                                           _%records463543%_)))))
                                   (__tmp466512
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
                                       absent-value))))
                               (##fast-call
                                call-with-parameters__1
                                __tmp466513
                                gxc#current-compile-runtime-names
                                __tmp466512))))
                          (__tmp466510
                           (if (eq? (let ()
                                      (declare (not safe))
                                      (gx#current-compilation-target))
                                    'C)
                               (let ()
                                 (declare (not safe))
                                 (make-hash-table-eq))
                               '#f)))
                      (##fast-call
                       call-with-parameters__1
                       __tmp466511
                       gxc#current-compile-keyword-entries
                       __tmp466510))))
                 (__tmp466508
                  (let () (declare (not safe)) (make-hash-table-eq))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      call-with-parameters__1
                                                      __tmp466509
                                                      gxc#current-compile-runtime-sections
                                                      __tmp466508))))
                                                (__tmp466506
                                                 (let ((__obj466372
                                                        (##structure
                                                         gxc#symbol-table::t
                                                         '#f
                                                         '#f
                                                         '#f
                                                         '#f)))
                                                   (let ()
                                                     (##fast-call
                                                      gxc#symbol-table:::init!
                                                      __obj466372))
                                                   __obj466372)))
                                            (##fast-call
                                             call-with-parameters__1
                                             __tmp466507
                                             gxc#current-compile-symbol-table
                                             __tmp466506)))))
                                   (##fast-call
                                    call-with-parameters__1
                                    __tmp466505
                                    gx#current-expander-marks
                                    '()))))
                              (__tmp466503
                               (if (let ()
                                     (declare (not safe))
                                     (gxc#current-compile-optimize))
                                   (let ()
                                     (declare (not safe))
                                     (gxc#current-compile-optimizer-info))
                                   (let ((__obj466373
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
                                       (##fast-call
                                        gxc#optimizer-info:::init!
                                        __obj466373))
                                     __obj466373))))
                          (##fast-call
                           call-with-parameters__1
                           __tmp466504
                           gxc#current-compile-optimizer-info
                           __tmp466503)))))
                 (##fast-call
                  call-with-parameters__1
                  __tmp466502
                  gx#current-expander-phi
                  '0)))))
        (##fast-call
         call-with-parameters__1
         __tmp466501
         gx#current-expander-context
         _%ctx463482%_))))
  (define gxc#collect-bindings
    (lambda (_%ctx463480%_)
      (let ((__tmp466518
             (##structure-ref _%ctx463480%_ '11 gx#module-context::t '#f)))
        (##fast-call gxc#apply-collect-bindings __tmp466518))))
  (define gxc#hybrid-hosts?
    (not (let ((__tmp466521
                (lambda (_%arg463472%_)
                  (let ((_%$e463474%_
                         (equal? _%arg463472%_ '"--disable-single-host")))
                    (if _%$e463474%_
                        _%$e463474%_
                        (let ((_%$e463477%_
                               (equal? _%arg463472%_ '"--enable-single-host")))
                          (if _%$e463477%_
                              _%$e463477%_
                              (##string-prefix?
                               '"--enable-single-host="
                               _%arg463472%_)))))))
               (__tmp466519
                (let ((__tmp466520 (configure-command-string)))
                  (##fast-call __string-split __tmp466520 '#\'))))
           (##fast-call find __tmp466521 __tmp466519))))
  (define gxc#single-entry-module?
    (lambda (_%ctx463424%_)
      (let _%lp463426%_ ((_%rest463428%_
                          (##structure-ref
                           _%ctx463424%_
                           '9
                           gx#module-context::t
                           '#f))
                         (_%entry463429%_ '#f))
        (let* ((_%$%rest463430463438%_ _%rest463428%_)
               (_%$%else463432463446%_ (lambda () '#t))
               (_%$%K463434463460%_
                (lambda (_%rest463449%_ _%out463450%_)
                  (let ((_%bind463452%_
                         (if (fxzero? (##direct-structure-ref
                                       _%out463450%_
                                       '3
                                       gx#module-export::t
                                       '#f))
                             (let ()
                               (##fast-call
                                gx#core-resolve-module-export
                                _%out463450%_))
                             '#f)))
                    (if (and (##structure-instance-of?
                              _%bind463452%_
                              'gx#module-binding::t)
                             (eq? _%ctx463424%_
                                  (##unchecked-structure-ref
                                   _%bind463452%_
                                   '8
                                   '#f
                                   '#f)))
                        (if (or (not _%entry463429%_)
                                (eq? _%entry463429%_ _%bind463452%_))
                            (let ()
                              (declare (not safe))
                              (_%lp463426%_ _%rest463449%_ _%bind463452%_))
                            '#f)
                        (let ()
                          (declare (not safe))
                          (_%lp463426%_ _%rest463449%_ _%entry463429%_)))))))
          (if (pair? _%$%rest463430463438%_)
              (let ((_%$%hd463435463463%_ (##car _%$%rest463430463438%_))
                    (_%$%tl463436463465%_ (##cdr _%$%rest463430463438%_)))
                (let* ((_%out463468%_ _%$%hd463435463463%_)
                       (_%rest463470%_ _%$%tl463436463465%_))
                  (declare (not safe))
                  (_%$%K463434463460%_ _%rest463470%_ _%out463468%_)))
              (let () (declare (not safe)) (_%$%else463432463446%_)))))))
  (define gxc#compile-runtime-code
    (lambda (_%ctx463278%_ _%method-modules463279%_)
      (letrec ((_%compile1463281%_
                (lambda (_%ctx463363%_)
                  (let* ((_%code463365%_
                          (##structure-ref
                           _%ctx463363%_
                           '11
                           gx#module-context::t
                           '#f))
                         (_%rtm463369%_
                          (let ((_%idstr463367%_
                                 (let ((__tmp466522
                                        (##structure-ref
                                         _%ctx463363%_
                                         '1
                                         gx#expander-context::t
                                         '#f)))
                                   (##fast-call
                                    gxc#module-id->path-string
                                    __tmp466522))))
                            (##string-append _%idstr463367%_ '"~0")))
                         (_%rtc?463371%_
                          (let ()
                            (##fast-call
                             gxc#apply-find-runtime-code
                             _%code463365%_))))
                    (if _%rtc?463371%_
                        (let* ((_%h463384%_
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-runtime-sections)))
                               (_%key463387%_ _%ctx463363%_)
                               (_%value463390%_ _%rtm463369%_))
                          (if (##structure-instance-of?
                               _%h463384%_
                               'Table::template::t)
                              (let* ((_%key463412%_
                                      (let ((_%owner463404%_ _%h463384%_)
                                            (_%candidate463406%_
                                             _%key463387%_))
                                        ((let* ((_%obj463409%_ _%owner463404%_)
                                                (__method466374
                                                 (let ()
                                                   (##fast-call
                                                    method-ref
                                                    _%obj463409%_
                                                    '|[:0:]#Table::check-argument-0|))))
                                           (if __method466374
                                               (let ()
                                                 (declare (not safe))
                                                 (__method466374
                                                  _%obj463409%_))
                                               (begin
                                                 (let ()
                                                   (declare (not safe))
                                                   (error '"Missing method"
                                                          _%obj463409%_
                                                          '|[:0:]#Table::check-argument-0|))
                                                 '#!void)))
                                         _%candidate463406%_)))
                                     (_%value463422%_
                                      (let ((_%owner463414%_ _%h463384%_)
                                            (_%candidate463416%_
                                             _%value463390%_))
                                        ((let* ((_%obj463419%_ _%owner463414%_)
                                                (__method466375
                                                 (let ()
                                                   (##fast-call
                                                    method-ref
                                                    _%obj463419%_
                                                    '|[:0:]#Table::check-argument-1|))))
                                           (if __method466375
                                               (let ()
                                                 (declare (not safe))
                                                 (__method466375
                                                  _%obj463419%_))
                                               (begin
                                                 (let ()
                                                   (declare (not safe))
                                                   (error '"Missing method"
                                                          _%obj463419%_
                                                          '|[:0:]#Table::check-argument-1|))
                                                 '#!void)))
                                         _%candidate463416%_))))
                                (##fast-call
                                 __hash-put!
                                 _%h463384%_
                                 _%key463412%_
                                 _%value463422%_))
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/compiler/driver
                                   'contract:
                                   '(Table::template? h)
                                   'value:
                                   _%h463384%_))
                                '#!void)))
                        '#!void)
                    (let ((__tmp466523 (if _%rtc?463371%_ _%rtm463369%_ '#f)))
                      (declare (not safe))
                      (_%generate-runtime-code463282%_
                       _%ctx463363%_
                       _%code463365%_
                       __tmp466523)))))
               (_%generate-runtime-code463282%_
                (lambda (_%ctx463289%_ _%code463290%_ _%rtm463291%_)
                  (let* ((_%runtime-code?463293%_ (if _%rtm463291%_ '#t '#f))
                         (_%lifts463295%_ (box '()))
                         (_%runtime-code463302%_
                          (if _%runtime-code?463293%_
                              (let ((__tmp466524
                                     (lambda ()
                                       (let ((__tmp466525
                                              (lambda ()
                                                (let ((__tmp466526
                                                       (lambda ()
                                                         (let ((__tmp466528
                                                                (lambda ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ((__tmp466530
                                 (lambda ()
                                   (let ()
                                     (##fast-call
                                      gxc#apply-generate-runtime
                                      _%code463290%_))))
                                (__tmp466529
                                 (if (let ()
                                       (declare (not safe))
                                       (gxc#current-compile-optimize))
                                     (if (eq? (let ()
                                                (declare (not safe))
                                                (gx#current-compilation-target))
                                              'C)
                                         (##structure-ref
                                          (let ()
                                            (declare (not safe))
                                            (gxc#current-compile-optimizer-info))
                                          '8
                                          gxc#optimizer-info::t
                                          '#f)
                                         '#f)
                                     '#f)))
                            (##fast-call
                             call-with-parameters__1
                             __tmp466530
                             gxc#current-compile-fixed-entries
                             __tmp466529))))
                       (__tmp466527
                        (let () (declare (not safe)) (make-hash-table-eq))))
                   (##fast-call
                    call-with-parameters__1
                    __tmp466528
                    gxc#current-compile-marks
                    __tmp466527)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   call-with-parameters__1
                                                   __tmp466526
                                                   gxc#current-compile-lift
                                                   _%lifts463295%_)))))
                                         (##fast-call
                                          call-with-parameters__1
                                          __tmp466525
                                          gx#current-expander-phi
                                          '0)))))
                                (##fast-call
                                 call-with-parameters__1
                                 __tmp466524
                                 gx#current-expander-context
                                 _%ctx463289%_))
                              '#f))
                         (_%runtime-code463304%_
                          (if _%runtime-code?463293%_
                              (if (null? (unbox _%lifts463295%_))
                                  _%runtime-code463302%_
                                  (cons 'begin
                                        (##append
                                         (reverse (unbox _%lifts463295%_))
                                         (cons _%runtime-code463302%_ '()))))
                              '#f))
                         (_%loader-code463307%_
                          (let ((__tmp466531
                                 (lambda ()
                                   (let ()
                                     (##fast-call
                                      gxc#apply-generate-loader
                                      _%code463290%_)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp466531
                             gx#current-expander-context
                             _%ctx463289%_)))
                         (_%loader-code463309%_
                          (cons 'begin
                                (cons _%loader-code463307%_
                                      (cons (if _%runtime-code?463293%_
                                                (cons 'load-module
                                                      (cons _%rtm463291%_ '()))
                                                '(begin))
                                            '()))))
                         (_%scm0463311%_
                          (gxc#compile-output-file _%ctx463289%_ '0 '".scm"))
                         (_%scmrt463313%_
                          (gxc#compile-output-file _%ctx463289%_ '#f '".scm"))
                         (_%scms463315%_
                          (gxc#compile-static-output-file _%ctx463289%_)))
                    (if _%runtime-code?463293%_
                        (gxc#compile-scm-file__0
                         _%scm0463311%_
                         (if (and _%method-modules463279%_
                                  (if (let* ((_%h463336%_
                                              _%method-modules463279%_)
                                             (_%key463339%_ _%ctx463289%_))
                                        (if (##structure-instance-of?
                                             _%h463336%_
                                             'Table::template::t)
                                            (let ((_%key463360%_
                                                   (let ((_%owner463352%_
                                                          _%h463336%_)
                                                         (_%candidate463354%_
                                                          _%key463339%_))
                                                     ((let* ((_%obj463357%_
                                                              _%owner463352%_)
                                                             (__method466376
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         method-ref
                         _%obj463357%_
                         '|[:0:]#Table::check-argument-0|))))
                (if __method466376
                    (let ()
                      (declare (not safe))
                      (__method466376 _%obj463357%_))
                    (begin
                      (let ()
                        (declare (not safe))
                        (error '"Missing method"
                               _%obj463357%_
                               '|[:0:]#Table::check-argument-0|))
                      '#!void)))
              _%candidate463354%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (##fast-call
                                               __hash-get
                                               _%h463336%_
                                               _%key463360%_))
                                            (begin
                                              (let ()
                                                (declare (not safe))
                                                (raise-contract-violation-error
                                                 '"contract violation"
                                                 'context:
                                                 'gerbil/compiler/driver
                                                 'contract:
                                                 '(Table::template? h)
                                                 'value:
                                                 _%h463336%_))
                                              '#!void)))
                                      '#f
                                      (gxc#single-entry-module?
                                       _%ctx463289%_)))
                             (cons 'begin
                                   (cons '(##meta-info
                                           cc-options
                                           "-D___SINGLE_HOST -D___SINGLE_HOST_LIMIT=4096")
                                         (cons _%runtime-code463304%_ '())))
                             _%runtime-code463304%_))
                        '#!void)
                    (let ((__tmp466532
                           (lambda ()
                             (gxc#compile-scm-file__0
                              _%scmrt463313%_
                              _%loader-code463309%_))))
                      (##fast-call
                       call-with-parameters__1
                       __tmp466532
                       gxc#current-compile-gsc-options
                       '#f))
                    (if (##file-exists? _%scms463315%_)
                        (##delete-file _%scms463315%_)
                        '#!void)
                    (if _%runtime-code?463293%_
                        (##copy-file _%scm0463311%_ _%scms463315%_)
                        (##call-with-output-file _%scms463315%_ void))
                    (gxc#collect-compile-output! _%scms463315%_)))))
        (let ((_%all-modules463284%_
               (cons _%ctx463278%_ (gxc#lift-nested-modules _%ctx463278%_))))
          (for-each
           (lambda (_%ctx463286%_)
             (let ((__tmp466533
                    (lambda ()
                      (let ()
                        (declare (not safe))
                        (_%compile1463281%_ _%ctx463286%_)))))
               (##fast-call
                call-with-parameters__1
                __tmp466533
                gxc#current-compile-decls
                '())))
           _%all-modules463284%_)))))
  (define gxc#compile-meta-code
    (lambda (_%ctx463138%_)
      (letrec ((_%compile-ssi463140%_
                (lambda (_%code463207%_)
                  (let* ((_%path463209%_
                          (gxc#compile-output-file _%ctx463138%_ '#f '".ssi"))
                         (_%prelude463221%_
                          (let* ((_%super463211%_
                                  (##structure-ref
                                   _%ctx463138%_
                                   '3
                                   gx#phi-context::t
                                   '#f))
                                 (_%$e463213%_
                                  (##structure-ref
                                   _%super463211%_
                                   '1
                                   gx#expander-context::t
                                   '#f)))
                            (if _%$e463213%_
                                (let ()
                                  (declare (not safe))
                                  (make-symbol__1 '":" _%$e463213%_))
                                ':<root>)))
                         (_%ns463223%_
                          (##structure-ref
                           _%ctx463138%_
                           '6
                           gx#module-context::t
                           '#f))
                         (_%idstr463225%_
                          (symbol->string
                           (##structure-ref
                            _%ctx463138%_
                            '1
                            gx#expander-context::t
                            '#f)))
                         (_%pkg463233%_
                          (let ((_%$e463227%_
                                 (let ()
                                   (##fast-call
                                    string-rindex__0
                                    _%idstr463225%_
                                    '#\/))))
                            (if _%$e463227%_
                                (let ((_%x463230%_ _%$e463227%_))
                                  (##string->symbol
                                   (substring _%idstr463225%_ '0 _%x463230%_)))
                                '#f)))
                         (_%rt463274%_
                          (let* ((_%h463248%_
                                  (let ()
                                    (declare (not safe))
                                    (gxc#current-compile-runtime-sections)))
                                 (_%key463251%_ _%ctx463138%_))
                            (if (##structure-instance-of?
                                 _%h463248%_
                                 'Table::template::t)
                                (let ((_%key463272%_
                                       (let ((_%owner463264%_ _%h463248%_)
                                             (_%candidate463266%_
                                              _%key463251%_))
                                         ((let* ((_%obj463269%_
                                                  _%owner463264%_)
                                                 (__method466377
                                                  (let ()
                                                    (##fast-call
                                                     method-ref
                                                     _%obj463269%_
                                                     '|[:0:]#Table::check-argument-0|))))
                                            (if __method466377
                                                (let ()
                                                  (declare (not safe))
                                                  (__method466377
                                                   _%obj463269%_))
                                                (begin
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"Missing method"
                                                           _%obj463269%_
                                                           '|[:0:]#Table::check-argument-0|))
                                                  '#!void)))
                                          _%candidate463266%_))))
                                  (##fast-call
                                   __hash-get
                                   _%h463248%_
                                   _%key463272%_))
                                (begin
                                  (let ()
                                    (declare (not safe))
                                    (raise-contract-violation-error
                                     '"contract violation"
                                     'context:
                                     'gerbil/compiler/driver
                                     'contract:
                                     '(Table::template? h)
                                     'value:
                                     _%h463248%_))
                                  '#!void)))))
                    (let ()
                      (declare (not safe))
                      (gxc#verbose '"compile " _%path463209%_))
                    (gxc#with-output-to-scheme-file
                     _%path463209%_
                     (lambda ()
                       (let ()
                         (declare (not safe))
                         (displayln '"prelude:" '" " _%prelude463221%_))
                       (if _%pkg463233%_
                           (let ()
                             (declare (not safe))
                             (displayln '"package:" '" " _%pkg463233%_))
                           '#!void)
                       (let ()
                         (declare (not safe))
                         (displayln '"namespace:" '" " _%ns463223%_))
                       (newline)
                       (pretty-print _%code463207%_)
                       (if _%rt463274%_
                           (pretty-print
                            (cons '%#call
                                  (cons (cons '%#ref (cons 'load-module '()))
                                        (cons (cons '%#quote
                                                    (cons _%rt463274%_ '()))
                                              '()))))
                           '#!void))))))
               (_%compile-phi463141%_
                (lambda (_%part463146%_)
                  (let* ((_%$%part463147463160%_ _%part463146%_)
                         (_%$%E463149463164%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%part463147463160%_
                                     '([phi-ctx phi n code])))
                            '#!void))
                         (_%$%K463150463176%_
                          (lambda (_%code463167%_
                                   _%n463168%_
                                   _%phi463169%_
                                   _%phi-ctx463170%_)
                            (let ((_%code463174%_
                                   (let ((__tmp466534
                                          (lambda ()
                                            (let ((__tmp466535
                                                   (lambda ()
                                                     (let ()
                                                       (##fast-call
                                                        gxc#generate-runtime-phi
                                                        _%code463167%_)))))
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp466535
                                               gx#current-expander-phi
                                               _%phi463169%_)))))
                                     (##fast-call
                                      call-with-parameters__1
                                      __tmp466534
                                      gx#current-expander-context
                                      _%phi-ctx463170%_))))
                              (gxc#compile-scm-file__%
                               (gxc#compile-output-file
                                (if (string? _%n463168%_)
                                    _%phi-ctx463170%_
                                    _%ctx463138%_)
                                _%n463168%_
                                '".scm")
                               _%code463174%_
                               '#t)))))
                    (if (pair? _%$%part463147463160%_)
                        (let ((_%$%hd463151463179%_
                               (##car _%$%part463147463160%_))
                              (_%$%tl463152463181%_
                               (##cdr _%$%part463147463160%_)))
                          (let ((_%phi-ctx463184%_ _%$%hd463151463179%_))
                            (if (pair? _%$%tl463152463181%_)
                                (let ((_%$%hd463153463186%_
                                       (##car _%$%tl463152463181%_))
                                      (_%$%tl463154463188%_
                                       (##cdr _%$%tl463152463181%_)))
                                  (let ((_%phi463191%_ _%$%hd463153463186%_))
                                    (if (pair? _%$%tl463154463188%_)
                                        (let ((_%$%hd463155463193%_
                                               (##car _%$%tl463154463188%_))
                                              (_%$%tl463156463195%_
                                               (##cdr _%$%tl463154463188%_)))
                                          (let ((_%n463198%_
                                                 _%$%hd463155463193%_))
                                            (if (pair? _%$%tl463156463195%_)
                                                (let ((_%$%hd463157463200%_
                                                       (##car _%$%tl463156463195%_))
                                                      (_%$%tl463158463202%_
                                                       (##cdr _%$%tl463156463195%_)))
                                                  (let ((_%code463205%_
                                                         _%$%hd463157463200%_))
                                                    (if (null? _%$%tl463158463202%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%K463150463176%_
                                                           _%code463205%_
                                                           _%n463198%_
                                                           _%phi463191%_
                                                           _%phi-ctx463184%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%E463149463164%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%E463149463164%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E463149463164%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%E463149463164%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%E463149463164%_)))))))
        (let ((_g466536_ (gxc#generate-meta-code _%ctx463138%_)))
          (begin
            #!void
            (let ((_%ssi-code463143%_ (##values-ref _g466536_ 0))
                  (_%phi-code463144%_ (##values-ref _g466536_ 1)))
              (begin
                (let ()
                  (declare (not safe))
                  (_%compile-ssi463140%_ _%ssi-code463143%_))
                (for-each _%compile-phi463141%_ _%phi-code463144%_))))))))
  (define gxc#__compile-ssxi-code
    (lambda (_%ctx463036%_ _%records463037%_)
      (let* ((_%ctx463046%_ _%ctx463036%_)
             (_%path463058%_
              (gxc#compile-output-file _%ctx463046%_ '#f '".ssxi"))
             (_%tmp463060%_
              (##string-append
               _%path463058%_
               '"."
               (number->string (##current-time-point)))))
        (let () (declare (not safe)) (gxc#verbose '"compile " _%path463058%_))
        (let ((__tmp466538
               (lambda ()
                 (##call-with-output-file
                  (cons 'path: (cons _%tmp463060%_ gxc#scheme-file-settings))
                  (lambda (_%port463064%_)
                    (let* ((_%id463074%_
                            (##unchecked-structure-ref
                             _%ctx463046%_
                             '1
                             '#f
                             '#f))
                           (_%records463077%_ _%records463037%_)
                           (_%port463080%_ _%port463064%_)
                           (_%id463084%_ _%id463074%_))
                      (##fast-call
                       gxc#__write-ssxi
                       _%id463084%_
                       _%records463077%_
                       _%port463080%_))))
                 (##rename-file _%tmp463060%_ _%path463058%_ '#t)
                 (let* ((_%h463097%_ gxc#compiled-ssxi-sources)
                        (_%key463100%_ (path-expand _%path463058%_))
                        (_%value463103%_ _%ctx463046%_)
                        (_%key463125%_
                         (let ((_%owner463117%_ _%h463097%_)
                               (_%candidate463119%_ _%key463100%_))
                           _%candidate463119%_))
                        (_%value463135%_
                         (let ((_%owner463127%_ _%h463097%_)
                               (_%candidate463129%_ _%value463103%_))
                           _%candidate463129%_)))
                   (##fast-call
                    __hash-put!
                    _%h463097%_
                    _%key463125%_
                    _%value463135%_))
                 (gxc#collect-compile-output! _%path463058%_)))
              (__tmp466537
               (lambda ()
                 (if (##file-exists? _%tmp463060%_)
                     (##delete-file _%tmp463060%_)
                     '#!void))))
          (##fast-call with-unwind-protect __tmp466538 __tmp466537)))))
  (define gxc#compile-ssxi-code
    (lambda (_%ctx463014%_ _%records463015%_)
      (let ((_%ctx463024%_ _%ctx463014%_))
        (gxc#__compile-ssxi-code _%ctx463024%_ _%records463015%_))))
  (define gxc#generate-meta-code
    (lambda (_%ctx462981%_)
      (let* ((_%state462983%_
              (let ((__obj466378
                     (##structure gxc#meta-state::t '#f '#f '#f '#f)))
                (let ()
                  (##fast-call
                   gxc#meta-state:::init!
                   __obj466378
                   _%ctx462981%_))
                __obj466378))
             (_%ssi-code463011%_
              (let* ((_%state462987%_ _%state462983%_)
                     (_%generate462991%_
                      (lambda ()
                        (let ((__tmp466539
                               (##structure-ref
                                _%ctx462981%_
                                '11
                                gx#module-context::t
                                '#f)))
                          (##fast-call
                           gxc#apply-generate-meta__%
                           '#f
                           _%state462983%_
                           __tmp466539))))
                     (_%state462998%_
                      (let ((_%val462995%_ _%state462987%_)) _%val462995%_))
                     (_%generate463007%_
                      (let ((_%val463004%_ _%generate462991%_))
                        _%val463004%_)))
                (##fast-call
                 gxc#__generate-meta-type-section
                 _%state462998%_
                 _%generate463007%_))))
        (values _%ssi-code463011%_
                (let () (##fast-call gxc#meta-state-end! _%state462983%_))))))
  (define gxc#lift-nested-modules
    (lambda (_%ctx462977%_)
      (let ((_%modules462979%_ (box '())))
        (let ((__tmp466540
               (##structure-ref _%ctx462977%_ '11 gx#module-context::t '#f)))
          (##fast-call
           gxc#apply-lift-modules__%
           '#f
           _%modules462979%_
           __tmp466540))
        (reverse (unbox _%modules462979%_)))))
  (define gxc#compile-scm-file__%
    (lambda (_%path462946%_ _%code462947%_ _%phi?462948%_)
      (let () (declare (not safe)) (gxc#verbose '"compile " _%path462946%_))
      (gxc#with-output-to-scheme-file
       _%path462946%_
       (lambda ()
         (pretty-print
          (cons 'declare
                (cons '(block)
                      (cons '(standard-bindings)
                            (cons '(extended-bindings)
                                  (if _%phi?462948%_
                                      '((inlining-limit 200))
                                      '()))))))
         (pretty-print _%code462947%_)))
      (if (or (let ()
                (declare (not safe))
                (gxc#current-compile-native-job-collector))
              (let () (declare (not safe)) (gxc#current-compile-invoke-gsc)))
          (let* ((_%job462954%_
                  (gxc#make-native-compile-job _%path462946%_ _%phi?462948%_))
                 (_%$e462956%_
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-native-job-collector))))
            (if _%$e462956%_
                (_%$e462956%_ _%job462954%_)
                (if (let ()
                      (declare (not safe))
                      (gxc#current-compile-parallel))
                    (gxc#queue-native-compile-job! _%job462954%_)
                    (gxc#execute-native-compile-job!__0 _%job462954%_))))
          '#!void)))
  (define gxc#compile-scm-file__0
    (lambda (_%path462968%_ _%code462969%_)
      (let ((_%phi?462971%_ '#f))
        (gxc#compile-scm-file__%
         _%path462968%_
         _%code462969%_
         _%phi?462971%_))))
  (define gxc#compile-scm-file
    (lambda (_g466541_ _g466542_ #!optional (_g466543_ '#!missing-argument))
      (cond ((##eq? _g466543_ '#!missing-argument)
             (gxc#compile-scm-file__0 _g466541_ _g466542_))
            (else (gxc#compile-scm-file__% _g466541_ _g466542_ _g466543_)))))
  (define gxc#gsc-link-options__%
    (lambda (_%phi?462847%_)
      (let _%lp462849%_ ((_%rest462851%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-compile-gsc-options)))
                         (_%opts462852%_ '()))
        (let* ((_%$%rest462853462873%_ _%rest462851%_)
               (_%$%else462857462881%_
                (lambda ()
                  (if (let () (declare (not safe)) (gxc#current-compile-debug))
                      (cons '"-debug-source"
                            (cons '"-track-scheme" (reverse _%opts462852%_)))
                      (reverse _%opts462852%_)))))
          (let ((_%$%K462867462924%_
                 (lambda (_%rest462922%_)
                   (let ()
                     (declare (not safe))
                     (_%lp462849%_ _%rest462922%_ _%opts462852%_))))
                (_%$%K462862462906%_
                 (lambda (_%rest462904%_)
                   (let ()
                     (declare (not safe))
                     (_%lp462849%_ _%rest462904%_ _%opts462852%_))))
                (_%$%K462859462888%_
                 (lambda (_%rest462885%_ _%opt462886%_)
                   (let ((__tmp466544 (cons _%opt462886%_ _%opts462852%_)))
                     (declare (not safe))
                     (_%lp462849%_ _%rest462885%_ __tmp466544)))))
            (if (pair? _%$%rest462853462873%_)
                (let ((_%$%tl462869462929%_ (##cdr _%$%rest462853462873%_))
                      (_%$%hd462868462927%_ (##car _%$%rest462853462873%_)))
                  (if (equal? _%$%hd462868462927%_ '"-cc-options")
                      (if (pair? _%$%tl462869462929%_)
                          (let* ((_%$%tl462871462932%_
                                  (##cdr _%$%tl462869462929%_))
                                 (_%rest462935%_ _%$%tl462871462932%_))
                            (declare (not safe))
                            (_%$%K462867462924%_ _%rest462935%_))
                          (let ((_%opt462896%_ _%$%hd462868462927%_)
                                (_%rest462898%_ _%$%tl462869462929%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K462859462888%_
                               _%rest462898%_
                               _%opt462896%_))))
                      (if (equal? _%$%hd462868462927%_ '"-ld-options")
                          (if (pair? _%$%tl462869462929%_)
                              (let* ((_%$%tl462866462914%_
                                      (##cdr _%$%tl462869462929%_))
                                     (_%rest462917%_ _%$%tl462866462914%_))
                                (declare (not safe))
                                (_%$%K462862462906%_ _%rest462917%_))
                              (let ((_%opt462896%_ _%$%hd462868462927%_)
                                    (_%rest462898%_ _%$%tl462869462929%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K462859462888%_
                                   _%rest462898%_
                                   _%opt462896%_))))
                          (let ((_%opt462896%_ _%$%hd462868462927%_)
                                (_%rest462898%_ _%$%tl462869462929%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K462859462888%_
                               _%rest462898%_
                               _%opt462896%_))))))
                (let () (declare (not safe)) (_%$%else462857462881%_))))))))
  (define gxc#gsc-link-options__0
    (lambda ()
      (let ((_%phi?462941%_ '#f)) (gxc#gsc-link-options__% _%phi?462941%_))))
  (define gxc#gsc-link-options
    (lambda (#!optional (_g466545_ '#!missing-argument))
      (cond ((##eq? _g466545_ '#!missing-argument) (gxc#gsc-link-options__0))
            (else (gxc#gsc-link-options__% _g466545_)))))
  (define gxc#gsc-cc-options__%__%
    (lambda (_%@@keywords462697%_ _%$%static?462693462698%_ _%phi?462699%_)
      (let ((_%static?462701%_
             (if (eq? _%$%static?462693462698%_ absent-value)
                 '#f
                 _%$%static?462693462698%_)))
        (if _%phi?462699%_
            (if (let () (declare (not safe)) (gxc#current-compile-debug))
                (cons '"-cc-options" (cons '"-g" '()))
                '())
            (let _%lp462703%_ ((_%rest462705%_
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-gsc-options)))
                               (_%opts462706%_ '()))
              (let* ((_%$%rest462707462733%_ _%rest462705%_)
                     (_%$%else462712462741%_
                      (lambda ()
                        (if (let ()
                              (declare (not safe))
                              (gxc#current-compile-debug))
                            (cons '"-cc-options"
                                  (cons '"-g" (reverse! _%opts462706%_)))
                            (reverse! _%opts462706%_)))))
                (let ((_%$%K462727462804%_
                       (lambda (_%rest462801%_ _%opt462802%_)
                         (if _%static?462701%_
                             (let ((__tmp466546
                                    (cons _%opt462802%_
                                          (cons '"-cc-options"
                                                _%opts462706%_))))
                               (declare (not safe))
                               (_%lp462703%_ _%rest462801%_ __tmp466546))
                             (let ()
                               (declare (not safe))
                               (_%lp462703%_ _%rest462801%_ _%opts462706%_)))))
                      (_%$%K462722462781%_
                       (lambda (_%rest462778%_ _%opt462779%_)
                         (let ((__tmp466547
                                (cons _%opt462779%_
                                      (cons '"-cc-options" _%opts462706%_))))
                           (declare (not safe))
                           (_%lp462703%_ _%rest462778%_ __tmp466547))))
                      (_%$%K462717462761%_
                       (lambda (_%rest462759%_)
                         (let ()
                           (declare (not safe))
                           (_%lp462703%_ _%rest462759%_ _%opts462706%_))))
                      (_%$%K462714462747%_
                       (lambda (_%rest462745%_)
                         (let ()
                           (declare (not safe))
                           (_%lp462703%_ _%rest462745%_ _%opts462706%_)))))
                  (if (pair? _%$%rest462707462733%_)
                      (let ((_%$%tl462729462809%_
                             (##cdr _%$%rest462707462733%_))
                            (_%$%hd462728462807%_
                             (##car _%$%rest462707462733%_)))
                        (if (equal? _%$%hd462728462807%_ '"-cc-options")
                            (if (pair? _%$%tl462729462809%_)
                                (let ((_%$%tl462731462814%_
                                       (##cdr _%$%tl462729462809%_))
                                      (_%$%hd462730462812%_
                                       (##car _%$%tl462729462809%_)))
                                  (if (equal? _%$%hd462730462812%_ '"-Bstatic")
                                      (let ((_%opt462817%_
                                             _%$%hd462730462812%_)
                                            (_%rest462819%_
                                             _%$%tl462731462814%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K462727462804%_
                                           _%rest462819%_
                                           _%opt462817%_)))
                                      (let ((_%opt462794%_
                                             _%$%hd462730462812%_)
                                            (_%rest462796%_
                                             _%$%tl462731462814%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K462722462781%_
                                           _%rest462796%_
                                           _%opt462794%_)))))
                                (let ((_%rest462753%_ _%$%tl462729462809%_))
                                  (declare (not safe))
                                  (_%$%K462714462747%_ _%rest462753%_)))
                            (if (equal? _%$%hd462728462807%_ '"-ld-options")
                                (if (pair? _%$%tl462729462809%_)
                                    (let* ((_%$%tl462721462769%_
                                            (##cdr _%$%tl462729462809%_))
                                           (_%rest462772%_
                                            _%$%tl462721462769%_))
                                      (declare (not safe))
                                      (_%$%K462717462761%_ _%rest462772%_))
                                    (let ((_%rest462753%_
                                           _%$%tl462729462809%_))
                                      (declare (not safe))
                                      (_%$%K462714462747%_ _%rest462753%_)))
                                (let ((_%rest462753%_ _%$%tl462729462809%_))
                                  (declare (not safe))
                                  (_%$%K462714462747%_ _%rest462753%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%else462712462741%_))))))))))
  (define gxc#gsc-cc-options__%__0
    (lambda (_%@@keywords462824%_ _%$%static?462693462825%_)
      (let ((_%phi?462827%_ '#f))
        (gxc#gsc-cc-options__%__%
         _%@@keywords462824%_
         _%$%static?462693462825%_
         _%phi?462827%_))))
  (define gxc#gsc-cc-options__%
    (lambda (_g466548_ _g466549_ #!optional (_g466550_ '#!missing-argument))
      (cond ((##eq? _g466550_ '#!missing-argument)
             (gxc#gsc-cc-options__%__0 _g466548_ _g466549_))
            (else (gxc#gsc-cc-options__%__% _g466548_ _g466549_ _g466550_)))))
  (define gxc#gsc-cc-options__@
    (letrec ((_g466552_
              (lambda (_g466553_
                       #!optional
                       (_g466555_ '#!missing-argument)
                       #!rest
                       _g466554_)
                (if (##vector? _g466553_)
                    (let _g466556_ ((_g466558_ _g466555_) (_g466559_ #f))
                      (cond ((##not (##pair? _g466558_))
                             (##apply gxc#gsc-cc-options__%
                                      #f
                                      absent-value
                                      _g466555_))
                            ((##keyword? (##car _g466558_))
                             (let _g466557_ ((_g466558_ _g466558_)
                                             (_g466551_ absent-value))
                               (if (##pair? _g466558_)
                                   (let ((_g466560_ (##car _g466558_))
                                         (_g466561_ (##cdr _g466558_)))
                                     (cond ((##not (##pair? _g466561_))
                                            (##apply keyword-dispatch
                                                     _g466553_
                                                     _g466552_
                                                     _g466555_))
                                           ((and (##eq? _g466560_ 'static:)
                                                 (##eq? _g466551_
                                                        absent-value))
                                            (_g466557_
                                             (##cdr _g466561_)
                                             (##car _g466561_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g466553_
                                                     _g466552_
                                                     _g466555_))))
                                   (if _g466559_
                                       (begin
                                         (##set-cdr! _g466559_ '())
                                         (##apply gxc#gsc-cc-options__%
                                                  #f
                                                  _g466551_
                                                  _g466555_))
                                       (gxc#gsc-cc-options__% #f _g466551_)))))
                            ((or (##eq? (##car _g466558_) '#!key)
                                 (##eq? (##car _g466558_) '#!rest))
                             (##apply keyword-dispatch
                                      _g466553_
                                      _g466552_
                                      _g466555_))
                            (else (_g466556_ (##cdr _g466558_) _g466558_))))
                    (##apply gxc#gsc-cc-options__%
                             _g466553_
                             (symbolic-table-ref
                              _g466553_
                              'static:
                              absent-value)
                             (if (##eq? _g466555_ '#!missing-argument)
                                 _g466554_
                                 (##cons _g466555_ _g466554_)))))))
      _g466552_))
  (define gxc#gsc-cc-options
    (lambda _%$%args462694462843%_
      (gxc#gsc-cc-options__@ '#(static:) _%$%args462694462843%_)))
  (define gxc#gsc-ld-options__%__%
    (lambda (_%@@keywords462543%_ _%$%static?462539462544%_ _%phi?462545%_)
      (let ((_%static?462547%_
             (if (eq? _%$%static?462539462544%_ absent-value)
                 '#f
                 _%$%static?462539462544%_)))
        (if _%phi?462545%_
            '()
            (let _%lp462549%_ ((_%rest462551%_
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-gsc-options)))
                               (_%opts462552%_ '()))
              (let* ((_%$%rest462553462579%_ _%rest462551%_)
                     (_%$%else462558462587%_
                      (lambda () (reverse! _%opts462552%_))))
                (let ((_%$%K462573462650%_
                       (lambda (_%rest462647%_ _%opt462648%_)
                         (if _%static?462547%_
                             (let ((__tmp466562
                                    (cons _%opt462648%_
                                          (cons '"-ld-options"
                                                _%opts462552%_))))
                               (declare (not safe))
                               (_%lp462549%_ _%rest462647%_ __tmp466562))
                             (let ()
                               (declare (not safe))
                               (_%lp462549%_ _%rest462647%_ _%opts462552%_)))))
                      (_%$%K462568462627%_
                       (lambda (_%rest462624%_ _%opt462625%_)
                         (let ((__tmp466563
                                (cons _%opt462625%_
                                      (cons '"-ld-options" _%opts462552%_))))
                           (declare (not safe))
                           (_%lp462549%_ _%rest462624%_ __tmp466563))))
                      (_%$%K462563462607%_
                       (lambda (_%rest462605%_)
                         (let ()
                           (declare (not safe))
                           (_%lp462549%_ _%rest462605%_ _%opts462552%_))))
                      (_%$%K462560462593%_
                       (lambda (_%rest462591%_)
                         (let ()
                           (declare (not safe))
                           (_%lp462549%_ _%rest462591%_ _%opts462552%_)))))
                  (if (pair? _%$%rest462553462579%_)
                      (let ((_%$%tl462575462655%_
                             (##cdr _%$%rest462553462579%_))
                            (_%$%hd462574462653%_
                             (##car _%$%rest462553462579%_)))
                        (if (equal? _%$%hd462574462653%_ '"-ld-options")
                            (if (pair? _%$%tl462575462655%_)
                                (let ((_%$%tl462577462660%_
                                       (##cdr _%$%tl462575462655%_))
                                      (_%$%hd462576462658%_
                                       (##car _%$%tl462575462655%_)))
                                  (if (equal? _%$%hd462576462658%_ '"-static")
                                      (let ((_%opt462663%_
                                             _%$%hd462576462658%_)
                                            (_%rest462665%_
                                             _%$%tl462577462660%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K462573462650%_
                                           _%rest462665%_
                                           _%opt462663%_)))
                                      (let ((_%opt462640%_
                                             _%$%hd462576462658%_)
                                            (_%rest462642%_
                                             _%$%tl462577462660%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K462568462627%_
                                           _%rest462642%_
                                           _%opt462640%_)))))
                                (let ((_%rest462599%_ _%$%tl462575462655%_))
                                  (declare (not safe))
                                  (_%$%K462560462593%_ _%rest462599%_)))
                            (if (equal? _%$%hd462574462653%_ '"-cc-options")
                                (if (pair? _%$%tl462575462655%_)
                                    (let* ((_%$%tl462567462615%_
                                            (##cdr _%$%tl462575462655%_))
                                           (_%rest462618%_
                                            _%$%tl462567462615%_))
                                      (declare (not safe))
                                      (_%$%K462563462607%_ _%rest462618%_))
                                    (let ((_%rest462599%_
                                           _%$%tl462575462655%_))
                                      (declare (not safe))
                                      (_%$%K462560462593%_ _%rest462599%_)))
                                (let ((_%rest462599%_ _%$%tl462575462655%_))
                                  (declare (not safe))
                                  (_%$%K462560462593%_ _%rest462599%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%else462558462587%_))))))))))
  (define gxc#gsc-ld-options__%__0
    (lambda (_%@@keywords462670%_ _%$%static?462539462671%_)
      (let ((_%phi?462673%_ '#f))
        (gxc#gsc-ld-options__%__%
         _%@@keywords462670%_
         _%$%static?462539462671%_
         _%phi?462673%_))))
  (define gxc#gsc-ld-options__%
    (lambda (_g466564_ _g466565_ #!optional (_g466566_ '#!missing-argument))
      (cond ((##eq? _g466566_ '#!missing-argument)
             (gxc#gsc-ld-options__%__0 _g466564_ _g466565_))
            (else (gxc#gsc-ld-options__%__% _g466564_ _g466565_ _g466566_)))))
  (define gxc#gsc-ld-options__@
    (letrec ((_g466568_
              (lambda (_g466569_
                       #!optional
                       (_g466571_ '#!missing-argument)
                       #!rest
                       _g466570_)
                (if (##vector? _g466569_)
                    (let _g466572_ ((_g466574_ _g466571_) (_g466575_ #f))
                      (cond ((##not (##pair? _g466574_))
                             (##apply gxc#gsc-ld-options__%
                                      #f
                                      absent-value
                                      _g466571_))
                            ((##keyword? (##car _g466574_))
                             (let _g466573_ ((_g466574_ _g466574_)
                                             (_g466567_ absent-value))
                               (if (##pair? _g466574_)
                                   (let ((_g466576_ (##car _g466574_))
                                         (_g466577_ (##cdr _g466574_)))
                                     (cond ((##not (##pair? _g466577_))
                                            (##apply keyword-dispatch
                                                     _g466569_
                                                     _g466568_
                                                     _g466571_))
                                           ((and (##eq? _g466576_ 'static:)
                                                 (##eq? _g466567_
                                                        absent-value))
                                            (_g466573_
                                             (##cdr _g466577_)
                                             (##car _g466577_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g466569_
                                                     _g466568_
                                                     _g466571_))))
                                   (if _g466575_
                                       (begin
                                         (##set-cdr! _g466575_ '())
                                         (##apply gxc#gsc-ld-options__%
                                                  #f
                                                  _g466567_
                                                  _g466571_))
                                       (gxc#gsc-ld-options__% #f _g466567_)))))
                            ((or (##eq? (##car _g466574_) '#!key)
                                 (##eq? (##car _g466574_) '#!rest))
                             (##apply keyword-dispatch
                                      _g466569_
                                      _g466568_
                                      _g466571_))
                            (else (_g466572_ (##cdr _g466574_) _g466574_))))
                    (##apply gxc#gsc-ld-options__%
                             _g466569_
                             (symbolic-table-ref
                              _g466569_
                              'static:
                              absent-value)
                             (if (##eq? _g466571_ '#!missing-argument)
                                 _g466570_
                                 (##cons _g466571_ _g466570_)))))))
      _g466568_))
  (define gxc#gsc-ld-options
    (lambda _%$%args462540462689%_
      (gxc#gsc-ld-options__@ '#(static:) _%$%args462540462689%_)))
  (define gxc#gsc-static-include-options
    (lambda (_%staticdir462534%_)
      (let ((_%user-staticdir462536%_
             (path-expand
              (path-expand '"lib/static" (let () (##fast-call gerbil-path))))))
        (cons '"-cc-options"
              (cons (string-append
                     '"-I "
                     _%staticdir462534%_
                     '" -I "
                     _%user-staticdir462536%_)
                    '())))))
  (define gxc#gcc-ld-options
    (lambda ()
      (let _%lp462446%_ ((_%rest462448%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-compile-gsc-options)))
                         (_%opts462449%_ '()))
        (let* ((_%$%rest462450462470%_ _%rest462448%_)
               (_%$%else462454462478%_ (lambda () _%opts462449%_)))
          (let ((_%$%K462464462521%_
                 (lambda (_%rest462519%_)
                   (let ()
                     (declare (not safe))
                     (_%lp462446%_ _%rest462519%_ _%opts462449%_))))
                (_%$%K462459462499%_
                 (lambda (_%rest462496%_ _%opt462497%_)
                   (let ((__tmp466578
                          (append _%opts462449%_
                                  (filter gxc#not-string-empty?
                                          (let ()
                                            (##fast-call
                                             string-split
                                             _%opt462497%_
                                             '#\space))))))
                     (declare (not safe))
                     (_%lp462446%_ _%rest462496%_ __tmp466578))))
                (_%$%K462456462484%_
                 (lambda (_%rest462482%_)
                   (let ()
                     (declare (not safe))
                     (_%lp462446%_ _%rest462482%_ _%opts462449%_)))))
            (if (pair? _%$%rest462450462470%_)
                (let ((_%$%tl462466462526%_ (##cdr _%$%rest462450462470%_))
                      (_%$%hd462465462524%_ (##car _%$%rest462450462470%_)))
                  (if (equal? _%$%hd462465462524%_ '"-cc-options")
                      (if (pair? _%$%tl462466462526%_)
                          (let* ((_%$%tl462468462529%_
                                  (##cdr _%$%tl462466462526%_))
                                 (_%rest462532%_ _%$%tl462468462529%_))
                            (declare (not safe))
                            (_%$%K462464462521%_ _%rest462532%_))
                          (let ((_%rest462490%_ _%$%tl462466462526%_))
                            (declare (not safe))
                            (_%$%K462456462484%_ _%rest462490%_)))
                      (if (equal? _%$%hd462465462524%_ '"-ld-options")
                          (if (pair? _%$%tl462466462526%_)
                              (let ((_%$%tl462463462509%_
                                     (##cdr _%$%tl462466462526%_))
                                    (_%$%hd462462462507%_
                                     (##car _%$%tl462466462526%_)))
                                (let ((_%opt462512%_ _%$%hd462462462507%_)
                                      (_%rest462514%_ _%$%tl462463462509%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%K462459462499%_
                                     _%rest462514%_
                                     _%opt462512%_))))
                              (let ((_%rest462490%_ _%$%tl462466462526%_))
                                (declare (not safe))
                                (_%$%K462456462484%_ _%rest462490%_)))
                          (let ((_%rest462490%_ _%$%tl462466462526%_))
                            (declare (not safe))
                            (_%$%K462456462484%_ _%rest462490%_)))))
                (let () (declare (not safe)) (_%$%else462454462478%_))))))))
  (define gxc#not-string-empty?
    (lambda (_%str462443%_)
      (not (let () (##fast-call string-empty? _%str462443%_)))))
  (define gxc#make-native-compile-job
    (lambda (_%path462436%_ _%phi?462437%_)
      (let ((_%gsc-link-opts462439%_ (gxc#gsc-link-options__% _%phi?462437%_))
            (_%gsc-cc-opts462440%_
             (gxc#gsc-cc-options__%__% '#f absent-value _%phi?462437%_))
            (_%gsc-ld-opts462441%_
             (gxc#gsc-ld-options__%__% '#f absent-value _%phi?462437%_)))
        (cons 'gsc
              (cons '1
                    (cons _%path462436%_
                          (cons (current-directory)
                                (cons (gxc#gerbil-gsc)
                                      (cons (append _%gsc-cc-opts462440%_
                                                    (append _%gsc-ld-opts462441%_
                                                            _%gsc-link-opts462439%_))
                                            '())))))))))
  (define gxc#execute-native-compile-job!__%
    (lambda (_%job462347%_ _%run462348%_)
      (let ()
        (let* ((_%$%job462350462368%_ _%job462347%_)
               (_%$%else462352462376%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"invalid native compile job" _%job462347%_))))
               (_%$%K462354462385%_
                (lambda (_%options462379%_
                         _%program462380%_
                         _%directory462381%_
                         _%path462382%_)
                  (let ((__tmp466579
                         (lambda ()
                           (_%run462348%_
                            _%program462380%_
                            (append _%options462379%_
                                    (cons _%path462382%_ '()))))))
                    (##fast-call
                     call-with-parameters__1
                     __tmp466579
                     current-directory
                     _%directory462381%_)))))
          (if (pair? _%$%job462350462368%_)
              (let ((_%$%hd462355462388%_ (##car _%$%job462350462368%_))
                    (_%$%tl462356462390%_ (##cdr _%$%job462350462368%_)))
                (if (##eq? _%$%hd462355462388%_ 'gsc)
                    (if (pair? _%$%tl462356462390%_)
                        (let ((_%$%hd462357462393%_
                               (##car _%$%tl462356462390%_))
                              (_%$%tl462358462395%_
                               (##cdr _%$%tl462356462390%_)))
                          (if (##eq? _%$%hd462357462393%_ '1)
                              (if (pair? _%$%tl462358462395%_)
                                  (let ((_%$%hd462359462398%_
                                         (##car _%$%tl462358462395%_))
                                        (_%$%tl462360462400%_
                                         (##cdr _%$%tl462358462395%_)))
                                    (let ((_%path462403%_
                                           _%$%hd462359462398%_))
                                      (if (pair? _%$%tl462360462400%_)
                                          (let ((_%$%hd462361462405%_
                                                 (##car _%$%tl462360462400%_))
                                                (_%$%tl462362462407%_
                                                 (##cdr _%$%tl462360462400%_)))
                                            (let ((_%directory462410%_
                                                   _%$%hd462361462405%_))
                                              (if (pair? _%$%tl462362462407%_)
                                                  (let ((_%$%hd462363462412%_
                                                         (##car _%$%tl462362462407%_))
                                                        (_%$%tl462364462414%_
                                                         (##cdr _%$%tl462362462407%_)))
                                                    (let ((_%program462417%_
                                                           _%$%hd462363462412%_))
                                                      (if (pair? _%$%tl462364462414%_)
                                                          (let ((_%$%hd462365462419%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%tl462364462414%_))
                        (_%$%tl462366462421%_ (##cdr _%$%tl462364462414%_)))
                    (let ((_%options462424%_ _%$%hd462365462419%_))
                      (if (null? _%$%tl462366462421%_)
                          (let ()
                            (declare (not safe))
                            (_%$%K462354462385%_
                             _%options462424%_
                             _%program462417%_
                             _%directory462410%_
                             _%path462403%_))
                          (let ()
                            (declare (not safe))
                            (_%$%else462352462376%_)))))
                  (let () (declare (not safe)) (_%$%else462352462376%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else462352462376%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else462352462376%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else462352462376%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else462352462376%_))))
                        (let () (declare (not safe)) (_%$%else462352462376%_)))
                    (let () (declare (not safe)) (_%$%else462352462376%_))))
              (let () (declare (not safe)) (_%$%else462352462376%_))))
        '#!void)))
  (define gxc#execute-native-compile-job!__0
    (lambda (_%job462429%_)
      (let ((_%run462431%_ gxc#invoke))
        (gxc#execute-native-compile-job!__% _%job462429%_ _%run462431%_))))
  (define gxc#execute-native-compile-job!
    (lambda (_g466580_ #!optional (_g466581_ '#!missing-argument))
      (cond ((##eq? _g466581_ '#!missing-argument)
             (gxc#execute-native-compile-job!__0 _g466580_))
            (else (gxc#execute-native-compile-job!__% _g466580_ _g466581_)))))
  (define gxc#queue-native-compile-job!
    (lambda (_%job462278%_)
      (let ()
        (let* ((_%$%job462280462298%_ _%job462278%_)
               (_%$%else462282462306%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"invalid native compile job" _%job462278%_))))
               (_%$%K462284462313%_
                (lambda (_%directory462309%_ _%path462310%_)
                  (let ((__tmp466583
                         (lambda ()
                           (gxc#execute-native-compile-job!__0 _%job462278%_)))
                        (__tmp466582
                         (file-size
                          (path-expand _%path462310%_ _%directory462309%_))))
                    (##fast-call
                     gxc#queue-compile-job!
                     __tmp466583
                     _%job462278%_
                     __tmp466582)))))
          (if (pair? _%$%job462280462298%_)
              (let ((_%$%hd462285462316%_ (##car _%$%job462280462298%_))
                    (_%$%tl462286462318%_ (##cdr _%$%job462280462298%_)))
                (if (##eq? _%$%hd462285462316%_ 'gsc)
                    (if (pair? _%$%tl462286462318%_)
                        (let ((_%$%hd462287462321%_
                               (##car _%$%tl462286462318%_))
                              (_%$%tl462288462323%_
                               (##cdr _%$%tl462286462318%_)))
                          (if (##eq? _%$%hd462287462321%_ '1)
                              (if (pair? _%$%tl462288462323%_)
                                  (let ((_%$%hd462289462326%_
                                         (##car _%$%tl462288462323%_))
                                        (_%$%tl462290462328%_
                                         (##cdr _%$%tl462288462323%_)))
                                    (let ((_%path462331%_
                                           _%$%hd462289462326%_))
                                      (if (pair? _%$%tl462290462328%_)
                                          (let ((_%$%hd462291462333%_
                                                 (##car _%$%tl462290462328%_))
                                                (_%$%tl462292462335%_
                                                 (##cdr _%$%tl462290462328%_)))
                                            (let ((_%directory462338%_
                                                   _%$%hd462291462333%_))
                                              (if (pair? _%$%tl462292462335%_)
                                                  (let ((_%$%tl462294462340%_
                                                         (##cdr _%$%tl462292462335%_)))
                                                    (if (pair? _%$%tl462294462340%_)
                                                        (let ((_%$%tl462296462343%_
                                                               (##cdr _%$%tl462294462340%_)))
                                                          (if (null? _%$%tl462296462343%_)
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (_%$%K462284462313%_
                         _%directory462338%_
                         _%path462331%_))
                      (let () (declare (not safe)) (_%$%else462282462306%_))))
                (let () (declare (not safe)) (_%$%else462282462306%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else462282462306%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else462282462306%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else462282462306%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else462282462306%_))))
                        (let () (declare (not safe)) (_%$%else462282462306%_)))
                    (let () (declare (not safe)) (_%$%else462282462306%_))))
              (let () (declare (not safe)) (_%$%else462282462306%_))))
        '#!void)))
  (define gxc#gsc-compile-file
    (lambda (_%path462275%_ _%phi?462276%_)
      (gxc#execute-native-compile-job!__0
       (gxc#make-native-compile-job _%path462275%_ _%phi?462276%_))))
  (define gxc#compile-output-file
    (lambda (_%ctx462257%_ _%n462258%_ _%ext462259%_)
      (letrec ((_%section-string462261%_
                (lambda (_%n462269%_)
                  (if (number? _%n462269%_)
                      (##number->string _%n462269%_)
                      (if (symbol? _%n462269%_)
                          (##symbol->string _%n462269%_)
                          (if (string? _%n462269%_)
                              _%n462269%_
                              (let ()
                                (declare (not safe))
                                (gxc#raise-compile-error
                                 '"Unexpected section"
                                 _%n462269%_))))))))
        (let* ((_%base462263%_
                (let ()
                  (##fast-call gxc#compile-module-output-base _%ctx462257%_)))
               (_%path462265%_
                (if _%n462258%_
                    (string-append
                     _%base462263%_
                     '"~"
                     (let ()
                       (declare (not safe))
                       (_%section-string462261%_ _%n462258%_))
                     _%ext462259%_)
                    (string-append _%base462263%_ _%ext462259%_))))
          (let ((__tmp466584
                 (lambda ()
                   (let ((__tmp466585 (path-directory _%path462265%_)))
                     (##fast-call create-directory*__0 __tmp466585)))))
            (##fast-call with-lock gxc#+driver-mutex+ __tmp466584))
          _%path462265%_))))
  (define gxc#compile-static-output-file
    (lambda (_%ctx462238%_)
      (letrec ((_%file-name462240%_
                (lambda (_%id462255%_)
                  (##string-append
                   (gxc#static-module-name _%id462255%_)
                   '".scm")))
               (_%file-path462241%_
                (lambda ()
                  (let* ((_%file462247%_
                          (let ((__tmp466586
                                 (##structure-ref
                                  _%ctx462238%_
                                  '1
                                  gx#expander-context::t
                                  '#f)))
                            (declare (not safe))
                            (_%file-name462240%_ __tmp466586)))
                         (_%$e462249%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-compile-output-dir))))
                    (if _%$e462249%_
                        (let ((_%outdir462252%_ _%$e462249%_))
                          (path-expand
                           _%file462247%_
                           (path-expand '"static" _%outdir462252%_)))
                        (path-expand _%file462247%_ '"static"))))))
        (let ((_%path462243%_
               (let () (declare (not safe)) (_%file-path462241%_))))
          (let ((__tmp466587
                 (lambda ()
                   (let ((__tmp466588 (path-directory _%path462243%_)))
                     (##fast-call create-directory*__0 __tmp466588)))))
            (##fast-call with-lock gxc#+driver-mutex+ __tmp466587))
          _%path462243%_))))
  (define gxc#compile-exe-output-file
    (lambda (_%ctx462231%_ _%opts462232%_)
      (let ((_%$e462234%_
             (let () (##fast-call pgetq__0 'output-file: _%opts462232%_))))
        (if _%$e462234%_
            _%$e462234%_
            (path-strip-directory
             (symbol->string
              (##structure-ref
               _%ctx462231%_
               '1
               gx#expander-context::t
               '#f)))))))
  (define gxc#static-module-name
    (lambda (_%idstr462221%_)
      (if (string? _%idstr462221%_)
          (let* ((_%str462224%_
                  (let ()
                    (##fast-call gxc#module-id->path-string _%idstr462221%_)))
                 (_%strs462226%_
                  (let () (##fast-call __string-split _%str462224%_ '#\/))))
            (##fast-call __string-join _%strs462226%_ '"__"))
          (if (symbol? _%idstr462221%_)
              (gxc#static-module-name (##symbol->string _%idstr462221%_))
              (let ()
                (declare (not safe))
                (error '"Bad module id" _%idstr462221%_))))))
  (define gxc#gerbil-enable-shared?
    (lambda ()
      (member '"--enable-shared"
              (let ((__tmp466589 (configure-command-string)))
                (##fast-call __string-split __tmp466589 '#\')))))
  (define gxc#invoke__%
    (lambda (_%@@keywords462187%_
             _%$%stdout-redirection462183462188%_
             _%$%stderr-redirection462184462189%_
             _%program462190%_
             _%args462191%_)
      (let* ((_%stdout-redirection462193%_
              (if (eq? _%$%stdout-redirection462183462188%_ absent-value)
                  '#f
                  _%$%stdout-redirection462183462188%_))
             (_%stderr-redirection462195%_
              (if (eq? _%$%stderr-redirection462184462189%_ absent-value)
                  '#f
                  _%$%stderr-redirection462184462189%_)))
        (let ((__tmp466590 (cons _%program462190%_ _%args462191%_)))
          (declare (not safe))
          (gxc#verbose '"invoke " __tmp466590))
        (let* ((_%proc462197%_
                (open-process
                 (cons 'path:
                       (cons _%program462190%_
                             (cons 'arguments:
                                   (cons _%args462191%_
                                         (cons 'stdout-redirection:
                                               (cons _%stdout-redirection462193%_
                                                     (cons 'stderr-redirection:
                                                           (cons _%stderr-redirection462195%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
               (_%output462202%_
                (if (or _%stdout-redirection462193%_
                        _%stderr-redirection462195%_)
                    (read-line _%proc462197%_ '#f)
                    '#f))
               (_%status462205%_ (process-status _%proc462197%_)))
          (##close-port _%proc462197%_)
          (if (zero? _%status462205%_)
              '#!void
              (begin
                (display _%output462202%_)
                (let ((__tmp466591 (cons _%program462190%_ _%args462191%_)))
                  (declare (not safe))
                  (gxc#raise-compile-error
                   '"Compilation error; process exit with nonzero status"
                   __tmp466591
                   _%status462205%_))))))))
  (define gxc#invoke__@
    (letrec ((_g466594_
              (lambda (_g466595_
                       #!optional
                       (_g466597_ '#!missing-argument)
                       #!rest
                       _g466596_)
                (if (##vector? _g466595_)
                    (let _g466598_ ((_g466600_ _g466597_) (_g466601_ #f))
                      (cond ((##not (##pair? _g466600_))
                             (##apply gxc#invoke__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g466597_))
                            ((##keyword? (##car _g466600_))
                             (let _g466599_ ((_g466600_ _g466600_)
                                             (_g466592_ absent-value)
                                             (_g466593_ absent-value))
                               (if (##pair? _g466600_)
                                   (let ((_g466602_ (##car _g466600_))
                                         (_g466603_ (##cdr _g466600_)))
                                     (cond ((##not (##pair? _g466603_))
                                            (##apply keyword-dispatch
                                                     _g466595_
                                                     _g466594_
                                                     _g466597_))
                                           ((and (##eq? _g466602_
                                                        'stdout-redirection:)
                                                 (##eq? _g466592_
                                                        absent-value))
                                            (_g466599_
                                             (##cdr _g466603_)
                                             (##car _g466603_)
                                             _g466593_))
                                           ((and (##eq? _g466602_
                                                        'stderr-redirection:)
                                                 (##eq? _g466593_
                                                        absent-value))
                                            (_g466599_
                                             (##cdr _g466603_)
                                             _g466592_
                                             (##car _g466603_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g466595_
                                                     _g466594_
                                                     _g466597_))))
                                   (if _g466601_
                                       (begin
                                         (##set-cdr! _g466601_ '())
                                         (##apply gxc#invoke__%
                                                  #f
                                                  _g466592_
                                                  _g466593_
                                                  _g466597_))
                                       (gxc#invoke__%
                                        #f
                                        _g466592_
                                        _g466593_)))))
                            ((or (##eq? (##car _g466600_) '#!key)
                                 (##eq? (##car _g466600_) '#!rest))
                             (##apply keyword-dispatch
                                      _g466595_
                                      _g466594_
                                      _g466597_))
                            (else (_g466598_ (##cdr _g466600_) _g466600_))))
                    (##apply gxc#invoke__%
                             _g466595_
                             (symbolic-table-ref
                              _g466595_
                              'stdout-redirection:
                              absent-value)
                             (symbolic-table-ref
                              _g466595_
                              'stderr-redirection:
                              absent-value)
                             (if (##eq? _g466597_ '#!missing-argument)
                                 _g466596_
                                 (##cons _g466597_ _g466596_)))))))
      _g466594_))
  (define gxc#invoke
    (lambda _%$%args462185462217%_
      (gxc#invoke__@
       '#(stderr-redirection: stdout-redirection:)
       _%$%args462185462217%_))))
