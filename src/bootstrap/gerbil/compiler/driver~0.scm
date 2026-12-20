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
    (lambda (_%path465867%_)
      (if (let () (declare (not safe)) (gxc#current-compile-output-collector))
          ((let () (declare (not safe)) (gxc#current-compile-output-collector))
           _%path465867%_)
          '#!void)))
  (define gxc#with-output-to-scheme-file
    (lambda (_%path465864%_ _%fun465865%_)
      (with-output-to-file
       (cons 'path: (cons _%path465864%_ gxc#scheme-file-settings))
       _%fun465865%_)
      (gxc#collect-compile-output! _%path465864%_)))
  (define gxc#ModuleDependencies::t
    (let ((__tmp466036 (list))
          (__tmp466035
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#ModuleDependencies::t
       'ModuleDependencies
       __tmp466036
       '(id imports)
       __tmp466035
       '#f)))
  (define gxc#ModuleDependencies?
    (let () (##fast-call __make-class-predicate gxc#ModuleDependencies::t)))
  (define gxc#make-ModuleDependencies
    (lambda _%$args465861%_
      (##apply make-instance gxc#ModuleDependencies::t _%$args465861%_)))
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
    (lambda (_%id465832%_)
      (let* ((_%id465841%_ _%id465832%_)
             (_%name465853%_ (##symbol->string _%id465841%_))
             (_%$e465855%_
              (let () (##fast-call string-index__0 _%name465853%_ '#\~))))
        (if _%$e465855%_
            (let* ((_%ix465858%_ _%$e465855%_)
                   (__tmp466037 (substring _%name465853%_ '0 _%ix465858%_)))
              (##fast-call make-symbol__0 __tmp466037))
            _%id465841%_))))
  (define gxc#module-file-id
    (lambda (_%id465808%_)
      (let ((_%id465820%_
             (let ((_%val465817%_ _%id465808%_))
               (if (symbol? _%val465817%_)
                   _%val465817%_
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
                        _%val465817%_))
                     '#!void)))))
        (gxc#__module-file-id _%id465820%_))))
  (define gxc#dependency-source-contents
    (let () (declare (not safe)) (make-hash-table-eq 'weak-keys: '#t)))
  (define gxc#for-each-module-dependency
    (lambda (_%ctx465664%_ _%proc465665%_)
      (let ((_%id465681%_
             (let* ((_%id465667%_
                     (##structure-ref
                      _%ctx465664%_
                      '1
                      gx#expander-context::t
                      '#f))
                    (_%id465674%_
                     (let ((_%val465671%_ _%id465667%_))
                       (if (symbol? _%val465671%_)
                           _%val465671%_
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
                                _%val465671%_))
                             '#!void)))))
               (gxc#__module-file-id _%id465674%_)))
            (_%seen465683%_
             (let () (declare (not safe)) (make-hash-table-eq))))
        (letrec ((_%visit-module465685%_
                  (lambda (_%mod465724%_)
                    (if (let* ((_%h465732%_ _%seen465683%_)
                               (_%key465735%_ _%mod465724%_)
                               (_%key465756%_
                                (let ((_%owner465748%_ _%h465732%_)
                                      (_%candidate465750%_ _%key465735%_))
                                  _%candidate465750%_)))
                          (##fast-call __hash-get _%h465732%_ _%key465756%_))
                        '#!void
                        (begin
                          (let* ((_%h465763%_ _%seen465683%_)
                                 (_%key465766%_ _%mod465724%_)
                                 (_%value465769%_ '#t)
                                 (_%key465791%_
                                  (let ((_%owner465783%_ _%h465763%_)
                                        (_%candidate465785%_ _%key465766%_))
                                    _%candidate465785%_))
                                 (_%value465801%_
                                  (let ((_%owner465793%_ _%h465763%_)
                                        (_%candidate465795%_ _%value465769%_))
                                    _%candidate465795%_)))
                            (##fast-call
                             __hash-put!
                             _%h465763%_
                             _%key465791%_
                             _%value465801%_))
                          (let ((_%$%prelude465802465804%_
                                 (let ()
                                   (##fast-call
                                    gx#core-context-prelude__%
                                    _%mod465724%_))))
                            (if _%$%prelude465802465804%_
                                (let ((_%prelude465806%_
                                       _%$%prelude465802465804%_))
                                  (declare (not safe))
                                  (_%visit465686%_ _%prelude465806%_))
                                '#f))
                          (for-each
                           _%visit465686%_
                           (##structure-ref
                            _%mod465724%_
                            '8
                            gx#module-context::t
                            '#f))
                          (for-each
                           _%visit-module465685%_
                           (##structure-ref
                            _%mod465724%_
                            '12
                            gx#module-context::t
                            '#f))))))
                 (_%visit465686%_
                  (lambda (_%in465688%_)
                    (if (or (##structure-instance-of?
                             _%in465688%_
                             'gx#module-context::t)
                            (##structure-instance-of?
                             _%in465688%_
                             'gx#prelude-context::t))
                        (let ((_%$%dependency465693465695%_
                               (##structure-ref
                                _%in465688%_
                                '1
                                gx#expander-context::t
                                '#f)))
                          (if _%$%dependency465693465695%_
                              (let* ((_%dependency465697%_
                                      _%$%dependency465693465695%_)
                                     (_%owner465717%_
                                      (let* ((_%id465699%_
                                              _%dependency465697%_)
                                             (_%id465706%_
                                              (let ((_%val465703%_
                                                     _%id465699%_))
                                                (if (symbol? _%val465703%_)
                                                    _%val465703%_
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
                                                         _%val465703%_))
                                                      '#!void)))))
                                        (gxc#__module-file-id _%id465706%_))))
                                (if (eq? _%owner465717%_ _%id465681%_)
                                    (if (##structure-instance-of?
                                         _%in465688%_
                                         'gx#module-context::t)
                                        (let ()
                                          (declare (not safe))
                                          (_%visit-module465685%_
                                           _%in465688%_))
                                        '#!void)
                                    (_%proc465665%_
                                     _%owner465717%_
                                     _%in465688%_)))
                              '#f))
                        (if (##structure-direct-instance-of?
                             _%in465688%_
                             'gx#module-import::t)
                            (let ((__tmp466038
                                   (##unchecked-structure-ref
                                    _%in465688%_
                                    '1
                                    '#f
                                    '#f)))
                              (declare (not safe))
                              (_%visit465686%_ __tmp466038))
                            (if (##structure-direct-instance-of?
                                 _%in465688%_
                                 'gx#module-export::t)
                                (let ((__tmp466039
                                       (##unchecked-structure-ref
                                        _%in465688%_
                                        '1
                                        '#f
                                        '#f)))
                                  (declare (not safe))
                                  (_%visit465686%_ __tmp466039))
                                (if (##structure-direct-instance-of?
                                     _%in465688%_
                                     'gx#import-set::t)
                                    (let ((__tmp466040
                                           (##unchecked-structure-ref
                                            _%in465688%_
                                            '1
                                            '#f
                                            '#f)))
                                      (declare (not safe))
                                      (_%visit465686%_ __tmp466040))
                                    (let ()
                                      (declare (not safe))
                                      (gxc#raise-compile-error
                                       '"unexpected module import"
                                       _%in465688%_)))))))))
          (let ()
            (declare (not safe))
            (_%visit-module465685%_ _%ctx465664%_))))))
  (define gxc#__module-source-file?
    (lambda (_%path465638%_)
      (let* ((_%path465647%_ _%path465638%_)
             (_%ext465659%_ (path-extension _%path465647%_))
             (_%$e465661%_ (equal? _%ext465659%_ '".ss")))
        (if _%$e465661%_ _%$e465661%_ (equal? _%ext465659%_ '".sld")))))
  (define gxc#module-source-file?
    (lambda (_%path465614%_)
      (let ((_%path465626%_
             (let ((_%val465623%_ _%path465614%_))
               (if (string? _%val465623%_)
                   _%val465623%_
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
                        _%val465623%_))
                     '#!void)))))
        (gxc#__module-source-file? _%path465626%_))))
  (define gxc#__module-source-changed?
    (lambda (_%ctx465499%_ _%file465500%_)
      (let* ((_%file465509%_ _%file465500%_)
             (_%text465525%_
              (if (##file-exists? _%file465509%_)
                  (let ((__tmp466041
                         (lambda (_%$%g465520465522%_)
                           (read-line _%$%g465520465522%_ '#f))))
                    (##fast-call
                     gx#call-with-input-source-file
                     _%file465509%_
                     __tmp466041))
                  '#f)))
        (if _%text465525%_
            (let ((_%$e465561%_
                   (let* ((_%h465535%_ gxc#dependency-source-contents)
                          (_%key465538%_ _%ctx465499%_)
                          (_%key465559%_
                           (let ((_%owner465551%_ _%h465535%_)
                                 (_%candidate465553%_ _%key465538%_))
                             _%candidate465553%_)))
                     (##fast-call __hash-get _%h465535%_ _%key465559%_))))
              (if _%$e465561%_
                  (let ((_%old465564%_ _%$e465561%_))
                    (not (equal? _%old465564%_ _%text465525%_)))
                  (let ()
                    (let* ((_%h465574%_ gxc#dependency-source-contents)
                           (_%key465577%_ _%ctx465499%_)
                           (_%value465580%_ _%text465525%_)
                           (_%key465602%_
                            (let ((_%owner465594%_ _%h465574%_)
                                  (_%candidate465596%_ _%key465577%_))
                              _%candidate465596%_))
                           (_%value465612%_
                            (let ((_%owner465604%_ _%h465574%_)
                                  (_%candidate465606%_ _%value465580%_))
                              _%candidate465606%_)))
                      (##fast-call
                       __hash-put!
                       _%h465574%_
                       _%key465602%_
                       _%value465612%_))
                    '#f)))
            '#t))))
  (define gxc#module-source-changed?
    (lambda (_%ctx465474%_ _%file465475%_)
      (let ((_%file465487%_
             (let ((_%val465484%_ _%file465475%_))
               (if (string? _%val465484%_)
                   _%val465484%_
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
                        _%val465484%_))
                     '#!void)))))
        (gxc#__module-source-changed? _%ctx465474%_ _%file465487%_))))
  (define gxc#__module-stale-source
    (lambda (_%ctx465220%_
             _%path465221%_
             _%checked465222%_
             _%import-source465223%_)
      (let ((_%val465458%_
             (let ((_%path465232%_ _%path465221%_))
               (letrec ((_%visit465244%_
                         (lambda (_%ctx465246%_)
                           (if (let* ((_%h465256%_ _%checked465222%_)
                                      (_%key465259%_ _%ctx465246%_))
                                 (if (##structure-instance-of?
                                      _%h465256%_
                                      'Table::template::t)
                                     (let ((_%key465280%_
                                            (let ((_%owner465272%_ _%h465256%_)
                                                  (_%candidate465274%_
                                                   _%key465259%_))
                                              ((let* ((_%obj465277%_
                                                       _%owner465272%_)
                                                      (__method466021
                                                       (let ()
                                                         (##fast-call
                                                          method-ref
                                                          _%obj465277%_
                                                          '|[:0:]#Table::check-argument-0|))))
                                                 (if __method466021
                                                     (let ()
                                                       (declare (not safe))
                                                       (__method466021
                                                        _%obj465277%_))
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (error '"Missing method"
                                                                _%obj465277%_
                                                                '|[:0:]#Table::check-argument-0|))
                                                       '#!void)))
                                               _%candidate465274%_))))
                                       (##fast-call
                                        __hash-key?
                                        _%h465256%_
                                        _%key465280%_))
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
                                          _%h465256%_))
                                       '#!void)))
                               (let* ((_%h465289%_ _%checked465222%_)
                                      (_%key465292%_ _%ctx465246%_))
                                 (if (##structure-instance-of?
                                      _%h465289%_
                                      'Table::template::t)
                                     (let ((_%key465313%_
                                            (let ((_%owner465305%_ _%h465289%_)
                                                  (_%candidate465307%_
                                                   _%key465292%_))
                                              ((let* ((_%obj465310%_
                                                       _%owner465305%_)
                                                      (__method466026
                                                       (let ()
                                                         (##fast-call
                                                          method-ref
                                                          _%obj465310%_
                                                          '|[:0:]#Table::check-argument-0|))))
                                                 (if __method466026
                                                     (let ()
                                                       (declare (not safe))
                                                       (__method466026
                                                        _%obj465310%_))
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (error '"Missing method"
                                                                _%obj465310%_
                                                                '|[:0:]#Table::check-argument-0|))
                                                       '#!void)))
                                               _%candidate465307%_))))
                                       (##fast-call
                                        __hash-ref__case0
                                        _%h465289%_
                                        _%key465313%_))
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
                                          _%h465289%_))
                                       '#!void)))
                               (let ((_%file465315%_
                                      (if (##structure-instance-of?
                                           _%ctx465246%_
                                           'gx#prelude-context::t)
                                          (##unchecked-structure-ref
                                           _%ctx465246%_
                                           '6
                                           '#f
                                           '#f)
                                          (let ()
                                            (##fast-call
                                             gx#module-source-path
                                             _%ctx465246%_)))))
                                 (let* ((_%h465323%_ _%checked465222%_)
                                        (_%key465326%_ _%ctx465246%_)
                                        (_%value465329%_ '#f))
                                   (if (##structure-instance-of?
                                        _%h465323%_
                                        'Table::template::t)
                                       (let* ((_%key465351%_
                                               (let ((_%owner465343%_
                                                      _%h465323%_)
                                                     (_%candidate465345%_
                                                      _%key465326%_))
                                                 ((let* ((_%obj465348%_
                                                          _%owner465343%_)
                                                         (__method466022
                                                          (let ()
                                                            (##fast-call
                                                             method-ref
                                                             _%obj465348%_
                                                             '|[:0:]#Table::check-argument-0|))))
                                                    (if __method466022
                                                        (let ()
                                                          (declare (not safe))
                                                          (__method466022
                                                           _%obj465348%_))
                                                        (begin
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (error '"Missing method"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%obj465348%_
                           '|[:0:]#Table::check-argument-0|))
                  '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%candidate465345%_)))
                                              (_%value465361%_
                                               (let ((_%owner465353%_
                                                      _%h465323%_)
                                                     (_%candidate465355%_
                                                      _%value465329%_))
                                                 ((let* ((_%obj465358%_
                                                          _%owner465353%_)
                                                         (__method466023
                                                          (let ()
                                                            (##fast-call
                                                             method-ref
                                                             _%obj465358%_
                                                             '|[:0:]#Table::check-argument-1|))))
                                                    (if __method466023
                                                        (let ()
                                                          (declare (not safe))
                                                          (__method466023
                                                           _%obj465358%_))
                                                        (begin
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (error '"Missing method"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%obj465358%_
                           '|[:0:]#Table::check-argument-1|))
                  '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%candidate465355%_))))
                                         (##fast-call
                                          __hash-put!
                                          _%h465323%_
                                          _%key465351%_
                                          _%value465361%_))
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
                                            _%h465323%_))
                                         '#!void)))
                                 (if (string? _%file465315%_)
                                     (if (or (equal? _%file465315%_
                                                     _%path465232%_)
                                             (let* ((_%path465366%_
                                                     _%file465315%_)
                                                    (_%path465373%_
                                                     (let ((_%val465370%_
                                                            _%path465366%_))
                                                       _%val465370%_)))
                                               (gxc#__module-source-file?
                                                _%path465373%_)))
                                         (let ((_%changed465410%_
                                                (if (let* ((_%ctx465380%_
                                                            _%ctx465246%_)
                                                           (_%file465383%_
                                                            _%file465315%_)
                                                           (_%file465390%_
                                                            (let ((_%val465387%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%file465383%_))
                      _%val465387%_)))
              (gxc#__module-source-changed? _%ctx465380%_ _%file465390%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%file465315%_
                                                    (if (##structure-instance-of?
                                                         _%ctx465246%_
                                                         'gx#prelude-context::t)
                                                        (let ((__tmp466042
                                                               (_%import-source465223%_
                                                                _%file465315%_
                                                                '#f)))
                                                          (declare (not safe))
                                                          (_%visit465244%_
                                                           __tmp466042))
                                                        (##call-with-current-continuation
                                                         (lambda (_%return465400%_)
                                                           (gxc#for-each-module-dependency
                                                            _%ctx465246%_
                                                            (lambda (_%_465402%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%dep465403%_)
                      (let ((_%$%source465404465406%_
                             (let ()
                               (declare (not safe))
                               (_%visit465244%_ _%dep465403%_))))
                        (if _%$%source465404465406%_
                            (let ((_%source465408%_ _%$%source465404465406%_))
                              (_%return465400%_ _%source465408%_))
                            '#f))))
                   '#f))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let* ((_%h465418%_
                                                   _%checked465222%_)
                                                  (_%key465421%_ _%ctx465246%_)
                                                  (_%value465424%_
                                                   _%changed465410%_))
                                             (if (##structure-instance-of?
                                                  _%h465418%_
                                                  'Table::template::t)
                                                 (let* ((_%key465446%_
                                                         (let ((_%owner465438%_
                                                                _%h465418%_)
                                                               (_%candidate465440%_
                                                                _%key465421%_))
                                                           ((let* ((_%obj465443%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%owner465438%_)
                           (__method466024
                            (let ()
                              (##fast-call
                               method-ref
                               _%obj465443%_
                               '|[:0:]#Table::check-argument-0|))))
                      (if __method466024
                          (let ()
                            (declare (not safe))
                            (__method466024 _%obj465443%_))
                          (begin
                            (let ()
                              (declare (not safe))
                              (error '"Missing method"
                                     _%obj465443%_
                                     '|[:0:]#Table::check-argument-0|))
                            '#!void)))
                    _%candidate465440%_)))
                (_%value465456%_
                 (let ((_%owner465448%_ _%h465418%_)
                       (_%candidate465450%_ _%value465424%_))
                   ((let* ((_%obj465453%_ _%owner465448%_)
                           (__method466025
                            (let ()
                              (##fast-call
                               method-ref
                               _%obj465453%_
                               '|[:0:]#Table::check-argument-1|))))
                      (if __method466025
                          (let ()
                            (declare (not safe))
                            (__method466025 _%obj465453%_))
                          (begin
                            (let ()
                              (declare (not safe))
                              (error '"Missing method"
                                     _%obj465453%_
                                     '|[:0:]#Table::check-argument-1|))
                            '#!void)))
                    _%candidate465450%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    __hash-put!
                                                    _%h465418%_
                                                    _%key465446%_
                                                    _%value465456%_))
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
                                                      _%h465418%_))
                                                   '#!void)))
                                           _%changed465410%_)
                                         '#f)
                                     '#f))))))
                 (let ()
                   (declare (not safe))
                   (_%visit465244%_ _%ctx465220%_))))))
        (if (or (not _%val465458%_) (string? _%val465458%_))
            _%val465458%_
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
                 _%val465458%_))
              '#!void)))))
  (define gxc#module-stale-source
    (lambda (_%ctx465185%_
             _%path465186%_
             _%checked465187%_
             _%import-source465188%_)
      (let ((_%path465200%_
             (let ((_%val465197%_ _%path465186%_))
               (if (string? _%val465197%_)
                   _%val465197%_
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
                        _%val465197%_))
                     '#!void)))))
        (gxc#__module-stale-source
         _%ctx465185%_
         _%path465200%_
         _%checked465187%_
         _%import-source465188%_))))
  (define gxc#__module-build-dependencies__%
    (lambda (_%path465010%_ _%checked465011%_)
      (let* ((_%path465020%_ _%path465010%_)
             (_%checked465025%_ _%checked465011%_))
        (if (or (let* ((_%path465035%_ _%path465020%_)
                       (_%path465042%_
                        (let ((_%val465039%_ _%path465035%_)) _%val465039%_)))
                  (gxc#__module-source-file? _%path465042%_))
                (equal? (path-extension _%path465020%_) '".ssi"))
            (let ((_%import465052%_
                   (let ()
                     (declare (not safe))
                     (gx#current-expander-module-import)))
                  (_%imports465053%_
                   (let () (declare (not safe)) (make-hash-table-eq))))
              (letrec ((_%stale?465055%_
                        (lambda (_%ctx465147%_)
                          (let* ((_%ctx465149%_ _%ctx465147%_)
                                 (_%path465152%_ _%path465020%_)
                                 (_%checked465155%_ _%checked465025%_)
                                 (_%import-source465158%_ _%import465052%_)
                                 (_%path465165%_
                                  (let ((_%val465162%_ _%path465152%_))
                                    _%val465162%_)))
                            (gxc#__module-stale-source
                             _%ctx465149%_
                             _%path465165%_
                             _%checked465155%_
                             _%import-source465158%_))))
                       (_%fresh-import465056%_
                        (lambda (_%source465137%_ _%reload?465138%_)
                          (let ((_%ctx465140%_
                                 (_%import465052%_
                                  _%source465137%_
                                  _%reload?465138%_)))
                            (if (and (string? _%source465137%_)
                                     (if _%reload?465138%_
                                         '#f
                                         (let ()
                                           (declare (not safe))
                                           (_%stale?465055%_ _%ctx465140%_))))
                                (begin
                                  (let ((_%$%prelude465141465143%_
                                         (let ()
                                           (##fast-call
                                            gx#core-context-prelude__%
                                            _%ctx465140%_))))
                                    (if _%$%prelude465141465143%_
                                        (let ((_%prelude465145%_
                                               _%$%prelude465141465143%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (_%stale?465055%_
                                                 _%prelude465145%_))
                                              (let ((__tmp466043
                                                     (##unchecked-structure-ref
                                                      _%prelude465145%_
                                                      '6
                                                      '#f
                                                      '#f)))
                                                (declare (not safe))
                                                (_%fresh-import465056%_
                                                 __tmp466043
                                                 '#f))
                                              '#!void))
                                        '#f))
                                  (_%import465052%_ _%source465137%_ '#t))
                                _%ctx465140%_)))))
                (let ((_%id465114%_
                       (let ((__tmp466044
                              (lambda ()
                                (let ((_%ctx465059%_
                                       (let ()
                                         (##fast-call
                                          gx#import-module__0
                                          _%path465020%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%stale?465055%_ _%ctx465059%_))
                                  (gxc#for-each-module-dependency
                                   _%ctx465059%_
                                   (lambda (_%owner465061%_ _%_465062%_)
                                     (let* ((_%h465074%_ _%imports465053%_)
                                            (_%key465077%_ _%owner465061%_)
                                            (_%value465080%_ '#t)
                                            (_%key465102%_
                                             (let ((_%owner465094%_
                                                    _%h465074%_)
                                                   (_%candidate465096%_
                                                    _%key465077%_))
                                               _%candidate465096%_))
                                            (_%value465112%_
                                             (let ((_%owner465104%_
                                                    _%h465074%_)
                                                   (_%candidate465106%_
                                                    _%value465080%_))
                                               _%candidate465106%_)))
                                       (##fast-call
                                        __hash-put!
                                        _%h465074%_
                                        _%key465102%_
                                        _%value465112%_))))
                                  (##structure-ref
                                   _%ctx465059%_
                                   '1
                                   gx#expander-context::t
                                   '#f)))))
                         (##fast-call
                          call-with-parameters__1
                          __tmp466044
                          gx#current-expander-module-import
                          _%fresh-import465056%_))))
                  (##structure
                   gxc#ModuleDependencies::t
                   _%id465114%_
                   (list-sort
                    (lambda (_%a465116%_ _%b465117%_)
                      (##string<?
                       (symbol->string _%a465116%_)
                       (symbol->string _%b465117%_)))
                    (let ((_%h465125%_ _%imports465053%_))
                      (##fast-call __hash-keys _%h465125%_)))))))
            (##structure
             gxc#ModuleDependencies::t
             (let () (##fast-call make-symbol__0 _%path465020%_))
             '())))))
  (define gxc#__module-build-dependencies__0
    (lambda (_%path465178%_)
      (let ((_%checked465180%_
             (let () (declare (not safe)) (make-hash-table-eq))))
        (gxc#__module-build-dependencies__%
         _%path465178%_
         _%checked465180%_))))
  (define gxc#__module-build-dependencies
    (lambda (_g466045_ #!optional (_g466046_ '#!missing-argument))
      (cond ((##eq? _g466046_ '#!missing-argument)
             (gxc#__module-build-dependencies__0 _g466045_))
            (else (gxc#__module-build-dependencies__% _g466045_ _g466046_)))))
  (define gxc#module-build-dependencies__%
    (lambda (_%path464971%_ _%checked464972%_)
      (let* ((_%path464984%_
              (let ((_%val464981%_ _%path464971%_))
                (if (string? _%val464981%_)
                    _%val464981%_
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
                         _%val464981%_))
                      '#!void))))
             (_%checked464989%_
              (let ((_g466027_ _%checked464972%_))
                (if (##structure-direct-instance-of? _g466027_ 'HashTable::t)
                    _g466027_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g466027_))))))
        (gxc#__module-build-dependencies__%
         _%path464984%_
         _%checked464989%_))))
  (define gxc#module-build-dependencies__0
    (lambda (_%path465002%_)
      (let ((_%checked465004%_
             (let () (declare (not safe)) (make-hash-table-eq))))
        (gxc#module-build-dependencies__% _%path465002%_ _%checked465004%_))))
  (define gxc#module-build-dependencies
    (lambda (_g466047_ #!optional (_g466048_ '#!missing-argument))
      (cond ((##eq? _g466048_ '#!missing-argument)
             (gxc#module-build-dependencies__0 _g466047_))
            (else (gxc#module-build-dependencies__% _g466047_ _g466048_)))))
  (define gxc#__module-dependencies->datum
    (lambda (_%dependencies464939%_)
      (let ((_%dependencies464948%_ _%dependencies464939%_))
        (cons 'module-dependencies
              (cons '1
                    (cons (##unchecked-structure-ref
                           _%dependencies464948%_
                           '1
                           '#f
                           '#f)
                          (cons (##unchecked-structure-ref
                                 _%dependencies464948%_
                                 '2
                                 '#f
                                 '#f)
                                '())))))))
  (define gxc#module-dependencies->datum
    (lambda (_%dependencies464910%_)
      (let ((_%dependencies464922%_
             (let ((_%val464919%_ _%dependencies464910%_))
               (if (##structure-direct-instance-of?
                    _%val464919%_
                    'gxc#ModuleDependencies::t)
                   _%val464919%_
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
                        _%val464919%_))
                     '#!void)))))
        (gxc#__module-dependencies->datum _%dependencies464922%_))))
  (define gxc#datum->module-dependencies
    (lambda (_%datum464854%_)
      (let* ((_%$%datum464855464869%_ _%datum464854%_)
             (_%$%else464857464877%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"invalid module dependencies" _%datum464854%_))))
             (_%$%K464859464883%_
              (lambda (_%imports464880%_ _%id464881%_)
                (if (let () (##fast-call andmap__0 symbol? _%imports464880%_))
                    '#!void
                    (let ()
                      (declare (not safe))
                      (error '"invalid module dependencies" _%datum464854%_)))
                (##structure
                 gxc#ModuleDependencies::t
                 _%id464881%_
                 _%imports464880%_))))
        (if (pair? _%$%datum464855464869%_)
            (let ((_%$%hd464860464886%_ (##car _%$%datum464855464869%_))
                  (_%$%tl464861464888%_ (##cdr _%$%datum464855464869%_)))
              (if (##eq? _%$%hd464860464886%_ 'module-dependencies)
                  (if (pair? _%$%tl464861464888%_)
                      (let ((_%$%hd464862464891%_ (##car _%$%tl464861464888%_))
                            (_%$%tl464863464893%_
                             (##cdr _%$%tl464861464888%_)))
                        (if (##eq? _%$%hd464862464891%_ '1)
                            (if (pair? _%$%tl464863464893%_)
                                (let ((_%$%hd464864464896%_
                                       (##car _%$%tl464863464893%_))
                                      (_%$%tl464865464898%_
                                       (##cdr _%$%tl464863464893%_)))
                                  (if (symbol? _%$%hd464864464896%_)
                                      (let ((_%id464901%_
                                             _%$%hd464864464896%_))
                                        (if (pair? _%$%tl464865464898%_)
                                            (let ((_%$%hd464866464903%_
                                                   (##car _%$%tl464865464898%_))
                                                  (_%$%tl464867464905%_
                                                   (##cdr _%$%tl464865464898%_)))
                                              (if (list? _%$%hd464866464903%_)
                                                  (let ((_%imports464908%_
                                                         _%$%hd464866464903%_))
                                                    (if (null? _%$%tl464867464905%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%K464859464883%_
                                                           _%imports464908%_
                                                           _%id464901%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%else464857464877%_))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else464857464877%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else464857464877%_))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else464857464877%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else464857464877%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else464857464877%_))))
                      (let () (declare (not safe)) (_%$%else464857464877%_)))
                  (let () (declare (not safe)) (_%$%else464857464877%_))))
            (let () (declare (not safe)) (_%$%else464857464877%_))))))
  (define gxc#__compile-dependency-graph__%
    (lambda (_%paths464763%_ _%opts464764%_)
      (let ((_%paths464773%_ _%paths464763%_))
        (cons 'dependency-graph
              (cons '1
                    (cons (let ((__tmp466050
                                 (lambda ()
                                   (let ((__tmp466051
                                          (lambda ()
                                            (let ((_%checked464787%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (make-hash-table-eq))))
                                              (map (lambda (_%path464789%_)
                                                     (let* ((_%dependencies464818%_
                                                             (let* ((_%path464798%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%path464789%_)
                            (_%checked464801%_ _%checked464787%_)
                            (_%path464808%_
                             (let ((_%val464805%_ _%path464798%_))
                               (if (string? _%val464805%_)
                                   _%val464805%_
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
                                        _%val464805%_))
                                     '#!void))))
                            (_%checked464814%_ _%checked464801%_))
                       (gxc#__module-build-dependencies__%
                        _%path464808%_
                        _%checked464814%_)))
                    (_%dependencies464825%_
                     (let ((_%val464822%_ _%dependencies464818%_))
                       _%val464822%_)))
               (gxc#__module-dependencies->datum _%dependencies464825%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%paths464773%_)))))
                                     (##fast-call
                                      call-with-parameters__1
                                      __tmp466051
                                      gx#current-expander-compiling?
                                      '#t))))
                                (__tmp466049
                                 (let ((_%$e464831%_
                                        (let ()
                                          (##fast-call
                                           pgetq__0
                                           'target:
                                           _%opts464764%_))))
                                   (if _%$e464831%_ _%$e464831%_ 'C))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp466050
                             gx#current-compilation-target
                             __tmp466049))
                          '()))))))
  (define gxc#__compile-dependency-graph__0
    (lambda (_%paths464847%_)
      (let ((_%opts464849%_ '()))
        (gxc#__compile-dependency-graph__% _%paths464847%_ _%opts464849%_))))
  (define gxc#__compile-dependency-graph
    (lambda (_g466052_ #!optional (_g466053_ '#!missing-argument))
      (cond ((##eq? _g466053_ '#!missing-argument)
             (gxc#__compile-dependency-graph__0 _g466052_))
            (else (gxc#__compile-dependency-graph__% _g466052_ _g466053_)))))
  (define gxc#compile-dependency-graph__%
    (lambda (_%paths464720%_ _%opts464721%_)
      (let ((_%paths464735%_
             (let ((_%val464730%_ _%paths464720%_))
               (if (let () (##fast-call list-of?__1 true _%val464730%_))
                   _%val464730%_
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
                        _%val464730%_))
                     '#!void)))))
        (gxc#__compile-dependency-graph__% _%paths464735%_ _%opts464721%_))))
  (define gxc#compile-dependency-graph__0
    (lambda (_%paths464755%_)
      (let ((_%opts464757%_ '()))
        (gxc#compile-dependency-graph__% _%paths464755%_ _%opts464757%_))))
  (define gxc#compile-dependency-graph
    (lambda (_g466054_ #!optional (_g466055_ '#!missing-argument))
      (cond ((##eq? _g466055_ '#!missing-argument)
             (gxc#compile-dependency-graph__0 _g466054_))
            (else (gxc#compile-dependency-graph__% _g466054_ _g466055_)))))
  (define gxc#dependency-graph-modules
    (lambda (_%packet464673%_)
      (let* ((_%$%packet464674464686%_ _%packet464673%_)
             (_%$%else464676464694%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"invalid dependency graph from worker"
                         _%packet464673%_))))
             (_%$%K464678464699%_
              (lambda (_%records464697%_)
                (map gxc#datum->module-dependencies _%records464697%_))))
        (if (pair? _%$%packet464674464686%_)
            (let ((_%$%hd464679464702%_ (##car _%$%packet464674464686%_))
                  (_%$%tl464680464704%_ (##cdr _%$%packet464674464686%_)))
              (if (##eq? _%$%hd464679464702%_ 'dependency-graph)
                  (if (pair? _%$%tl464680464704%_)
                      (let ((_%$%hd464681464707%_ (##car _%$%tl464680464704%_))
                            (_%$%tl464682464709%_
                             (##cdr _%$%tl464680464704%_)))
                        (if (##eq? _%$%hd464681464707%_ '1)
                            (if (pair? _%$%tl464682464709%_)
                                (let ((_%$%hd464683464712%_
                                       (##car _%$%tl464682464709%_))
                                      (_%$%tl464684464714%_
                                       (##cdr _%$%tl464682464709%_)))
                                  (if (list? _%$%hd464683464712%_)
                                      (let ((_%records464717%_
                                             _%$%hd464683464712%_))
                                        (if (null? _%$%tl464684464714%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K464678464699%_
                                               _%records464717%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else464676464694%_))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else464676464694%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else464676464694%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else464676464694%_))))
                      (let () (declare (not safe)) (_%$%else464676464694%_)))
                  (let () (declare (not safe)) (_%$%else464676464694%_))))
            (let () (declare (not safe)) (_%$%else464676464694%_))))))
  (define gxc#__compile-module-source__%
    (lambda (_%srcpath464622%_ _%opts464623%_)
      (let ((_%val464653%_
             (let ((_%srcpath464632%_ _%srcpath464622%_))
               (let ((_%outputs464644%_ '()) (_%jobs464645%_ '()))
                 (let ((__tmp466057
                        (lambda ()
                          (let ((__tmp466059
                                 (lambda ()
                                   (gxc#compile-module__%
                                    _%srcpath464632%_
                                    (cons 'invoke-gsc:
                                          (cons '#f
                                                (cons 'keep-scm:
                                                      (cons '#t
                                                            _%opts464623%_)))))))
                                (__tmp466058
                                 (lambda (_%job464649%_)
                                   (set! _%jobs464645%_
                                         (cons _%job464649%_
                                               _%jobs464645%_)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp466059
                             gxc#current-compile-native-job-collector
                             __tmp466058))))
                       (__tmp466056
                        (lambda (_%path464651%_)
                          (set! _%outputs464644%_
                                (cons _%path464651%_ _%outputs464644%_)))))
                   (##fast-call
                    call-with-parameters__1
                    __tmp466057
                    gxc#current-compile-output-collector
                    __tmp466056))
                 (cons 'source-build
                       (cons '1
                             (cons (reverse _%outputs464644%_)
                                   (cons (reverse _%jobs464645%_) '()))))))))
        (if (let () (##fast-call list-of?__1 true _%val464653%_))
            _%val464653%_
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
                 _%val464653%_))
              '#!void)))))
  (define gxc#__compile-module-source__0
    (lambda (_%srcpath464666%_)
      (let ((_%opts464668%_ '()))
        (gxc#__compile-module-source__% _%srcpath464666%_ _%opts464668%_))))
  (define gxc#__compile-module-source
    (lambda (_g466060_ #!optional (_g466061_ '#!missing-argument))
      (cond ((##eq? _g466061_ '#!missing-argument)
             (gxc#__compile-module-source__0 _g466060_))
            (else (gxc#__compile-module-source__% _g466060_ _g466061_)))))
  (define gxc#compile-module-source__%
    (lambda (_%srcpath464581%_ _%opts464582%_)
      (let ((_%srcpath464594%_
             (let ((_%val464591%_ _%srcpath464581%_))
               (if (string? _%val464591%_)
                   _%val464591%_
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
                        _%val464591%_))
                     '#!void)))))
        (gxc#__compile-module-source__% _%srcpath464594%_ _%opts464582%_))))
  (define gxc#compile-module-source__0
    (lambda (_%srcpath464614%_)
      (let ((_%opts464616%_ '()))
        (gxc#compile-module-source__% _%srcpath464614%_ _%opts464616%_))))
  (define gxc#compile-module-source
    (lambda (_g466062_ #!optional (_g466063_ '#!missing-argument))
      (cond ((##eq? _g466063_ '#!missing-argument)
             (gxc#compile-module-source__0 _g466062_))
            (else (gxc#compile-module-source__% _g466062_ _g466063_)))))
  (define gxc#source-build-outputs
    (lambda (_%result464524%_)
      (let* ((_%$%result464525464539%_ _%result464524%_)
             (_%$%else464527464547%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"invalid source build result" _%result464524%_))))
             (_%$%K464529464557%_
              (lambda (_%outputs464550%_)
                (let ((_%val464552%_ _%outputs464550%_))
                  (if (let () (##fast-call list-of?__1 true _%val464552%_))
                      _%val464552%_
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
                           _%val464552%_))
                        '#!void))))))
        (if (pair? _%$%result464525464539%_)
            (let ((_%$%hd464530464560%_ (##car _%$%result464525464539%_))
                  (_%$%tl464531464562%_ (##cdr _%$%result464525464539%_)))
              (if (##eq? _%$%hd464530464560%_ 'source-build)
                  (if (pair? _%$%tl464531464562%_)
                      (let ((_%$%hd464532464565%_ (##car _%$%tl464531464562%_))
                            (_%$%tl464533464567%_
                             (##cdr _%$%tl464531464562%_)))
                        (if (##eq? _%$%hd464532464565%_ '1)
                            (if (pair? _%$%tl464533464567%_)
                                (let ((_%$%hd464534464570%_
                                       (##car _%$%tl464533464567%_))
                                      (_%$%tl464535464572%_
                                       (##cdr _%$%tl464533464567%_)))
                                  (let ((_%outputs464575%_
                                         _%$%hd464534464570%_))
                                    (if (pair? _%$%tl464535464572%_)
                                        (let ((_%$%tl464537464577%_
                                               (##cdr _%$%tl464535464572%_)))
                                          (if (null? _%$%tl464537464577%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K464529464557%_
                                                 _%outputs464575%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else464527464547%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else464527464547%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else464527464547%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else464527464547%_))))
                      (let () (declare (not safe)) (_%$%else464527464547%_)))
                  (let () (declare (not safe)) (_%$%else464527464547%_))))
            (let () (declare (not safe)) (_%$%else464527464547%_))))))
  (define gxc#source-build-native-jobs
    (lambda (_%result464468%_)
      (let* ((_%$%result464469464483%_ _%result464468%_)
             (_%$%else464471464491%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"invalid source build result" _%result464468%_))))
             (_%$%K464473464501%_
              (lambda (_%jobs464494%_)
                (let ((_%val464496%_ _%jobs464494%_))
                  (if (let () (##fast-call list-of?__1 true _%val464496%_))
                      _%val464496%_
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
                           _%val464496%_))
                        '#!void))))))
        (if (pair? _%$%result464469464483%_)
            (let ((_%$%hd464474464504%_ (##car _%$%result464469464483%_))
                  (_%$%tl464475464506%_ (##cdr _%$%result464469464483%_)))
              (if (##eq? _%$%hd464474464504%_ 'source-build)
                  (if (pair? _%$%tl464475464506%_)
                      (let ((_%$%hd464476464509%_ (##car _%$%tl464475464506%_))
                            (_%$%tl464477464511%_
                             (##cdr _%$%tl464475464506%_)))
                        (if (##eq? _%$%hd464476464509%_ '1)
                            (if (pair? _%$%tl464477464511%_)
                                (let ((_%$%tl464479464514%_
                                       (##cdr _%$%tl464477464511%_)))
                                  (if (pair? _%$%tl464479464514%_)
                                      (let ((_%$%hd464480464517%_
                                             (##car _%$%tl464479464514%_))
                                            (_%$%tl464481464519%_
                                             (##cdr _%$%tl464479464514%_)))
                                        (let ((_%jobs464522%_
                                               _%$%hd464480464517%_))
                                          (if (null? _%$%tl464481464519%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K464473464501%_
                                                 _%jobs464522%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else464471464491%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else464471464491%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else464471464491%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else464471464491%_))))
                      (let () (declare (not safe)) (_%$%else464471464491%_)))
                  (let () (declare (not safe)) (_%$%else464471464491%_))))
            (let () (declare (not safe)) (_%$%else464471464491%_))))))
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
    (lambda (_%gerbil-libdir464463%_)
      (string-append '"-Wl,-rpath=" _%gerbil-libdir464463%_)))
  (define gxc#compiler-obj-suffix '".o")
  (define gxc#include-source
    (lambda (_%path464461%_)
      (##string-append '"(include " (object->string _%path464461%_) '")")))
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
    (lambda (_%dir464459%_) (delete-file-or-directory _%dir464459%_ '#t)))
  (define gxc#target-fixnum-bounds
    (lambda (_%target464453%_ _%opts464454%_)
      (if (and (eq? _%target464453%_ 'C)
               (not (or (let ()
                          (##fast-call pgetq__0 'portable: _%opts464454%_))
                        (let ()
                          (##fast-call
                           pgetq__0
                           'portable-fixnums:
                           _%opts464454%_)))))
          gxc#native-fixnum-bounds
          gxc#portable-fixnum-bounds)))
  (define gxc#compile-module__%
    (lambda (_%srcpath464395%_ _%opts464396%_)
      (if (string? _%srcpath464395%_)
          '#!void
          (let ()
            (declare (not safe))
            (gxc#raise-compile-error
             '"Invalid module source path"
             _%srcpath464395%_)))
      (let* ((_%outdir464398%_
              (let () (##fast-call pgetq__0 'output-dir: _%opts464396%_)))
             (_%invoke-gsc?464400%_
              (let () (##fast-call pgetq__0 'invoke-gsc: _%opts464396%_)))
             (_%target464405%_
              (let ((_%$e464402%_
                     (let () (##fast-call pgetq__0 'target: _%opts464396%_))))
                (if _%$e464402%_ _%$e464402%_ 'C)))
             (_%gsc-options464410%_
              (append (cons '"-target"
                            (cons (symbol->string _%target464405%_) '()))
                      (let ((_%$e464407%_
                             (let ()
                               (##fast-call
                                pgetq__0
                                'gsc-options:
                                _%opts464396%_))))
                        (if _%$e464407%_ _%$e464407%_ '()))))
             (_%keep-scm?464412%_
              (let () (##fast-call pgetq__0 'keep-scm: _%opts464396%_)))
             (_%verbosity464414%_
              (let () (##fast-call pgetq__0 'verbose: _%opts464396%_)))
             (_%optimize464416%_
              (let ()
                (##fast-call pgetq__case1 'optimize: _%opts464396%_ '#t)))
             (_%debug464418%_
              (let () (##fast-call pgetq__0 'debug: _%opts464396%_)))
             (_%parallel?464420%_
              (let () (##fast-call pgetq__0 'parallel: _%opts464396%_))))
        (if _%outdir464398%_
            (let ((__tmp466064
                   (lambda ()
                     (let ()
                       (##fast-call create-directory*__0 _%outdir464398%_)))))
              (##fast-call with-lock gxc#+driver-mutex+ __tmp466064))
            '#!void)
        (if _%optimize464416%_
            (let ((__tmp466065
                   (lambda ()
                     (let () (##fast-call gxc#optimizer-info-init!)))))
              (##fast-call with-lock gxc#+driver-mutex+ __tmp466065))
            '#!void)
        (let ((__tmp466066
               (lambda ()
                 (let ((__tmp466067
                        (lambda ()
                          (let ((__tmp466068
                                 (lambda ()
                                   (let ((__tmp466069
                                          (lambda ()
                                            (let ((__tmp466070
                                                   (lambda ()
                                                     (let ((__tmp466072
                                                            (lambda ()
                                                              (let ((__tmp466074
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (lambda ()
                               (let ((__tmp466076
                                      (lambda ()
                                        (let ((__tmp466077
                                               (lambda ()
                                                 (let ((__tmp466079
                                                        (lambda ()
                                                          (let ((__tmp466080
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda ()
                           (let ((__tmp466082
                                  (lambda ()
                                    (let ((__tmp466084
                                           (lambda ()
                                             (let ((__tmp466086
                                                    (lambda ()
                                                      (let ((__tmp466087
                                                             (lambda ()
                                                               (let ((__tmp466088
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (lambda ()
                                (let ((__tmp466089
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (gxc#verbose
                                            '"compile "
                                            _%srcpath464395%_))
                                         (gxc#compile-top-module
                                          (let ((__tmp466090
                                                 (lambda ()
                                                   (let ()
                                                     (##fast-call
                                                      gx#import-module__0
                                                      _%srcpath464395%_)))))
                                            (##fast-call
                                             with-lock
                                             gxc#+driver-mutex+
                                             __tmp466090))
                                          _%opts464396%_))))
                                  (##fast-call
                                   call-with-parameters__1
                                   __tmp466089
                                   gx#current-expander-compiling?
                                   '#t)))))
                         (##fast-call
                          call-with-parameters__1
                          __tmp466088
                          gx#current-compilation-target
                          _%target464405%_)))))
                (##fast-call
                 call-with-parameters__1
                 __tmp466087
                 gxc#current-compile-parallel
                 _%parallel?464420%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp466085
                                                    (let ()
                                                      (##fast-call
                                                       gxc#make-bound-identifier-table))))
                                               (##fast-call
                                                call-with-parameters__1
                                                __tmp466086
                                                gxc#current-compile-identifiers
                                                __tmp466085))))
                                          (__tmp466083
                                           (list (list 'compile-module
                                                       _%srcpath464395%_))))
                                      (##fast-call
                                       call-with-parameters__1
                                       __tmp466084
                                       gxc#current-compile-context
                                       __tmp466083))))
                                 (__tmp466081 (gxc#compile-timestamp)))
                             (##fast-call
                              call-with-parameters__1
                              __tmp466082
                              gxc#current-compile-timestamp
                              __tmp466081)))))
                    (##fast-call
                     call-with-parameters__1
                     __tmp466080
                     gxc#current-compile-debug
                     _%debug464418%_))))
               (__tmp466078
                (gxc#target-fixnum-bounds _%target464405%_ _%opts464396%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    call-with-parameters__1
                                                    __tmp466079
                                                    gxc#current-compile-fixnum-bounds
                                                    __tmp466078)))))
                                          (##fast-call
                                           call-with-parameters__1
                                           __tmp466077
                                           gxc#current-compile-optimize
                                           _%optimize464416%_))))
                                     (__tmp466075
                                      (append (map gxc#compiler-warning-option
                                                   (let ()
                                                     (##fast-call
                                                      pgetq__case1
                                                      'warning-groups:
                                                      _%opts464396%_
                                                      '())))
                                              gxc#compiler-warning-groups)))
                                 (##fast-call
                                  call-with-parameters__1
                                  __tmp466076
                                  gxc#current-compile-warning-groups
                                  __tmp466075))))
                            (__tmp466073
                             (let ()
                               (##fast-call
                                pgetq__0
                                'warnings-as-errors:
                                _%opts464396%_))))
                        (##fast-call
                         call-with-parameters__1
                         __tmp466074
                         gxc#current-compile-warnings-as-errors
                         __tmp466073))))
                   (__tmp466071
                    (let ()
                      (##fast-call gxc#compiler-budgets _%opts464396%_))))
               (##fast-call
                call-with-parameters__1
                __tmp466072
                gxc#current-compile-budgets
                __tmp466071)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp466070
                                               gxc#current-compile-verbose
                                               _%verbosity464414%_)))))
                                     (##fast-call
                                      call-with-parameters__1
                                      __tmp466069
                                      gxc#current-compile-keep-scm
                                      _%keep-scm?464412%_)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp466068
                             gxc#current-compile-gsc-options
                             _%gsc-options464410%_)))))
                   (##fast-call
                    call-with-parameters__1
                    __tmp466067
                    gxc#current-compile-invoke-gsc
                    _%invoke-gsc?464400%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp466066
           gxc#current-compile-output-dir
           _%outdir464398%_)))))
  (define gxc#compile-module__0
    (lambda (_%srcpath464446%_)
      (let ((_%opts464448%_ '()))
        (gxc#compile-module__% _%srcpath464446%_ _%opts464448%_))))
  (define gxc#compile-module
    (lambda (_g466091_ #!optional (_g466092_ '#!missing-argument))
      (cond ((##eq? _g466092_ '#!missing-argument)
             (gxc#compile-module__0 _g466091_))
            (else (gxc#compile-module__% _g466091_ _g466092_)))))
  (define gxc#compile-exe__%
    (lambda (_%srcpath464340%_ _%opts464341%_)
      (if (string? _%srcpath464340%_)
          '#!void
          (let ()
            (declare (not safe))
            (gxc#raise-compile-error
             '"Invalid module source path"
             _%srcpath464340%_)))
      (let* ((_%outdir464343%_
              (let () (##fast-call pgetq__0 'output-dir: _%opts464341%_)))
             (_%invoke-gsc?464345%_
              (let () (##fast-call pgetq__0 'invoke-gsc: _%opts464341%_)))
             (_%target464350%_
              (let ((_%$e464347%_
                     (let () (##fast-call pgetq__0 'target: _%opts464341%_))))
                (if _%$e464347%_ _%$e464347%_ 'C)))
             (_%gsc-options464355%_
              (append (cons '"-target"
                            (cons (symbol->string _%target464350%_) '()))
                      (let ((_%$e464352%_
                             (let ()
                               (##fast-call
                                pgetq__0
                                'gsc-options:
                                _%opts464341%_))))
                        (if _%$e464352%_ _%$e464352%_ '()))))
             (_%keep-scm?464357%_
              (let () (##fast-call pgetq__0 'keep-scm: _%opts464341%_)))
             (_%verbosity464359%_
              (let () (##fast-call pgetq__0 'verbose: _%opts464341%_)))
             (_%debug464361%_
              (let () (##fast-call pgetq__0 'debug: _%opts464341%_)))
             (_%parallel?464363%_
              (let () (##fast-call pgetq__0 'parallel: _%opts464341%_))))
        (if _%outdir464343%_
            (let ((__tmp466093
                   (lambda ()
                     (let ()
                       (##fast-call create-directory*__0 _%outdir464343%_)))))
              (##fast-call with-lock gxc#+driver-mutex+ __tmp466093))
            '#!void)
        (let ((__tmp466094
               (lambda ()
                 (let ((__tmp466095
                        (lambda ()
                          (let ((__tmp466096
                                 (lambda ()
                                   (let ((__tmp466098
                                          (lambda ()
                                            (let ((__tmp466099
                                                   (lambda ()
                                                     (let ((__tmp466100
                                                            (lambda ()
                                                              (let ((__tmp466101
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (lambda ()
                               (let ((__tmp466103
                                      (lambda ()
                                        (let ((__tmp466105
                                               (lambda ()
                                                 (let ((__tmp466107
                                                        (lambda ()
                                                          (let ((__tmp466108
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda ()
                           (let ((__tmp466110
                                  (lambda ()
                                    (let ((__tmp466112
                                           (lambda ()
                                             (let ((__tmp466114
                                                    (lambda ()
                                                      (let ((__tmp466115
                                                             (lambda ()
                                                               (let ((__tmp466116
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (gxc#verbose
                                   '"compile exe "
                                   _%srcpath464340%_))
                                (gxc#compile-executable-module
                                 (let ((__tmp466117
                                        (lambda ()
                                          (let ()
                                            (##fast-call
                                             gx#import-module__0
                                             _%srcpath464340%_)))))
                                   (##fast-call
                                    with-lock
                                    gxc#+driver-mutex+
                                    __tmp466117))
                                 _%opts464341%_))))
                         (##fast-call
                          call-with-parameters__1
                          __tmp466116
                          gx#current-expander-compiling?
                          '#t)))))
                (##fast-call
                 call-with-parameters__1
                 __tmp466115
                 gxc#current-compile-parallel
                 _%parallel?464363%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp466113
                                                    (let ()
                                                      (##fast-call
                                                       gxc#make-bound-identifier-table))))
                                               (##fast-call
                                                call-with-parameters__1
                                                __tmp466114
                                                gxc#current-compile-identifiers
                                                __tmp466113))))
                                          (__tmp466111
                                           (list (list 'compile-exe
                                                       _%srcpath464340%_))))
                                      (##fast-call
                                       call-with-parameters__1
                                       __tmp466112
                                       gxc#current-compile-context
                                       __tmp466111))))
                                 (__tmp466109 (gxc#compile-timestamp)))
                             (##fast-call
                              call-with-parameters__1
                              __tmp466110
                              gxc#current-compile-timestamp
                              __tmp466109)))))
                    (##fast-call
                     call-with-parameters__1
                     __tmp466108
                     gxc#current-compile-debug
                     _%debug464361%_))))
               (__tmp466106
                (append (map gxc#compiler-warning-option
                             (let ()
                               (##fast-call
                                pgetq__case1
                                'warning-groups:
                                _%opts464341%_
                                '())))
                        gxc#compiler-warning-groups)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    call-with-parameters__1
                                                    __tmp466107
                                                    gxc#current-compile-warning-groups
                                                    __tmp466106))))
                                              (__tmp466104
                                               (let ()
                                                 (##fast-call
                                                  pgetq__0
                                                  'warnings-as-errors:
                                                  _%opts464341%_))))
                                          (##fast-call
                                           call-with-parameters__1
                                           __tmp466105
                                           gxc#current-compile-warnings-as-errors
                                           __tmp466104))))
                                     (__tmp466102
                                      (let ()
                                        (##fast-call
                                         gxc#compiler-budgets
                                         _%opts464341%_))))
                                 (##fast-call
                                  call-with-parameters__1
                                  __tmp466103
                                  gxc#current-compile-budgets
                                  __tmp466102)))))
                        (##fast-call
                         call-with-parameters__1
                         __tmp466101
                         gxc#current-compile-verbose
                         _%verbosity464359%_)))))
               (##fast-call
                call-with-parameters__1
                __tmp466100
                gxc#current-compile-keep-scm
                _%keep-scm?464357%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp466099
                                               gxc#current-compile-gsc-options
                                               _%gsc-options464355%_))))
                                         (__tmp466097
                                          (gxc#target-fixnum-bounds
                                           _%target464350%_
                                           _%opts464341%_)))
                                     (##fast-call
                                      call-with-parameters__1
                                      __tmp466098
                                      gxc#current-compile-fixnum-bounds
                                      __tmp466097)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp466096
                             gx#current-compilation-target
                             _%target464350%_)))))
                   (##fast-call
                    call-with-parameters__1
                    __tmp466095
                    gxc#current-compile-invoke-gsc
                    _%invoke-gsc?464345%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp466094
           gxc#current-compile-output-dir
           _%outdir464343%_)))))
  (define gxc#compile-exe__0
    (lambda (_%srcpath464387%_)
      (let ((_%opts464389%_ '()))
        (gxc#compile-exe__% _%srcpath464387%_ _%opts464389%_))))
  (define gxc#compile-exe
    (lambda (_g466118_ #!optional (_g466119_ '#!missing-argument))
      (cond ((##eq? _g466119_ '#!missing-argument)
             (gxc#compile-exe__0 _g466118_))
            (else (gxc#compile-exe__% _g466118_ _g466119_)))))
  (define gxc#compile-executable-module
    (lambda (_%ctx464336%_ _%opts464337%_)
      (if (let ()
            (##fast-call pgetq__0 'full-program-optimization: _%opts464337%_))
          (gxc#compile-executable-module/full-program-optimization
           _%ctx464336%_
           _%opts464337%_)
          (gxc#compile-executable-module/separate
           _%ctx464336%_
           _%opts464337%_))))
  (define gxc#__module-link-options
    (lambda (_%modules464204%_)
      (let ((_%modules464213%_ _%modules464204%_))
        (letrec* ((_%system-options464225%_ (cons '"-ldl" (cons '"-lm" '()))))
          (let ((_%options464264%_
                 (let ((__tmp466120
                        (lambda (_%scm464229%_ _%options464230%_)
                          (let* ((_%scm464242%_
                                  (let ((_%val464239%_ _%scm464229%_))
                                    (if (string? _%val464239%_)
                                        _%val464239%_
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
                                             _%val464239%_))
                                          '#!void))))
                                 (_%options464252%_
                                  (let ((_%val464247%_ _%options464230%_))
                                    (if (let ()
                                          (##fast-call
                                           list-of?__1
                                           true
                                           _%val464247%_))
                                        _%val464247%_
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
                                             _%val464247%_))
                                          '#!void))))
                                 (_%path464262%_
                                  (##string-append
                                   (path-strip-extension _%scm464242%_)
                                   '".ldd")))
                            (if (##file-exists? _%path464262%_)
                                (append (##call-with-input-file
                                         _%path464262%_
                                         read)
                                        _%options464252%_)
                                _%options464252%_)))))
                   (##fast-call
                    foldl__0
                    __tmp466120
                    _%system-options464225%_
                    _%modules464213%_))))
            (if (let ((__tmp466121
                       (lambda (_%opt464266%_)
                         (let ((_%opt464279%_
                                (let ((_%val464276%_ _%opt464266%_))
                                  (if (string? _%val464276%_)
                                      _%val464276%_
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
                                           _%val464276%_))
                                        '#!void)))))
                           (or (##string-prefix? '"-l" _%opt464279%_)
                               (##string-prefix? '"-L" _%opt464279%_))))))
                  (##fast-call andmap__0 __tmp466121 _%options464264%_))
                (let _%loop464294%_ ((_%rest464296%_ _%options464264%_)
                                     (_%dirs464297%_ '())
                                     (_%result464298%_ '()))
                  (let* ((_%$%rest464299464307%_ _%rest464296%_)
                         (_%$%else464301464315%_
                          (lambda () (reverse _%result464298%_)))
                         (_%$%K464303464324%_
                          (lambda (_%rest464318%_ _%opt464319%_)
                            (if (string-prefix? '"-L" _%opt464319%_)
                                (if (member _%opt464319%_ _%dirs464297%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%loop464294%_
                                       _%rest464318%_
                                       _%dirs464297%_
                                       _%result464298%_))
                                    (let ((__tmp466123
                                           (cons _%opt464319%_ _%dirs464297%_))
                                          (__tmp466122
                                           (cons _%opt464319%_
                                                 _%result464298%_)))
                                      (declare (not safe))
                                      (_%loop464294%_
                                       _%rest464318%_
                                       __tmp466123
                                       __tmp466122)))
                                (if (member _%opt464319%_ _%rest464318%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%loop464294%_
                                       _%rest464318%_
                                       _%dirs464297%_
                                       _%result464298%_))
                                    (let ((__tmp466124
                                           (cons _%opt464319%_
                                                 _%result464298%_)))
                                      (declare (not safe))
                                      (_%loop464294%_
                                       _%rest464318%_
                                       _%dirs464297%_
                                       __tmp466124)))))))
                    (if (pair? _%$%rest464299464307%_)
                        (let ((_%$%hd464304464327%_
                               (##car _%$%rest464299464307%_))
                              (_%$%tl464305464329%_
                               (##cdr _%$%rest464299464307%_)))
                          (let* ((_%opt464332%_ _%$%hd464304464327%_)
                                 (_%rest464334%_ _%$%tl464305464329%_))
                            (declare (not safe))
                            (_%$%K464303464324%_
                             _%rest464334%_
                             _%opt464332%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%else464301464315%_)))))
                _%options464264%_))))))
  (define gxc#module-link-options
    (lambda (_%modules464178%_)
      (let ((_%modules464192%_
             (let ((_%val464187%_ _%modules464178%_))
               (if (let () (##fast-call list-of?__1 true _%val464187%_))
                   _%val464187%_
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
                        _%val464187%_))
                     '#!void)))))
        (gxc#__module-link-options _%modules464192%_))))
  (define gxc#object-file-lock-command
    (let ((__tmp466125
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
      (##fast-call make-atomic-promise __tmp466125)))
  (define gxc#invoke-with-object-file-lock
    (lambda (_%object464164%_
             _%source464165%_
             _%program464166%_
             _%args464167%_)
      (let ((_%command464169%_ (force gxc#object-file-lock-command)))
        (gxc#invoke__%
         '#f
         absent-value
         absent-value
         (##car _%command464169%_)
         (append (##cdr _%command464169%_)
                 (cons (string-append _%object464164%_ '".lock")
                       (cons '"/bin/sh"
                             (cons '"-c"
                                   (cons '"[ -z \"$1\" ] || [ ! -f \"$2\" ] || [ \"$1\" -nt \"$2\" ] || exit 0; shift 2; exec \"$@\""
                                         (cons '"sh"
                                               (cons (let ((_%$e464171%_
                                                            _%source464165%_))
                                                       (if _%$e464171%_
                                                           _%$e464171%_
                                                           '""))
                                                     (cons _%object464164%_
                                                           (cons _%program464166%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%args464167%_)))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  (define gxc#compile-executable-module/separate
    (lambda (_%ctx463941%_ _%opts463942%_)
      (letrec ((_%generate-stub463944%_
                (lambda (_%builtin-modules464160%_)
                  (let ((_%mod-main464162%_
                         (gxc#find-runtime-symbol _%ctx463941%_ 'main)))
                    (##write (list 'define
                                   'builtin-modules
                                   (list 'quote _%builtin-modules464160%_)))
                    (##write (list 'define
                                   '(gerbil-main)
                                   (cons 'with-unwind-protect
                                         (cons (list 'lambda
                                                     '()
                                                     '(gerbil-runtime-init!
                                                       builtin-modules)
                                                     (cons 'apply
                                                           (cons _%mod-main464162%_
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
               (_%replace-extension463945%_
                (lambda (_%path464157%_ _%ext464158%_)
                  (string-append
                   (path-strip-extension _%path464157%_)
                   _%ext464158%_)))
               (_%replace-extension-with-c463946%_
                (lambda (_%path464155%_)
                  (let ()
                    (declare (not safe))
                    (_%replace-extension463945%_ _%path464155%_ '".c"))))
               (_%replace-extension-with-object463947%_
                (lambda (_%path464153%_)
                  (let ()
                    (declare (not safe))
                    (_%replace-extension463945%_
                     _%path464153%_
                     gxc#compiler-obj-suffix))))
               (_%userlib-module?463948%_
                (lambda (_%ctx464151%_)
                  (if (let ()
                        (declare (not safe))
                        (_%exclude-module?463950%_ _%ctx464151%_))
                      '#f
                      (not (let ()
                             (declare (not safe))
                             (_%libgerbil-module?463949%_ _%ctx464151%_))))))
               (_%libgerbil-module?463949%_
                (lambda (_%ctx464144%_)
                  (let ((_%id-str464146%_
                         (symbol->string
                          (##structure-ref
                           _%ctx464144%_
                           '1
                           gx#expander-context::t
                           '#f))))
                    (if (let ()
                          (declare (not safe))
                          (_%exclude-module?463950%_ _%id-str464146%_))
                        '#f
                        (let ((_%$e464148%_
                               (##string-prefix? '"gerbil/" _%id-str464146%_)))
                          (if _%$e464148%_
                              _%$e464148%_
                              (##string-prefix? '"std/" _%id-str464146%_)))))))
               (_%exclude-module?463950%_
                (lambda (_%ctx-or-str464140%_)
                  (let ((_%str464142%_
                         (if (string? _%ctx-or-str464140%_)
                             _%ctx-or-str464140%_
                             (symbol->string
                              (##structure-ref
                               _%ctx-or-str464140%_
                               '1
                               gx#expander-context::t
                               '#f)))))
                    (##string-prefix? '"gerbil/core" _%str464142%_))))
               (_%not-file-empty?463951%_
                (lambda (_%path464138%_)
                  (not (gxc#file-empty? _%path464138%_))))
               (_%fold-libgerbil-runtime-scm463952%_
                (lambda (_%gerbil-staticdir464131%_ _%libgerbil-scm464132%_)
                  (let* ((_%gerbil-runtime-scm464136%_
                          (map (lambda (_%rtm464134%_)
                                 (path-expand
                                  (##string-append
                                   (let ((__tmp466126
                                          (let ()
                                            (##fast-call
                                             string-split
                                             _%rtm464134%_
                                             '#\/))))
                                     (##fast-call
                                      __string-join
                                      __tmp466126
                                      '"__"))
                                   '".scm")
                                  _%gerbil-staticdir464131%_))
                               gxc#gerbil-runtime-modules))
                         (__tmp466127
                          (##append
                           _%gerbil-runtime-scm464136%_
                           _%libgerbil-scm464132%_)))
                    (declare (not safe))
                    (_%remove-duplicates463953%_ __tmp466127))))
               (_%remove-duplicates463953%_
                (lambda (_%strlst464091%_)
                  (let _%loop464093%_ ((_%rest464095%_ _%strlst464091%_)
                                       (_%result464096%_ '()))
                    (let* ((_%$%rest464097464105%_ _%rest464095%_)
                           (_%$%else464099464113%_
                            (lambda () (reverse! _%result464096%_)))
                           (_%$%K464101464119%_
                            (lambda (_%rest464116%_ _%path464117%_)
                              (if (member _%path464117%_ _%result464096%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%loop464093%_
                                     _%rest464116%_
                                     _%result464096%_))
                                  (let ((__tmp466128
                                         (cons _%path464117%_
                                               _%result464096%_)))
                                    (declare (not safe))
                                    (_%loop464093%_
                                     _%rest464116%_
                                     __tmp466128))))))
                      (if (pair? _%$%rest464097464105%_)
                          (let ((_%$%hd464102464122%_
                                 (##car _%$%rest464097464105%_))
                                (_%$%tl464103464124%_
                                 (##cdr _%$%rest464097464105%_)))
                            (let* ((_%path464127%_ _%$%hd464102464122%_)
                                   (_%rest464129%_ _%$%tl464103464124%_))
                              (declare (not safe))
                              (_%$%K464101464119%_
                               _%rest464129%_
                               _%path464127%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else464099464113%_)))))))
               (_%compile-stub463954%_
                (lambda (_%output-scm463961%_ _%output-bin463962%_)
                  (let* ((_%gerbil-home463964%_
                          (##getenv
                           '"GERBIL_BUILD_PREFIX"
                           (let () (##fast-call gerbil-home))))
                         (_%gerbil-libdir463966%_
                          (path-expand '"lib" _%gerbil-home463964%_))
                         (_%gerbil-staticdir463968%_
                          (path-expand '"static" _%gerbil-libdir463966%_))
                         (_%deps463970%_
                          (gxc#find-runtime-module-deps _%ctx463941%_))
                         (_%libgerbil-deps463972%_
                          (filter _%libgerbil-module?463949%_ _%deps463970%_))
                         (_%libgerbil-scm463974%_
                          (map gxc#find-static-module-file
                               _%libgerbil-deps463972%_))
                         (_%libgerbil-scm463976%_
                          (let ()
                            (declare (not safe))
                            (_%fold-libgerbil-runtime-scm463952%_
                             _%gerbil-staticdir463968%_
                             _%libgerbil-scm463974%_)))
                         (_%libgerbil-c463978%_
                          (map _%replace-extension-with-c463946%_
                               _%libgerbil-scm463976%_))
                         (_%libgerbil-o463980%_
                          (map _%replace-extension-with-object463947%_
                               _%libgerbil-scm463976%_))
                         (_%src-deps463982%_
                          (filter _%userlib-module?463948%_ _%deps463970%_))
                         (_%src-deps-scm463984%_
                          (map gxc#find-static-module-file _%src-deps463982%_))
                         (_%src-deps-scm463986%_
                          (filter _%not-file-empty?463951%_
                                  _%src-deps-scm463984%_))
                         (_%src-deps-scm463988%_
                          (map path-expand _%src-deps-scm463986%_))
                         (_%src-deps-c463990%_
                          (map _%replace-extension-with-c463946%_
                               _%src-deps-scm463988%_))
                         (_%src-deps-o463992%_
                          (map _%replace-extension-with-object463947%_
                               _%src-deps-scm463988%_))
                         (_%src-bin-scm463994%_
                          (gxc#find-static-module-file _%ctx463941%_))
                         (_%src-bin-scm463996%_
                          (path-expand _%src-bin-scm463994%_))
                         (_%src-bin-c463998%_
                          (let ()
                            (declare (not safe))
                            (_%replace-extension-with-c463946%_
                             _%src-bin-scm463996%_)))
                         (_%src-bin-o464000%_
                          (let ()
                            (declare (not safe))
                            (_%replace-extension-with-object463947%_
                             _%src-bin-scm463996%_)))
                         (_%output-bin464002%_
                          (path-expand _%output-bin463962%_))
                         (_%output-scm464004%_
                          (path-expand _%output-scm463961%_))
                         (_%output-c464006%_
                          (let ()
                            (declare (not safe))
                            (_%replace-extension-with-c463946%_
                             _%output-scm464004%_)))
                         (_%output-o464008%_
                          (let ()
                            (declare (not safe))
                            (_%replace-extension-with-object463947%_
                             _%output-scm464004%_)))
                         (_%output_-c464010%_
                          (let ()
                            (declare (not safe))
                            (_%replace-extension463945%_
                             _%output-scm464004%_
                             '"_.c")))
                         (_%output_-o464012%_
                          (let ((__tmp466129
                                 (##string-append
                                  '"_"
                                  gxc#compiler-obj-suffix)))
                            (declare (not safe))
                            (_%replace-extension463945%_
                             _%output-scm464004%_
                             __tmp466129)))
                         (_%gsc-link-opts464014%_ (gxc#gsc-link-options__0))
                         (_%gsc-cc-opts464016%_
                          (gxc#gsc-cc-options__%__0 '#f '#f))
                         (_%gsc-static-opts464018%_
                          (gxc#gsc-static-include-options
                           _%gerbil-staticdir463968%_))
                         (_%output-ld-opts464020%_ (gxc#gcc-ld-options))
                         (_%rpath464022%_
                          (gxc#gerbil-rpath _%gerbil-libdir463966%_))
                         (_%builtin-modules464026%_
                          (let ((__tmp466130
                                 (append gxc#gerbil-runtime-modules
                                         (map (lambda (_%mod464024%_)
                                                (symbol->string
                                                 (##structure-ref
                                                  _%mod464024%_
                                                  '1
                                                  gx#expander-context::t
                                                  '#f)))
                                              (cons _%ctx463941%_
                                                    _%deps463970%_)))))
                            (declare (not safe))
                            (_%remove-duplicates463953%_ __tmp466130))))
                    (letrec ((_%compile-obj464029%_
                              (lambda (_%scm-path464088%_ _%c-path464089%_)
                                (gxc#invoke-with-object-file-lock
                                 (let ()
                                   (declare (not safe))
                                   (_%replace-extension463945%_
                                    _%c-path464089%_
                                    gxc#compiler-obj-suffix))
                                 _%scm-path464088%_
                                 (gxc#gerbil-gsc)
                                 (cons '"-obj"
                                       (append _%gsc-cc-opts464016%_
                                               (append _%gsc-static-opts464018%_
                                                       (cons _%c-path464089%_
                                                             '()))))))))
                      (let ((__tmp466131
                             (lambda ()
                               (let ((__tmp466132
                                      (path-directory _%output-bin464002%_)))
                                 (##fast-call
                                  create-directory*__0
                                  __tmp466132)))))
                        (##fast-call with-lock gxc#+driver-mutex+ __tmp466131))
                      (gxc#with-output-to-scheme-file
                       _%output-scm464004%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (_%generate-stub463944%_
                            _%builtin-modules464026%_))))
                      (if (let ()
                            (declare (not safe))
                            (gxc#current-compile-invoke-gsc))
                          (let ((_%compile-it464086%_
                                 (lambda ()
                                   (gxc#invoke__%
                                    '#f
                                    absent-value
                                    absent-value
                                    (gxc#gerbil-gsc)
                                    (cons '"-link"
                                          (append _%gsc-link-opts464014%_
                                                  (append _%libgerbil-c463978%_
                                                          (append _%src-deps-scm463988%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%src-bin-scm463996%_
                                (cons _%output-scm464004%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (for-each
                                    _%compile-obj464029%_
                                    (append _%src-deps-scm463988%_
                                            (cons _%src-bin-scm463996%_
                                                  (cons _%output-scm464004%_
                                                        (cons '#f '()))))
                                    (append _%src-deps-c463990%_
                                            (cons _%src-bin-c463998%_
                                                  (cons _%output-c464006%_
                                                        (cons _%output_-c464010%_
                                                              '())))))
                                   (gxc#invoke__%
                                    '#f
                                    absent-value
                                    absent-value
                                    (gxc#gerbil-gcc)
                                    (cons '"-w"
                                          (cons '"-o"
                                                (cons _%output-bin464002%_
                                                      (append _%src-deps-o463992%_
                                                              (cons _%src-bin-o464000%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%output-o464008%_
                                  (cons _%output_-o464012%_
                                        (append _%libgerbil-o463980%_
                                                (append _%output-ld-opts464020%_
                                                        (append (if (gxc#gerbil-enable-shared?)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%rpath464022%_ '())
                            '())
                        (cons '"-L"
                              (cons _%gerbil-libdir463966%_
                                    (cons '"-lgambit"
                                          (let* ((_%modules464034%_
                                                  (append _%libgerbil-scm463976%_
                                                          (append _%src-deps-scm463988%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%src-bin-scm463996%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%modules464043%_
                                                  _%modules464034%_))
                                            (gxc#__module-link-options
                                             _%modules464043%_))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (for-each
                                    delete-file
                                    (cons _%output-c464006%_
                                          (cons _%output_-c464010%_
                                                (cons _%output-o464008%_
                                                      (cons _%output_-o464012%_
                                                            '()))))))))
                            (if (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-parallel))
                                (let ()
                                  (##fast-call
                                   gxc#add-compile-job!__0
                                   _%compile-it464086%_))
                                (let ()
                                  (declare (not safe))
                                  (_%compile-it464086%_))))
                          '#!void))))))
        (let* ((_%output-bin463956%_
                (gxc#compile-exe-output-file _%ctx463941%_ _%opts463942%_))
               (_%output-scm463958%_
                (string-append _%output-bin463956%_ '"__exe.scm")))
          (declare (not safe))
          (_%compile-stub463954%_
           _%output-scm463958%_
           _%output-bin463956%_)))))
  (define gxc#compile-executable-module/full-program-optimization
    (lambda (_%ctx463723%_ _%opts463724%_)
      (letrec ((_%reset-declare463726%_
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
               (_%generate-stub463727%_
                (lambda (_%deps463932%_)
                  (let ((_%mod-main463934%_
                         (gxc#find-runtime-symbol _%ctx463723%_ 'main))
                        (_%reset-decl463935%_
                         (let ()
                           (declare (not safe))
                           (_%reset-declare463726%_)))
                        (_%user-decl463936%_
                         (let ()
                           (declare (not safe))
                           (_%user-declare463728%_))))
                    (for-each
                     (lambda (_%dep463938%_)
                       (##write '(##namespace ("")))
                       (newline)
                       (##write _%reset-decl463935%_)
                       (newline)
                       (if _%user-decl463936%_
                           (begin (##write _%user-decl463936%_) (newline))
                           '#!void)
                       (##write (list 'include _%dep463938%_))
                       (newline))
                     _%deps463932%_)
                    (##write (list 'define
                                   '(gerbil-main)
                                   '(gerbil-runtime-init! '())
                                   (cons 'apply
                                         (cons _%mod-main463934%_
                                               '((cdr (command-line)))))))
                    (##write '(gerbil-main))
                    (newline))))
               (_%user-declare463728%_
                (lambda ()
                  (let* ((_%gsc-opts463837%_
                          (let ()
                            (##fast-call
                             pgetq__0
                             'gsc-options:
                             _%opts463724%_)))
                         (_%gsc-prelude463839%_
                          (if _%gsc-opts463837%_
                              (member '"-prelude" _%gsc-opts463837%_)
                              '#f))
                         (_%gsc-prelude463841%_
                          (if _%gsc-prelude463839%_
                              (read (open-input-string
                                     (cadr _%gsc-prelude463839%_)))
                              '#f)))
                    (let _%lp463844%_ ((_%rest463846%_
                                        (cons _%gsc-prelude463841%_ '()))
                                       (_%user-decls463847%_ '()))
                      (let* ((_%$%rest463848463856%_ _%rest463846%_)
                             (_%$%else463850463864%_
                              (lambda ()
                                (if (null? _%user-decls463847%_)
                                    '#f
                                    (cons 'declare
                                          (reverse _%user-decls463847%_)))))
                             (_%$%K463852463920%_
                              (lambda (_%rest463867%_ _%expr463868%_)
                                (let* ((_%$%expr463869463881%_ _%expr463868%_)
                                       (_%$%else463872463889%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (_%lp463844%_
                                             _%rest463867%_
                                             _%user-decls463847%_)))))
                                  (let ((_%$%K463877463910%_
                                         (lambda (_%decls463908%_)
                                           (let ((__tmp466133
                                                  (let ()
                                                    (##fast-call
                                                     foldl__0
                                                     cons
                                                     _%user-decls463847%_
                                                     _%decls463908%_))))
                                             (declare (not safe))
                                             (_%lp463844%_
                                              _%rest463867%_
                                              __tmp466133))))
                                        (_%$%K463874463895%_
                                         (lambda (_%exprs463893%_)
                                           (let ((__tmp466134
                                                  (append _%exprs463893%_
                                                          _%rest463867%_)))
                                             (declare (not safe))
                                             (_%lp463844%_
                                              __tmp466134
                                              _%user-decls463847%_)))))
                                    (if (pair? _%$%expr463869463881%_)
                                        (let ((_%$%tl463879463915%_
                                               (##cdr _%$%expr463869463881%_))
                                              (_%$%hd463878463913%_
                                               (##car _%$%expr463869463881%_)))
                                          (if (##eq? _%$%hd463878463913%_
                                                     'declare)
                                              (let ((_%decls463918%_
                                                     _%$%tl463879463915%_))
                                                (declare (not safe))
                                                (_%$%K463877463910%_
                                                 _%decls463918%_))
                                              (if (##eq? _%$%hd463878463913%_
                                                         'begin)
                                                  (let ((_%exprs463903%_
                                                         _%$%tl463879463915%_))
                                                    (declare (not safe))
                                                    (_%$%K463874463895%_
                                                     _%exprs463903%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else463872463889%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else463872463889%_))))))))
                        (if (pair? _%$%rest463848463856%_)
                            (let ((_%$%hd463853463923%_
                                   (##car _%$%rest463848463856%_))
                                  (_%$%tl463854463925%_
                                   (##cdr _%$%rest463848463856%_)))
                              (let* ((_%expr463928%_ _%$%hd463853463923%_)
                                     (_%rest463930%_ _%$%tl463854463925%_))
                                (declare (not safe))
                                (_%$%K463852463920%_
                                 _%rest463930%_
                                 _%expr463928%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else463850463864%_))))))))
               (_%compile-stub463729%_
                (lambda (_%output-scm463736%_ _%output-bin463737%_)
                  (let* ((_%gerbil-home463739%_
                          (##getenv
                           '"GERBIL_BUILD_PREFIX"
                           (let () (##fast-call gerbil-home))))
                         (_%gerbil-libdir463741%_
                          (path-expand '"lib" _%gerbil-home463739%_))
                         (_%runtime463743%_
                          (map gxc#find-static-module-file
                               gxc#gerbil-runtime-modules))
                         (_%gambit-sharp463745%_
                          (path-expand
                           '"lib/_gambit#.scm"
                           _%gerbil-home463739%_))
                         (_%include-gambit-sharp463747%_
                          (gxc#include-source _%gambit-sharp463745%_))
                         (_%bin-scm463749%_
                          (gxc#find-static-module-file _%ctx463723%_))
                         (_%deps463751%_
                          (gxc#find-runtime-module-deps _%ctx463723%_))
                         (_%deps463753%_
                          (map gxc#find-static-module-file _%deps463751%_))
                         (_%deps463758%_
                          (filter (lambda (_%$obj463755%_)
                                    (not (gxc#file-empty? _%$obj463755%_)))
                                  _%deps463753%_))
                         (_%deps463762%_
                          (filter (lambda (_%f463760%_)
                                    (not (member _%f463760%_
                                                 _%runtime463743%_)))
                                  _%deps463758%_))
                         (_%output-base463764%_
                          (##string-append
                           (path-strip-extension _%output-scm463736%_)))
                         (_%output-c463766%_
                          (##string-append _%output-base463764%_ '".c"))
                         (_%output-o463768%_
                          (##string-append
                           _%output-base463764%_
                           gxc#compiler-obj-suffix))
                         (_%output-c_463770%_
                          (##string-append _%output-base463764%_ '"_.c"))
                         (_%output-o_463772%_
                          (##string-append
                           _%output-base463764%_
                           (##string-append '"_" gxc#compiler-obj-suffix)))
                         (_%gsc-link-opts463774%_ (gxc#gsc-link-options__0))
                         (_%gsc-cc-opts463776%_
                          (gxc#gsc-cc-options__%__0 '#f '#t))
                         (_%gsc-static-opts463778%_
                          (gxc#gsc-static-include-options
                           (path-expand '"static" _%gerbil-libdir463741%_)))
                         (_%output-ld-opts463780%_ (gxc#gcc-ld-options))
                         (_%gsc-gx-macros463782%_
                          (if (let () (##fast-call gerbil-runtime-smp?))
                              (cons '"-e"
                                    (cons '"(define-cond-expand-feature|enable-smp|)"
                                          (cons '"-e"
                                                (cons _%include-gambit-sharp463747%_
                                                      '()))))
                              (cons '"-e"
                                    (cons _%include-gambit-sharp463747%_
                                          '()))))
                         (_%gsc-link-opts463784%_
                          (append _%gsc-link-opts463774%_
                                  _%gsc-gx-macros463782%_))
                         (_%rpath463786%_
                          (gxc#gerbil-rpath _%gerbil-libdir463741%_)))
                    (let ((__tmp466135
                           (lambda ()
                             (let ((__tmp466136
                                    (path-directory _%output-bin463737%_)))
                               (##fast-call
                                create-directory*__0
                                __tmp466136)))))
                      (##fast-call with-lock gxc#+driver-mutex+ __tmp466135))
                    (gxc#with-output-to-scheme-file
                     _%output-scm463736%_
                     (lambda ()
                       (let ((__tmp466137
                              (append _%runtime463743%_
                                      (append _%deps463762%_
                                              (cons _%bin-scm463749%_ '())))))
                         (declare (not safe))
                         (_%generate-stub463727%_ __tmp466137))))
                    (if (let ()
                          (declare (not safe))
                          (gxc#current-compile-invoke-gsc))
                        (let ((_%compile-it463834%_
                               (lambda ()
                                 (gxc#invoke__%
                                  '#f
                                  absent-value
                                  absent-value
                                  (gxc#gerbil-gsc)
                                  (cons '"-link"
                                        (cons '"-o"
                                              (cons _%output-c_463770%_
                                                    (append _%gsc-link-opts463784%_
                                                            (cons _%output-scm463736%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (gxc#invoke__%
                                  '#f
                                  absent-value
                                  absent-value
                                  (gxc#gerbil-gsc)
                                  (cons '"-obj"
                                        (append _%gsc-cc-opts463776%_
                                                (append _%gsc-static-opts463778%_
                                                        (cons _%output-c463766%_
                                                              (cons _%output-c_463770%_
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
                                              (cons _%output-bin463737%_
                                                    (cons _%output-o463768%_
                                                          (cons _%output-o_463772%_
                                                                (append _%output-ld-opts463780%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (append (if (gxc#gerbil-enable-shared?)
                                            (cons _%rpath463786%_ '())
                                            '())
                                        (cons '"-L"
                                              (cons _%gerbil-libdir463741%_
                                                    (cons '"-lgambit"
                                                          (let* ((_%modules463792%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (append _%runtime463743%_
                                  (append _%deps463762%_
                                          (cons _%bin-scm463749%_ '()))))
                         (_%modules463801%_ _%modules463792%_))
                    (gxc#__module-link-options
                     _%modules463801%_))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                          (if (let ()
                                (declare (not safe))
                                (gxc#current-compile-parallel))
                              (let ()
                                (##fast-call
                                 gxc#add-compile-job!__0
                                 _%compile-it463834%_))
                              (let ()
                                (declare (not safe))
                                (_%compile-it463834%_))))
                        '#!void)))))
        (let* ((_%output-bin463731%_
                (gxc#compile-exe-output-file _%ctx463723%_ _%opts463724%_))
               (_%output-scm463733%_
                (string-append _%output-bin463731%_ '"__exe.scm")))
          (declare (not safe))
          (_%compile-stub463729%_
           _%output-scm463733%_
           _%output-bin463731%_)))))
  (define gxc#find-export-binding
    (lambda (_%ctx463672%_ _%id463673%_)
      (let ((_%$e463719%_
             (let ((__tmp466139
                    (lambda (_%$%e463674463676%_)
                      (let* ((_%$%$%e463674463678463688%_ _%$%e463674463676%_)
                             (_%$%else463680463696%_ (lambda () '#f))
                             (_%$%K463682463700%_ (lambda () '#t)))
                        (if (##structure-direct-instance-of?
                             _%$%$%e463674463678463688%_
                             'gx#module-export::t)
                            (let* ((_%$%e463683463703%_
                                    (##unchecked-structure-ref
                                     _%$%$%e463674463678463688%_
                                     '1
                                     '#f
                                     '#f))
                                   (_%$%e463684463706%_
                                    (##unchecked-structure-ref
                                     _%$%$%e463674463678463688%_
                                     '2
                                     '#f
                                     '#f))
                                   (_%$%e463685463709%_
                                    (##unchecked-structure-ref
                                     _%$%$%e463674463678463688%_
                                     '3
                                     '#f
                                     '#f)))
                              (if (##eq? _%$%e463685463709%_ '0)
                                  (let ((_%$%e463686463712%_
                                         (##unchecked-structure-ref
                                          _%$%$%e463674463678463688%_
                                          '4
                                          '#f
                                          '#f)))
                                    (if (eq? _%$%e463686463712%_ _%id463673%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K463682463700%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else463680463696%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else463680463696%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%else463680463696%_))))))
                   (__tmp466138
                    (##structure-ref
                     _%ctx463672%_
                     '9
                     gx#module-context::t
                     '#f)))
               (##fast-call find __tmp466139 __tmp466138))))
        (if _%$e463719%_
            (let () (##fast-call gx#core-resolve-module-export _%$e463719%_))
            '#f))))
  (define gxc#find-runtime-symbol
    (lambda (_%ctx463663%_ _%id463664%_)
      (let ((_%$e463666%_
             (gxc#find-export-binding _%ctx463663%_ _%id463664%_)))
        (if _%$e463666%_
            (let ((_%bind463669%_ _%$e463666%_))
              (if (##structure-instance-of?
                   _%bind463669%_
                   'gx#runtime-binding::t)
                  '#!void
                  (let ()
                    (declare (not safe))
                    (gxc#raise-compile-error
                     '"export is not a runtime binding"
                     _%id463664%_)))
              (##unchecked-structure-ref _%bind463669%_ '1 '#f '#f))
            (let ((__tmp466140
                   (##structure-ref
                    _%ctx463663%_
                    '1
                    gx#expander-context::t
                    '#f)))
              (declare (not safe))
              (gxc#raise-compile-error
               '"module does not export symbol"
               __tmp466140
               _%id463664%_))))))
  (define gxc#find-runtime-module-deps
    (lambda (_%ctx463283%_)
      (letrec* ((_%ht463285%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%import-set-template463288%_
                 (lambda (_%in463608%_ _%phi463609%_)
                   (let ((_%iphi463611%_
                          (fx+ _%phi463609%_
                               (##direct-structure-ref
                                _%in463608%_
                                '2
                                gx#import-set::t
                                '#f)))
                         (_%imports463612%_
                          (##structure-ref
                           (##direct-structure-ref
                            _%in463608%_
                            '1
                            gx#import-set::t
                            '#f)
                           '8
                           gx#module-context::t
                           '#f)))
                     (let _%lp463614%_ ((_%rest463616%_ _%imports463612%_)
                                        (_%r463617%_ '()))
                       (let* ((_%$%rest463618463626%_ _%rest463616%_)
                              (_%$%else463620463634%_ (lambda () _%r463617%_))
                              (_%$%K463622463651%_
                               (lambda (_%rest463637%_ _%in463638%_)
                                 (if (##structure-instance-of?
                                      _%in463638%_
                                      'gx#module-context::t)
                                     (if (##fxzero? _%iphi463611%_)
                                         (let ((__tmp466141
                                                (cons _%in463638%_
                                                      _%r463617%_)))
                                           (declare (not safe))
                                           (_%lp463614%_
                                            _%rest463637%_
                                            __tmp466141))
                                         (let ()
                                           (declare (not safe))
                                           (_%lp463614%_
                                            _%rest463637%_
                                            _%r463617%_)))
                                     (if (##structure-direct-instance-of?
                                          _%in463638%_
                                          'gx#module-import::t)
                                         (let ((_%iphi463642%_
                                                (fx+ _%phi463609%_
                                                     (##unchecked-structure-ref
                                                      _%in463638%_
                                                      '3
                                                      '#f
                                                      '#f))))
                                           (if (##fxzero? _%iphi463642%_)
                                               (let ((__tmp466142
                                                      (cons (##direct-structure-ref
                                                             (##unchecked-structure-ref
                                                              _%in463638%_
                                                              '1
                                                              '#f
                                                              '#f)
                                                             '1
                                                             gx#module-export::t
                                                             '#f)
                                                            _%r463617%_)))
                                                 (declare (not safe))
                                                 (_%lp463614%_
                                                  _%rest463637%_
                                                  __tmp466142))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%lp463614%_
                                                  _%rest463637%_
                                                  _%r463617%_))))
                                         (if (##structure-direct-instance-of?
                                              _%in463638%_
                                              'gx#import-set::t)
                                             (let ((_%xphi463645%_
                                                    (fx+ _%iphi463611%_
                                                         (##unchecked-structure-ref
                                                          _%in463638%_
                                                          '2
                                                          '#f
                                                          '#f))))
                                               (if (##fxzero? _%xphi463645%_)
                                                   (let ((__tmp466143
                                                          (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%in463638%_
                         '1
                         '#f
                         '#f)
                        _%r463617%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%lp463614%_
                                                      _%rest463637%_
                                                      __tmp466143))
                                                   (if (##fxpositive?
                                                        _%xphi463645%_)
                                                       (let ((__tmp466144
                                                              (let ((__tmp466145
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (let ()
                               (declare (not safe))
                               (_%import-set-template463288%_
                                _%in463638%_
                                _%iphi463611%_))))
                        (##fast-call foldl__0 cons _%r463617%_ __tmp466145))))
                 (declare (not safe))
                 (_%lp463614%_ _%rest463637%_ __tmp466144))
               (let ()
                 (declare (not safe))
                 (_%lp463614%_ _%rest463637%_ _%r463617%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%lp463614%_
                                                _%rest463637%_
                                                _%r463617%_))))))))
                         (if (pair? _%$%rest463618463626%_)
                             (let ((_%$%hd463623463654%_
                                    (##car _%$%rest463618463626%_))
                                   (_%$%tl463624463656%_
                                    (##cdr _%$%rest463618463626%_)))
                               (let* ((_%in463659%_ _%$%hd463623463654%_)
                                      (_%rest463661%_ _%$%tl463624463656%_))
                                 (declare (not safe))
                                 (_%$%K463622463651%_
                                  _%rest463661%_
                                  _%in463659%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%else463620463634%_))))))))
                (_%find-deps463289%_
                 (lambda (_%rest463297%_ _%deps463298%_)
                   (let* ((_%$%rest463299463307%_ _%rest463297%_)
                          (_%$%else463301463315%_ (lambda () _%deps463298%_))
                          (_%$%K463303463596%_
                           (lambda (_%rest463318%_ _%hd463319%_)
                             (if (##structure-instance-of?
                                  _%hd463319%_
                                  'gx#module-context::t)
                                 (let ((_%id463322%_
                                        (##unchecked-structure-ref
                                         _%hd463319%_
                                         '1
                                         '#f
                                         '#f))
                                       (_%imports463323%_
                                        (##unchecked-structure-ref
                                         _%hd463319%_
                                         '8
                                         '#f
                                         '#f)))
                                   (if (let* ((_%h463337%_ _%ht463285%_)
                                              (_%key463340%_ _%id463322%_)
                                              (_%key463361%_
                                               (let ((_%owner463353%_
                                                      _%h463337%_)
                                                     (_%candidate463355%_
                                                      _%key463340%_))
                                                 _%candidate463355%_)))
                                         (##fast-call
                                          __hash-get
                                          _%h463337%_
                                          _%key463361%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%find-deps463289%_
                                          _%rest463318%_
                                          _%deps463298%_))
                                       (let ((_%$e463364%_
                                              (let ()
                                                (##fast-call
                                                 gx#core-context-prelude__%
                                                 _%hd463319%_))))
                                         (if _%$e463364%_
                                             (let* ((_%pre463367%_
                                                     _%$e463364%_)
                                                    (_%xdeps463369%_
                                                     (let ((__tmp466146
                                                            (cons _%pre463367%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%imports463323%_)))
               (declare (not safe))
               (_%find-deps463289%_ __tmp466146 _%deps463298%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let* ((_%h463379%_
                                                       _%ht463285%_)
                                                      (_%key463382%_
                                                       _%id463322%_)
                                                      (_%value463385%_
                                                       _%hd463319%_)
                                                      (_%key463407%_
                                                       (let ((_%owner463399%_
                                                              _%h463379%_)
                                                             (_%candidate463401%_
                                                              _%key463382%_))
                                                         _%candidate463401%_))
                                                      (_%value463417%_
                                                       (let ((_%owner463409%_
                                                              _%h463379%_)
                                                             (_%candidate463411%_
                                                              _%value463385%_))
                                                         _%candidate463411%_)))
                                                 (##fast-call
                                                  __hash-put!
                                                  _%h463379%_
                                                  _%key463407%_
                                                  _%value463417%_))
                                               (let ((__tmp466147
                                                      (cons _%hd463319%_
                                                            _%xdeps463369%_)))
                                                 (declare (not safe))
                                                 (_%find-deps463289%_
                                                  _%rest463318%_
                                                  __tmp466147)))
                                             (let ((_%xdeps463420%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%find-deps463289%_
                                                       _%imports463323%_
                                                       _%deps463298%_))))
                                               (let* ((_%h463429%_
                                                       _%ht463285%_)
                                                      (_%key463432%_
                                                       _%id463322%_)
                                                      (_%value463435%_
                                                       _%hd463319%_)
                                                      (_%key463457%_
                                                       (let ((_%owner463449%_
                                                              _%h463429%_)
                                                             (_%candidate463451%_
                                                              _%key463432%_))
                                                         _%candidate463451%_))
                                                      (_%value463467%_
                                                       (let ((_%owner463459%_
                                                              _%h463429%_)
                                                             (_%candidate463461%_
                                                              _%value463435%_))
                                                         _%candidate463461%_)))
                                                 (##fast-call
                                                  __hash-put!
                                                  _%h463429%_
                                                  _%key463457%_
                                                  _%value463467%_))
                                               (let ((__tmp466148
                                                      (cons _%hd463319%_
                                                            _%xdeps463420%_)))
                                                 (declare (not safe))
                                                 (_%find-deps463289%_
                                                  _%rest463318%_
                                                  __tmp466148)))))))
                                 (if (##structure-instance-of?
                                      _%hd463319%_
                                      'gx#prelude-context::t)
                                     (let ((_%id463470%_
                                            (##unchecked-structure-ref
                                             _%hd463319%_
                                             '1
                                             '#f
                                             '#f)))
                                       (if (let* ((_%h463479%_ _%ht463285%_)
                                                  (_%key463482%_ _%id463470%_)
                                                  (_%key463503%_
                                                   (let ((_%owner463495%_
                                                          _%h463479%_)
                                                         (_%candidate463497%_
                                                          _%key463482%_))
                                                     _%candidate463497%_)))
                                             (##fast-call
                                              __hash-get
                                              _%h463479%_
                                              _%key463503%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%find-deps463289%_
                                              _%rest463318%_
                                              _%deps463298%_))
                                           (let ((_%xdeps463507%_
                                                  (let ((__tmp466149
                                                         (##unchecked-structure-ref
                                                          _%hd463319%_
                                                          '7
                                                          '#f
                                                          '#f)))
                                                    (declare (not safe))
                                                    (_%find-deps463289%_
                                                     __tmp466149
                                                     _%deps463298%_))))
                                             (if (let* ((_%h463516%_
                                                         _%ht463285%_)
                                                        (_%key463519%_
                                                         _%id463470%_)
                                                        (_%key463540%_
                                                         (let ((_%owner463532%_
                                                                _%h463516%_)
                                                               (_%candidate463534%_
                                                                _%key463519%_))
                                                           _%candidate463534%_)))
                                                   (##fast-call
                                                    __hash-get
                                                    _%h463516%_
                                                    _%key463540%_))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%find-deps463289%_
                                                    _%rest463318%_
                                                    _%xdeps463507%_))
                                                 (begin
                                                   (let* ((_%h463547%_
                                                           _%ht463285%_)
                                                          (_%key463550%_
                                                           _%id463470%_)
                                                          (_%value463553%_
                                                           _%hd463319%_)
                                                          (_%key463575%_
                                                           (let ((_%owner463567%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%h463547%_)
                         (_%candidate463569%_ _%key463550%_))
                     _%candidate463569%_))
                  (_%value463585%_
                   (let ((_%owner463577%_ _%h463547%_)
                         (_%candidate463579%_ _%value463553%_))
                     _%candidate463579%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      __hash-put!
                                                      _%h463547%_
                                                      _%key463575%_
                                                      _%value463585%_))
                                                   (let ((__tmp466150
                                                          (cons _%hd463319%_
                                                                _%xdeps463507%_)))
                                                     (declare (not safe))
                                                     (_%find-deps463289%_
                                                      _%rest463318%_
                                                      __tmp466150)))))))
                                     (if (##structure-direct-instance-of?
                                          _%hd463319%_
                                          'gx#module-import::t)
                                         (if (fxzero? (##unchecked-structure-ref
                                                       _%hd463319%_
                                                       '3
                                                       '#f
                                                       '#f))
                                             (let ((__tmp466151
                                                    (cons (##unchecked-structure-ref
                                                           _%hd463319%_
                                                           '1
                                                           '#f
                                                           '#f)
                                                          _%rest463318%_)))
                                               (declare (not safe))
                                               (_%find-deps463289%_
                                                __tmp466151
                                                _%deps463298%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%find-deps463289%_
                                                _%rest463318%_
                                                _%deps463298%_)))
                                         (if (##structure-direct-instance-of?
                                              _%hd463319%_
                                              'gx#module-export::t)
                                             (let ((__tmp466152
                                                    (cons (##unchecked-structure-ref
                                                           _%hd463319%_
                                                           '1
                                                           '#f
                                                           '#f)
                                                          _%rest463318%_)))
                                               (declare (not safe))
                                               (_%find-deps463289%_
                                                __tmp466152
                                                _%deps463298%_))
                                             (if (##structure-direct-instance-of?
                                                  _%hd463319%_
                                                  'gx#import-set::t)
                                                 (if (fxzero? (##unchecked-structure-ref
                                                               _%hd463319%_
                                                               '2
                                                               '#f
                                                               '#f))
                                                     (let ((__tmp466153
                                                            (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%hd463319%_
                           '1
                           '#f
                           '#f)
                          _%rest463318%_)))
               (declare (not safe))
               (_%find-deps463289%_ __tmp466153 _%deps463298%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (fxpositive?
                                                          (##unchecked-structure-ref
                                                           _%hd463319%_
                                                           '2
                                                           '#f
                                                           '#f))
                                                         (let* ((_%xdeps463592%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (_%import-set-template463288%_ _%hd463319%_ '0)))
                        (__tmp466154
                         (let ()
                           (##fast-call
                            foldl__0
                            cons
                            _%rest463318%_
                            _%xdeps463592%_))))
                   (declare (not safe))
                   (_%find-deps463289%_ __tmp466154 _%deps463298%_))
                 (let ()
                   (declare (not safe))
                   (_%find-deps463289%_ _%rest463318%_ _%deps463298%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (error '"Unexpected module import"
                                                          _%hd463319%_))))))))))
                     (if (pair? _%$%rest463299463307%_)
                         (let ((_%$%hd463304463599%_
                                (##car _%$%rest463299463307%_))
                               (_%$%tl463305463601%_
                                (##cdr _%$%rest463299463307%_)))
                           (let* ((_%hd463604%_ _%$%hd463304463599%_)
                                  (_%rest463606%_ _%$%tl463305463601%_))
                             (declare (not safe))
                             (_%$%K463303463596%_
                              _%rest463606%_
                              _%hd463604%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%else463301463315%_)))))))
        (reverse (filter gx#expander-context-id
                         (let ((__tmp466155
                                (let ((_%$e463291%_
                                       (let ()
                                         (##fast-call
                                          gx#core-context-prelude__%
                                          _%ctx463283%_))))
                                  (if _%$e463291%_
                                      (let ((_%pre463294%_ _%$e463291%_))
                                        (cons _%pre463294%_
                                              (##structure-ref
                                               _%ctx463283%_
                                               '8
                                               gx#module-context::t
                                               '#f)))
                                      (##structure-ref
                                       _%ctx463283%_
                                       '8
                                       gx#module-context::t
                                       '#f)))))
                           (declare (not safe))
                           (_%find-deps463289%_ __tmp466155 '())))))))
  (define gxc#find-static-module-file
    (lambda (_%ctx463213%_)
      (let* ((_%context-id463215%_
              (if (##structure-instance-of?
                   _%ctx463213%_
                   'gx#module-context::t)
                  (##unchecked-structure-ref _%ctx463213%_ '1 '#f '#f)
                  (string->symbol _%ctx463213%_)))
             (_%scm463217%_
              (##string-append
               (gxc#static-module-name _%context-id463215%_)
               '".scm"))
             (_%dirs463219%_ (let () (##fast-call load-path)))
             (_%dirs463225%_
              (let ((_%user-libpath463221%_ (##getenv '"GERBIL_PATH" '#f)))
                (if _%user-libpath463221%_
                    (let ((_%user-libpath463223%_
                           (path-expand '"lib" _%user-libpath463221%_)))
                      (if (member _%user-libpath463223%_ _%dirs463219%_)
                          _%dirs463219%_
                          (cons _%user-libpath463223%_ _%dirs463219%_)))
                    _%dirs463219%_)))
             (_%dirs463235%_
              (let ((_%$e463227%_
                     (let ()
                       (declare (not safe))
                       (gxc#current-compile-output-dir))))
                (if _%$e463227%_
                    (cons _%$e463227%_ _%dirs463225%_)
                    _%dirs463225%_)))
             (_%dirs463241%_
              (map (lambda (_%$%g463236463238%_)
                     (path-expand '"static" _%$%g463236463238%_))
                   _%dirs463235%_)))
        (let _%lp463244%_ ((_%rest463246%_ _%dirs463241%_))
          (let* ((_%$%rest463247463255%_ _%rest463246%_)
                 (_%$%else463249463263%_
                  (lambda ()
                    (let ((__tmp466156
                           (##structure-ref
                            _%ctx463213%_
                            '1
                            gx#expander-context::t
                            '#f)))
                      (declare (not safe))
                      (gxc#raise-compile-error
                       '"cannot find static module"
                       __tmp466156
                       _%scm463217%_))))
                 (_%$%K463251463271%_
                  (lambda (_%rest463266%_ _%dir463267%_)
                    (let ((_%path463269%_
                           (path-expand _%scm463217%_ _%dir463267%_)))
                      (if (##file-exists? _%path463269%_)
                          _%path463269%_
                          (let ()
                            (declare (not safe))
                            (_%lp463244%_ _%rest463266%_)))))))
            (if (pair? _%$%rest463247463255%_)
                (let ((_%$%hd463252463274%_ (##car _%$%rest463247463255%_))
                      (_%$%tl463253463276%_ (##cdr _%$%rest463247463255%_)))
                  (let* ((_%dir463279%_ _%$%hd463252463274%_)
                         (_%rest463281%_ _%$%tl463253463276%_))
                    (declare (not safe))
                    (_%$%K463251463271%_ _%rest463281%_ _%dir463279%_)))
                (let () (declare (not safe)) (_%$%else463249463263%_))))))))
  (define gxc#file-empty?
    (lambda (_%path463211%_)
      (zero? (##file-info-size (file-info _%path463211%_ '#t)))))
  (define gxc#compile-top-module
    (lambda (_%ctx463138%_ _%opts463139%_)
      (let ((__tmp466157
             (lambda ()
               (let ((__tmp466158
                      (lambda ()
                        (let ((__tmp466160
                               (lambda ()
                                 (let ((__tmp466161
                                        (lambda ()
                                          (let ((__tmp466163
                                                 (lambda ()
                                                   (let ((__tmp466165
                                                          (lambda ()
                                                            (let ((__tmp466167
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda ()
                             (let ((__tmp466169
                                    (lambda ()
                                      (letrec* ((_%method-modules463149%_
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
                                                                _%opts463139%_))
                                                             '#f
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (make-hash-table-eq)))
                 '#f)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '#f))
                                                (_%source-records463160%_
                                                 (begin
                                                   (let ((__tmp466170
                                                          (##structure-ref
                                                           _%ctx463138%_
                                                           '1
                                                           gx#expander-context::t
                                                           '#f)))
                                                     (declare (not safe))
                                                     (gxc#verbose
                                                      '"compile "
                                                      __tmp466170))
                                                   (let ((__tmp466171
                                                          (lambda ()
                                                            (let ((__tmp466172
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (declare (not safe))
                             (gxc#current-compile-optimize))))
                      (##fast-call
                       gxc#optimize!__%
                       _%ctx463138%_
                       __tmp466172
                       _%method-modules463149%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      with-lock
                                                      gxc#+driver-mutex+
                                                      __tmp466171)))))
                                        (gxc#collect-bindings _%ctx463138%_)
                                        (gxc#compile-runtime-code
                                         _%ctx463138%_
                                         _%method-modules463149%_)
                                        (let ((_%path463162%_
                                               (gxc#compile-output-file
                                                _%ctx463138%_
                                                '#f
                                                '".ssxi")))
                                          (let* ((_%h463170%_
                                                  gxc#compiled-ssxi-sources)
                                                 (_%key463173%_
                                                  (path-expand _%path463162%_))
                                                 (_%key463194%_
                                                  (let ((_%owner463186%_
                                                         _%h463170%_)
                                                        (_%candidate463188%_
                                                         _%key463173%_))
                                                    _%candidate463188%_)))
                                            (##fast-call
                                             __hash-remove!
                                             _%h463170%_
                                             _%key463194%_))
                                          (if (##file-exists? _%path463162%_)
                                              (##delete-file _%path463162%_)
                                              '#!void))
                                        (gxc#compile-meta-code _%ctx463138%_)
                                        (let* ((_%ctx463196%_ _%ctx463138%_)
                                               (_%records463199%_
                                                (cons 'begin
                                                      (cons (let ((__tmp466173
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##structure-ref
                            _%ctx463138%_
                            '11
                            gx#module-context::t
                            '#f)))
                      (##fast-call gxc#apply-generate-ssxi __tmp466173))
                    _%source-records463160%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%ctx463203%_ _%ctx463196%_))
                                          (gxc#__compile-ssxi-code
                                           _%ctx463203%_
                                           _%records463199%_)))))
                                   (__tmp466168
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
                                __tmp466169
                                gxc#current-compile-runtime-names
                                __tmp466168))))
                          (__tmp466166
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
                       __tmp466167
                       gxc#current-compile-keyword-entries
                       __tmp466166))))
                 (__tmp466164
                  (let () (declare (not safe)) (make-hash-table-eq))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      call-with-parameters__1
                                                      __tmp466165
                                                      gxc#current-compile-runtime-sections
                                                      __tmp466164))))
                                                (__tmp466162
                                                 (let ((__obj466028
                                                        (##structure
                                                         gxc#symbol-table::t
                                                         '#f
                                                         '#f
                                                         '#f
                                                         '#f)))
                                                   (let ()
                                                     (##fast-call
                                                      gxc#symbol-table:::init!
                                                      __obj466028))
                                                   __obj466028)))
                                            (##fast-call
                                             call-with-parameters__1
                                             __tmp466163
                                             gxc#current-compile-symbol-table
                                             __tmp466162)))))
                                   (##fast-call
                                    call-with-parameters__1
                                    __tmp466161
                                    gx#current-expander-marks
                                    '()))))
                              (__tmp466159
                               (if (let ()
                                     (declare (not safe))
                                     (gxc#current-compile-optimize))
                                   (let ()
                                     (declare (not safe))
                                     (gxc#current-compile-optimizer-info))
                                   (let ((__obj466029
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
                                        __obj466029))
                                     __obj466029))))
                          (##fast-call
                           call-with-parameters__1
                           __tmp466160
                           gxc#current-compile-optimizer-info
                           __tmp466159)))))
                 (##fast-call
                  call-with-parameters__1
                  __tmp466158
                  gx#current-expander-phi
                  '0)))))
        (##fast-call
         call-with-parameters__1
         __tmp466157
         gx#current-expander-context
         _%ctx463138%_))))
  (define gxc#collect-bindings
    (lambda (_%ctx463136%_)
      (let ((__tmp466174
             (##structure-ref _%ctx463136%_ '11 gx#module-context::t '#f)))
        (##fast-call gxc#apply-collect-bindings __tmp466174))))
  (define gxc#hybrid-hosts?
    (not (let ((__tmp466177
                (lambda (_%arg463128%_)
                  (let ((_%$e463130%_
                         (equal? _%arg463128%_ '"--disable-single-host")))
                    (if _%$e463130%_
                        _%$e463130%_
                        (let ((_%$e463133%_
                               (equal? _%arg463128%_ '"--enable-single-host")))
                          (if _%$e463133%_
                              _%$e463133%_
                              (##string-prefix?
                               '"--enable-single-host="
                               _%arg463128%_)))))))
               (__tmp466175
                (let ((__tmp466176 (configure-command-string)))
                  (##fast-call __string-split __tmp466176 '#\'))))
           (##fast-call find __tmp466177 __tmp466175))))
  (define gxc#single-entry-module?
    (lambda (_%ctx463080%_)
      (let _%lp463082%_ ((_%rest463084%_
                          (##structure-ref
                           _%ctx463080%_
                           '9
                           gx#module-context::t
                           '#f))
                         (_%entry463085%_ '#f))
        (let* ((_%$%rest463086463094%_ _%rest463084%_)
               (_%$%else463088463102%_ (lambda () '#t))
               (_%$%K463090463116%_
                (lambda (_%rest463105%_ _%out463106%_)
                  (let ((_%bind463108%_
                         (if (fxzero? (##direct-structure-ref
                                       _%out463106%_
                                       '3
                                       gx#module-export::t
                                       '#f))
                             (let ()
                               (##fast-call
                                gx#core-resolve-module-export
                                _%out463106%_))
                             '#f)))
                    (if (and (##structure-instance-of?
                              _%bind463108%_
                              'gx#module-binding::t)
                             (eq? _%ctx463080%_
                                  (##unchecked-structure-ref
                                   _%bind463108%_
                                   '8
                                   '#f
                                   '#f)))
                        (if (or (not _%entry463085%_)
                                (eq? _%entry463085%_ _%bind463108%_))
                            (let ()
                              (declare (not safe))
                              (_%lp463082%_ _%rest463105%_ _%bind463108%_))
                            '#f)
                        (let ()
                          (declare (not safe))
                          (_%lp463082%_ _%rest463105%_ _%entry463085%_)))))))
          (if (pair? _%$%rest463086463094%_)
              (let ((_%$%hd463091463119%_ (##car _%$%rest463086463094%_))
                    (_%$%tl463092463121%_ (##cdr _%$%rest463086463094%_)))
                (let* ((_%out463124%_ _%$%hd463091463119%_)
                       (_%rest463126%_ _%$%tl463092463121%_))
                  (declare (not safe))
                  (_%$%K463090463116%_ _%rest463126%_ _%out463124%_)))
              (let () (declare (not safe)) (_%$%else463088463102%_)))))))
  (define gxc#compile-runtime-code
    (lambda (_%ctx462934%_ _%method-modules462935%_)
      (letrec ((_%compile1462937%_
                (lambda (_%ctx463019%_)
                  (let* ((_%code463021%_
                          (##structure-ref
                           _%ctx463019%_
                           '11
                           gx#module-context::t
                           '#f))
                         (_%rtm463025%_
                          (let ((_%idstr463023%_
                                 (let ((__tmp466178
                                        (##structure-ref
                                         _%ctx463019%_
                                         '1
                                         gx#expander-context::t
                                         '#f)))
                                   (##fast-call
                                    gxc#module-id->path-string
                                    __tmp466178))))
                            (##string-append _%idstr463023%_ '"~0")))
                         (_%rtc?463027%_
                          (let ()
                            (##fast-call
                             gxc#apply-find-runtime-code
                             _%code463021%_))))
                    (if _%rtc?463027%_
                        (let* ((_%h463040%_
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-runtime-sections)))
                               (_%key463043%_ _%ctx463019%_)
                               (_%value463046%_ _%rtm463025%_))
                          (if (##structure-instance-of?
                               _%h463040%_
                               'Table::template::t)
                              (let* ((_%key463068%_
                                      (let ((_%owner463060%_ _%h463040%_)
                                            (_%candidate463062%_
                                             _%key463043%_))
                                        ((let* ((_%obj463065%_ _%owner463060%_)
                                                (__method466030
                                                 (let ()
                                                   (##fast-call
                                                    method-ref
                                                    _%obj463065%_
                                                    '|[:0:]#Table::check-argument-0|))))
                                           (if __method466030
                                               (let ()
                                                 (declare (not safe))
                                                 (__method466030
                                                  _%obj463065%_))
                                               (begin
                                                 (let ()
                                                   (declare (not safe))
                                                   (error '"Missing method"
                                                          _%obj463065%_
                                                          '|[:0:]#Table::check-argument-0|))
                                                 '#!void)))
                                         _%candidate463062%_)))
                                     (_%value463078%_
                                      (let ((_%owner463070%_ _%h463040%_)
                                            (_%candidate463072%_
                                             _%value463046%_))
                                        ((let* ((_%obj463075%_ _%owner463070%_)
                                                (__method466031
                                                 (let ()
                                                   (##fast-call
                                                    method-ref
                                                    _%obj463075%_
                                                    '|[:0:]#Table::check-argument-1|))))
                                           (if __method466031
                                               (let ()
                                                 (declare (not safe))
                                                 (__method466031
                                                  _%obj463075%_))
                                               (begin
                                                 (let ()
                                                   (declare (not safe))
                                                   (error '"Missing method"
                                                          _%obj463075%_
                                                          '|[:0:]#Table::check-argument-1|))
                                                 '#!void)))
                                         _%candidate463072%_))))
                                (##fast-call
                                 __hash-put!
                                 _%h463040%_
                                 _%key463068%_
                                 _%value463078%_))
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
                                   _%h463040%_))
                                '#!void)))
                        '#!void)
                    (let ((__tmp466179 (if _%rtc?463027%_ _%rtm463025%_ '#f)))
                      (declare (not safe))
                      (_%generate-runtime-code462938%_
                       _%ctx463019%_
                       _%code463021%_
                       __tmp466179)))))
               (_%generate-runtime-code462938%_
                (lambda (_%ctx462945%_ _%code462946%_ _%rtm462947%_)
                  (let* ((_%runtime-code?462949%_ (if _%rtm462947%_ '#t '#f))
                         (_%lifts462951%_ (box '()))
                         (_%runtime-code462958%_
                          (if _%runtime-code?462949%_
                              (let ((__tmp466180
                                     (lambda ()
                                       (let ((__tmp466181
                                              (lambda ()
                                                (let ((__tmp466182
                                                       (lambda ()
                                                         (let ((__tmp466184
                                                                (lambda ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ((__tmp466186
                                 (lambda ()
                                   (let ()
                                     (##fast-call
                                      gxc#apply-generate-runtime
                                      _%code462946%_))))
                                (__tmp466185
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
                             __tmp466186
                             gxc#current-compile-fixed-entries
                             __tmp466185))))
                       (__tmp466183
                        (let () (declare (not safe)) (make-hash-table-eq))))
                   (##fast-call
                    call-with-parameters__1
                    __tmp466184
                    gxc#current-compile-marks
                    __tmp466183)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   call-with-parameters__1
                                                   __tmp466182
                                                   gxc#current-compile-lift
                                                   _%lifts462951%_)))))
                                         (##fast-call
                                          call-with-parameters__1
                                          __tmp466181
                                          gx#current-expander-phi
                                          '0)))))
                                (##fast-call
                                 call-with-parameters__1
                                 __tmp466180
                                 gx#current-expander-context
                                 _%ctx462945%_))
                              '#f))
                         (_%runtime-code462960%_
                          (if _%runtime-code?462949%_
                              (if (null? (unbox _%lifts462951%_))
                                  _%runtime-code462958%_
                                  (cons 'begin
                                        (##append
                                         (reverse (unbox _%lifts462951%_))
                                         (cons _%runtime-code462958%_ '()))))
                              '#f))
                         (_%loader-code462963%_
                          (let ((__tmp466187
                                 (lambda ()
                                   (let ()
                                     (##fast-call
                                      gxc#apply-generate-loader
                                      _%code462946%_)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp466187
                             gx#current-expander-context
                             _%ctx462945%_)))
                         (_%loader-code462965%_
                          (cons 'begin
                                (cons _%loader-code462963%_
                                      (cons (if _%runtime-code?462949%_
                                                (cons 'load-module
                                                      (cons _%rtm462947%_ '()))
                                                '(begin))
                                            '()))))
                         (_%scm0462967%_
                          (gxc#compile-output-file _%ctx462945%_ '0 '".scm"))
                         (_%scmrt462969%_
                          (gxc#compile-output-file _%ctx462945%_ '#f '".scm"))
                         (_%scms462971%_
                          (gxc#compile-static-output-file _%ctx462945%_)))
                    (if _%runtime-code?462949%_
                        (gxc#compile-scm-file__0
                         _%scm0462967%_
                         (if (and _%method-modules462935%_
                                  (if (let* ((_%h462992%_
                                              _%method-modules462935%_)
                                             (_%key462995%_ _%ctx462945%_))
                                        (if (##structure-instance-of?
                                             _%h462992%_
                                             'Table::template::t)
                                            (let ((_%key463016%_
                                                   (let ((_%owner463008%_
                                                          _%h462992%_)
                                                         (_%candidate463010%_
                                                          _%key462995%_))
                                                     ((let* ((_%obj463013%_
                                                              _%owner463008%_)
                                                             (__method466032
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         method-ref
                         _%obj463013%_
                         '|[:0:]#Table::check-argument-0|))))
                (if __method466032
                    (let ()
                      (declare (not safe))
                      (__method466032 _%obj463013%_))
                    (begin
                      (let ()
                        (declare (not safe))
                        (error '"Missing method"
                               _%obj463013%_
                               '|[:0:]#Table::check-argument-0|))
                      '#!void)))
              _%candidate463010%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (##fast-call
                                               __hash-get
                                               _%h462992%_
                                               _%key463016%_))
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
                                                 _%h462992%_))
                                              '#!void)))
                                      '#f
                                      (gxc#single-entry-module?
                                       _%ctx462945%_)))
                             (cons 'begin
                                   (cons '(##meta-info
                                           cc-options
                                           "-D___SINGLE_HOST -D___SINGLE_HOST_LIMIT=4096")
                                         (cons _%runtime-code462960%_ '())))
                             _%runtime-code462960%_))
                        '#!void)
                    (let ((__tmp466188
                           (lambda ()
                             (gxc#compile-scm-file__0
                              _%scmrt462969%_
                              _%loader-code462965%_))))
                      (##fast-call
                       call-with-parameters__1
                       __tmp466188
                       gxc#current-compile-gsc-options
                       '#f))
                    (if (##file-exists? _%scms462971%_)
                        (##delete-file _%scms462971%_)
                        '#!void)
                    (if _%runtime-code?462949%_
                        (##copy-file _%scm0462967%_ _%scms462971%_)
                        (##call-with-output-file _%scms462971%_ void))
                    (gxc#collect-compile-output! _%scms462971%_)))))
        (let ((_%all-modules462940%_
               (cons _%ctx462934%_ (gxc#lift-nested-modules _%ctx462934%_))))
          (for-each
           (lambda (_%ctx462942%_)
             (let ((__tmp466189
                    (lambda ()
                      (let ()
                        (declare (not safe))
                        (_%compile1462937%_ _%ctx462942%_)))))
               (##fast-call
                call-with-parameters__1
                __tmp466189
                gxc#current-compile-decls
                '())))
           _%all-modules462940%_)))))
  (define gxc#compile-meta-code
    (lambda (_%ctx462794%_)
      (letrec ((_%compile-ssi462796%_
                (lambda (_%code462863%_)
                  (let* ((_%path462865%_
                          (gxc#compile-output-file _%ctx462794%_ '#f '".ssi"))
                         (_%prelude462877%_
                          (let* ((_%super462867%_
                                  (##structure-ref
                                   _%ctx462794%_
                                   '3
                                   gx#phi-context::t
                                   '#f))
                                 (_%$e462869%_
                                  (##structure-ref
                                   _%super462867%_
                                   '1
                                   gx#expander-context::t
                                   '#f)))
                            (if _%$e462869%_
                                (let ()
                                  (declare (not safe))
                                  (make-symbol__1 '":" _%$e462869%_))
                                ':<root>)))
                         (_%ns462879%_
                          (##structure-ref
                           _%ctx462794%_
                           '6
                           gx#module-context::t
                           '#f))
                         (_%idstr462881%_
                          (symbol->string
                           (##structure-ref
                            _%ctx462794%_
                            '1
                            gx#expander-context::t
                            '#f)))
                         (_%pkg462889%_
                          (let ((_%$e462883%_
                                 (let ()
                                   (##fast-call
                                    string-rindex__0
                                    _%idstr462881%_
                                    '#\/))))
                            (if _%$e462883%_
                                (let ((_%x462886%_ _%$e462883%_))
                                  (##string->symbol
                                   (substring _%idstr462881%_ '0 _%x462886%_)))
                                '#f)))
                         (_%rt462930%_
                          (let* ((_%h462904%_
                                  (let ()
                                    (declare (not safe))
                                    (gxc#current-compile-runtime-sections)))
                                 (_%key462907%_ _%ctx462794%_))
                            (if (##structure-instance-of?
                                 _%h462904%_
                                 'Table::template::t)
                                (let ((_%key462928%_
                                       (let ((_%owner462920%_ _%h462904%_)
                                             (_%candidate462922%_
                                              _%key462907%_))
                                         ((let* ((_%obj462925%_
                                                  _%owner462920%_)
                                                 (__method466033
                                                  (let ()
                                                    (##fast-call
                                                     method-ref
                                                     _%obj462925%_
                                                     '|[:0:]#Table::check-argument-0|))))
                                            (if __method466033
                                                (let ()
                                                  (declare (not safe))
                                                  (__method466033
                                                   _%obj462925%_))
                                                (begin
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"Missing method"
                                                           _%obj462925%_
                                                           '|[:0:]#Table::check-argument-0|))
                                                  '#!void)))
                                          _%candidate462922%_))))
                                  (##fast-call
                                   __hash-get
                                   _%h462904%_
                                   _%key462928%_))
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
                                     _%h462904%_))
                                  '#!void)))))
                    (let ()
                      (declare (not safe))
                      (gxc#verbose '"compile " _%path462865%_))
                    (gxc#with-output-to-scheme-file
                     _%path462865%_
                     (lambda ()
                       (let ()
                         (declare (not safe))
                         (displayln '"prelude:" '" " _%prelude462877%_))
                       (if _%pkg462889%_
                           (let ()
                             (declare (not safe))
                             (displayln '"package:" '" " _%pkg462889%_))
                           '#!void)
                       (let ()
                         (declare (not safe))
                         (displayln '"namespace:" '" " _%ns462879%_))
                       (newline)
                       (pretty-print _%code462863%_)
                       (if _%rt462930%_
                           (pretty-print
                            (cons '%#call
                                  (cons (cons '%#ref (cons 'load-module '()))
                                        (cons (cons '%#quote
                                                    (cons _%rt462930%_ '()))
                                              '()))))
                           '#!void))))))
               (_%compile-phi462797%_
                (lambda (_%part462802%_)
                  (let* ((_%$%part462803462816%_ _%part462802%_)
                         (_%$%E462805462820%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%part462803462816%_
                                     '([phi-ctx phi n code])))
                            '#!void))
                         (_%$%K462806462832%_
                          (lambda (_%code462823%_
                                   _%n462824%_
                                   _%phi462825%_
                                   _%phi-ctx462826%_)
                            (let ((_%code462830%_
                                   (let ((__tmp466190
                                          (lambda ()
                                            (let ((__tmp466191
                                                   (lambda ()
                                                     (let ()
                                                       (##fast-call
                                                        gxc#generate-runtime-phi
                                                        _%code462823%_)))))
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp466191
                                               gx#current-expander-phi
                                               _%phi462825%_)))))
                                     (##fast-call
                                      call-with-parameters__1
                                      __tmp466190
                                      gx#current-expander-context
                                      _%phi-ctx462826%_))))
                              (gxc#compile-scm-file__%
                               (gxc#compile-output-file
                                (if (string? _%n462824%_)
                                    _%phi-ctx462826%_
                                    _%ctx462794%_)
                                _%n462824%_
                                '".scm")
                               _%code462830%_
                               '#t)))))
                    (if (pair? _%$%part462803462816%_)
                        (let ((_%$%hd462807462835%_
                               (##car _%$%part462803462816%_))
                              (_%$%tl462808462837%_
                               (##cdr _%$%part462803462816%_)))
                          (let ((_%phi-ctx462840%_ _%$%hd462807462835%_))
                            (if (pair? _%$%tl462808462837%_)
                                (let ((_%$%hd462809462842%_
                                       (##car _%$%tl462808462837%_))
                                      (_%$%tl462810462844%_
                                       (##cdr _%$%tl462808462837%_)))
                                  (let ((_%phi462847%_ _%$%hd462809462842%_))
                                    (if (pair? _%$%tl462810462844%_)
                                        (let ((_%$%hd462811462849%_
                                               (##car _%$%tl462810462844%_))
                                              (_%$%tl462812462851%_
                                               (##cdr _%$%tl462810462844%_)))
                                          (let ((_%n462854%_
                                                 _%$%hd462811462849%_))
                                            (if (pair? _%$%tl462812462851%_)
                                                (let ((_%$%hd462813462856%_
                                                       (##car _%$%tl462812462851%_))
                                                      (_%$%tl462814462858%_
                                                       (##cdr _%$%tl462812462851%_)))
                                                  (let ((_%code462861%_
                                                         _%$%hd462813462856%_))
                                                    (if (null? _%$%tl462814462858%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%K462806462832%_
                                                           _%code462861%_
                                                           _%n462854%_
                                                           _%phi462847%_
                                                           _%phi-ctx462840%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%E462805462820%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%E462805462820%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E462805462820%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%E462805462820%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%E462805462820%_)))))))
        (let ((_g466192_ (gxc#generate-meta-code _%ctx462794%_)))
          (begin
            #!void
            (let ((_%ssi-code462799%_ (##values-ref _g466192_ 0))
                  (_%phi-code462800%_ (##values-ref _g466192_ 1)))
              (begin
                (let ()
                  (declare (not safe))
                  (_%compile-ssi462796%_ _%ssi-code462799%_))
                (for-each _%compile-phi462797%_ _%phi-code462800%_))))))))
  (define gxc#__compile-ssxi-code
    (lambda (_%ctx462692%_ _%records462693%_)
      (let* ((_%ctx462702%_ _%ctx462692%_)
             (_%path462714%_
              (gxc#compile-output-file _%ctx462702%_ '#f '".ssxi"))
             (_%tmp462716%_
              (##string-append
               _%path462714%_
               '"."
               (number->string (##current-time-point)))))
        (let () (declare (not safe)) (gxc#verbose '"compile " _%path462714%_))
        (let ((__tmp466194
               (lambda ()
                 (##call-with-output-file
                  (cons 'path: (cons _%tmp462716%_ gxc#scheme-file-settings))
                  (lambda (_%port462720%_)
                    (let* ((_%id462730%_
                            (##unchecked-structure-ref
                             _%ctx462702%_
                             '1
                             '#f
                             '#f))
                           (_%records462733%_ _%records462693%_)
                           (_%port462736%_ _%port462720%_)
                           (_%id462740%_ _%id462730%_))
                      (##fast-call
                       gxc#__write-ssxi
                       _%id462740%_
                       _%records462733%_
                       _%port462736%_))))
                 (##rename-file _%tmp462716%_ _%path462714%_ '#t)
                 (let* ((_%h462753%_ gxc#compiled-ssxi-sources)
                        (_%key462756%_ (path-expand _%path462714%_))
                        (_%value462759%_ _%ctx462702%_)
                        (_%key462781%_
                         (let ((_%owner462773%_ _%h462753%_)
                               (_%candidate462775%_ _%key462756%_))
                           _%candidate462775%_))
                        (_%value462791%_
                         (let ((_%owner462783%_ _%h462753%_)
                               (_%candidate462785%_ _%value462759%_))
                           _%candidate462785%_)))
                   (##fast-call
                    __hash-put!
                    _%h462753%_
                    _%key462781%_
                    _%value462791%_))
                 (gxc#collect-compile-output! _%path462714%_)))
              (__tmp466193
               (lambda ()
                 (if (##file-exists? _%tmp462716%_)
                     (##delete-file _%tmp462716%_)
                     '#!void))))
          (##fast-call with-unwind-protect __tmp466194 __tmp466193)))))
  (define gxc#compile-ssxi-code
    (lambda (_%ctx462670%_ _%records462671%_)
      (let ((_%ctx462680%_ _%ctx462670%_))
        (gxc#__compile-ssxi-code _%ctx462680%_ _%records462671%_))))
  (define gxc#generate-meta-code
    (lambda (_%ctx462637%_)
      (let* ((_%state462639%_
              (let ((__obj466034
                     (##structure gxc#meta-state::t '#f '#f '#f '#f)))
                (let ()
                  (##fast-call
                   gxc#meta-state:::init!
                   __obj466034
                   _%ctx462637%_))
                __obj466034))
             (_%ssi-code462667%_
              (let* ((_%state462643%_ _%state462639%_)
                     (_%generate462647%_
                      (lambda ()
                        (let ((__tmp466195
                               (##structure-ref
                                _%ctx462637%_
                                '11
                                gx#module-context::t
                                '#f)))
                          (##fast-call
                           gxc#apply-generate-meta__%
                           '#f
                           _%state462639%_
                           __tmp466195))))
                     (_%state462654%_
                      (let ((_%val462651%_ _%state462643%_)) _%val462651%_))
                     (_%generate462663%_
                      (let ((_%val462660%_ _%generate462647%_))
                        _%val462660%_)))
                (##fast-call
                 gxc#__generate-meta-type-section
                 _%state462654%_
                 _%generate462663%_))))
        (values _%ssi-code462667%_
                (let () (##fast-call gxc#meta-state-end! _%state462639%_))))))
  (define gxc#lift-nested-modules
    (lambda (_%ctx462633%_)
      (let ((_%modules462635%_ (box '())))
        (let ((__tmp466196
               (##structure-ref _%ctx462633%_ '11 gx#module-context::t '#f)))
          (##fast-call
           gxc#apply-lift-modules__%
           '#f
           _%modules462635%_
           __tmp466196))
        (reverse (unbox _%modules462635%_)))))
  (define gxc#compile-scm-file__%
    (lambda (_%path462602%_ _%code462603%_ _%phi?462604%_)
      (let () (declare (not safe)) (gxc#verbose '"compile " _%path462602%_))
      (gxc#with-output-to-scheme-file
       _%path462602%_
       (lambda ()
         (pretty-print
          (cons 'declare
                (cons '(block)
                      (cons '(standard-bindings)
                            (cons '(extended-bindings)
                                  (if _%phi?462604%_
                                      '((inlining-limit 200))
                                      '()))))))
         (pretty-print _%code462603%_)))
      (if (or (let ()
                (declare (not safe))
                (gxc#current-compile-native-job-collector))
              (let () (declare (not safe)) (gxc#current-compile-invoke-gsc)))
          (let* ((_%job462610%_
                  (gxc#make-native-compile-job _%path462602%_ _%phi?462604%_))
                 (_%$e462612%_
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-native-job-collector))))
            (if _%$e462612%_
                (_%$e462612%_ _%job462610%_)
                (if (let ()
                      (declare (not safe))
                      (gxc#current-compile-parallel))
                    (gxc#queue-native-compile-job! _%job462610%_)
                    (gxc#execute-native-compile-job!__0 _%job462610%_))))
          '#!void)))
  (define gxc#compile-scm-file__0
    (lambda (_%path462624%_ _%code462625%_)
      (let ((_%phi?462627%_ '#f))
        (gxc#compile-scm-file__%
         _%path462624%_
         _%code462625%_
         _%phi?462627%_))))
  (define gxc#compile-scm-file
    (lambda (_g466197_ _g466198_ #!optional (_g466199_ '#!missing-argument))
      (cond ((##eq? _g466199_ '#!missing-argument)
             (gxc#compile-scm-file__0 _g466197_ _g466198_))
            (else (gxc#compile-scm-file__% _g466197_ _g466198_ _g466199_)))))
  (define gxc#gsc-link-options__%
    (lambda (_%phi?462503%_)
      (let _%lp462505%_ ((_%rest462507%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-compile-gsc-options)))
                         (_%opts462508%_ '()))
        (let* ((_%$%rest462509462529%_ _%rest462507%_)
               (_%$%else462513462537%_
                (lambda ()
                  (if (let () (declare (not safe)) (gxc#current-compile-debug))
                      (cons '"-debug-source"
                            (cons '"-track-scheme" (reverse _%opts462508%_)))
                      (reverse _%opts462508%_)))))
          (let ((_%$%K462523462580%_
                 (lambda (_%rest462578%_)
                   (let ()
                     (declare (not safe))
                     (_%lp462505%_ _%rest462578%_ _%opts462508%_))))
                (_%$%K462518462562%_
                 (lambda (_%rest462560%_)
                   (let ()
                     (declare (not safe))
                     (_%lp462505%_ _%rest462560%_ _%opts462508%_))))
                (_%$%K462515462544%_
                 (lambda (_%rest462541%_ _%opt462542%_)
                   (let ((__tmp466200 (cons _%opt462542%_ _%opts462508%_)))
                     (declare (not safe))
                     (_%lp462505%_ _%rest462541%_ __tmp466200)))))
            (if (pair? _%$%rest462509462529%_)
                (let ((_%$%tl462525462585%_ (##cdr _%$%rest462509462529%_))
                      (_%$%hd462524462583%_ (##car _%$%rest462509462529%_)))
                  (if (equal? _%$%hd462524462583%_ '"-cc-options")
                      (if (pair? _%$%tl462525462585%_)
                          (let* ((_%$%tl462527462588%_
                                  (##cdr _%$%tl462525462585%_))
                                 (_%rest462591%_ _%$%tl462527462588%_))
                            (declare (not safe))
                            (_%$%K462523462580%_ _%rest462591%_))
                          (let ((_%opt462552%_ _%$%hd462524462583%_)
                                (_%rest462554%_ _%$%tl462525462585%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K462515462544%_
                               _%rest462554%_
                               _%opt462552%_))))
                      (if (equal? _%$%hd462524462583%_ '"-ld-options")
                          (if (pair? _%$%tl462525462585%_)
                              (let* ((_%$%tl462522462570%_
                                      (##cdr _%$%tl462525462585%_))
                                     (_%rest462573%_ _%$%tl462522462570%_))
                                (declare (not safe))
                                (_%$%K462518462562%_ _%rest462573%_))
                              (let ((_%opt462552%_ _%$%hd462524462583%_)
                                    (_%rest462554%_ _%$%tl462525462585%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K462515462544%_
                                   _%rest462554%_
                                   _%opt462552%_))))
                          (let ((_%opt462552%_ _%$%hd462524462583%_)
                                (_%rest462554%_ _%$%tl462525462585%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K462515462544%_
                               _%rest462554%_
                               _%opt462552%_))))))
                (let () (declare (not safe)) (_%$%else462513462537%_))))))))
  (define gxc#gsc-link-options__0
    (lambda ()
      (let ((_%phi?462597%_ '#f)) (gxc#gsc-link-options__% _%phi?462597%_))))
  (define gxc#gsc-link-options
    (lambda (#!optional (_g466201_ '#!missing-argument))
      (cond ((##eq? _g466201_ '#!missing-argument) (gxc#gsc-link-options__0))
            (else (gxc#gsc-link-options__% _g466201_)))))
  (define gxc#gsc-cc-options__%__%
    (lambda (_%@@keywords462353%_ _%$%static?462349462354%_ _%phi?462355%_)
      (let ((_%static?462357%_
             (if (eq? _%$%static?462349462354%_ absent-value)
                 '#f
                 _%$%static?462349462354%_)))
        (if _%phi?462355%_
            (if (let () (declare (not safe)) (gxc#current-compile-debug))
                (cons '"-cc-options" (cons '"-g" '()))
                '())
            (let _%lp462359%_ ((_%rest462361%_
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-gsc-options)))
                               (_%opts462362%_ '()))
              (let* ((_%$%rest462363462389%_ _%rest462361%_)
                     (_%$%else462368462397%_
                      (lambda ()
                        (if (let ()
                              (declare (not safe))
                              (gxc#current-compile-debug))
                            (cons '"-cc-options"
                                  (cons '"-g" (reverse! _%opts462362%_)))
                            (reverse! _%opts462362%_)))))
                (let ((_%$%K462383462460%_
                       (lambda (_%rest462457%_ _%opt462458%_)
                         (if _%static?462357%_
                             (let ((__tmp466202
                                    (cons _%opt462458%_
                                          (cons '"-cc-options"
                                                _%opts462362%_))))
                               (declare (not safe))
                               (_%lp462359%_ _%rest462457%_ __tmp466202))
                             (let ()
                               (declare (not safe))
                               (_%lp462359%_ _%rest462457%_ _%opts462362%_)))))
                      (_%$%K462378462437%_
                       (lambda (_%rest462434%_ _%opt462435%_)
                         (let ((__tmp466203
                                (cons _%opt462435%_
                                      (cons '"-cc-options" _%opts462362%_))))
                           (declare (not safe))
                           (_%lp462359%_ _%rest462434%_ __tmp466203))))
                      (_%$%K462373462417%_
                       (lambda (_%rest462415%_)
                         (let ()
                           (declare (not safe))
                           (_%lp462359%_ _%rest462415%_ _%opts462362%_))))
                      (_%$%K462370462403%_
                       (lambda (_%rest462401%_)
                         (let ()
                           (declare (not safe))
                           (_%lp462359%_ _%rest462401%_ _%opts462362%_)))))
                  (if (pair? _%$%rest462363462389%_)
                      (let ((_%$%tl462385462465%_
                             (##cdr _%$%rest462363462389%_))
                            (_%$%hd462384462463%_
                             (##car _%$%rest462363462389%_)))
                        (if (equal? _%$%hd462384462463%_ '"-cc-options")
                            (if (pair? _%$%tl462385462465%_)
                                (let ((_%$%tl462387462470%_
                                       (##cdr _%$%tl462385462465%_))
                                      (_%$%hd462386462468%_
                                       (##car _%$%tl462385462465%_)))
                                  (if (equal? _%$%hd462386462468%_ '"-Bstatic")
                                      (let ((_%opt462473%_
                                             _%$%hd462386462468%_)
                                            (_%rest462475%_
                                             _%$%tl462387462470%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K462383462460%_
                                           _%rest462475%_
                                           _%opt462473%_)))
                                      (let ((_%opt462450%_
                                             _%$%hd462386462468%_)
                                            (_%rest462452%_
                                             _%$%tl462387462470%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K462378462437%_
                                           _%rest462452%_
                                           _%opt462450%_)))))
                                (let ((_%rest462409%_ _%$%tl462385462465%_))
                                  (declare (not safe))
                                  (_%$%K462370462403%_ _%rest462409%_)))
                            (if (equal? _%$%hd462384462463%_ '"-ld-options")
                                (if (pair? _%$%tl462385462465%_)
                                    (let* ((_%$%tl462377462425%_
                                            (##cdr _%$%tl462385462465%_))
                                           (_%rest462428%_
                                            _%$%tl462377462425%_))
                                      (declare (not safe))
                                      (_%$%K462373462417%_ _%rest462428%_))
                                    (let ((_%rest462409%_
                                           _%$%tl462385462465%_))
                                      (declare (not safe))
                                      (_%$%K462370462403%_ _%rest462409%_)))
                                (let ((_%rest462409%_ _%$%tl462385462465%_))
                                  (declare (not safe))
                                  (_%$%K462370462403%_ _%rest462409%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%else462368462397%_))))))))))
  (define gxc#gsc-cc-options__%__0
    (lambda (_%@@keywords462480%_ _%$%static?462349462481%_)
      (let ((_%phi?462483%_ '#f))
        (gxc#gsc-cc-options__%__%
         _%@@keywords462480%_
         _%$%static?462349462481%_
         _%phi?462483%_))))
  (define gxc#gsc-cc-options__%
    (lambda (_g466204_ _g466205_ #!optional (_g466206_ '#!missing-argument))
      (cond ((##eq? _g466206_ '#!missing-argument)
             (gxc#gsc-cc-options__%__0 _g466204_ _g466205_))
            (else (gxc#gsc-cc-options__%__% _g466204_ _g466205_ _g466206_)))))
  (define gxc#gsc-cc-options__@
    (letrec ((_g466208_
              (lambda (_g466209_
                       #!optional
                       (_g466211_ '#!missing-argument)
                       #!rest
                       _g466210_)
                (if (##vector? _g466209_)
                    (let _g466212_ ((_g466214_ _g466211_) (_g466215_ #f))
                      (cond ((##not (##pair? _g466214_))
                             (##apply gxc#gsc-cc-options__%
                                      #f
                                      absent-value
                                      _g466211_))
                            ((##keyword? (##car _g466214_))
                             (let _g466213_ ((_g466214_ _g466214_)
                                             (_g466207_ absent-value))
                               (if (##pair? _g466214_)
                                   (let ((_g466216_ (##car _g466214_))
                                         (_g466217_ (##cdr _g466214_)))
                                     (cond ((##not (##pair? _g466217_))
                                            (##apply keyword-dispatch
                                                     _g466209_
                                                     _g466208_
                                                     _g466211_))
                                           ((and (##eq? _g466216_ 'static:)
                                                 (##eq? _g466207_
                                                        absent-value))
                                            (_g466213_
                                             (##cdr _g466217_)
                                             (##car _g466217_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g466209_
                                                     _g466208_
                                                     _g466211_))))
                                   (if _g466215_
                                       (begin
                                         (##set-cdr! _g466215_ '())
                                         (##apply gxc#gsc-cc-options__%
                                                  #f
                                                  _g466207_
                                                  _g466211_))
                                       (gxc#gsc-cc-options__% #f _g466207_)))))
                            ((or (##eq? (##car _g466214_) '#!key)
                                 (##eq? (##car _g466214_) '#!rest))
                             (##apply keyword-dispatch
                                      _g466209_
                                      _g466208_
                                      _g466211_))
                            (else (_g466212_ (##cdr _g466214_) _g466214_))))
                    (##apply gxc#gsc-cc-options__%
                             _g466209_
                             (symbolic-table-ref
                              _g466209_
                              'static:
                              absent-value)
                             (if (##eq? _g466211_ '#!missing-argument)
                                 _g466210_
                                 (##cons _g466211_ _g466210_)))))))
      _g466208_))
  (define gxc#gsc-cc-options
    (lambda _%$%args462350462499%_
      (gxc#gsc-cc-options__@ '#(static:) _%$%args462350462499%_)))
  (define gxc#gsc-ld-options__%__%
    (lambda (_%@@keywords462199%_ _%$%static?462195462200%_ _%phi?462201%_)
      (let ((_%static?462203%_
             (if (eq? _%$%static?462195462200%_ absent-value)
                 '#f
                 _%$%static?462195462200%_)))
        (if _%phi?462201%_
            '()
            (let _%lp462205%_ ((_%rest462207%_
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-gsc-options)))
                               (_%opts462208%_ '()))
              (let* ((_%$%rest462209462235%_ _%rest462207%_)
                     (_%$%else462214462243%_
                      (lambda () (reverse! _%opts462208%_))))
                (let ((_%$%K462229462306%_
                       (lambda (_%rest462303%_ _%opt462304%_)
                         (if _%static?462203%_
                             (let ((__tmp466218
                                    (cons _%opt462304%_
                                          (cons '"-ld-options"
                                                _%opts462208%_))))
                               (declare (not safe))
                               (_%lp462205%_ _%rest462303%_ __tmp466218))
                             (let ()
                               (declare (not safe))
                               (_%lp462205%_ _%rest462303%_ _%opts462208%_)))))
                      (_%$%K462224462283%_
                       (lambda (_%rest462280%_ _%opt462281%_)
                         (let ((__tmp466219
                                (cons _%opt462281%_
                                      (cons '"-ld-options" _%opts462208%_))))
                           (declare (not safe))
                           (_%lp462205%_ _%rest462280%_ __tmp466219))))
                      (_%$%K462219462263%_
                       (lambda (_%rest462261%_)
                         (let ()
                           (declare (not safe))
                           (_%lp462205%_ _%rest462261%_ _%opts462208%_))))
                      (_%$%K462216462249%_
                       (lambda (_%rest462247%_)
                         (let ()
                           (declare (not safe))
                           (_%lp462205%_ _%rest462247%_ _%opts462208%_)))))
                  (if (pair? _%$%rest462209462235%_)
                      (let ((_%$%tl462231462311%_
                             (##cdr _%$%rest462209462235%_))
                            (_%$%hd462230462309%_
                             (##car _%$%rest462209462235%_)))
                        (if (equal? _%$%hd462230462309%_ '"-ld-options")
                            (if (pair? _%$%tl462231462311%_)
                                (let ((_%$%tl462233462316%_
                                       (##cdr _%$%tl462231462311%_))
                                      (_%$%hd462232462314%_
                                       (##car _%$%tl462231462311%_)))
                                  (if (equal? _%$%hd462232462314%_ '"-static")
                                      (let ((_%opt462319%_
                                             _%$%hd462232462314%_)
                                            (_%rest462321%_
                                             _%$%tl462233462316%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K462229462306%_
                                           _%rest462321%_
                                           _%opt462319%_)))
                                      (let ((_%opt462296%_
                                             _%$%hd462232462314%_)
                                            (_%rest462298%_
                                             _%$%tl462233462316%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K462224462283%_
                                           _%rest462298%_
                                           _%opt462296%_)))))
                                (let ((_%rest462255%_ _%$%tl462231462311%_))
                                  (declare (not safe))
                                  (_%$%K462216462249%_ _%rest462255%_)))
                            (if (equal? _%$%hd462230462309%_ '"-cc-options")
                                (if (pair? _%$%tl462231462311%_)
                                    (let* ((_%$%tl462223462271%_
                                            (##cdr _%$%tl462231462311%_))
                                           (_%rest462274%_
                                            _%$%tl462223462271%_))
                                      (declare (not safe))
                                      (_%$%K462219462263%_ _%rest462274%_))
                                    (let ((_%rest462255%_
                                           _%$%tl462231462311%_))
                                      (declare (not safe))
                                      (_%$%K462216462249%_ _%rest462255%_)))
                                (let ((_%rest462255%_ _%$%tl462231462311%_))
                                  (declare (not safe))
                                  (_%$%K462216462249%_ _%rest462255%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%else462214462243%_))))))))))
  (define gxc#gsc-ld-options__%__0
    (lambda (_%@@keywords462326%_ _%$%static?462195462327%_)
      (let ((_%phi?462329%_ '#f))
        (gxc#gsc-ld-options__%__%
         _%@@keywords462326%_
         _%$%static?462195462327%_
         _%phi?462329%_))))
  (define gxc#gsc-ld-options__%
    (lambda (_g466220_ _g466221_ #!optional (_g466222_ '#!missing-argument))
      (cond ((##eq? _g466222_ '#!missing-argument)
             (gxc#gsc-ld-options__%__0 _g466220_ _g466221_))
            (else (gxc#gsc-ld-options__%__% _g466220_ _g466221_ _g466222_)))))
  (define gxc#gsc-ld-options__@
    (letrec ((_g466224_
              (lambda (_g466225_
                       #!optional
                       (_g466227_ '#!missing-argument)
                       #!rest
                       _g466226_)
                (if (##vector? _g466225_)
                    (let _g466228_ ((_g466230_ _g466227_) (_g466231_ #f))
                      (cond ((##not (##pair? _g466230_))
                             (##apply gxc#gsc-ld-options__%
                                      #f
                                      absent-value
                                      _g466227_))
                            ((##keyword? (##car _g466230_))
                             (let _g466229_ ((_g466230_ _g466230_)
                                             (_g466223_ absent-value))
                               (if (##pair? _g466230_)
                                   (let ((_g466232_ (##car _g466230_))
                                         (_g466233_ (##cdr _g466230_)))
                                     (cond ((##not (##pair? _g466233_))
                                            (##apply keyword-dispatch
                                                     _g466225_
                                                     _g466224_
                                                     _g466227_))
                                           ((and (##eq? _g466232_ 'static:)
                                                 (##eq? _g466223_
                                                        absent-value))
                                            (_g466229_
                                             (##cdr _g466233_)
                                             (##car _g466233_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g466225_
                                                     _g466224_
                                                     _g466227_))))
                                   (if _g466231_
                                       (begin
                                         (##set-cdr! _g466231_ '())
                                         (##apply gxc#gsc-ld-options__%
                                                  #f
                                                  _g466223_
                                                  _g466227_))
                                       (gxc#gsc-ld-options__% #f _g466223_)))))
                            ((or (##eq? (##car _g466230_) '#!key)
                                 (##eq? (##car _g466230_) '#!rest))
                             (##apply keyword-dispatch
                                      _g466225_
                                      _g466224_
                                      _g466227_))
                            (else (_g466228_ (##cdr _g466230_) _g466230_))))
                    (##apply gxc#gsc-ld-options__%
                             _g466225_
                             (symbolic-table-ref
                              _g466225_
                              'static:
                              absent-value)
                             (if (##eq? _g466227_ '#!missing-argument)
                                 _g466226_
                                 (##cons _g466227_ _g466226_)))))))
      _g466224_))
  (define gxc#gsc-ld-options
    (lambda _%$%args462196462345%_
      (gxc#gsc-ld-options__@ '#(static:) _%$%args462196462345%_)))
  (define gxc#gsc-static-include-options
    (lambda (_%staticdir462190%_)
      (let ((_%user-staticdir462192%_
             (path-expand
              (path-expand '"lib/static" (let () (##fast-call gerbil-path))))))
        (cons '"-cc-options"
              (cons (string-append
                     '"-I "
                     _%staticdir462190%_
                     '" -I "
                     _%user-staticdir462192%_)
                    '())))))
  (define gxc#gcc-ld-options
    (lambda ()
      (let _%lp462102%_ ((_%rest462104%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-compile-gsc-options)))
                         (_%opts462105%_ '()))
        (let* ((_%$%rest462106462126%_ _%rest462104%_)
               (_%$%else462110462134%_ (lambda () _%opts462105%_)))
          (let ((_%$%K462120462177%_
                 (lambda (_%rest462175%_)
                   (let ()
                     (declare (not safe))
                     (_%lp462102%_ _%rest462175%_ _%opts462105%_))))
                (_%$%K462115462155%_
                 (lambda (_%rest462152%_ _%opt462153%_)
                   (let ((__tmp466234
                          (append _%opts462105%_
                                  (filter gxc#not-string-empty?
                                          (let ()
                                            (##fast-call
                                             string-split
                                             _%opt462153%_
                                             '#\space))))))
                     (declare (not safe))
                     (_%lp462102%_ _%rest462152%_ __tmp466234))))
                (_%$%K462112462140%_
                 (lambda (_%rest462138%_)
                   (let ()
                     (declare (not safe))
                     (_%lp462102%_ _%rest462138%_ _%opts462105%_)))))
            (if (pair? _%$%rest462106462126%_)
                (let ((_%$%tl462122462182%_ (##cdr _%$%rest462106462126%_))
                      (_%$%hd462121462180%_ (##car _%$%rest462106462126%_)))
                  (if (equal? _%$%hd462121462180%_ '"-cc-options")
                      (if (pair? _%$%tl462122462182%_)
                          (let* ((_%$%tl462124462185%_
                                  (##cdr _%$%tl462122462182%_))
                                 (_%rest462188%_ _%$%tl462124462185%_))
                            (declare (not safe))
                            (_%$%K462120462177%_ _%rest462188%_))
                          (let ((_%rest462146%_ _%$%tl462122462182%_))
                            (declare (not safe))
                            (_%$%K462112462140%_ _%rest462146%_)))
                      (if (equal? _%$%hd462121462180%_ '"-ld-options")
                          (if (pair? _%$%tl462122462182%_)
                              (let ((_%$%tl462119462165%_
                                     (##cdr _%$%tl462122462182%_))
                                    (_%$%hd462118462163%_
                                     (##car _%$%tl462122462182%_)))
                                (let ((_%opt462168%_ _%$%hd462118462163%_)
                                      (_%rest462170%_ _%$%tl462119462165%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%K462115462155%_
                                     _%rest462170%_
                                     _%opt462168%_))))
                              (let ((_%rest462146%_ _%$%tl462122462182%_))
                                (declare (not safe))
                                (_%$%K462112462140%_ _%rest462146%_)))
                          (let ((_%rest462146%_ _%$%tl462122462182%_))
                            (declare (not safe))
                            (_%$%K462112462140%_ _%rest462146%_)))))
                (let () (declare (not safe)) (_%$%else462110462134%_))))))))
  (define gxc#not-string-empty?
    (lambda (_%str462099%_)
      (not (let () (##fast-call string-empty? _%str462099%_)))))
  (define gxc#make-native-compile-job
    (lambda (_%path462092%_ _%phi?462093%_)
      (let ((_%gsc-link-opts462095%_ (gxc#gsc-link-options__% _%phi?462093%_))
            (_%gsc-cc-opts462096%_
             (gxc#gsc-cc-options__%__% '#f absent-value _%phi?462093%_))
            (_%gsc-ld-opts462097%_
             (gxc#gsc-ld-options__%__% '#f absent-value _%phi?462093%_)))
        (cons 'gsc
              (cons '1
                    (cons _%path462092%_
                          (cons (current-directory)
                                (cons (gxc#gerbil-gsc)
                                      (cons (append _%gsc-cc-opts462096%_
                                                    (append _%gsc-ld-opts462097%_
                                                            _%gsc-link-opts462095%_))
                                            '())))))))))
  (define gxc#execute-native-compile-job!__%
    (lambda (_%job462003%_ _%run462004%_)
      (let ()
        (let* ((_%$%job462006462024%_ _%job462003%_)
               (_%$%else462008462032%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"invalid native compile job" _%job462003%_))))
               (_%$%K462010462041%_
                (lambda (_%options462035%_
                         _%program462036%_
                         _%directory462037%_
                         _%path462038%_)
                  (let ((__tmp466235
                         (lambda ()
                           (_%run462004%_
                            _%program462036%_
                            (append _%options462035%_
                                    (cons _%path462038%_ '()))))))
                    (##fast-call
                     call-with-parameters__1
                     __tmp466235
                     current-directory
                     _%directory462037%_)))))
          (if (pair? _%$%job462006462024%_)
              (let ((_%$%hd462011462044%_ (##car _%$%job462006462024%_))
                    (_%$%tl462012462046%_ (##cdr _%$%job462006462024%_)))
                (if (##eq? _%$%hd462011462044%_ 'gsc)
                    (if (pair? _%$%tl462012462046%_)
                        (let ((_%$%hd462013462049%_
                               (##car _%$%tl462012462046%_))
                              (_%$%tl462014462051%_
                               (##cdr _%$%tl462012462046%_)))
                          (if (##eq? _%$%hd462013462049%_ '1)
                              (if (pair? _%$%tl462014462051%_)
                                  (let ((_%$%hd462015462054%_
                                         (##car _%$%tl462014462051%_))
                                        (_%$%tl462016462056%_
                                         (##cdr _%$%tl462014462051%_)))
                                    (let ((_%path462059%_
                                           _%$%hd462015462054%_))
                                      (if (pair? _%$%tl462016462056%_)
                                          (let ((_%$%hd462017462061%_
                                                 (##car _%$%tl462016462056%_))
                                                (_%$%tl462018462063%_
                                                 (##cdr _%$%tl462016462056%_)))
                                            (let ((_%directory462066%_
                                                   _%$%hd462017462061%_))
                                              (if (pair? _%$%tl462018462063%_)
                                                  (let ((_%$%hd462019462068%_
                                                         (##car _%$%tl462018462063%_))
                                                        (_%$%tl462020462070%_
                                                         (##cdr _%$%tl462018462063%_)))
                                                    (let ((_%program462073%_
                                                           _%$%hd462019462068%_))
                                                      (if (pair? _%$%tl462020462070%_)
                                                          (let ((_%$%hd462021462075%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%tl462020462070%_))
                        (_%$%tl462022462077%_ (##cdr _%$%tl462020462070%_)))
                    (let ((_%options462080%_ _%$%hd462021462075%_))
                      (if (null? _%$%tl462022462077%_)
                          (let ()
                            (declare (not safe))
                            (_%$%K462010462041%_
                             _%options462080%_
                             _%program462073%_
                             _%directory462066%_
                             _%path462059%_))
                          (let ()
                            (declare (not safe))
                            (_%$%else462008462032%_)))))
                  (let () (declare (not safe)) (_%$%else462008462032%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else462008462032%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else462008462032%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else462008462032%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else462008462032%_))))
                        (let () (declare (not safe)) (_%$%else462008462032%_)))
                    (let () (declare (not safe)) (_%$%else462008462032%_))))
              (let () (declare (not safe)) (_%$%else462008462032%_))))
        '#!void)))
  (define gxc#execute-native-compile-job!__0
    (lambda (_%job462085%_)
      (let ((_%run462087%_ gxc#invoke))
        (gxc#execute-native-compile-job!__% _%job462085%_ _%run462087%_))))
  (define gxc#execute-native-compile-job!
    (lambda (_g466236_ #!optional (_g466237_ '#!missing-argument))
      (cond ((##eq? _g466237_ '#!missing-argument)
             (gxc#execute-native-compile-job!__0 _g466236_))
            (else (gxc#execute-native-compile-job!__% _g466236_ _g466237_)))))
  (define gxc#queue-native-compile-job!
    (lambda (_%job461934%_)
      (let ()
        (let* ((_%$%job461936461954%_ _%job461934%_)
               (_%$%else461938461962%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"invalid native compile job" _%job461934%_))))
               (_%$%K461940461969%_
                (lambda (_%directory461965%_ _%path461966%_)
                  (let ((__tmp466239
                         (lambda ()
                           (gxc#execute-native-compile-job!__0 _%job461934%_)))
                        (__tmp466238
                         (file-size
                          (path-expand _%path461966%_ _%directory461965%_))))
                    (##fast-call
                     gxc#queue-compile-job!
                     __tmp466239
                     _%job461934%_
                     __tmp466238)))))
          (if (pair? _%$%job461936461954%_)
              (let ((_%$%hd461941461972%_ (##car _%$%job461936461954%_))
                    (_%$%tl461942461974%_ (##cdr _%$%job461936461954%_)))
                (if (##eq? _%$%hd461941461972%_ 'gsc)
                    (if (pair? _%$%tl461942461974%_)
                        (let ((_%$%hd461943461977%_
                               (##car _%$%tl461942461974%_))
                              (_%$%tl461944461979%_
                               (##cdr _%$%tl461942461974%_)))
                          (if (##eq? _%$%hd461943461977%_ '1)
                              (if (pair? _%$%tl461944461979%_)
                                  (let ((_%$%hd461945461982%_
                                         (##car _%$%tl461944461979%_))
                                        (_%$%tl461946461984%_
                                         (##cdr _%$%tl461944461979%_)))
                                    (let ((_%path461987%_
                                           _%$%hd461945461982%_))
                                      (if (pair? _%$%tl461946461984%_)
                                          (let ((_%$%hd461947461989%_
                                                 (##car _%$%tl461946461984%_))
                                                (_%$%tl461948461991%_
                                                 (##cdr _%$%tl461946461984%_)))
                                            (let ((_%directory461994%_
                                                   _%$%hd461947461989%_))
                                              (if (pair? _%$%tl461948461991%_)
                                                  (let ((_%$%tl461950461996%_
                                                         (##cdr _%$%tl461948461991%_)))
                                                    (if (pair? _%$%tl461950461996%_)
                                                        (let ((_%$%tl461952461999%_
                                                               (##cdr _%$%tl461950461996%_)))
                                                          (if (null? _%$%tl461952461999%_)
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (_%$%K461940461969%_
                         _%directory461994%_
                         _%path461987%_))
                      (let () (declare (not safe)) (_%$%else461938461962%_))))
                (let () (declare (not safe)) (_%$%else461938461962%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else461938461962%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else461938461962%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else461938461962%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else461938461962%_))))
                        (let () (declare (not safe)) (_%$%else461938461962%_)))
                    (let () (declare (not safe)) (_%$%else461938461962%_))))
              (let () (declare (not safe)) (_%$%else461938461962%_))))
        '#!void)))
  (define gxc#gsc-compile-file
    (lambda (_%path461931%_ _%phi?461932%_)
      (gxc#execute-native-compile-job!__0
       (gxc#make-native-compile-job _%path461931%_ _%phi?461932%_))))
  (define gxc#compile-output-file
    (lambda (_%ctx461913%_ _%n461914%_ _%ext461915%_)
      (letrec ((_%section-string461917%_
                (lambda (_%n461925%_)
                  (if (number? _%n461925%_)
                      (##number->string _%n461925%_)
                      (if (symbol? _%n461925%_)
                          (##symbol->string _%n461925%_)
                          (if (string? _%n461925%_)
                              _%n461925%_
                              (let ()
                                (declare (not safe))
                                (gxc#raise-compile-error
                                 '"Unexpected section"
                                 _%n461925%_))))))))
        (let* ((_%base461919%_
                (let ()
                  (##fast-call gxc#compile-module-output-base _%ctx461913%_)))
               (_%path461921%_
                (if _%n461914%_
                    (string-append
                     _%base461919%_
                     '"~"
                     (let ()
                       (declare (not safe))
                       (_%section-string461917%_ _%n461914%_))
                     _%ext461915%_)
                    (string-append _%base461919%_ _%ext461915%_))))
          (let ((__tmp466240
                 (lambda ()
                   (let ((__tmp466241 (path-directory _%path461921%_)))
                     (##fast-call create-directory*__0 __tmp466241)))))
            (##fast-call with-lock gxc#+driver-mutex+ __tmp466240))
          _%path461921%_))))
  (define gxc#compile-static-output-file
    (lambda (_%ctx461894%_)
      (letrec ((_%file-name461896%_
                (lambda (_%id461911%_)
                  (##string-append
                   (gxc#static-module-name _%id461911%_)
                   '".scm")))
               (_%file-path461897%_
                (lambda ()
                  (let* ((_%file461903%_
                          (let ((__tmp466242
                                 (##structure-ref
                                  _%ctx461894%_
                                  '1
                                  gx#expander-context::t
                                  '#f)))
                            (declare (not safe))
                            (_%file-name461896%_ __tmp466242)))
                         (_%$e461905%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-compile-output-dir))))
                    (if _%$e461905%_
                        (let ((_%outdir461908%_ _%$e461905%_))
                          (path-expand
                           _%file461903%_
                           (path-expand '"static" _%outdir461908%_)))
                        (path-expand _%file461903%_ '"static"))))))
        (let ((_%path461899%_
               (let () (declare (not safe)) (_%file-path461897%_))))
          (let ((__tmp466243
                 (lambda ()
                   (let ((__tmp466244 (path-directory _%path461899%_)))
                     (##fast-call create-directory*__0 __tmp466244)))))
            (##fast-call with-lock gxc#+driver-mutex+ __tmp466243))
          _%path461899%_))))
  (define gxc#compile-exe-output-file
    (lambda (_%ctx461887%_ _%opts461888%_)
      (let ((_%$e461890%_
             (let () (##fast-call pgetq__0 'output-file: _%opts461888%_))))
        (if _%$e461890%_
            _%$e461890%_
            (path-strip-directory
             (symbol->string
              (##structure-ref
               _%ctx461887%_
               '1
               gx#expander-context::t
               '#f)))))))
  (define gxc#static-module-name
    (lambda (_%idstr461877%_)
      (if (string? _%idstr461877%_)
          (let* ((_%str461880%_
                  (let ()
                    (##fast-call gxc#module-id->path-string _%idstr461877%_)))
                 (_%strs461882%_
                  (let () (##fast-call __string-split _%str461880%_ '#\/))))
            (##fast-call __string-join _%strs461882%_ '"__"))
          (if (symbol? _%idstr461877%_)
              (gxc#static-module-name (##symbol->string _%idstr461877%_))
              (let ()
                (declare (not safe))
                (error '"Bad module id" _%idstr461877%_))))))
  (define gxc#gerbil-enable-shared?
    (lambda ()
      (member '"--enable-shared"
              (let ((__tmp466245 (configure-command-string)))
                (##fast-call __string-split __tmp466245 '#\')))))
  (define gxc#invoke__%
    (lambda (_%@@keywords461843%_
             _%$%stdout-redirection461839461844%_
             _%$%stderr-redirection461840461845%_
             _%program461846%_
             _%args461847%_)
      (let* ((_%stdout-redirection461849%_
              (if (eq? _%$%stdout-redirection461839461844%_ absent-value)
                  '#f
                  _%$%stdout-redirection461839461844%_))
             (_%stderr-redirection461851%_
              (if (eq? _%$%stderr-redirection461840461845%_ absent-value)
                  '#f
                  _%$%stderr-redirection461840461845%_)))
        (let ((__tmp466246 (cons _%program461846%_ _%args461847%_)))
          (declare (not safe))
          (gxc#verbose '"invoke " __tmp466246))
        (let* ((_%proc461853%_
                (open-process
                 (cons 'path:
                       (cons _%program461846%_
                             (cons 'arguments:
                                   (cons _%args461847%_
                                         (cons 'stdout-redirection:
                                               (cons _%stdout-redirection461849%_
                                                     (cons 'stderr-redirection:
                                                           (cons _%stderr-redirection461851%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
               (_%output461858%_
                (if (or _%stdout-redirection461849%_
                        _%stderr-redirection461851%_)
                    (read-line _%proc461853%_ '#f)
                    '#f))
               (_%status461861%_ (process-status _%proc461853%_)))
          (##close-port _%proc461853%_)
          (if (zero? _%status461861%_)
              '#!void
              (begin
                (display _%output461858%_)
                (let ((__tmp466247 (cons _%program461846%_ _%args461847%_)))
                  (declare (not safe))
                  (gxc#raise-compile-error
                   '"Compilation error; process exit with nonzero status"
                   __tmp466247
                   _%status461861%_))))))))
  (define gxc#invoke__@
    (letrec ((_g466250_
              (lambda (_g466251_
                       #!optional
                       (_g466253_ '#!missing-argument)
                       #!rest
                       _g466252_)
                (if (##vector? _g466251_)
                    (let _g466254_ ((_g466256_ _g466253_) (_g466257_ #f))
                      (cond ((##not (##pair? _g466256_))
                             (##apply gxc#invoke__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g466253_))
                            ((##keyword? (##car _g466256_))
                             (let _g466255_ ((_g466256_ _g466256_)
                                             (_g466248_ absent-value)
                                             (_g466249_ absent-value))
                               (if (##pair? _g466256_)
                                   (let ((_g466258_ (##car _g466256_))
                                         (_g466259_ (##cdr _g466256_)))
                                     (cond ((##not (##pair? _g466259_))
                                            (##apply keyword-dispatch
                                                     _g466251_
                                                     _g466250_
                                                     _g466253_))
                                           ((and (##eq? _g466258_
                                                        'stdout-redirection:)
                                                 (##eq? _g466248_
                                                        absent-value))
                                            (_g466255_
                                             (##cdr _g466259_)
                                             (##car _g466259_)
                                             _g466249_))
                                           ((and (##eq? _g466258_
                                                        'stderr-redirection:)
                                                 (##eq? _g466249_
                                                        absent-value))
                                            (_g466255_
                                             (##cdr _g466259_)
                                             _g466248_
                                             (##car _g466259_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g466251_
                                                     _g466250_
                                                     _g466253_))))
                                   (if _g466257_
                                       (begin
                                         (##set-cdr! _g466257_ '())
                                         (##apply gxc#invoke__%
                                                  #f
                                                  _g466248_
                                                  _g466249_
                                                  _g466253_))
                                       (gxc#invoke__%
                                        #f
                                        _g466248_
                                        _g466249_)))))
                            ((or (##eq? (##car _g466256_) '#!key)
                                 (##eq? (##car _g466256_) '#!rest))
                             (##apply keyword-dispatch
                                      _g466251_
                                      _g466250_
                                      _g466253_))
                            (else (_g466254_ (##cdr _g466256_) _g466256_))))
                    (##apply gxc#invoke__%
                             _g466251_
                             (symbolic-table-ref
                              _g466251_
                              'stdout-redirection:
                              absent-value)
                             (symbolic-table-ref
                              _g466251_
                              'stderr-redirection:
                              absent-value)
                             (if (##eq? _g466253_ '#!missing-argument)
                                 _g466252_
                                 (##cons _g466253_ _g466252_)))))))
      _g466250_))
  (define gxc#invoke
    (lambda _%$%args461841461873%_
      (gxc#invoke__@
       '#(stderr-redirection: stdout-redirection:)
       _%$%args461841461873%_))))
