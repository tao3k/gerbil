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
    (lambda (_%path467015%_)
      (if (let () (declare (not safe)) (gxc#current-compile-output-collector))
          ((let () (declare (not safe)) (gxc#current-compile-output-collector))
           _%path467015%_)
          '#!void)))
  (define gxc#with-output-to-scheme-file
    (lambda (_%path467012%_ _%fun467013%_)
      (with-output-to-file
       (cons 'path: (cons _%path467012%_ gxc#scheme-file-settings))
       _%fun467013%_)
      (gxc#collect-compile-output! _%path467012%_)))
  (define gxc#copy-scheme-file
    (lambda (_%from467008%_ _%to467009%_)
      (copy-file _%from467008%_ _%to467009%_)))
  (define gxc#ModuleDependencies::t
    (let ((__tmp467184 (list))
          (__tmp467183
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#ModuleDependencies::t
       'ModuleDependencies
       __tmp467184
       '(id imports)
       __tmp467183
       '#f)))
  (define gxc#ModuleDependencies?
    (let () (##fast-call __make-class-predicate gxc#ModuleDependencies::t)))
  (define gxc#make-ModuleDependencies
    (lambda _%$args467005%_
      (##apply make-instance gxc#ModuleDependencies::t _%$args467005%_)))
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
    (lambda (_%id466976%_)
      (let* ((_%id466985%_ _%id466976%_)
             (_%name466997%_ (##symbol->string _%id466985%_))
             (_%$e466999%_
              (let () (##fast-call string-index__0 _%name466997%_ '#\~))))
        (if _%$e466999%_
            (let* ((_%ix467002%_ _%$e466999%_)
                   (__tmp467185 (substring _%name466997%_ '0 _%ix467002%_)))
              (##fast-call make-symbol__0 __tmp467185))
            _%id466985%_))))
  (define gxc#module-file-id
    (lambda (_%id466952%_)
      (let ((_%id466964%_
             (let ((_%val466961%_ _%id466952%_))
               (if (symbol? _%val466961%_)
                   _%val466961%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@68.23-68.25"
                        'contract:
                        '(symbol? val)
                        'value:
                        _%val466961%_))
                     '#!void)))))
        (gxc#__module-file-id _%id466964%_))))
  (define gxc#dependency-source-contents
    (let () (declare (not safe)) (make-hash-table-eq 'weak-keys: '#t)))
  (define gxc#for-each-module-dependency
    (lambda (_%ctx466808%_ _%proc466809%_)
      (let ((_%id466825%_
             (let* ((_%id466811%_
                     (##structure-ref
                      _%ctx466808%_
                      '1
                      gx#expander-context::t
                      '#f))
                    (_%id466818%_
                     (let ((_%val466815%_ _%id466811%_))
                       (if (symbol? _%val466815%_)
                           _%val466815%_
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
                                _%val466815%_))
                             '#!void)))))
               (gxc#__module-file-id _%id466818%_)))
            (_%seen466827%_
             (let () (declare (not safe)) (make-hash-table-eq))))
        (letrec ((_%visit-module466829%_
                  (lambda (_%mod466868%_)
                    (if (let* ((_%h466876%_ _%seen466827%_)
                               (_%key466879%_ _%mod466868%_)
                               (_%key466900%_
                                (let ((_%owner466892%_ _%h466876%_)
                                      (_%candidate466894%_ _%key466879%_))
                                  _%candidate466894%_)))
                          (##fast-call __hash-get _%h466876%_ _%key466900%_))
                        '#!void
                        (begin
                          (let* ((_%h466907%_ _%seen466827%_)
                                 (_%key466910%_ _%mod466868%_)
                                 (_%value466913%_ '#t)
                                 (_%key466935%_
                                  (let ((_%owner466927%_ _%h466907%_)
                                        (_%candidate466929%_ _%key466910%_))
                                    _%candidate466929%_))
                                 (_%value466945%_
                                  (let ((_%owner466937%_ _%h466907%_)
                                        (_%candidate466939%_ _%value466913%_))
                                    _%candidate466939%_)))
                            (##fast-call
                             __hash-put!
                             _%h466907%_
                             _%key466935%_
                             _%value466945%_))
                          (let ((_%$%prelude466946466948%_
                                 (let ()
                                   (##fast-call
                                    gx#core-context-prelude__%
                                    _%mod466868%_))))
                            (if _%$%prelude466946466948%_
                                (let ((_%prelude466950%_
                                       _%$%prelude466946466948%_))
                                  (declare (not safe))
                                  (_%visit466830%_ _%prelude466950%_))
                                '#f))
                          (for-each
                           _%visit466830%_
                           (##structure-ref
                            _%mod466868%_
                            '8
                            gx#module-context::t
                            '#f))
                          (for-each
                           _%visit-module466829%_
                           (##structure-ref
                            _%mod466868%_
                            '12
                            gx#module-context::t
                            '#f))))))
                 (_%visit466830%_
                  (lambda (_%in466832%_)
                    (if (or (##structure-instance-of?
                             _%in466832%_
                             'gx#module-context::t)
                            (##structure-instance-of?
                             _%in466832%_
                             'gx#prelude-context::t))
                        (let ((_%$%dependency466837466839%_
                               (##structure-ref
                                _%in466832%_
                                '1
                                gx#expander-context::t
                                '#f)))
                          (if _%$%dependency466837466839%_
                              (let* ((_%dependency466841%_
                                      _%$%dependency466837466839%_)
                                     (_%owner466861%_
                                      (let* ((_%id466843%_
                                              _%dependency466841%_)
                                             (_%id466850%_
                                              (let ((_%val466847%_
                                                     _%id466843%_))
                                                (if (symbol? _%val466847%_)
                                                    _%val466847%_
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
                                                         _%val466847%_))
                                                      '#!void)))))
                                        (gxc#__module-file-id _%id466850%_))))
                                (if (eq? _%owner466861%_ _%id466825%_)
                                    (if (##structure-instance-of?
                                         _%in466832%_
                                         'gx#module-context::t)
                                        (let ()
                                          (declare (not safe))
                                          (_%visit-module466829%_
                                           _%in466832%_))
                                        '#!void)
                                    (_%proc466809%_
                                     _%owner466861%_
                                     _%in466832%_)))
                              '#f))
                        (if (##structure-direct-instance-of?
                             _%in466832%_
                             'gx#module-import::t)
                            (let ((__tmp467186
                                   (##unchecked-structure-ref
                                    _%in466832%_
                                    '1
                                    '#f
                                    '#f)))
                              (declare (not safe))
                              (_%visit466830%_ __tmp467186))
                            (if (##structure-direct-instance-of?
                                 _%in466832%_
                                 'gx#module-export::t)
                                (let ((__tmp467187
                                       (##unchecked-structure-ref
                                        _%in466832%_
                                        '1
                                        '#f
                                        '#f)))
                                  (declare (not safe))
                                  (_%visit466830%_ __tmp467187))
                                (if (##structure-direct-instance-of?
                                     _%in466832%_
                                     'gx#import-set::t)
                                    (let ((__tmp467188
                                           (##unchecked-structure-ref
                                            _%in466832%_
                                            '1
                                            '#f
                                            '#f)))
                                      (declare (not safe))
                                      (_%visit466830%_ __tmp467188))
                                    (let ()
                                      (declare (not safe))
                                      (gxc#raise-compile-error
                                       '"unexpected module import"
                                       _%in466832%_)))))))))
          (let ()
            (declare (not safe))
            (_%visit-module466829%_ _%ctx466808%_))))))
  (define gxc#__module-source-file?
    (lambda (_%path466782%_)
      (let* ((_%path466791%_ _%path466782%_)
             (_%ext466803%_ (path-extension _%path466791%_))
             (_%$e466805%_ (equal? _%ext466803%_ '".ss")))
        (if _%$e466805%_ _%$e466805%_ (equal? _%ext466803%_ '".sld")))))
  (define gxc#module-source-file?
    (lambda (_%path466758%_)
      (let ((_%path466770%_
             (let ((_%val466767%_ _%path466758%_))
               (if (string? _%val466767%_)
                   _%val466767%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@105.28-105.32"
                        'contract:
                        '(string? val)
                        'value:
                        _%val466767%_))
                     '#!void)))))
        (gxc#__module-source-file? _%path466770%_))))
  (define gxc#__module-source-changed?
    (lambda (_%ctx466643%_ _%file466644%_)
      (let* ((_%file466653%_ _%file466644%_)
             (_%text466669%_
              (if (##file-exists? _%file466653%_)
                  (let ((__tmp467189
                         (lambda (_%$%g466664466666%_)
                           (read-line _%$%g466664466666%_ '#f))))
                    (##fast-call
                     gx#call-with-input-source-file
                     _%file466653%_
                     __tmp467189))
                  '#f)))
        (if _%text466669%_
            (let ((_%$e466705%_
                   (let* ((_%h466679%_ gxc#dependency-source-contents)
                          (_%key466682%_ _%ctx466643%_)
                          (_%key466703%_
                           (let ((_%owner466695%_ _%h466679%_)
                                 (_%candidate466697%_ _%key466682%_))
                             _%candidate466697%_)))
                     (##fast-call __hash-get _%h466679%_ _%key466703%_))))
              (if _%$e466705%_
                  (let ((_%old466708%_ _%$e466705%_))
                    (not (equal? _%old466708%_ _%text466669%_)))
                  (let ()
                    (let* ((_%h466718%_ gxc#dependency-source-contents)
                           (_%key466721%_ _%ctx466643%_)
                           (_%value466724%_ _%text466669%_)
                           (_%key466746%_
                            (let ((_%owner466738%_ _%h466718%_)
                                  (_%candidate466740%_ _%key466721%_))
                              _%candidate466740%_))
                           (_%value466756%_
                            (let ((_%owner466748%_ _%h466718%_)
                                  (_%candidate466750%_ _%value466724%_))
                              _%candidate466750%_)))
                      (##fast-call
                       __hash-put!
                       _%h466718%_
                       _%key466746%_
                       _%value466756%_))
                    '#f)))
            '#t))))
  (define gxc#module-source-changed?
    (lambda (_%ctx466618%_ _%file466619%_)
      (let ((_%file466631%_
             (let ((_%val466628%_ _%file466619%_))
               (if (string? _%val466628%_)
                   _%val466628%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@112.35-112.39"
                        'contract:
                        '(string? val)
                        'value:
                        _%val466628%_))
                     '#!void)))))
        (gxc#__module-source-changed? _%ctx466618%_ _%file466631%_))))
  (define gxc#__module-stale-source
    (lambda (_%ctx466364%_
             _%path466365%_
             _%checked466366%_
             _%import-source466367%_)
      (let ((_%val466602%_
             (let ((_%path466376%_ _%path466365%_))
               (letrec ((_%visit466388%_
                         (lambda (_%ctx466390%_)
                           (if (let* ((_%h466400%_ _%checked466366%_)
                                      (_%key466403%_ _%ctx466390%_))
                                 (if (##structure-instance-of?
                                      _%h466400%_
                                      'Table::template::t)
                                     (let ((_%key466424%_
                                            (let ((_%owner466416%_ _%h466400%_)
                                                  (_%candidate466418%_
                                                   _%key466403%_))
                                              ((let* ((_%obj466421%_
                                                       _%owner466416%_)
                                                      (__method467169
                                                       (let ()
                                                         (##fast-call
                                                          method-ref
                                                          _%obj466421%_
                                                          '|[:0:]#Table::check-argument-0|))))
                                                 (if __method467169
                                                     (let ()
                                                       (declare (not safe))
                                                       (__method467169
                                                        _%obj466421%_))
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (error '"Missing method"
                                                                _%obj466421%_
                                                                '|[:0:]#Table::check-argument-0|))
                                                       '#!void)))
                                               _%candidate466418%_))))
                                       (##fast-call
                                        __hash-key?
                                        _%h466400%_
                                        _%key466424%_))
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
                                          _%h466400%_))
                                       '#!void)))
                               (let* ((_%h466433%_ _%checked466366%_)
                                      (_%key466436%_ _%ctx466390%_))
                                 (if (##structure-instance-of?
                                      _%h466433%_
                                      'Table::template::t)
                                     (let ((_%key466457%_
                                            (let ((_%owner466449%_ _%h466433%_)
                                                  (_%candidate466451%_
                                                   _%key466436%_))
                                              ((let* ((_%obj466454%_
                                                       _%owner466449%_)
                                                      (__method467174
                                                       (let ()
                                                         (##fast-call
                                                          method-ref
                                                          _%obj466454%_
                                                          '|[:0:]#Table::check-argument-0|))))
                                                 (if __method467174
                                                     (let ()
                                                       (declare (not safe))
                                                       (__method467174
                                                        _%obj466454%_))
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (error '"Missing method"
                                                                _%obj466454%_
                                                                '|[:0:]#Table::check-argument-0|))
                                                       '#!void)))
                                               _%candidate466451%_))))
                                       (##fast-call
                                        __hash-ref__case0
                                        _%h466433%_
                                        _%key466457%_))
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
                                          _%h466433%_))
                                       '#!void)))
                               (let ((_%file466459%_
                                      (if (##structure-instance-of?
                                           _%ctx466390%_
                                           'gx#prelude-context::t)
                                          (##unchecked-structure-ref
                                           _%ctx466390%_
                                           '6
                                           '#f
                                           '#f)
                                          (let ()
                                            (##fast-call
                                             gx#module-source-path
                                             _%ctx466390%_)))))
                                 (let* ((_%h466467%_ _%checked466366%_)
                                        (_%key466470%_ _%ctx466390%_)
                                        (_%value466473%_ '#f))
                                   (if (##structure-instance-of?
                                        _%h466467%_
                                        'Table::template::t)
                                       (let* ((_%key466495%_
                                               (let ((_%owner466487%_
                                                      _%h466467%_)
                                                     (_%candidate466489%_
                                                      _%key466470%_))
                                                 ((let* ((_%obj466492%_
                                                          _%owner466487%_)
                                                         (__method467170
                                                          (let ()
                                                            (##fast-call
                                                             method-ref
                                                             _%obj466492%_
                                                             '|[:0:]#Table::check-argument-0|))))
                                                    (if __method467170
                                                        (let ()
                                                          (declare (not safe))
                                                          (__method467170
                                                           _%obj466492%_))
                                                        (begin
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (error '"Missing method"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%obj466492%_
                           '|[:0:]#Table::check-argument-0|))
                  '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%candidate466489%_)))
                                              (_%value466505%_
                                               (let ((_%owner466497%_
                                                      _%h466467%_)
                                                     (_%candidate466499%_
                                                      _%value466473%_))
                                                 ((let* ((_%obj466502%_
                                                          _%owner466497%_)
                                                         (__method467171
                                                          (let ()
                                                            (##fast-call
                                                             method-ref
                                                             _%obj466502%_
                                                             '|[:0:]#Table::check-argument-1|))))
                                                    (if __method467171
                                                        (let ()
                                                          (declare (not safe))
                                                          (__method467171
                                                           _%obj466502%_))
                                                        (begin
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (error '"Missing method"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%obj466502%_
                           '|[:0:]#Table::check-argument-1|))
                  '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%candidate466499%_))))
                                         (##fast-call
                                          __hash-put!
                                          _%h466467%_
                                          _%key466495%_
                                          _%value466505%_))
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
                                            _%h466467%_))
                                         '#!void)))
                                 (if (string? _%file466459%_)
                                     (if (or (equal? _%file466459%_
                                                     _%path466376%_)
                                             (let* ((_%path466510%_
                                                     _%file466459%_)
                                                    (_%path466517%_
                                                     (let ((_%val466514%_
                                                            _%path466510%_))
                                                       _%val466514%_)))
                                               (gxc#__module-source-file?
                                                _%path466517%_)))
                                         (let ((_%changed466554%_
                                                (if (let* ((_%ctx466524%_
                                                            _%ctx466390%_)
                                                           (_%file466527%_
                                                            _%file466459%_)
                                                           (_%file466534%_
                                                            (let ((_%val466531%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%file466527%_))
                      _%val466531%_)))
              (gxc#__module-source-changed? _%ctx466524%_ _%file466534%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%file466459%_
                                                    (if (##structure-instance-of?
                                                         _%ctx466390%_
                                                         'gx#prelude-context::t)
                                                        (let ((__tmp467190
                                                               (_%import-source466367%_
                                                                _%file466459%_
                                                                '#f)))
                                                          (declare (not safe))
                                                          (_%visit466388%_
                                                           __tmp467190))
                                                        (##call-with-current-continuation
                                                         (lambda (_%return466544%_)
                                                           (gxc#for-each-module-dependency
                                                            _%ctx466390%_
                                                            (lambda (_%_466546%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%dep466547%_)
                      (let ((_%$%source466548466550%_
                             (let ()
                               (declare (not safe))
                               (_%visit466388%_ _%dep466547%_))))
                        (if _%$%source466548466550%_
                            (let ((_%source466552%_ _%$%source466548466550%_))
                              (_%return466544%_ _%source466552%_))
                            '#f))))
                   '#f))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let* ((_%h466562%_
                                                   _%checked466366%_)
                                                  (_%key466565%_ _%ctx466390%_)
                                                  (_%value466568%_
                                                   _%changed466554%_))
                                             (if (##structure-instance-of?
                                                  _%h466562%_
                                                  'Table::template::t)
                                                 (let* ((_%key466590%_
                                                         (let ((_%owner466582%_
                                                                _%h466562%_)
                                                               (_%candidate466584%_
                                                                _%key466565%_))
                                                           ((let* ((_%obj466587%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%owner466582%_)
                           (__method467172
                            (let ()
                              (##fast-call
                               method-ref
                               _%obj466587%_
                               '|[:0:]#Table::check-argument-0|))))
                      (if __method467172
                          (let ()
                            (declare (not safe))
                            (__method467172 _%obj466587%_))
                          (begin
                            (let ()
                              (declare (not safe))
                              (error '"Missing method"
                                     _%obj466587%_
                                     '|[:0:]#Table::check-argument-0|))
                            '#!void)))
                    _%candidate466584%_)))
                (_%value466600%_
                 (let ((_%owner466592%_ _%h466562%_)
                       (_%candidate466594%_ _%value466568%_))
                   ((let* ((_%obj466597%_ _%owner466592%_)
                           (__method467173
                            (let ()
                              (##fast-call
                               method-ref
                               _%obj466597%_
                               '|[:0:]#Table::check-argument-1|))))
                      (if __method467173
                          (let ()
                            (declare (not safe))
                            (__method467173 _%obj466597%_))
                          (begin
                            (let ()
                              (declare (not safe))
                              (error '"Missing method"
                                     _%obj466597%_
                                     '|[:0:]#Table::check-argument-1|))
                            '#!void)))
                    _%candidate466594%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    __hash-put!
                                                    _%h466562%_
                                                    _%key466590%_
                                                    _%value466600%_))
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
                                                      _%h466562%_))
                                                   '#!void)))
                                           _%changed466554%_)
                                         '#f)
                                     '#f))))))
                 (let ()
                   (declare (not safe))
                   (_%visit466388%_ _%ctx466364%_))))))
        (if (or (not _%val466602%_) (string? _%val466602%_))
            _%val466602%_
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
                 _%val466602%_))
              '#!void)))))
  (define gxc#module-stale-source
    (lambda (_%ctx466329%_
             _%path466330%_
             _%checked466331%_
             _%import-source466332%_)
      (let ((_%path466344%_
             (let ((_%val466341%_ _%path466330%_))
               (if (string? _%val466341%_)
                   _%val466341%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@122.32-122.36"
                        'contract:
                        '(string? val)
                        'value:
                        _%val466341%_))
                     '#!void)))))
        (gxc#__module-stale-source
         _%ctx466329%_
         _%path466344%_
         _%checked466331%_
         _%import-source466332%_))))
  (define gxc#__module-build-dependencies__%
    (lambda (_%path466154%_ _%checked466155%_)
      (let* ((_%path466164%_ _%path466154%_)
             (_%checked466169%_ _%checked466155%_))
        (if (or (let* ((_%path466179%_ _%path466164%_)
                       (_%path466186%_
                        (let ((_%val466183%_ _%path466179%_)) _%val466183%_)))
                  (gxc#__module-source-file? _%path466186%_))
                (equal? (path-extension _%path466164%_) '".ssi"))
            (let ((_%import466196%_
                   (let ()
                     (declare (not safe))
                     (gx#current-expander-module-import)))
                  (_%imports466197%_
                   (let () (declare (not safe)) (make-hash-table-eq))))
              (letrec ((_%stale?466199%_
                        (lambda (_%ctx466291%_)
                          (let* ((_%ctx466293%_ _%ctx466291%_)
                                 (_%path466296%_ _%path466164%_)
                                 (_%checked466299%_ _%checked466169%_)
                                 (_%import-source466302%_ _%import466196%_)
                                 (_%path466309%_
                                  (let ((_%val466306%_ _%path466296%_))
                                    _%val466306%_)))
                            (gxc#__module-stale-source
                             _%ctx466293%_
                             _%path466309%_
                             _%checked466299%_
                             _%import-source466302%_))))
                       (_%fresh-import466200%_
                        (lambda (_%source466281%_ _%reload?466282%_)
                          (let ((_%ctx466284%_
                                 (_%import466196%_
                                  _%source466281%_
                                  _%reload?466282%_)))
                            (if (and (string? _%source466281%_)
                                     (if _%reload?466282%_
                                         '#f
                                         (let ()
                                           (declare (not safe))
                                           (_%stale?466199%_ _%ctx466284%_))))
                                (begin
                                  (let ((_%$%prelude466285466287%_
                                         (let ()
                                           (##fast-call
                                            gx#core-context-prelude__%
                                            _%ctx466284%_))))
                                    (if _%$%prelude466285466287%_
                                        (let ((_%prelude466289%_
                                               _%$%prelude466285466287%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (_%stale?466199%_
                                                 _%prelude466289%_))
                                              (let ((__tmp467191
                                                     (##unchecked-structure-ref
                                                      _%prelude466289%_
                                                      '6
                                                      '#f
                                                      '#f)))
                                                (declare (not safe))
                                                (_%fresh-import466200%_
                                                 __tmp467191
                                                 '#f))
                                              '#!void))
                                        '#f))
                                  (_%import466196%_ _%source466281%_ '#t))
                                _%ctx466284%_)))))
                (let ((_%id466258%_
                       (let ((__tmp467192
                              (lambda ()
                                (let ((_%ctx466203%_
                                       (let ()
                                         (##fast-call
                                          gx#import-module__0
                                          _%path466164%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%stale?466199%_ _%ctx466203%_))
                                  (gxc#for-each-module-dependency
                                   _%ctx466203%_
                                   (lambda (_%owner466205%_ _%_466206%_)
                                     (let* ((_%h466218%_ _%imports466197%_)
                                            (_%key466221%_ _%owner466205%_)
                                            (_%value466224%_ '#t)
                                            (_%key466246%_
                                             (let ((_%owner466238%_
                                                    _%h466218%_)
                                                   (_%candidate466240%_
                                                    _%key466221%_))
                                               _%candidate466240%_))
                                            (_%value466256%_
                                             (let ((_%owner466248%_
                                                    _%h466218%_)
                                                   (_%candidate466250%_
                                                    _%value466224%_))
                                               _%candidate466250%_)))
                                       (##fast-call
                                        __hash-put!
                                        _%h466218%_
                                        _%key466246%_
                                        _%value466256%_))))
                                  (##structure-ref
                                   _%ctx466203%_
                                   '1
                                   gx#expander-context::t
                                   '#f)))))
                         (##fast-call
                          call-with-parameters__1
                          __tmp467192
                          gx#current-expander-module-import
                          _%fresh-import466200%_))))
                  (##structure
                   gxc#ModuleDependencies::t
                   _%id466258%_
                   (list-sort
                    (lambda (_%a466260%_ _%b466261%_)
                      (##string<?
                       (symbol->string _%a466260%_)
                       (symbol->string _%b466261%_)))
                    (let ((_%h466269%_ _%imports466197%_))
                      (##fast-call __hash-keys _%h466269%_)))))))
            (##structure
             gxc#ModuleDependencies::t
             (let () (##fast-call make-symbol__0 _%path466164%_))
             '())))))
  (define gxc#__module-build-dependencies__0
    (lambda (_%path466322%_)
      (let ((_%checked466324%_
             (let () (declare (not safe)) (make-hash-table-eq))))
        (gxc#__module-build-dependencies__%
         _%path466322%_
         _%checked466324%_))))
  (define gxc#__module-build-dependencies
    (lambda (_g467193_ #!optional (_g467194_ '#!missing-argument))
      (cond ((##eq? _g467194_ '#!missing-argument)
             (gxc#__module-build-dependencies__0 _g467193_))
            (else (gxc#__module-build-dependencies__% _g467193_ _g467194_)))))
  (define gxc#module-build-dependencies__%
    (lambda (_%path466115%_ _%checked466116%_)
      (let* ((_%path466128%_
              (let ((_%val466125%_ _%path466115%_))
                (if (string? _%val466125%_)
                    _%val466125%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/driver.ss\"@144.34-144.38"
                         'contract:
                         '(string? val)
                         'value:
                         _%val466125%_))
                      '#!void))))
             (_%checked466133%_
              (let ((_g467175_ _%checked466116%_))
                (if (##structure-direct-instance-of? _g467175_ 'HashTable::t)
                    _g467175_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g467175_))))))
        (gxc#__module-build-dependencies__%
         _%path466128%_
         _%checked466133%_))))
  (define gxc#module-build-dependencies__0
    (lambda (_%path466146%_)
      (let ((_%checked466148%_
             (let () (declare (not safe)) (make-hash-table-eq))))
        (gxc#module-build-dependencies__% _%path466146%_ _%checked466148%_))))
  (define gxc#module-build-dependencies
    (lambda (_g467195_ #!optional (_g467196_ '#!missing-argument))
      (cond ((##eq? _g467196_ '#!missing-argument)
             (gxc#module-build-dependencies__0 _g467195_))
            (else (gxc#module-build-dependencies__% _g467195_ _g467196_)))))
  (define gxc#__module-dependencies->datum
    (lambda (_%dependencies466083%_)
      (let ((_%dependencies466092%_ _%dependencies466083%_))
        (cons 'module-dependencies
              (cons '1
                    (cons (##unchecked-structure-ref
                           _%dependencies466092%_
                           '1
                           '#f
                           '#f)
                          (cons (##unchecked-structure-ref
                                 _%dependencies466092%_
                                 '2
                                 '#f
                                 '#f)
                                '())))))))
  (define gxc#module-dependencies->datum
    (lambda (_%dependencies466054%_)
      (let ((_%dependencies466066%_
             (let ((_%val466063%_ _%dependencies466054%_))
               (if (##structure-direct-instance-of?
                    _%val466063%_
                    'gxc#ModuleDependencies::t)
                   _%val466063%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@168.35-168.47"
                        'contract:
                        '(ModuleDependencies? val)
                        'value:
                        _%val466063%_))
                     '#!void)))))
        (gxc#__module-dependencies->datum _%dependencies466066%_))))
  (define gxc#datum->module-dependencies
    (lambda (_%datum465998%_)
      (let* ((_%$%datum465999466013%_ _%datum465998%_)
             (_%$%else466001466021%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"invalid module dependencies" _%datum465998%_))))
             (_%$%K466003466027%_
              (lambda (_%imports466024%_ _%id466025%_)
                (if (let () (##fast-call andmap__0 symbol? _%imports466024%_))
                    '#!void
                    (let ()
                      (declare (not safe))
                      (error '"invalid module dependencies" _%datum465998%_)))
                (##structure
                 gxc#ModuleDependencies::t
                 _%id466025%_
                 _%imports466024%_))))
        (if (pair? _%$%datum465999466013%_)
            (let ((_%$%hd466004466030%_ (##car _%$%datum465999466013%_))
                  (_%$%tl466005466032%_ (##cdr _%$%datum465999466013%_)))
              (if (##eq? _%$%hd466004466030%_ 'module-dependencies)
                  (if (pair? _%$%tl466005466032%_)
                      (let ((_%$%hd466006466035%_ (##car _%$%tl466005466032%_))
                            (_%$%tl466007466037%_
                             (##cdr _%$%tl466005466032%_)))
                        (if (##eq? _%$%hd466006466035%_ '1)
                            (if (pair? _%$%tl466007466037%_)
                                (let ((_%$%hd466008466040%_
                                       (##car _%$%tl466007466037%_))
                                      (_%$%tl466009466042%_
                                       (##cdr _%$%tl466007466037%_)))
                                  (if (symbol? _%$%hd466008466040%_)
                                      (let ((_%id466045%_
                                             _%$%hd466008466040%_))
                                        (if (pair? _%$%tl466009466042%_)
                                            (let ((_%$%hd466010466047%_
                                                   (##car _%$%tl466009466042%_))
                                                  (_%$%tl466011466049%_
                                                   (##cdr _%$%tl466009466042%_)))
                                              (if (list? _%$%hd466010466047%_)
                                                  (let ((_%imports466052%_
                                                         _%$%hd466010466047%_))
                                                    (if (null? _%$%tl466011466049%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%K466003466027%_
                                                           _%imports466052%_
                                                           _%id466045%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%else466001466021%_))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else466001466021%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else466001466021%_))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else466001466021%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else466001466021%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else466001466021%_))))
                      (let () (declare (not safe)) (_%$%else466001466021%_)))
                  (let () (declare (not safe)) (_%$%else466001466021%_))))
            (let () (declare (not safe)) (_%$%else466001466021%_))))))
  (define gxc#__compile-dependency-graph__%
    (lambda (_%paths465908%_ _%opts465909%_)
      (let ((_%paths465918%_ _%paths465908%_))
        (cons 'dependency-graph
              (cons '1
                    (cons (let ((__tmp467198
                                 (lambda ()
                                   (let ((__tmp467200
                                          (lambda ()
                                            (let ((__tmp467201
                                                   (lambda ()
                                                     (let ((_%checked465933%_
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (make-hash-table-eq))))
                                                       (map (lambda (_%path465935%_)
                                                              (let* ((_%dependencies465965%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (let* ((_%path465945%_ _%path465935%_)
                                     (_%checked465948%_ _%checked465933%_)
                                     (_%path465955%_
                                      (let ((_%val465952%_ _%path465945%_))
                                        (if (string? _%val465952%_)
                                            _%val465952%_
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
                                                 _%val465952%_))
                                              '#!void))))
                                     (_%checked465961%_ _%checked465948%_))
                                (gxc#__module-build-dependencies__%
                                 _%path465955%_
                                 _%checked465961%_)))
                             (_%dependencies465972%_
                              (let ((_%val465969%_ _%dependencies465965%_))
                                _%val465969%_)))
                        (gxc#__module-dependencies->datum
                         _%dependencies465972%_)))
                    _%paths465918%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp467201
                                               gx#current-expander-compiling?
                                               '#t))))
                                         (__tmp467199
                                          (gxc#option-portable-fixnums?
                                           _%opts465909%_)))
                                     (##fast-call
                                      call-with-parameters__1
                                      __tmp467200
                                      gx#current-portable-fixnums?
                                      __tmp467199))))
                                (__tmp467197
                                 (gxc#option-compilation-target
                                  _%opts465909%_)))
                            (##fast-call
                             call-with-parameters__1
                             __tmp467198
                             gx#current-compilation-target
                             __tmp467197))
                          '()))))))
  (define gxc#__compile-dependency-graph__0
    (lambda (_%paths465991%_)
      (let ((_%opts465993%_ '()))
        (gxc#__compile-dependency-graph__% _%paths465991%_ _%opts465993%_))))
  (define gxc#__compile-dependency-graph
    (lambda (_g467202_ #!optional (_g467203_ '#!missing-argument))
      (cond ((##eq? _g467203_ '#!missing-argument)
             (gxc#__compile-dependency-graph__0 _g467202_))
            (else (gxc#__compile-dependency-graph__% _g467202_ _g467203_)))))
  (define gxc#compile-dependency-graph__%
    (lambda (_%paths465865%_ _%opts465866%_)
      (let ((_%paths465880%_
             (let ((_%val465875%_ _%paths465865%_))
               (if (let () (##fast-call list-of?__1 true _%val465875%_))
                   _%val465875%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@187.33-187.38"
                        'contract:
                        '((lambda (val) (and (true val) (list-of? true val)))
                          val)
                        'value:
                        _%val465875%_))
                     '#!void)))))
        (gxc#__compile-dependency-graph__% _%paths465880%_ _%opts465866%_))))
  (define gxc#compile-dependency-graph__0
    (lambda (_%paths465900%_)
      (let ((_%opts465902%_ '()))
        (gxc#compile-dependency-graph__% _%paths465900%_ _%opts465902%_))))
  (define gxc#compile-dependency-graph
    (lambda (_g467204_ #!optional (_g467205_ '#!missing-argument))
      (cond ((##eq? _g467205_ '#!missing-argument)
             (gxc#compile-dependency-graph__0 _g467204_))
            (else (gxc#compile-dependency-graph__% _g467204_ _g467205_)))))
  (define gxc#dependency-graph-modules
    (lambda (_%packet465818%_)
      (let* ((_%$%packet465819465831%_ _%packet465818%_)
             (_%$%else465821465839%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"invalid dependency graph from worker"
                         _%packet465818%_))))
             (_%$%K465823465844%_
              (lambda (_%records465842%_)
                (map gxc#datum->module-dependencies _%records465842%_))))
        (if (pair? _%$%packet465819465831%_)
            (let ((_%$%hd465824465847%_ (##car _%$%packet465819465831%_))
                  (_%$%tl465825465849%_ (##cdr _%$%packet465819465831%_)))
              (if (##eq? _%$%hd465824465847%_ 'dependency-graph)
                  (if (pair? _%$%tl465825465849%_)
                      (let ((_%$%hd465826465852%_ (##car _%$%tl465825465849%_))
                            (_%$%tl465827465854%_
                             (##cdr _%$%tl465825465849%_)))
                        (if (##eq? _%$%hd465826465852%_ '1)
                            (if (pair? _%$%tl465827465854%_)
                                (let ((_%$%hd465828465857%_
                                       (##car _%$%tl465827465854%_))
                                      (_%$%tl465829465859%_
                                       (##cdr _%$%tl465827465854%_)))
                                  (if (list? _%$%hd465828465857%_)
                                      (let ((_%records465862%_
                                             _%$%hd465828465857%_))
                                        (if (null? _%$%tl465829465859%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K465823465844%_
                                               _%records465862%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else465821465839%_))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else465821465839%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else465821465839%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else465821465839%_))))
                      (let () (declare (not safe)) (_%$%else465821465839%_)))
                  (let () (declare (not safe)) (_%$%else465821465839%_))))
            (let () (declare (not safe)) (_%$%else465821465839%_))))))
  (define gxc#__compile-module-source__%
    (lambda (_%srcpath465767%_ _%opts465768%_)
      (let ((_%val465798%_
             (let ((_%srcpath465777%_ _%srcpath465767%_))
               (let ((_%outputs465789%_ '()) (_%jobs465790%_ '()))
                 (let ((__tmp467207
                        (lambda ()
                          (let ((__tmp467209
                                 (lambda ()
                                   (gxc#compile-module__%
                                    _%srcpath465777%_
                                    (cons 'invoke-gsc:
                                          (cons '#f
                                                (cons 'keep-scm:
                                                      (cons '#t
                                                            _%opts465768%_)))))))
                                (__tmp467208
                                 (lambda (_%job465794%_)
                                   (set! _%jobs465790%_
                                         (cons _%job465794%_
                                               _%jobs465790%_)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp467209
                             gxc#current-compile-native-job-collector
                             __tmp467208))))
                       (__tmp467206
                        (lambda (_%path465796%_)
                          (set! _%outputs465789%_
                                (cons _%path465796%_ _%outputs465789%_)))))
                   (##fast-call
                    call-with-parameters__1
                    __tmp467207
                    gxc#current-compile-output-collector
                    __tmp467206))
                 (cons 'source-build
                       (cons '1
                             (cons (reverse _%outputs465789%_)
                                   (cons (reverse _%jobs465790%_) '()))))))))
        (if (let () (##fast-call list-of?__1 true _%val465798%_))
            _%val465798%_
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
                 _%val465798%_))
              '#!void)))))
  (define gxc#__compile-module-source__0
    (lambda (_%srcpath465811%_)
      (let ((_%opts465813%_ '()))
        (gxc#__compile-module-source__% _%srcpath465811%_ _%opts465813%_))))
  (define gxc#__compile-module-source
    (lambda (_g467210_ #!optional (_g467211_ '#!missing-argument))
      (cond ((##eq? _g467211_ '#!missing-argument)
             (gxc#__compile-module-source__0 _g467210_))
            (else (gxc#__compile-module-source__% _g467210_ _g467211_)))))
  (define gxc#compile-module-source__%
    (lambda (_%srcpath465726%_ _%opts465727%_)
      (let ((_%srcpath465739%_
             (let ((_%val465736%_ _%srcpath465726%_))
               (if (string? _%val465736%_)
                   _%val465736%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@205.30-205.37"
                        'contract:
                        '(string? val)
                        'value:
                        _%val465736%_))
                     '#!void)))))
        (gxc#__compile-module-source__% _%srcpath465739%_ _%opts465727%_))))
  (define gxc#compile-module-source__0
    (lambda (_%srcpath465759%_)
      (let ((_%opts465761%_ '()))
        (gxc#compile-module-source__% _%srcpath465759%_ _%opts465761%_))))
  (define gxc#compile-module-source
    (lambda (_g467212_ #!optional (_g467213_ '#!missing-argument))
      (cond ((##eq? _g467213_ '#!missing-argument)
             (gxc#compile-module-source__0 _g467212_))
            (else (gxc#compile-module-source__% _g467212_ _g467213_)))))
  (define gxc#source-build-outputs
    (lambda (_%result465669%_)
      (let* ((_%$%result465670465684%_ _%result465669%_)
             (_%$%else465672465692%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"invalid source build result" _%result465669%_))))
             (_%$%K465674465702%_
              (lambda (_%outputs465695%_)
                (let ((_%val465697%_ _%outputs465695%_))
                  (if (let () (##fast-call list-of?__1 true _%val465697%_))
                      _%val465697%_
                      (begin
                        (let ()
                          (declare (not safe))
                          (raise-contract-violation-error
                           '"contract violation"
                           'context:
                           '"\"gerbil/compiler/driver.ss\"@215.37-215.44"
                           'contract:
                           '((lambda (val)
                               (and (true val) (list-of? true val)))
                             val)
                           'value:
                           _%val465697%_))
                        '#!void))))))
        (if (pair? _%$%result465670465684%_)
            (let ((_%$%hd465675465705%_ (##car _%$%result465670465684%_))
                  (_%$%tl465676465707%_ (##cdr _%$%result465670465684%_)))
              (if (##eq? _%$%hd465675465705%_ 'source-build)
                  (if (pair? _%$%tl465676465707%_)
                      (let ((_%$%hd465677465710%_ (##car _%$%tl465676465707%_))
                            (_%$%tl465678465712%_
                             (##cdr _%$%tl465676465707%_)))
                        (if (##eq? _%$%hd465677465710%_ '1)
                            (if (pair? _%$%tl465678465712%_)
                                (let ((_%$%hd465679465715%_
                                       (##car _%$%tl465678465712%_))
                                      (_%$%tl465680465717%_
                                       (##cdr _%$%tl465678465712%_)))
                                  (let ((_%outputs465720%_
                                         _%$%hd465679465715%_))
                                    (if (pair? _%$%tl465680465717%_)
                                        (let ((_%$%tl465682465722%_
                                               (##cdr _%$%tl465680465717%_)))
                                          (if (null? _%$%tl465682465722%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K465674465702%_
                                                 _%outputs465720%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else465672465692%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else465672465692%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else465672465692%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else465672465692%_))))
                      (let () (declare (not safe)) (_%$%else465672465692%_)))
                  (let () (declare (not safe)) (_%$%else465672465692%_))))
            (let () (declare (not safe)) (_%$%else465672465692%_))))))
  (define gxc#source-build-native-jobs
    (lambda (_%result465613%_)
      (let* ((_%$%result465614465628%_ _%result465613%_)
             (_%$%else465616465636%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"invalid source build result" _%result465613%_))))
             (_%$%K465618465646%_
              (lambda (_%jobs465639%_)
                (let ((_%val465641%_ _%jobs465639%_))
                  (if (let () (##fast-call list-of?__1 true _%val465641%_))
                      _%val465641%_
                      (begin
                        (let ()
                          (declare (not safe))
                          (raise-contract-violation-error
                           '"contract violation"
                           'context:
                           '"\"gerbil/compiler/driver.ss\"@220.34-220.38"
                           'contract:
                           '((lambda (val)
                               (and (true val) (list-of? true val)))
                             val)
                           'value:
                           _%val465641%_))
                        '#!void))))))
        (if (pair? _%$%result465614465628%_)
            (let ((_%$%hd465619465649%_ (##car _%$%result465614465628%_))
                  (_%$%tl465620465651%_ (##cdr _%$%result465614465628%_)))
              (if (##eq? _%$%hd465619465649%_ 'source-build)
                  (if (pair? _%$%tl465620465651%_)
                      (let ((_%$%hd465621465654%_ (##car _%$%tl465620465651%_))
                            (_%$%tl465622465656%_
                             (##cdr _%$%tl465620465651%_)))
                        (if (##eq? _%$%hd465621465654%_ '1)
                            (if (pair? _%$%tl465622465656%_)
                                (let ((_%$%tl465624465659%_
                                       (##cdr _%$%tl465622465656%_)))
                                  (if (pair? _%$%tl465624465659%_)
                                      (let ((_%$%hd465625465662%_
                                             (##car _%$%tl465624465659%_))
                                            (_%$%tl465626465664%_
                                             (##cdr _%$%tl465624465659%_)))
                                        (let ((_%jobs465667%_
                                               _%$%hd465625465662%_))
                                          (if (null? _%$%tl465626465664%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K465618465646%_
                                                 _%jobs465667%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else465616465636%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else465616465636%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else465616465636%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else465616465636%_))))
                      (let () (declare (not safe)) (_%$%else465616465636%_)))
                  (let () (declare (not safe)) (_%$%else465616465636%_))))
            (let () (declare (not safe)) (_%$%else465616465636%_))))))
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
    (lambda (_%gerbil-libdir465608%_)
      (string-append '"-Wl,-rpath=" _%gerbil-libdir465608%_)))
  (define gxc#compiler-obj-suffix '".o")
  (define gxc#include-source
    (lambda (_%path465606%_)
      (##string-append '"(include " (object->string _%path465606%_) '")")))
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
    (lambda (_%dir465604%_) (delete-file-or-directory _%dir465604%_ '#t)))
  (define gxc#compilation-targets '(C js))
  (define gxc#option-compilation-target
    (lambda (_%opts465597%_)
      (let ((_%target465602%_
             (let ((_%$e465599%_
                    (let () (##fast-call pgetq__0 'target: _%opts465597%_))))
               (if _%$e465599%_ _%$e465599%_ 'C))))
        (if (memq _%target465602%_ gxc#compilation-targets)
            _%target465602%_
            (let ()
              (declare (not safe))
              (gxc#raise-compile-error
               '"unsupported compilation target"
               _%target465602%_))))))
  (define gxc#option-portable-fixnums?
    (lambda (_%opts465592%_)
      (if (or (let () (##fast-call pgetq__0 'portable: _%opts465592%_))
              (let ()
                (##fast-call pgetq__0 'portable-fixnums: _%opts465592%_)))
          '#t
          '#f)))
  (define gxc#target-fixnum-bounds
    (lambda (_%target465586%_ _%opts465587%_)
      (if (and (eq? _%target465586%_ 'C)
               (not (or (let ()
                          (##fast-call pgetq__0 'portable: _%opts465587%_))
                        (let ()
                          (##fast-call
                           pgetq__0
                           'portable-fixnums:
                           _%opts465587%_)))))
          gxc#native-fixnum-bounds
          gxc#portable-fixnum-bounds)))
  (define gxc#compile-module__%
    (lambda (_%srcpath465530%_ _%opts465531%_)
      (if (string? _%srcpath465530%_)
          '#!void
          (let ()
            (declare (not safe))
            (gxc#raise-compile-error
             '"Invalid module source path"
             _%srcpath465530%_)))
      (let* ((_%outdir465533%_
              (let () (##fast-call pgetq__0 'output-dir: _%opts465531%_)))
             (_%invoke-gsc?465535%_
              (let () (##fast-call pgetq__0 'invoke-gsc: _%opts465531%_)))
             (_%target465537%_ (gxc#option-compilation-target _%opts465531%_))
             (_%gsc-options465542%_
              (append (cons '"-target"
                            (cons (symbol->string _%target465537%_) '()))
                      (let ((_%$e465539%_
                             (let ()
                               (##fast-call
                                pgetq__0
                                'gsc-options:
                                _%opts465531%_))))
                        (if _%$e465539%_ _%$e465539%_ '()))))
             (_%keep-scm?465544%_
              (let () (##fast-call pgetq__0 'keep-scm: _%opts465531%_)))
             (_%verbosity465546%_
              (let () (##fast-call pgetq__0 'verbose: _%opts465531%_)))
             (_%optimize465548%_
              (let ()
                (##fast-call pgetq__case1 'optimize: _%opts465531%_ '#t)))
             (_%debug465550%_
              (let () (##fast-call pgetq__0 'debug: _%opts465531%_)))
             (_%parallel?465552%_
              (let () (##fast-call pgetq__0 'parallel: _%opts465531%_))))
        (if _%outdir465533%_
            (let ((__tmp467214
                   (lambda ()
                     (let ()
                       (##fast-call create-directory*__0 _%outdir465533%_)))))
              (##fast-call with-lock gxc#+driver-mutex+ __tmp467214))
            '#!void)
        (if _%optimize465548%_
            (let ((__tmp467215
                   (lambda ()
                     (let () (##fast-call gxc#optimizer-info-init!)))))
              (##fast-call with-lock gxc#+driver-mutex+ __tmp467215))
            '#!void)
        (let ((__tmp467216
               (lambda ()
                 (let ((__tmp467217
                        (lambda ()
                          (let ((__tmp467218
                                 (lambda ()
                                   (let ((__tmp467219
                                          (lambda ()
                                            (let ((__tmp467220
                                                   (lambda ()
                                                     (let ((__tmp467222
                                                            (lambda ()
                                                              (let ((__tmp467224
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (lambda ()
                               (let ((__tmp467226
                                      (lambda ()
                                        (let ((__tmp467227
                                               (lambda ()
                                                 (let ((__tmp467229
                                                        (lambda ()
                                                          (let ((__tmp467230
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda ()
                           (let ((__tmp467232
                                  (lambda ()
                                    (let ((__tmp467234
                                           (lambda ()
                                             (let ((__tmp467236
                                                    (lambda ()
                                                      (let ((__tmp467237
                                                             (lambda ()
                                                               (let ((__tmp467238
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (lambda ()
                                (let ((__tmp467240
                                       (lambda ()
                                         (let ((__tmp467241
                                                (lambda ()
                                                  (let ()
                                                    (declare (not safe))
                                                    (gxc#verbose
                                                     '"compile "
                                                     _%srcpath465530%_))
                                                  (gxc#compile-top-module
                                                   (let ((__tmp467242
                                                          (lambda ()
                                                            (let ()
                                                              (##fast-call
                                                               gx#import-module__0
                                                               _%srcpath465530%_)))))
                                                     (##fast-call
                                                      with-lock
                                                      gxc#+driver-mutex+
                                                      __tmp467242))
                                                   _%opts465531%_))))
                                           (##fast-call
                                            call-with-parameters__1
                                            __tmp467241
                                            gx#current-expander-compiling?
                                            '#t))))
                                      (__tmp467239
                                       (gxc#option-portable-fixnums?
                                        _%opts465531%_)))
                                  (##fast-call
                                   call-with-parameters__1
                                   __tmp467240
                                   gx#current-portable-fixnums?
                                   __tmp467239)))))
                         (##fast-call
                          call-with-parameters__1
                          __tmp467238
                          gx#current-compilation-target
                          _%target465537%_)))))
                (##fast-call
                 call-with-parameters__1
                 __tmp467237
                 gxc#current-compile-parallel
                 _%parallel?465552%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp467235
                                                    (let ()
                                                      (##fast-call
                                                       gxc#make-bound-identifier-table))))
                                               (##fast-call
                                                call-with-parameters__1
                                                __tmp467236
                                                gxc#current-compile-identifiers
                                                __tmp467235))))
                                          (__tmp467233
                                           (list (list 'compile-module
                                                       _%srcpath465530%_))))
                                      (##fast-call
                                       call-with-parameters__1
                                       __tmp467234
                                       gxc#current-compile-context
                                       __tmp467233))))
                                 (__tmp467231 (gxc#compile-timestamp)))
                             (##fast-call
                              call-with-parameters__1
                              __tmp467232
                              gxc#current-compile-timestamp
                              __tmp467231)))))
                    (##fast-call
                     call-with-parameters__1
                     __tmp467230
                     gxc#current-compile-debug
                     _%debug465550%_))))
               (__tmp467228
                (gxc#target-fixnum-bounds _%target465537%_ _%opts465531%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    call-with-parameters__1
                                                    __tmp467229
                                                    gxc#current-compile-fixnum-bounds
                                                    __tmp467228)))))
                                          (##fast-call
                                           call-with-parameters__1
                                           __tmp467227
                                           gxc#current-compile-optimize
                                           _%optimize465548%_))))
                                     (__tmp467225
                                      (append (map gxc#compiler-warning-option
                                                   (let ()
                                                     (##fast-call
                                                      pgetq__case1
                                                      'warning-groups:
                                                      _%opts465531%_
                                                      '())))
                                              gxc#compiler-warning-groups)))
                                 (##fast-call
                                  call-with-parameters__1
                                  __tmp467226
                                  gxc#current-compile-warning-groups
                                  __tmp467225))))
                            (__tmp467223
                             (let ()
                               (##fast-call
                                pgetq__0
                                'warnings-as-errors:
                                _%opts465531%_))))
                        (##fast-call
                         call-with-parameters__1
                         __tmp467224
                         gxc#current-compile-warnings-as-errors
                         __tmp467223))))
                   (__tmp467221
                    (let ()
                      (##fast-call gxc#compiler-budgets _%opts465531%_))))
               (##fast-call
                call-with-parameters__1
                __tmp467222
                gxc#current-compile-budgets
                __tmp467221)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp467220
                                               gxc#current-compile-verbose
                                               _%verbosity465546%_)))))
                                     (##fast-call
                                      call-with-parameters__1
                                      __tmp467219
                                      gxc#current-compile-keep-scm
                                      _%keep-scm?465544%_)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp467218
                             gxc#current-compile-gsc-options
                             _%gsc-options465542%_)))))
                   (##fast-call
                    call-with-parameters__1
                    __tmp467217
                    gxc#current-compile-invoke-gsc
                    _%invoke-gsc?465535%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp467216
           gxc#current-compile-output-dir
           _%outdir465533%_)))))
  (define gxc#compile-module__0
    (lambda (_%srcpath465579%_)
      (let ((_%opts465581%_ '()))
        (gxc#compile-module__% _%srcpath465579%_ _%opts465581%_))))
  (define gxc#compile-module
    (lambda (_g467243_ #!optional (_g467244_ '#!missing-argument))
      (cond ((##eq? _g467244_ '#!missing-argument)
             (gxc#compile-module__0 _g467243_))
            (else (gxc#compile-module__% _g467243_ _g467244_)))))
  (define gxc#compile-exe__%
    (lambda (_%srcpath465477%_ _%opts465478%_)
      (if (string? _%srcpath465477%_)
          '#!void
          (let ()
            (declare (not safe))
            (gxc#raise-compile-error
             '"Invalid module source path"
             _%srcpath465477%_)))
      (let* ((_%outdir465480%_
              (let () (##fast-call pgetq__0 'output-dir: _%opts465478%_)))
             (_%invoke-gsc?465482%_
              (let () (##fast-call pgetq__0 'invoke-gsc: _%opts465478%_)))
             (_%target465484%_ (gxc#option-compilation-target _%opts465478%_))
             (_%gsc-options465489%_
              (append (cons '"-target"
                            (cons (symbol->string _%target465484%_) '()))
                      (let ((_%$e465486%_
                             (let ()
                               (##fast-call
                                pgetq__0
                                'gsc-options:
                                _%opts465478%_))))
                        (if _%$e465486%_ _%$e465486%_ '()))))
             (_%keep-scm?465491%_
              (let () (##fast-call pgetq__0 'keep-scm: _%opts465478%_)))
             (_%verbosity465493%_
              (let () (##fast-call pgetq__0 'verbose: _%opts465478%_)))
             (_%debug465495%_
              (let () (##fast-call pgetq__0 'debug: _%opts465478%_)))
             (_%parallel?465497%_
              (let () (##fast-call pgetq__0 'parallel: _%opts465478%_))))
        (if _%outdir465480%_
            (let ((__tmp467245
                   (lambda ()
                     (let ()
                       (##fast-call create-directory*__0 _%outdir465480%_)))))
              (##fast-call with-lock gxc#+driver-mutex+ __tmp467245))
            '#!void)
        (let ((__tmp467246
               (lambda ()
                 (let ((__tmp467247
                        (lambda ()
                          (let ((__tmp467248
                                 (lambda ()
                                   (let ((__tmp467250
                                          (lambda ()
                                            (let ((__tmp467252
                                                   (lambda ()
                                                     (let ((__tmp467253
                                                            (lambda ()
                                                              (let ((__tmp467254
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (lambda ()
                               (let ((__tmp467255
                                      (lambda ()
                                        (let ((__tmp467257
                                               (lambda ()
                                                 (let ((__tmp467259
                                                        (lambda ()
                                                          (let ((__tmp467261
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda ()
                           (let ((__tmp467262
                                  (lambda ()
                                    (let ((__tmp467264
                                           (lambda ()
                                             (let ((__tmp467266
                                                    (lambda ()
                                                      (let ((__tmp467268
                                                             (lambda ()
                                                               (let ((__tmp467269
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (lambda ()
                                (let ((__tmp467270
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (gxc#verbose
                                            '"compile exe "
                                            _%srcpath465477%_))
                                         (gxc#compile-executable-module
                                          (let ((__tmp467271
                                                 (lambda ()
                                                   (let ()
                                                     (##fast-call
                                                      gx#import-module__0
                                                      _%srcpath465477%_)))))
                                            (##fast-call
                                             with-lock
                                             gxc#+driver-mutex+
                                             __tmp467271))
                                          _%opts465478%_))))
                                  (##fast-call
                                   call-with-parameters__1
                                   __tmp467270
                                   gx#current-expander-compiling?
                                   '#t)))))
                         (##fast-call
                          call-with-parameters__1
                          __tmp467269
                          gxc#current-compile-parallel
                          _%parallel?465497%_))))
                    (__tmp467267
                     (let () (##fast-call gxc#make-bound-identifier-table))))
                (##fast-call
                 call-with-parameters__1
                 __tmp467268
                 gxc#current-compile-identifiers
                 __tmp467267))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp467265
                                                    (list (list 'compile-exe
                                                                _%srcpath465477%_))))
                                               (##fast-call
                                                call-with-parameters__1
                                                __tmp467266
                                                gxc#current-compile-context
                                                __tmp467265))))
                                          (__tmp467263
                                           (gxc#compile-timestamp)))
                                      (##fast-call
                                       call-with-parameters__1
                                       __tmp467264
                                       gxc#current-compile-timestamp
                                       __tmp467263)))))
                             (##fast-call
                              call-with-parameters__1
                              __tmp467262
                              gxc#current-compile-debug
                              _%debug465495%_))))
                        (__tmp467260
                         (append (map gxc#compiler-warning-option
                                      (let ()
                                        (##fast-call
                                         pgetq__case1
                                         'warning-groups:
                                         _%opts465478%_
                                         '())))
                                 gxc#compiler-warning-groups)))
                    (##fast-call
                     call-with-parameters__1
                     __tmp467261
                     gxc#current-compile-warning-groups
                     __tmp467260))))
               (__tmp467258
                (let ()
                  (##fast-call pgetq__0 'warnings-as-errors: _%opts465478%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    call-with-parameters__1
                                                    __tmp467259
                                                    gxc#current-compile-warnings-as-errors
                                                    __tmp467258))))
                                              (__tmp467256
                                               (let ()
                                                 (##fast-call
                                                  gxc#compiler-budgets
                                                  _%opts465478%_))))
                                          (##fast-call
                                           call-with-parameters__1
                                           __tmp467257
                                           gxc#current-compile-budgets
                                           __tmp467256)))))
                                 (##fast-call
                                  call-with-parameters__1
                                  __tmp467255
                                  gxc#current-compile-verbose
                                  _%verbosity465493%_)))))
                        (##fast-call
                         call-with-parameters__1
                         __tmp467254
                         gxc#current-compile-keep-scm
                         _%keep-scm?465491%_)))))
               (##fast-call
                call-with-parameters__1
                __tmp467253
                gxc#current-compile-gsc-options
                _%gsc-options465489%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (__tmp467251
                                                   (gxc#target-fixnum-bounds
                                                    _%target465484%_
                                                    _%opts465478%_)))
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp467252
                                               gxc#current-compile-fixnum-bounds
                                               __tmp467251))))
                                         (__tmp467249
                                          (gxc#option-portable-fixnums?
                                           _%opts465478%_)))
                                     (##fast-call
                                      call-with-parameters__1
                                      __tmp467250
                                      gx#current-portable-fixnums?
                                      __tmp467249)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp467248
                             gx#current-compilation-target
                             _%target465484%_)))))
                   (##fast-call
                    call-with-parameters__1
                    __tmp467247
                    gxc#current-compile-invoke-gsc
                    _%invoke-gsc?465482%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp467246
           gxc#current-compile-output-dir
           _%outdir465480%_)))))
  (define gxc#compile-exe__0
    (lambda (_%srcpath465522%_)
      (let ((_%opts465524%_ '()))
        (gxc#compile-exe__% _%srcpath465522%_ _%opts465524%_))))
  (define gxc#compile-exe
    (lambda (_g467272_ #!optional (_g467273_ '#!missing-argument))
      (cond ((##eq? _g467273_ '#!missing-argument)
             (gxc#compile-exe__0 _g467272_))
            (else (gxc#compile-exe__% _g467272_ _g467273_)))))
  (define gxc#compile-executable-module
    (lambda (_%ctx465473%_ _%opts465474%_)
      (if (let ()
            (##fast-call pgetq__0 'full-program-optimization: _%opts465474%_))
          (gxc#compile-executable-module/full-program-optimization
           _%ctx465473%_
           _%opts465474%_)
          (gxc#compile-executable-module/separate
           _%ctx465473%_
           _%opts465474%_))))
  (define gxc#__module-link-options
    (lambda (_%modules465341%_)
      (let ((_%modules465350%_ _%modules465341%_))
        (letrec* ((_%system-options465362%_ (cons '"-ldl" (cons '"-lm" '()))))
          (let ((_%options465401%_
                 (let ((__tmp467274
                        (lambda (_%scm465366%_ _%options465367%_)
                          (let* ((_%scm465379%_
                                  (let ((_%val465376%_ _%scm465366%_))
                                    (if (string? _%val465376%_)
                                        _%val465376%_
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (raise-contract-violation-error
                                             '"contract violation"
                                             'context:
                                             '"\"gerbil/compiler/driver.ss\"@401.20-401.23"
                                             'contract:
                                             '(string? val)
                                             'value:
                                             _%val465376%_))
                                          '#!void))))
                                 (_%options465389%_
                                  (let ((_%val465384%_ _%options465367%_))
                                    (if (let ()
                                          (##fast-call
                                           list-of?__1
                                           true
                                           _%val465384%_))
                                        _%val465384%_
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (raise-contract-violation-error
                                             '"contract violation"
                                             'context:
                                             '"\"gerbil/compiler/driver.ss\"@401.36-401.43"
                                             'contract:
                                             '((lambda (val)
                                                 (and (true val)
                                                      (list-of? true val)))
                                               val)
                                             'value:
                                             _%val465384%_))
                                          '#!void))))
                                 (_%path465399%_
                                  (##string-append
                                   (path-strip-extension _%scm465379%_)
                                   '".ldd")))
                            (if (##file-exists? _%path465399%_)
                                (append (##call-with-input-file
                                         _%path465399%_
                                         read)
                                        _%options465389%_)
                                _%options465389%_)))))
                   (##fast-call
                    foldl__0
                    __tmp467274
                    _%system-options465362%_
                    _%modules465350%_))))
            (if (let ((__tmp467275
                       (lambda (_%opt465403%_)
                         (let ((_%opt465416%_
                                (let ((_%val465413%_ _%opt465403%_))
                                  (if (string? _%val465413%_)
                                      _%val465413%_
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (raise-contract-violation-error
                                           '"contract violation"
                                           'context:
                                           '"\"gerbil/compiler/driver.ss\"@408.27-408.30"
                                           'contract:
                                           '(string? val)
                                           'value:
                                           _%val465413%_))
                                        '#!void)))))
                           (or (##string-prefix? '"-l" _%opt465416%_)
                               (##string-prefix? '"-L" _%opt465416%_))))))
                  (##fast-call andmap__0 __tmp467275 _%options465401%_))
                (let _%loop465431%_ ((_%rest465433%_ _%options465401%_)
                                     (_%dirs465434%_ '())
                                     (_%result465435%_ '()))
                  (let* ((_%$%rest465436465444%_ _%rest465433%_)
                         (_%$%else465438465452%_
                          (lambda () (reverse _%result465435%_)))
                         (_%$%K465440465461%_
                          (lambda (_%rest465455%_ _%opt465456%_)
                            (if (string-prefix? '"-L" _%opt465456%_)
                                (if (member _%opt465456%_ _%dirs465434%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%loop465431%_
                                       _%rest465455%_
                                       _%dirs465434%_
                                       _%result465435%_))
                                    (let ((__tmp467277
                                           (cons _%opt465456%_ _%dirs465434%_))
                                          (__tmp467276
                                           (cons _%opt465456%_
                                                 _%result465435%_)))
                                      (declare (not safe))
                                      (_%loop465431%_
                                       _%rest465455%_
                                       __tmp467277
                                       __tmp467276)))
                                (if (member _%opt465456%_ _%rest465455%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%loop465431%_
                                       _%rest465455%_
                                       _%dirs465434%_
                                       _%result465435%_))
                                    (let ((__tmp467278
                                           (cons _%opt465456%_
                                                 _%result465435%_)))
                                      (declare (not safe))
                                      (_%loop465431%_
                                       _%rest465455%_
                                       _%dirs465434%_
                                       __tmp467278)))))))
                    (if (pair? _%$%rest465436465444%_)
                        (let ((_%$%hd465441465464%_
                               (##car _%$%rest465436465444%_))
                              (_%$%tl465442465466%_
                               (##cdr _%$%rest465436465444%_)))
                          (let* ((_%opt465469%_ _%$%hd465441465464%_)
                                 (_%rest465471%_ _%$%tl465442465466%_))
                            (declare (not safe))
                            (_%$%K465440465461%_
                             _%rest465471%_
                             _%opt465469%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%else465438465452%_)))))
                _%options465401%_))))))
  (define gxc#module-link-options
    (lambda (_%modules465315%_)
      (let ((_%modules465329%_
             (let ((_%val465324%_ _%modules465315%_))
               (if (let () (##fast-call list-of?__1 true _%val465324%_))
                   _%val465324%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@392.28-392.35"
                        'contract:
                        '((lambda (val) (and (true val) (list-of? true val)))
                          val)
                        'value:
                        _%val465324%_))
                     '#!void)))))
        (gxc#__module-link-options _%modules465329%_))))
  (define gxc#object-file-lock-command
    (let ((__tmp467279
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
      (##fast-call make-atomic-promise __tmp467279)))
  (define gxc#invoke-with-object-file-lock
    (lambda (_%object465301%_
             _%source465302%_
             _%program465303%_
             _%args465304%_)
      (let ((_%command465306%_ (force gxc#object-file-lock-command)))
        (gxc#invoke__%
         '#f
         absent-value
         absent-value
         (##car _%command465306%_)
         (append (##cdr _%command465306%_)
                 (cons (string-append _%object465301%_ '".lock")
                       (cons '"/bin/sh"
                             (cons '"-c"
                                   (cons '"[ -z \"$1\" ] || [ ! -f \"$2\" ] || [ \"$1\" -nt \"$2\" ] || exit 0; shift 2; exec \"$@\""
                                         (cons '"sh"
                                               (cons (let ((_%$e465308%_
                                                            _%source465302%_))
                                                       (if _%$e465308%_
                                                           _%$e465308%_
                                                           '""))
                                                     (cons _%object465301%_
                                                           (cons _%program465303%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%args465304%_)))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  (define gxc#compile-executable-module/separate
    (lambda (_%ctx465078%_ _%opts465079%_)
      (letrec ((_%generate-stub465081%_
                (lambda (_%builtin-modules465297%_)
                  (let ((_%mod-main465299%_
                         (gxc#find-runtime-symbol _%ctx465078%_ 'main)))
                    (##write (list 'define
                                   'builtin-modules
                                   (list 'quote _%builtin-modules465297%_)))
                    (##write (list 'define
                                   '(gerbil-main)
                                   (cons 'with-unwind-protect
                                         (cons (list 'lambda
                                                     '()
                                                     '(gerbil-runtime-init!
                                                       builtin-modules)
                                                     (cons 'apply
                                                           (cons _%mod-main465299%_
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
               (_%replace-extension465082%_
                (lambda (_%path465294%_ _%ext465295%_)
                  (string-append
                   (path-strip-extension _%path465294%_)
                   _%ext465295%_)))
               (_%replace-extension-with-c465083%_
                (lambda (_%path465292%_)
                  (let ()
                    (declare (not safe))
                    (_%replace-extension465082%_ _%path465292%_ '".c"))))
               (_%replace-extension-with-object465084%_
                (lambda (_%path465290%_)
                  (let ()
                    (declare (not safe))
                    (_%replace-extension465082%_
                     _%path465290%_
                     gxc#compiler-obj-suffix))))
               (_%userlib-module?465085%_
                (lambda (_%ctx465288%_)
                  (if (let ()
                        (declare (not safe))
                        (_%exclude-module?465087%_ _%ctx465288%_))
                      '#f
                      (not (let ()
                             (declare (not safe))
                             (_%libgerbil-module?465086%_ _%ctx465288%_))))))
               (_%libgerbil-module?465086%_
                (lambda (_%ctx465281%_)
                  (let ((_%id-str465283%_
                         (symbol->string
                          (##structure-ref
                           _%ctx465281%_
                           '1
                           gx#expander-context::t
                           '#f))))
                    (if (let ()
                          (declare (not safe))
                          (_%exclude-module?465087%_ _%id-str465283%_))
                        '#f
                        (let ((_%$e465285%_
                               (##string-prefix? '"gerbil/" _%id-str465283%_)))
                          (if _%$e465285%_
                              _%$e465285%_
                              (##string-prefix? '"std/" _%id-str465283%_)))))))
               (_%exclude-module?465087%_
                (lambda (_%ctx-or-str465277%_)
                  (let ((_%str465279%_
                         (if (string? _%ctx-or-str465277%_)
                             _%ctx-or-str465277%_
                             (symbol->string
                              (##structure-ref
                               _%ctx-or-str465277%_
                               '1
                               gx#expander-context::t
                               '#f)))))
                    (##string-prefix? '"gerbil/core" _%str465279%_))))
               (_%not-file-empty?465088%_
                (lambda (_%path465275%_)
                  (not (gxc#file-empty? _%path465275%_))))
               (_%fold-libgerbil-runtime-scm465089%_
                (lambda (_%gerbil-staticdir465268%_ _%libgerbil-scm465269%_)
                  (let* ((_%gerbil-runtime-scm465273%_
                          (map (lambda (_%rtm465271%_)
                                 (path-expand
                                  (##string-append
                                   (let ((__tmp467280
                                          (let ()
                                            (##fast-call
                                             string-split
                                             _%rtm465271%_
                                             '#\/))))
                                     (##fast-call
                                      __string-join
                                      __tmp467280
                                      '"__"))
                                   '".scm")
                                  _%gerbil-staticdir465268%_))
                               gxc#gerbil-runtime-modules))
                         (__tmp467281
                          (##append
                           _%gerbil-runtime-scm465273%_
                           _%libgerbil-scm465269%_)))
                    (declare (not safe))
                    (_%remove-duplicates465090%_ __tmp467281))))
               (_%remove-duplicates465090%_
                (lambda (_%strlst465228%_)
                  (let _%loop465230%_ ((_%rest465232%_ _%strlst465228%_)
                                       (_%result465233%_ '()))
                    (let* ((_%$%rest465234465242%_ _%rest465232%_)
                           (_%$%else465236465250%_
                            (lambda () (reverse! _%result465233%_)))
                           (_%$%K465238465256%_
                            (lambda (_%rest465253%_ _%path465254%_)
                              (if (member _%path465254%_ _%result465233%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%loop465230%_
                                     _%rest465253%_
                                     _%result465233%_))
                                  (let ((__tmp467282
                                         (cons _%path465254%_
                                               _%result465233%_)))
                                    (declare (not safe))
                                    (_%loop465230%_
                                     _%rest465253%_
                                     __tmp467282))))))
                      (if (pair? _%$%rest465234465242%_)
                          (let ((_%$%hd465239465259%_
                                 (##car _%$%rest465234465242%_))
                                (_%$%tl465240465261%_
                                 (##cdr _%$%rest465234465242%_)))
                            (let* ((_%path465264%_ _%$%hd465239465259%_)
                                   (_%rest465266%_ _%$%tl465240465261%_))
                              (declare (not safe))
                              (_%$%K465238465256%_
                               _%rest465266%_
                               _%path465264%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else465236465250%_)))))))
               (_%compile-stub465091%_
                (lambda (_%output-scm465098%_ _%output-bin465099%_)
                  (let* ((_%gerbil-home465101%_
                          (##getenv
                           '"GERBIL_BUILD_PREFIX"
                           (let () (##fast-call gerbil-home))))
                         (_%gerbil-libdir465103%_
                          (path-expand '"lib" _%gerbil-home465101%_))
                         (_%gerbil-staticdir465105%_
                          (path-expand '"static" _%gerbil-libdir465103%_))
                         (_%deps465107%_
                          (gxc#find-runtime-module-deps _%ctx465078%_))
                         (_%libgerbil-deps465109%_
                          (filter _%libgerbil-module?465086%_ _%deps465107%_))
                         (_%libgerbil-scm465111%_
                          (map gxc#find-static-module-file
                               _%libgerbil-deps465109%_))
                         (_%libgerbil-scm465113%_
                          (let ()
                            (declare (not safe))
                            (_%fold-libgerbil-runtime-scm465089%_
                             _%gerbil-staticdir465105%_
                             _%libgerbil-scm465111%_)))
                         (_%libgerbil-c465115%_
                          (map _%replace-extension-with-c465083%_
                               _%libgerbil-scm465113%_))
                         (_%libgerbil-o465117%_
                          (map _%replace-extension-with-object465084%_
                               _%libgerbil-scm465113%_))
                         (_%src-deps465119%_
                          (filter _%userlib-module?465085%_ _%deps465107%_))
                         (_%src-deps-scm465121%_
                          (map gxc#find-static-module-file _%src-deps465119%_))
                         (_%src-deps-scm465123%_
                          (filter _%not-file-empty?465088%_
                                  _%src-deps-scm465121%_))
                         (_%src-deps-scm465125%_
                          (map path-expand _%src-deps-scm465123%_))
                         (_%src-deps-c465127%_
                          (map _%replace-extension-with-c465083%_
                               _%src-deps-scm465125%_))
                         (_%src-deps-o465129%_
                          (map _%replace-extension-with-object465084%_
                               _%src-deps-scm465125%_))
                         (_%src-bin-scm465131%_
                          (gxc#find-static-module-file _%ctx465078%_))
                         (_%src-bin-scm465133%_
                          (path-expand _%src-bin-scm465131%_))
                         (_%src-bin-c465135%_
                          (let ()
                            (declare (not safe))
                            (_%replace-extension-with-c465083%_
                             _%src-bin-scm465133%_)))
                         (_%src-bin-o465137%_
                          (let ()
                            (declare (not safe))
                            (_%replace-extension-with-object465084%_
                             _%src-bin-scm465133%_)))
                         (_%output-bin465139%_
                          (path-expand _%output-bin465099%_))
                         (_%output-scm465141%_
                          (path-expand _%output-scm465098%_))
                         (_%output-c465143%_
                          (let ()
                            (declare (not safe))
                            (_%replace-extension-with-c465083%_
                             _%output-scm465141%_)))
                         (_%output-o465145%_
                          (let ()
                            (declare (not safe))
                            (_%replace-extension-with-object465084%_
                             _%output-scm465141%_)))
                         (_%output_-c465147%_
                          (let ()
                            (declare (not safe))
                            (_%replace-extension465082%_
                             _%output-scm465141%_
                             '"_.c")))
                         (_%output_-o465149%_
                          (let ((__tmp467283
                                 (##string-append
                                  '"_"
                                  gxc#compiler-obj-suffix)))
                            (declare (not safe))
                            (_%replace-extension465082%_
                             _%output-scm465141%_
                             __tmp467283)))
                         (_%gsc-link-opts465151%_ (gxc#gsc-link-options__0))
                         (_%gsc-cc-opts465153%_
                          (gxc#gsc-cc-options__%__0 '#f '#f))
                         (_%gsc-static-opts465155%_
                          (gxc#gsc-static-include-options
                           _%gerbil-staticdir465105%_))
                         (_%output-ld-opts465157%_ (gxc#gcc-ld-options))
                         (_%rpath465159%_
                          (gxc#gerbil-rpath _%gerbil-libdir465103%_))
                         (_%builtin-modules465163%_
                          (let ((__tmp467284
                                 (append gxc#gerbil-runtime-modules
                                         (map (lambda (_%mod465161%_)
                                                (symbol->string
                                                 (##structure-ref
                                                  _%mod465161%_
                                                  '1
                                                  gx#expander-context::t
                                                  '#f)))
                                              (cons _%ctx465078%_
                                                    _%deps465107%_)))))
                            (declare (not safe))
                            (_%remove-duplicates465090%_ __tmp467284))))
                    (letrec ((_%compile-obj465166%_
                              (lambda (_%scm-path465225%_ _%c-path465226%_)
                                (gxc#invoke-with-object-file-lock
                                 (let ()
                                   (declare (not safe))
                                   (_%replace-extension465082%_
                                    _%c-path465226%_
                                    gxc#compiler-obj-suffix))
                                 _%scm-path465225%_
                                 (gxc#gerbil-gsc)
                                 (cons '"-obj"
                                       (append _%gsc-cc-opts465153%_
                                               (append _%gsc-static-opts465155%_
                                                       (cons _%c-path465226%_
                                                             '()))))))))
                      (let ((__tmp467285
                             (lambda ()
                               (let ((__tmp467286
                                      (path-directory _%output-bin465139%_)))
                                 (##fast-call
                                  create-directory*__0
                                  __tmp467286)))))
                        (##fast-call with-lock gxc#+driver-mutex+ __tmp467285))
                      (gxc#with-output-to-scheme-file
                       _%output-scm465141%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (_%generate-stub465081%_
                            _%builtin-modules465163%_))))
                      (if (let ()
                            (declare (not safe))
                            (gxc#current-compile-invoke-gsc))
                          (let ((_%compile-it465223%_
                                 (lambda ()
                                   (gxc#invoke__%
                                    '#f
                                    absent-value
                                    absent-value
                                    (gxc#gerbil-gsc)
                                    (cons '"-link"
                                          (append _%gsc-link-opts465151%_
                                                  (append _%libgerbil-c465115%_
                                                          (append _%src-deps-scm465125%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%src-bin-scm465133%_
                                (cons _%output-scm465141%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (for-each
                                    _%compile-obj465166%_
                                    (append _%src-deps-scm465125%_
                                            (cons _%src-bin-scm465133%_
                                                  (cons _%output-scm465141%_
                                                        (cons '#f '()))))
                                    (append _%src-deps-c465127%_
                                            (cons _%src-bin-c465135%_
                                                  (cons _%output-c465143%_
                                                        (cons _%output_-c465147%_
                                                              '())))))
                                   (gxc#invoke__%
                                    '#f
                                    absent-value
                                    absent-value
                                    (gxc#gerbil-gcc)
                                    (cons '"-w"
                                          (cons '"-o"
                                                (cons _%output-bin465139%_
                                                      (append _%src-deps-o465129%_
                                                              (cons _%src-bin-o465137%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%output-o465145%_
                                  (cons _%output_-o465149%_
                                        (append _%libgerbil-o465117%_
                                                (append _%output-ld-opts465157%_
                                                        (append (if (gxc#gerbil-enable-shared?)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%rpath465159%_ '())
                            '())
                        (cons '"-L"
                              (cons _%gerbil-libdir465103%_
                                    (cons '"-lgambit"
                                          (let* ((_%modules465171%_
                                                  (append _%libgerbil-scm465113%_
                                                          (append _%src-deps-scm465125%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%src-bin-scm465133%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%modules465180%_
                                                  _%modules465171%_))
                                            (gxc#__module-link-options
                                             _%modules465180%_))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (for-each
                                    delete-file
                                    (cons _%output-c465143%_
                                          (cons _%output_-c465147%_
                                                (cons _%output-o465145%_
                                                      (cons _%output_-o465149%_
                                                            '()))))))))
                            (if (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-parallel))
                                (let ()
                                  (##fast-call
                                   gxc#add-compile-job!__0
                                   _%compile-it465223%_))
                                (let ()
                                  (declare (not safe))
                                  (_%compile-it465223%_))))
                          '#!void))))))
        (let* ((_%output-bin465093%_
                (gxc#compile-exe-output-file _%ctx465078%_ _%opts465079%_))
               (_%output-scm465095%_
                (string-append _%output-bin465093%_ '"__exe.scm")))
          (declare (not safe))
          (_%compile-stub465091%_
           _%output-scm465095%_
           _%output-bin465093%_)))))
  (define gxc#compile-executable-module/full-program-optimization
    (lambda (_%ctx464860%_ _%opts464861%_)
      (letrec ((_%reset-declare464863%_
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
               (_%generate-stub464864%_
                (lambda (_%deps465069%_)
                  (let ((_%mod-main465071%_
                         (gxc#find-runtime-symbol _%ctx464860%_ 'main))
                        (_%reset-decl465072%_
                         (let ()
                           (declare (not safe))
                           (_%reset-declare464863%_)))
                        (_%user-decl465073%_
                         (let ()
                           (declare (not safe))
                           (_%user-declare464865%_))))
                    (for-each
                     (lambda (_%dep465075%_)
                       (##write '(##namespace ("")))
                       (newline)
                       (##write _%reset-decl465072%_)
                       (newline)
                       (if _%user-decl465073%_
                           (begin (##write _%user-decl465073%_) (newline))
                           '#!void)
                       (##write (list 'include _%dep465075%_))
                       (newline))
                     _%deps465069%_)
                    (##write (list 'define
                                   '(gerbil-main)
                                   '(gerbil-runtime-init! '())
                                   (cons 'apply
                                         (cons _%mod-main465071%_
                                               '((cdr (command-line)))))))
                    (##write '(gerbil-main))
                    (newline))))
               (_%user-declare464865%_
                (lambda ()
                  (let* ((_%gsc-opts464974%_
                          (let ()
                            (##fast-call
                             pgetq__0
                             'gsc-options:
                             _%opts464861%_)))
                         (_%gsc-prelude464976%_
                          (if _%gsc-opts464974%_
                              (member '"-prelude" _%gsc-opts464974%_)
                              '#f))
                         (_%gsc-prelude464978%_
                          (if _%gsc-prelude464976%_
                              (read (open-input-string
                                     (cadr _%gsc-prelude464976%_)))
                              '#f)))
                    (let _%lp464981%_ ((_%rest464983%_
                                        (cons _%gsc-prelude464978%_ '()))
                                       (_%user-decls464984%_ '()))
                      (let* ((_%$%rest464985464993%_ _%rest464983%_)
                             (_%$%else464987465001%_
                              (lambda ()
                                (if (null? _%user-decls464984%_)
                                    '#f
                                    (cons 'declare
                                          (reverse _%user-decls464984%_)))))
                             (_%$%K464989465057%_
                              (lambda (_%rest465004%_ _%expr465005%_)
                                (let* ((_%$%expr465006465018%_ _%expr465005%_)
                                       (_%$%else465009465026%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (_%lp464981%_
                                             _%rest465004%_
                                             _%user-decls464984%_)))))
                                  (let ((_%$%K465014465047%_
                                         (lambda (_%decls465045%_)
                                           (let ((__tmp467287
                                                  (let ()
                                                    (##fast-call
                                                     foldl__0
                                                     cons
                                                     _%user-decls464984%_
                                                     _%decls465045%_))))
                                             (declare (not safe))
                                             (_%lp464981%_
                                              _%rest465004%_
                                              __tmp467287))))
                                        (_%$%K465011465032%_
                                         (lambda (_%exprs465030%_)
                                           (let ((__tmp467288
                                                  (append _%exprs465030%_
                                                          _%rest465004%_)))
                                             (declare (not safe))
                                             (_%lp464981%_
                                              __tmp467288
                                              _%user-decls464984%_)))))
                                    (if (pair? _%$%expr465006465018%_)
                                        (let ((_%$%tl465016465052%_
                                               (##cdr _%$%expr465006465018%_))
                                              (_%$%hd465015465050%_
                                               (##car _%$%expr465006465018%_)))
                                          (if (##eq? _%$%hd465015465050%_
                                                     'declare)
                                              (let ((_%decls465055%_
                                                     _%$%tl465016465052%_))
                                                (declare (not safe))
                                                (_%$%K465014465047%_
                                                 _%decls465055%_))
                                              (if (##eq? _%$%hd465015465050%_
                                                         'begin)
                                                  (let ((_%exprs465040%_
                                                         _%$%tl465016465052%_))
                                                    (declare (not safe))
                                                    (_%$%K465011465032%_
                                                     _%exprs465040%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else465009465026%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else465009465026%_))))))))
                        (if (pair? _%$%rest464985464993%_)
                            (let ((_%$%hd464990465060%_
                                   (##car _%$%rest464985464993%_))
                                  (_%$%tl464991465062%_
                                   (##cdr _%$%rest464985464993%_)))
                              (let* ((_%expr465065%_ _%$%hd464990465060%_)
                                     (_%rest465067%_ _%$%tl464991465062%_))
                                (declare (not safe))
                                (_%$%K464989465057%_
                                 _%rest465067%_
                                 _%expr465065%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else464987465001%_))))))))
               (_%compile-stub464866%_
                (lambda (_%output-scm464873%_ _%output-bin464874%_)
                  (let* ((_%gerbil-home464876%_
                          (##getenv
                           '"GERBIL_BUILD_PREFIX"
                           (let () (##fast-call gerbil-home))))
                         (_%gerbil-libdir464878%_
                          (path-expand '"lib" _%gerbil-home464876%_))
                         (_%runtime464880%_
                          (map gxc#find-static-module-file
                               gxc#gerbil-runtime-modules))
                         (_%gambit-sharp464882%_
                          (path-expand
                           '"lib/_gambit#.scm"
                           _%gerbil-home464876%_))
                         (_%include-gambit-sharp464884%_
                          (gxc#include-source _%gambit-sharp464882%_))
                         (_%bin-scm464886%_
                          (gxc#find-static-module-file _%ctx464860%_))
                         (_%deps464888%_
                          (gxc#find-runtime-module-deps _%ctx464860%_))
                         (_%deps464890%_
                          (map gxc#find-static-module-file _%deps464888%_))
                         (_%deps464895%_
                          (filter (lambda (_%$obj464892%_)
                                    (not (gxc#file-empty? _%$obj464892%_)))
                                  _%deps464890%_))
                         (_%deps464899%_
                          (filter (lambda (_%f464897%_)
                                    (not (member _%f464897%_
                                                 _%runtime464880%_)))
                                  _%deps464895%_))
                         (_%output-base464901%_
                          (##string-append
                           (path-strip-extension _%output-scm464873%_)))
                         (_%output-c464903%_
                          (##string-append _%output-base464901%_ '".c"))
                         (_%output-o464905%_
                          (##string-append
                           _%output-base464901%_
                           gxc#compiler-obj-suffix))
                         (_%output-c_464907%_
                          (##string-append _%output-base464901%_ '"_.c"))
                         (_%output-o_464909%_
                          (##string-append
                           _%output-base464901%_
                           (##string-append '"_" gxc#compiler-obj-suffix)))
                         (_%gsc-link-opts464911%_ (gxc#gsc-link-options__0))
                         (_%gsc-cc-opts464913%_
                          (gxc#gsc-cc-options__%__0 '#f '#t))
                         (_%gsc-static-opts464915%_
                          (gxc#gsc-static-include-options
                           (path-expand '"static" _%gerbil-libdir464878%_)))
                         (_%output-ld-opts464917%_ (gxc#gcc-ld-options))
                         (_%gsc-gx-macros464919%_
                          (if (let () (##fast-call gerbil-runtime-smp?))
                              (cons '"-e"
                                    (cons '"(define-cond-expand-feature|enable-smp|)"
                                          (cons '"-e"
                                                (cons _%include-gambit-sharp464884%_
                                                      '()))))
                              (cons '"-e"
                                    (cons _%include-gambit-sharp464884%_
                                          '()))))
                         (_%gsc-link-opts464921%_
                          (append _%gsc-link-opts464911%_
                                  _%gsc-gx-macros464919%_))
                         (_%rpath464923%_
                          (gxc#gerbil-rpath _%gerbil-libdir464878%_)))
                    (let ((__tmp467289
                           (lambda ()
                             (let ((__tmp467290
                                    (path-directory _%output-bin464874%_)))
                               (##fast-call
                                create-directory*__0
                                __tmp467290)))))
                      (##fast-call with-lock gxc#+driver-mutex+ __tmp467289))
                    (gxc#with-output-to-scheme-file
                     _%output-scm464873%_
                     (lambda ()
                       (let ((__tmp467291
                              (append _%runtime464880%_
                                      (append _%deps464899%_
                                              (cons _%bin-scm464886%_ '())))))
                         (declare (not safe))
                         (_%generate-stub464864%_ __tmp467291))))
                    (if (let ()
                          (declare (not safe))
                          (gxc#current-compile-invoke-gsc))
                        (let ((_%compile-it464971%_
                               (lambda ()
                                 (gxc#invoke__%
                                  '#f
                                  absent-value
                                  absent-value
                                  (gxc#gerbil-gsc)
                                  (cons '"-link"
                                        (cons '"-o"
                                              (cons _%output-c_464907%_
                                                    (append _%gsc-link-opts464921%_
                                                            (cons _%output-scm464873%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (gxc#invoke__%
                                  '#f
                                  absent-value
                                  absent-value
                                  (gxc#gerbil-gsc)
                                  (cons '"-obj"
                                        (append _%gsc-cc-opts464913%_
                                                (append _%gsc-static-opts464915%_
                                                        (cons _%output-c464903%_
                                                              (cons _%output-c_464907%_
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
                                              (cons _%output-bin464874%_
                                                    (cons _%output-o464905%_
                                                          (cons _%output-o_464909%_
                                                                (append _%output-ld-opts464917%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (append (if (gxc#gerbil-enable-shared?)
                                            (cons _%rpath464923%_ '())
                                            '())
                                        (cons '"-L"
                                              (cons _%gerbil-libdir464878%_
                                                    (cons '"-lgambit"
                                                          (let* ((_%modules464929%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (append _%runtime464880%_
                                  (append _%deps464899%_
                                          (cons _%bin-scm464886%_ '()))))
                         (_%modules464938%_ _%modules464929%_))
                    (gxc#__module-link-options
                     _%modules464938%_))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                          (if (let ()
                                (declare (not safe))
                                (gxc#current-compile-parallel))
                              (let ()
                                (##fast-call
                                 gxc#add-compile-job!__0
                                 _%compile-it464971%_))
                              (let ()
                                (declare (not safe))
                                (_%compile-it464971%_))))
                        '#!void)))))
        (let* ((_%output-bin464868%_
                (gxc#compile-exe-output-file _%ctx464860%_ _%opts464861%_))
               (_%output-scm464870%_
                (string-append _%output-bin464868%_ '"__exe.scm")))
          (declare (not safe))
          (_%compile-stub464866%_
           _%output-scm464870%_
           _%output-bin464868%_)))))
  (define gxc#find-export-binding
    (lambda (_%ctx464809%_ _%id464810%_)
      (let ((_%$e464856%_
             (let ((__tmp467293
                    (lambda (_%$%e464811464813%_)
                      (let* ((_%$%$%e464811464815464825%_ _%$%e464811464813%_)
                             (_%$%else464817464833%_ (lambda () '#f))
                             (_%$%K464819464837%_ (lambda () '#t)))
                        (if (##structure-direct-instance-of?
                             _%$%$%e464811464815464825%_
                             'gx#module-export::t)
                            (let* ((_%$%e464820464840%_
                                    (##unchecked-structure-ref
                                     _%$%$%e464811464815464825%_
                                     '1
                                     '#f
                                     '#f))
                                   (_%$%e464821464843%_
                                    (##unchecked-structure-ref
                                     _%$%$%e464811464815464825%_
                                     '2
                                     '#f
                                     '#f))
                                   (_%$%e464822464846%_
                                    (##unchecked-structure-ref
                                     _%$%$%e464811464815464825%_
                                     '3
                                     '#f
                                     '#f)))
                              (if (##eq? _%$%e464822464846%_ '0)
                                  (let ((_%$%e464823464849%_
                                         (##unchecked-structure-ref
                                          _%$%$%e464811464815464825%_
                                          '4
                                          '#f
                                          '#f)))
                                    (if (eq? _%$%e464823464849%_ _%id464810%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K464819464837%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else464817464833%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else464817464833%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%else464817464833%_))))))
                   (__tmp467292
                    (##structure-ref
                     _%ctx464809%_
                     '9
                     gx#module-context::t
                     '#f)))
               (##fast-call find __tmp467293 __tmp467292))))
        (if _%$e464856%_
            (let () (##fast-call gx#core-resolve-module-export _%$e464856%_))
            '#f))))
  (define gxc#find-runtime-symbol
    (lambda (_%ctx464800%_ _%id464801%_)
      (let ((_%$e464803%_
             (gxc#find-export-binding _%ctx464800%_ _%id464801%_)))
        (if _%$e464803%_
            (let ((_%bind464806%_ _%$e464803%_))
              (if (##structure-instance-of?
                   _%bind464806%_
                   'gx#runtime-binding::t)
                  '#!void
                  (let ()
                    (declare (not safe))
                    (gxc#raise-compile-error
                     '"export is not a runtime binding"
                     _%id464801%_)))
              (##unchecked-structure-ref _%bind464806%_ '1 '#f '#f))
            (let ((__tmp467294
                   (##structure-ref
                    _%ctx464800%_
                    '1
                    gx#expander-context::t
                    '#f)))
              (declare (not safe))
              (gxc#raise-compile-error
               '"module does not export symbol"
               __tmp467294
               _%id464801%_))))))
  (define gxc#find-runtime-module-deps
    (lambda (_%ctx464420%_)
      (letrec* ((_%ht464422%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%import-set-template464425%_
                 (lambda (_%in464745%_ _%phi464746%_)
                   (let ((_%iphi464748%_
                          (fx+ _%phi464746%_
                               (##direct-structure-ref
                                _%in464745%_
                                '2
                                gx#import-set::t
                                '#f)))
                         (_%imports464749%_
                          (##structure-ref
                           (##direct-structure-ref
                            _%in464745%_
                            '1
                            gx#import-set::t
                            '#f)
                           '8
                           gx#module-context::t
                           '#f)))
                     (let _%lp464751%_ ((_%rest464753%_ _%imports464749%_)
                                        (_%r464754%_ '()))
                       (let* ((_%$%rest464755464763%_ _%rest464753%_)
                              (_%$%else464757464771%_ (lambda () _%r464754%_))
                              (_%$%K464759464788%_
                               (lambda (_%rest464774%_ _%in464775%_)
                                 (if (##structure-instance-of?
                                      _%in464775%_
                                      'gx#module-context::t)
                                     (if (##fxzero? _%iphi464748%_)
                                         (let ((__tmp467295
                                                (cons _%in464775%_
                                                      _%r464754%_)))
                                           (declare (not safe))
                                           (_%lp464751%_
                                            _%rest464774%_
                                            __tmp467295))
                                         (let ()
                                           (declare (not safe))
                                           (_%lp464751%_
                                            _%rest464774%_
                                            _%r464754%_)))
                                     (if (##structure-direct-instance-of?
                                          _%in464775%_
                                          'gx#module-import::t)
                                         (let ((_%iphi464779%_
                                                (fx+ _%phi464746%_
                                                     (##unchecked-structure-ref
                                                      _%in464775%_
                                                      '3
                                                      '#f
                                                      '#f))))
                                           (if (##fxzero? _%iphi464779%_)
                                               (let ((__tmp467296
                                                      (cons (##direct-structure-ref
                                                             (##unchecked-structure-ref
                                                              _%in464775%_
                                                              '1
                                                              '#f
                                                              '#f)
                                                             '1
                                                             gx#module-export::t
                                                             '#f)
                                                            _%r464754%_)))
                                                 (declare (not safe))
                                                 (_%lp464751%_
                                                  _%rest464774%_
                                                  __tmp467296))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%lp464751%_
                                                  _%rest464774%_
                                                  _%r464754%_))))
                                         (if (##structure-direct-instance-of?
                                              _%in464775%_
                                              'gx#import-set::t)
                                             (let ((_%xphi464782%_
                                                    (fx+ _%iphi464748%_
                                                         (##unchecked-structure-ref
                                                          _%in464775%_
                                                          '2
                                                          '#f
                                                          '#f))))
                                               (if (##fxzero? _%xphi464782%_)
                                                   (let ((__tmp467297
                                                          (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%in464775%_
                         '1
                         '#f
                         '#f)
                        _%r464754%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%lp464751%_
                                                      _%rest464774%_
                                                      __tmp467297))
                                                   (if (##fxpositive?
                                                        _%xphi464782%_)
                                                       (let ((__tmp467298
                                                              (let ((__tmp467299
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (let ()
                               (declare (not safe))
                               (_%import-set-template464425%_
                                _%in464775%_
                                _%iphi464748%_))))
                        (##fast-call foldl__0 cons _%r464754%_ __tmp467299))))
                 (declare (not safe))
                 (_%lp464751%_ _%rest464774%_ __tmp467298))
               (let ()
                 (declare (not safe))
                 (_%lp464751%_ _%rest464774%_ _%r464754%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%lp464751%_
                                                _%rest464774%_
                                                _%r464754%_))))))))
                         (if (pair? _%$%rest464755464763%_)
                             (let ((_%$%hd464760464791%_
                                    (##car _%$%rest464755464763%_))
                                   (_%$%tl464761464793%_
                                    (##cdr _%$%rest464755464763%_)))
                               (let* ((_%in464796%_ _%$%hd464760464791%_)
                                      (_%rest464798%_ _%$%tl464761464793%_))
                                 (declare (not safe))
                                 (_%$%K464759464788%_
                                  _%rest464798%_
                                  _%in464796%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%else464757464771%_))))))))
                (_%find-deps464426%_
                 (lambda (_%rest464434%_ _%deps464435%_)
                   (let* ((_%$%rest464436464444%_ _%rest464434%_)
                          (_%$%else464438464452%_ (lambda () _%deps464435%_))
                          (_%$%K464440464733%_
                           (lambda (_%rest464455%_ _%hd464456%_)
                             (if (##structure-instance-of?
                                  _%hd464456%_
                                  'gx#module-context::t)
                                 (let ((_%id464459%_
                                        (##unchecked-structure-ref
                                         _%hd464456%_
                                         '1
                                         '#f
                                         '#f))
                                       (_%imports464460%_
                                        (##unchecked-structure-ref
                                         _%hd464456%_
                                         '8
                                         '#f
                                         '#f)))
                                   (if (let* ((_%h464474%_ _%ht464422%_)
                                              (_%key464477%_ _%id464459%_)
                                              (_%key464498%_
                                               (let ((_%owner464490%_
                                                      _%h464474%_)
                                                     (_%candidate464492%_
                                                      _%key464477%_))
                                                 _%candidate464492%_)))
                                         (##fast-call
                                          __hash-get
                                          _%h464474%_
                                          _%key464498%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%find-deps464426%_
                                          _%rest464455%_
                                          _%deps464435%_))
                                       (let ((_%$e464501%_
                                              (let ()
                                                (##fast-call
                                                 gx#core-context-prelude__%
                                                 _%hd464456%_))))
                                         (if _%$e464501%_
                                             (let* ((_%pre464504%_
                                                     _%$e464501%_)
                                                    (_%xdeps464506%_
                                                     (let ((__tmp467300
                                                            (cons _%pre464504%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%imports464460%_)))
               (declare (not safe))
               (_%find-deps464426%_ __tmp467300 _%deps464435%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let* ((_%h464516%_
                                                       _%ht464422%_)
                                                      (_%key464519%_
                                                       _%id464459%_)
                                                      (_%value464522%_
                                                       _%hd464456%_)
                                                      (_%key464544%_
                                                       (let ((_%owner464536%_
                                                              _%h464516%_)
                                                             (_%candidate464538%_
                                                              _%key464519%_))
                                                         _%candidate464538%_))
                                                      (_%value464554%_
                                                       (let ((_%owner464546%_
                                                              _%h464516%_)
                                                             (_%candidate464548%_
                                                              _%value464522%_))
                                                         _%candidate464548%_)))
                                                 (##fast-call
                                                  __hash-put!
                                                  _%h464516%_
                                                  _%key464544%_
                                                  _%value464554%_))
                                               (let ((__tmp467301
                                                      (cons _%hd464456%_
                                                            _%xdeps464506%_)))
                                                 (declare (not safe))
                                                 (_%find-deps464426%_
                                                  _%rest464455%_
                                                  __tmp467301)))
                                             (let ((_%xdeps464557%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%find-deps464426%_
                                                       _%imports464460%_
                                                       _%deps464435%_))))
                                               (let* ((_%h464566%_
                                                       _%ht464422%_)
                                                      (_%key464569%_
                                                       _%id464459%_)
                                                      (_%value464572%_
                                                       _%hd464456%_)
                                                      (_%key464594%_
                                                       (let ((_%owner464586%_
                                                              _%h464566%_)
                                                             (_%candidate464588%_
                                                              _%key464569%_))
                                                         _%candidate464588%_))
                                                      (_%value464604%_
                                                       (let ((_%owner464596%_
                                                              _%h464566%_)
                                                             (_%candidate464598%_
                                                              _%value464572%_))
                                                         _%candidate464598%_)))
                                                 (##fast-call
                                                  __hash-put!
                                                  _%h464566%_
                                                  _%key464594%_
                                                  _%value464604%_))
                                               (let ((__tmp467302
                                                      (cons _%hd464456%_
                                                            _%xdeps464557%_)))
                                                 (declare (not safe))
                                                 (_%find-deps464426%_
                                                  _%rest464455%_
                                                  __tmp467302)))))))
                                 (if (##structure-instance-of?
                                      _%hd464456%_
                                      'gx#prelude-context::t)
                                     (let ((_%id464607%_
                                            (##unchecked-structure-ref
                                             _%hd464456%_
                                             '1
                                             '#f
                                             '#f)))
                                       (if (let* ((_%h464616%_ _%ht464422%_)
                                                  (_%key464619%_ _%id464607%_)
                                                  (_%key464640%_
                                                   (let ((_%owner464632%_
                                                          _%h464616%_)
                                                         (_%candidate464634%_
                                                          _%key464619%_))
                                                     _%candidate464634%_)))
                                             (##fast-call
                                              __hash-get
                                              _%h464616%_
                                              _%key464640%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%find-deps464426%_
                                              _%rest464455%_
                                              _%deps464435%_))
                                           (let ((_%xdeps464644%_
                                                  (let ((__tmp467303
                                                         (##unchecked-structure-ref
                                                          _%hd464456%_
                                                          '7
                                                          '#f
                                                          '#f)))
                                                    (declare (not safe))
                                                    (_%find-deps464426%_
                                                     __tmp467303
                                                     _%deps464435%_))))
                                             (if (let* ((_%h464653%_
                                                         _%ht464422%_)
                                                        (_%key464656%_
                                                         _%id464607%_)
                                                        (_%key464677%_
                                                         (let ((_%owner464669%_
                                                                _%h464653%_)
                                                               (_%candidate464671%_
                                                                _%key464656%_))
                                                           _%candidate464671%_)))
                                                   (##fast-call
                                                    __hash-get
                                                    _%h464653%_
                                                    _%key464677%_))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%find-deps464426%_
                                                    _%rest464455%_
                                                    _%xdeps464644%_))
                                                 (begin
                                                   (let* ((_%h464684%_
                                                           _%ht464422%_)
                                                          (_%key464687%_
                                                           _%id464607%_)
                                                          (_%value464690%_
                                                           _%hd464456%_)
                                                          (_%key464712%_
                                                           (let ((_%owner464704%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%h464684%_)
                         (_%candidate464706%_ _%key464687%_))
                     _%candidate464706%_))
                  (_%value464722%_
                   (let ((_%owner464714%_ _%h464684%_)
                         (_%candidate464716%_ _%value464690%_))
                     _%candidate464716%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      __hash-put!
                                                      _%h464684%_
                                                      _%key464712%_
                                                      _%value464722%_))
                                                   (let ((__tmp467304
                                                          (cons _%hd464456%_
                                                                _%xdeps464644%_)))
                                                     (declare (not safe))
                                                     (_%find-deps464426%_
                                                      _%rest464455%_
                                                      __tmp467304)))))))
                                     (if (##structure-direct-instance-of?
                                          _%hd464456%_
                                          'gx#module-import::t)
                                         (if (fxzero? (##unchecked-structure-ref
                                                       _%hd464456%_
                                                       '3
                                                       '#f
                                                       '#f))
                                             (let ((__tmp467305
                                                    (cons (##unchecked-structure-ref
                                                           _%hd464456%_
                                                           '1
                                                           '#f
                                                           '#f)
                                                          _%rest464455%_)))
                                               (declare (not safe))
                                               (_%find-deps464426%_
                                                __tmp467305
                                                _%deps464435%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%find-deps464426%_
                                                _%rest464455%_
                                                _%deps464435%_)))
                                         (if (##structure-direct-instance-of?
                                              _%hd464456%_
                                              'gx#module-export::t)
                                             (let ((__tmp467306
                                                    (cons (##unchecked-structure-ref
                                                           _%hd464456%_
                                                           '1
                                                           '#f
                                                           '#f)
                                                          _%rest464455%_)))
                                               (declare (not safe))
                                               (_%find-deps464426%_
                                                __tmp467306
                                                _%deps464435%_))
                                             (if (##structure-direct-instance-of?
                                                  _%hd464456%_
                                                  'gx#import-set::t)
                                                 (if (fxzero? (##unchecked-structure-ref
                                                               _%hd464456%_
                                                               '2
                                                               '#f
                                                               '#f))
                                                     (let ((__tmp467307
                                                            (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%hd464456%_
                           '1
                           '#f
                           '#f)
                          _%rest464455%_)))
               (declare (not safe))
               (_%find-deps464426%_ __tmp467307 _%deps464435%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (fxpositive?
                                                          (##unchecked-structure-ref
                                                           _%hd464456%_
                                                           '2
                                                           '#f
                                                           '#f))
                                                         (let* ((_%xdeps464729%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (_%import-set-template464425%_ _%hd464456%_ '0)))
                        (__tmp467308
                         (let ()
                           (##fast-call
                            foldl__0
                            cons
                            _%rest464455%_
                            _%xdeps464729%_))))
                   (declare (not safe))
                   (_%find-deps464426%_ __tmp467308 _%deps464435%_))
                 (let ()
                   (declare (not safe))
                   (_%find-deps464426%_ _%rest464455%_ _%deps464435%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (error '"Unexpected module import"
                                                          _%hd464456%_))))))))))
                     (if (pair? _%$%rest464436464444%_)
                         (let ((_%$%hd464441464736%_
                                (##car _%$%rest464436464444%_))
                               (_%$%tl464442464738%_
                                (##cdr _%$%rest464436464444%_)))
                           (let* ((_%hd464741%_ _%$%hd464441464736%_)
                                  (_%rest464743%_ _%$%tl464442464738%_))
                             (declare (not safe))
                             (_%$%K464440464733%_
                              _%rest464743%_
                              _%hd464741%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%else464438464452%_)))))))
        (reverse (filter gx#expander-context-id
                         (let ((__tmp467309
                                (let ((_%$e464428%_
                                       (let ()
                                         (##fast-call
                                          gx#core-context-prelude__%
                                          _%ctx464420%_))))
                                  (if _%$e464428%_
                                      (let ((_%pre464431%_ _%$e464428%_))
                                        (cons _%pre464431%_
                                              (##structure-ref
                                               _%ctx464420%_
                                               '8
                                               gx#module-context::t
                                               '#f)))
                                      (##structure-ref
                                       _%ctx464420%_
                                       '8
                                       gx#module-context::t
                                       '#f)))))
                           (declare (not safe))
                           (_%find-deps464426%_ __tmp467309 '())))))))
  (define gxc#find-static-module-file
    (lambda (_%ctx464350%_)
      (let* ((_%context-id464352%_
              (if (##structure-instance-of?
                   _%ctx464350%_
                   'gx#module-context::t)
                  (##unchecked-structure-ref _%ctx464350%_ '1 '#f '#f)
                  (string->symbol _%ctx464350%_)))
             (_%scm464354%_
              (##string-append
               (gxc#static-module-name _%context-id464352%_)
               '".scm"))
             (_%dirs464356%_ (let () (##fast-call load-path)))
             (_%dirs464362%_
              (let ((_%user-libpath464358%_ (##getenv '"GERBIL_PATH" '#f)))
                (if _%user-libpath464358%_
                    (let ((_%user-libpath464360%_
                           (path-expand '"lib" _%user-libpath464358%_)))
                      (if (member _%user-libpath464360%_ _%dirs464356%_)
                          _%dirs464356%_
                          (cons _%user-libpath464360%_ _%dirs464356%_)))
                    _%dirs464356%_)))
             (_%dirs464372%_
              (let ((_%$e464364%_
                     (let ()
                       (declare (not safe))
                       (gxc#current-compile-output-dir))))
                (if _%$e464364%_
                    (cons _%$e464364%_ _%dirs464362%_)
                    _%dirs464362%_)))
             (_%dirs464378%_
              (map (lambda (_%$%g464373464375%_)
                     (path-expand '"static" _%$%g464373464375%_))
                   _%dirs464372%_)))
        (let _%lp464381%_ ((_%rest464383%_ _%dirs464378%_))
          (let* ((_%$%rest464384464392%_ _%rest464383%_)
                 (_%$%else464386464400%_
                  (lambda ()
                    (let ((__tmp467310
                           (##structure-ref
                            _%ctx464350%_
                            '1
                            gx#expander-context::t
                            '#f)))
                      (declare (not safe))
                      (gxc#raise-compile-error
                       '"cannot find static module"
                       __tmp467310
                       _%scm464354%_))))
                 (_%$%K464388464408%_
                  (lambda (_%rest464403%_ _%dir464404%_)
                    (let ((_%path464406%_
                           (path-expand _%scm464354%_ _%dir464404%_)))
                      (if (##file-exists? _%path464406%_)
                          _%path464406%_
                          (let ()
                            (declare (not safe))
                            (_%lp464381%_ _%rest464403%_)))))))
            (if (pair? _%$%rest464384464392%_)
                (let ((_%$%hd464389464411%_ (##car _%$%rest464384464392%_))
                      (_%$%tl464390464413%_ (##cdr _%$%rest464384464392%_)))
                  (let* ((_%dir464416%_ _%$%hd464389464411%_)
                         (_%rest464418%_ _%$%tl464390464413%_))
                    (declare (not safe))
                    (_%$%K464388464408%_ _%rest464418%_ _%dir464416%_)))
                (let () (declare (not safe)) (_%$%else464386464400%_))))))))
  (define gxc#file-empty?
    (lambda (_%path464348%_)
      (zero? (##file-info-size (file-info _%path464348%_ '#t)))))
  (define gxc#compile-top-module
    (lambda (_%ctx464275%_ _%opts464276%_)
      (let ((__tmp467311
             (lambda ()
               (let ((__tmp467312
                      (lambda ()
                        (let ((__tmp467314
                               (lambda ()
                                 (let ((__tmp467315
                                        (lambda ()
                                          (let ((__tmp467317
                                                 (lambda ()
                                                   (let ((__tmp467319
                                                          (lambda ()
                                                            (let ((__tmp467321
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda ()
                             (let ((__tmp467323
                                    (lambda ()
                                      (letrec* ((_%method-modules464286%_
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
                                                                _%opts464276%_))
                                                             '#f
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (make-hash-table-eq)))
                 '#f)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '#f))
                                                (_%source-records464297%_
                                                 (begin
                                                   (let ((__tmp467324
                                                          (##structure-ref
                                                           _%ctx464275%_
                                                           '1
                                                           gx#expander-context::t
                                                           '#f)))
                                                     (declare (not safe))
                                                     (gxc#verbose
                                                      '"compile "
                                                      __tmp467324))
                                                   (let ((__tmp467325
                                                          (lambda ()
                                                            (let ((__tmp467326
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (declare (not safe))
                             (gxc#current-compile-optimize))))
                      (##fast-call
                       gxc#optimize!__%
                       _%ctx464275%_
                       __tmp467326
                       _%method-modules464286%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      with-lock
                                                      gxc#+driver-mutex+
                                                      __tmp467325)))))
                                        (gxc#collect-bindings _%ctx464275%_)
                                        (gxc#compile-runtime-code
                                         _%ctx464275%_
                                         _%method-modules464286%_)
                                        (let ((_%path464299%_
                                               (gxc#compile-output-file
                                                _%ctx464275%_
                                                '#f
                                                '".ssxi")))
                                          (let* ((_%h464307%_
                                                  gxc#compiled-ssxi-sources)
                                                 (_%key464310%_
                                                  (path-expand _%path464299%_))
                                                 (_%key464331%_
                                                  (let ((_%owner464323%_
                                                         _%h464307%_)
                                                        (_%candidate464325%_
                                                         _%key464310%_))
                                                    _%candidate464325%_)))
                                            (##fast-call
                                             __hash-remove!
                                             _%h464307%_
                                             _%key464331%_))
                                          (if (##file-exists? _%path464299%_)
                                              (##delete-file _%path464299%_)
                                              '#!void))
                                        (gxc#compile-meta-code _%ctx464275%_)
                                        (let* ((_%ctx464333%_ _%ctx464275%_)
                                               (_%records464336%_
                                                (cons 'begin
                                                      (cons (let ((__tmp467327
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##structure-ref
                            _%ctx464275%_
                            '11
                            gx#module-context::t
                            '#f)))
                      (##fast-call gxc#apply-generate-ssxi __tmp467327))
                    _%source-records464297%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%ctx464340%_ _%ctx464333%_))
                                          (gxc#__compile-ssxi-code
                                           _%ctx464340%_
                                           _%records464336%_)))))
                                   (__tmp467322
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
                                __tmp467323
                                gxc#current-compile-runtime-names
                                __tmp467322))))
                          (__tmp467320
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
                       __tmp467321
                       gxc#current-compile-keyword-entries
                       __tmp467320))))
                 (__tmp467318
                  (let () (declare (not safe)) (make-hash-table-eq))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      call-with-parameters__1
                                                      __tmp467319
                                                      gxc#current-compile-runtime-sections
                                                      __tmp467318))))
                                                (__tmp467316
                                                 (let ((__obj467176
                                                        (##structure
                                                         gxc#symbol-table::t
                                                         '#f
                                                         '#f
                                                         '#f
                                                         '#f)))
                                                   (let ()
                                                     (##fast-call
                                                      gxc#symbol-table:::init!
                                                      __obj467176))
                                                   __obj467176)))
                                            (##fast-call
                                             call-with-parameters__1
                                             __tmp467317
                                             gxc#current-compile-symbol-table
                                             __tmp467316)))))
                                   (##fast-call
                                    call-with-parameters__1
                                    __tmp467315
                                    gx#current-expander-marks
                                    '()))))
                              (__tmp467313
                               (if (let ()
                                     (declare (not safe))
                                     (gxc#current-compile-optimize))
                                   (let ()
                                     (declare (not safe))
                                     (gxc#current-compile-optimizer-info))
                                   (let ((__obj467177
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
                                        __obj467177))
                                     __obj467177))))
                          (##fast-call
                           call-with-parameters__1
                           __tmp467314
                           gxc#current-compile-optimizer-info
                           __tmp467313)))))
                 (##fast-call
                  call-with-parameters__1
                  __tmp467312
                  gx#current-expander-phi
                  '0)))))
        (##fast-call
         call-with-parameters__1
         __tmp467311
         gx#current-expander-context
         _%ctx464275%_))))
  (define gxc#collect-bindings
    (lambda (_%ctx464273%_)
      (let ((__tmp467328
             (##structure-ref _%ctx464273%_ '11 gx#module-context::t '#f)))
        (##fast-call gxc#apply-collect-bindings __tmp467328))))
  (define gxc#hybrid-hosts?
    (not (let ((__tmp467331
                (lambda (_%arg464265%_)
                  (let ((_%$e464267%_
                         (equal? _%arg464265%_ '"--disable-single-host")))
                    (if _%$e464267%_
                        _%$e464267%_
                        (let ((_%$e464270%_
                               (equal? _%arg464265%_ '"--enable-single-host")))
                          (if _%$e464270%_
                              _%$e464270%_
                              (##string-prefix?
                               '"--enable-single-host="
                               _%arg464265%_)))))))
               (__tmp467329
                (let ((__tmp467330 (configure-command-string)))
                  (##fast-call __string-split __tmp467330 '#\'))))
           (##fast-call find __tmp467331 __tmp467329))))
  (define gxc#single-entry-module?
    (lambda (_%ctx464217%_)
      (let _%lp464219%_ ((_%rest464221%_
                          (##structure-ref
                           _%ctx464217%_
                           '9
                           gx#module-context::t
                           '#f))
                         (_%entry464222%_ '#f))
        (let* ((_%$%rest464223464231%_ _%rest464221%_)
               (_%$%else464225464239%_ (lambda () '#t))
               (_%$%K464227464253%_
                (lambda (_%rest464242%_ _%out464243%_)
                  (let ((_%bind464245%_
                         (if (fxzero? (##direct-structure-ref
                                       _%out464243%_
                                       '3
                                       gx#module-export::t
                                       '#f))
                             (let ()
                               (##fast-call
                                gx#core-resolve-module-export
                                _%out464243%_))
                             '#f)))
                    (if (and (##structure-instance-of?
                              _%bind464245%_
                              'gx#module-binding::t)
                             (eq? _%ctx464217%_
                                  (##unchecked-structure-ref
                                   _%bind464245%_
                                   '8
                                   '#f
                                   '#f)))
                        (if (or (not _%entry464222%_)
                                (eq? _%entry464222%_ _%bind464245%_))
                            (let ()
                              (declare (not safe))
                              (_%lp464219%_ _%rest464242%_ _%bind464245%_))
                            '#f)
                        (let ()
                          (declare (not safe))
                          (_%lp464219%_ _%rest464242%_ _%entry464222%_)))))))
          (if (pair? _%$%rest464223464231%_)
              (let ((_%$%hd464228464256%_ (##car _%$%rest464223464231%_))
                    (_%$%tl464229464258%_ (##cdr _%$%rest464223464231%_)))
                (let* ((_%out464261%_ _%$%hd464228464256%_)
                       (_%rest464263%_ _%$%tl464229464258%_))
                  (declare (not safe))
                  (_%$%K464227464253%_ _%rest464263%_ _%out464261%_)))
              (let () (declare (not safe)) (_%$%else464225464239%_)))))))
  (define gxc#compile-runtime-code
    (lambda (_%ctx464071%_ _%method-modules464072%_)
      (letrec ((_%compile1464074%_
                (lambda (_%ctx464156%_)
                  (let* ((_%code464158%_
                          (##structure-ref
                           _%ctx464156%_
                           '11
                           gx#module-context::t
                           '#f))
                         (_%rtm464162%_
                          (let ((_%idstr464160%_
                                 (let ((__tmp467332
                                        (##structure-ref
                                         _%ctx464156%_
                                         '1
                                         gx#expander-context::t
                                         '#f)))
                                   (##fast-call
                                    gxc#module-id->path-string
                                    __tmp467332))))
                            (##string-append _%idstr464160%_ '"~0")))
                         (_%rtc?464164%_
                          (let ()
                            (##fast-call
                             gxc#apply-find-runtime-code
                             _%code464158%_))))
                    (if _%rtc?464164%_
                        (let* ((_%h464177%_
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-runtime-sections)))
                               (_%key464180%_ _%ctx464156%_)
                               (_%value464183%_ _%rtm464162%_))
                          (if (##structure-instance-of?
                               _%h464177%_
                               'Table::template::t)
                              (let* ((_%key464205%_
                                      (let ((_%owner464197%_ _%h464177%_)
                                            (_%candidate464199%_
                                             _%key464180%_))
                                        ((let* ((_%obj464202%_ _%owner464197%_)
                                                (__method467178
                                                 (let ()
                                                   (##fast-call
                                                    method-ref
                                                    _%obj464202%_
                                                    '|[:0:]#Table::check-argument-0|))))
                                           (if __method467178
                                               (let ()
                                                 (declare (not safe))
                                                 (__method467178
                                                  _%obj464202%_))
                                               (begin
                                                 (let ()
                                                   (declare (not safe))
                                                   (error '"Missing method"
                                                          _%obj464202%_
                                                          '|[:0:]#Table::check-argument-0|))
                                                 '#!void)))
                                         _%candidate464199%_)))
                                     (_%value464215%_
                                      (let ((_%owner464207%_ _%h464177%_)
                                            (_%candidate464209%_
                                             _%value464183%_))
                                        ((let* ((_%obj464212%_ _%owner464207%_)
                                                (__method467179
                                                 (let ()
                                                   (##fast-call
                                                    method-ref
                                                    _%obj464212%_
                                                    '|[:0:]#Table::check-argument-1|))))
                                           (if __method467179
                                               (let ()
                                                 (declare (not safe))
                                                 (__method467179
                                                  _%obj464212%_))
                                               (begin
                                                 (let ()
                                                   (declare (not safe))
                                                   (error '"Missing method"
                                                          _%obj464212%_
                                                          '|[:0:]#Table::check-argument-1|))
                                                 '#!void)))
                                         _%candidate464209%_))))
                                (##fast-call
                                 __hash-put!
                                 _%h464177%_
                                 _%key464205%_
                                 _%value464215%_))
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
                                   _%h464177%_))
                                '#!void)))
                        '#!void)
                    (let ((__tmp467333 (if _%rtc?464164%_ _%rtm464162%_ '#f)))
                      (declare (not safe))
                      (_%generate-runtime-code464075%_
                       _%ctx464156%_
                       _%code464158%_
                       __tmp467333)))))
               (_%generate-runtime-code464075%_
                (lambda (_%ctx464082%_ _%code464083%_ _%rtm464084%_)
                  (let* ((_%runtime-code?464086%_ (if _%rtm464084%_ '#t '#f))
                         (_%lifts464088%_ (box '()))
                         (_%runtime-code464095%_
                          (if _%runtime-code?464086%_
                              (let ((__tmp467334
                                     (lambda ()
                                       (let ((__tmp467335
                                              (lambda ()
                                                (let ((__tmp467336
                                                       (lambda ()
                                                         (let ((__tmp467338
                                                                (lambda ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ((__tmp467340
                                 (lambda ()
                                   (let ()
                                     (##fast-call
                                      gxc#apply-generate-runtime
                                      _%code464083%_))))
                                (__tmp467339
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
                             __tmp467340
                             gxc#current-compile-fixed-entries
                             __tmp467339))))
                       (__tmp467337
                        (let () (declare (not safe)) (make-hash-table-eq))))
                   (##fast-call
                    call-with-parameters__1
                    __tmp467338
                    gxc#current-compile-marks
                    __tmp467337)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   call-with-parameters__1
                                                   __tmp467336
                                                   gxc#current-compile-lift
                                                   _%lifts464088%_)))))
                                         (##fast-call
                                          call-with-parameters__1
                                          __tmp467335
                                          gx#current-expander-phi
                                          '0)))))
                                (##fast-call
                                 call-with-parameters__1
                                 __tmp467334
                                 gx#current-expander-context
                                 _%ctx464082%_))
                              '#f))
                         (_%runtime-code464097%_
                          (if _%runtime-code?464086%_
                              (if (null? (unbox _%lifts464088%_))
                                  _%runtime-code464095%_
                                  (cons 'begin
                                        (##append
                                         (reverse (unbox _%lifts464088%_))
                                         (cons _%runtime-code464095%_ '()))))
                              '#f))
                         (_%loader-code464100%_
                          (let ((__tmp467341
                                 (lambda ()
                                   (let ()
                                     (##fast-call
                                      gxc#apply-generate-loader
                                      _%code464083%_)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp467341
                             gx#current-expander-context
                             _%ctx464082%_)))
                         (_%loader-code464102%_
                          (cons 'begin
                                (cons _%loader-code464100%_
                                      (cons (if _%runtime-code?464086%_
                                                (cons 'load-module
                                                      (cons _%rtm464084%_ '()))
                                                '(begin))
                                            '()))))
                         (_%scm0464104%_
                          (gxc#compile-output-file _%ctx464082%_ '0 '".scm"))
                         (_%scmrt464106%_
                          (gxc#compile-output-file _%ctx464082%_ '#f '".scm"))
                         (_%scms464108%_
                          (gxc#compile-static-output-file _%ctx464082%_)))
                    (if _%runtime-code?464086%_
                        (gxc#compile-scm-file__0
                         _%scm0464104%_
                         (if (and _%method-modules464072%_
                                  (if (let* ((_%h464129%_
                                              _%method-modules464072%_)
                                             (_%key464132%_ _%ctx464082%_))
                                        (if (##structure-instance-of?
                                             _%h464129%_
                                             'Table::template::t)
                                            (let ((_%key464153%_
                                                   (let ((_%owner464145%_
                                                          _%h464129%_)
                                                         (_%candidate464147%_
                                                          _%key464132%_))
                                                     ((let* ((_%obj464150%_
                                                              _%owner464145%_)
                                                             (__method467180
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         method-ref
                         _%obj464150%_
                         '|[:0:]#Table::check-argument-0|))))
                (if __method467180
                    (let ()
                      (declare (not safe))
                      (__method467180 _%obj464150%_))
                    (begin
                      (let ()
                        (declare (not safe))
                        (error '"Missing method"
                               _%obj464150%_
                               '|[:0:]#Table::check-argument-0|))
                      '#!void)))
              _%candidate464147%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (##fast-call
                                               __hash-get
                                               _%h464129%_
                                               _%key464153%_))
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
                                                 _%h464129%_))
                                              '#!void)))
                                      '#f
                                      (gxc#single-entry-module?
                                       _%ctx464082%_)))
                             (cons 'begin
                                   (cons '(##meta-info
                                           cc-options
                                           "-D___SINGLE_HOST -D___SINGLE_HOST_LIMIT=4096")
                                         (cons _%runtime-code464097%_ '())))
                             _%runtime-code464097%_))
                        '#!void)
                    (let ((__tmp467342
                           (lambda ()
                             (gxc#compile-scm-file__0
                              _%scmrt464106%_
                              _%loader-code464102%_))))
                      (##fast-call
                       call-with-parameters__1
                       __tmp467342
                       gxc#current-compile-gsc-options
                       '#f))
                    (if (##file-exists? _%scms464108%_)
                        (##delete-file _%scms464108%_)
                        '#!void)
                    (if _%runtime-code?464086%_
                        (##copy-file _%scm0464104%_ _%scms464108%_)
                        (##call-with-output-file _%scms464108%_ void))
                    (gxc#collect-compile-output! _%scms464108%_)))))
        (let ((_%all-modules464077%_
               (cons _%ctx464071%_ (gxc#lift-nested-modules _%ctx464071%_))))
          (for-each
           (lambda (_%ctx464079%_)
             (let ((__tmp467343
                    (lambda ()
                      (let ()
                        (declare (not safe))
                        (_%compile1464074%_ _%ctx464079%_)))))
               (##fast-call
                call-with-parameters__1
                __tmp467343
                gxc#current-compile-decls
                '())))
           _%all-modules464077%_)))))
  (define gxc#compile-meta-code
    (lambda (_%ctx463931%_)
      (letrec ((_%compile-ssi463933%_
                (lambda (_%code464000%_)
                  (let* ((_%path464002%_
                          (gxc#compile-output-file _%ctx463931%_ '#f '".ssi"))
                         (_%prelude464014%_
                          (let* ((_%super464004%_
                                  (##structure-ref
                                   _%ctx463931%_
                                   '3
                                   gx#phi-context::t
                                   '#f))
                                 (_%$e464006%_
                                  (##structure-ref
                                   _%super464004%_
                                   '1
                                   gx#expander-context::t
                                   '#f)))
                            (if _%$e464006%_
                                (let ()
                                  (declare (not safe))
                                  (make-symbol__1 '":" _%$e464006%_))
                                ':<root>)))
                         (_%ns464016%_
                          (##structure-ref
                           _%ctx463931%_
                           '6
                           gx#module-context::t
                           '#f))
                         (_%idstr464018%_
                          (symbol->string
                           (##structure-ref
                            _%ctx463931%_
                            '1
                            gx#expander-context::t
                            '#f)))
                         (_%pkg464026%_
                          (let ((_%$e464020%_
                                 (let ()
                                   (##fast-call
                                    string-rindex__0
                                    _%idstr464018%_
                                    '#\/))))
                            (if _%$e464020%_
                                (let ((_%x464023%_ _%$e464020%_))
                                  (##string->symbol
                                   (substring _%idstr464018%_ '0 _%x464023%_)))
                                '#f)))
                         (_%rt464067%_
                          (let* ((_%h464041%_
                                  (let ()
                                    (declare (not safe))
                                    (gxc#current-compile-runtime-sections)))
                                 (_%key464044%_ _%ctx463931%_))
                            (if (##structure-instance-of?
                                 _%h464041%_
                                 'Table::template::t)
                                (let ((_%key464065%_
                                       (let ((_%owner464057%_ _%h464041%_)
                                             (_%candidate464059%_
                                              _%key464044%_))
                                         ((let* ((_%obj464062%_
                                                  _%owner464057%_)
                                                 (__method467181
                                                  (let ()
                                                    (##fast-call
                                                     method-ref
                                                     _%obj464062%_
                                                     '|[:0:]#Table::check-argument-0|))))
                                            (if __method467181
                                                (let ()
                                                  (declare (not safe))
                                                  (__method467181
                                                   _%obj464062%_))
                                                (begin
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"Missing method"
                                                           _%obj464062%_
                                                           '|[:0:]#Table::check-argument-0|))
                                                  '#!void)))
                                          _%candidate464059%_))))
                                  (##fast-call
                                   __hash-get
                                   _%h464041%_
                                   _%key464065%_))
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
                                     _%h464041%_))
                                  '#!void)))))
                    (let ()
                      (declare (not safe))
                      (gxc#verbose '"compile " _%path464002%_))
                    (gxc#with-output-to-scheme-file
                     _%path464002%_
                     (lambda ()
                       (let ()
                         (declare (not safe))
                         (displayln '"prelude:" '" " _%prelude464014%_))
                       (if _%pkg464026%_
                           (let ()
                             (declare (not safe))
                             (displayln '"package:" '" " _%pkg464026%_))
                           '#!void)
                       (let ()
                         (declare (not safe))
                         (displayln '"namespace:" '" " _%ns464016%_))
                       (newline)
                       (pretty-print _%code464000%_)
                       (if _%rt464067%_
                           (pretty-print
                            (cons '%#call
                                  (cons (cons '%#ref (cons 'load-module '()))
                                        (cons (cons '%#quote
                                                    (cons _%rt464067%_ '()))
                                              '()))))
                           '#!void))))))
               (_%compile-phi463934%_
                (lambda (_%part463939%_)
                  (let* ((_%$%part463940463953%_ _%part463939%_)
                         (_%$%E463942463957%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%part463940463953%_
                                     '([phi-ctx phi n code])))
                            '#!void))
                         (_%$%K463943463969%_
                          (lambda (_%code463960%_
                                   _%n463961%_
                                   _%phi463962%_
                                   _%phi-ctx463963%_)
                            (let ((_%code463967%_
                                   (let ((__tmp467344
                                          (lambda ()
                                            (let ((__tmp467345
                                                   (lambda ()
                                                     (let ()
                                                       (##fast-call
                                                        gxc#generate-runtime-phi
                                                        _%code463960%_)))))
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp467345
                                               gx#current-expander-phi
                                               _%phi463962%_)))))
                                     (##fast-call
                                      call-with-parameters__1
                                      __tmp467344
                                      gx#current-expander-context
                                      _%phi-ctx463963%_))))
                              (gxc#compile-scm-file__%
                               (gxc#compile-output-file
                                (if (string? _%n463961%_)
                                    _%phi-ctx463963%_
                                    _%ctx463931%_)
                                _%n463961%_
                                '".scm")
                               _%code463967%_
                               '#t)))))
                    (if (pair? _%$%part463940463953%_)
                        (let ((_%$%hd463944463972%_
                               (##car _%$%part463940463953%_))
                              (_%$%tl463945463974%_
                               (##cdr _%$%part463940463953%_)))
                          (let ((_%phi-ctx463977%_ _%$%hd463944463972%_))
                            (if (pair? _%$%tl463945463974%_)
                                (let ((_%$%hd463946463979%_
                                       (##car _%$%tl463945463974%_))
                                      (_%$%tl463947463981%_
                                       (##cdr _%$%tl463945463974%_)))
                                  (let ((_%phi463984%_ _%$%hd463946463979%_))
                                    (if (pair? _%$%tl463947463981%_)
                                        (let ((_%$%hd463948463986%_
                                               (##car _%$%tl463947463981%_))
                                              (_%$%tl463949463988%_
                                               (##cdr _%$%tl463947463981%_)))
                                          (let ((_%n463991%_
                                                 _%$%hd463948463986%_))
                                            (if (pair? _%$%tl463949463988%_)
                                                (let ((_%$%hd463950463993%_
                                                       (##car _%$%tl463949463988%_))
                                                      (_%$%tl463951463995%_
                                                       (##cdr _%$%tl463949463988%_)))
                                                  (let ((_%code463998%_
                                                         _%$%hd463950463993%_))
                                                    (if (null? _%$%tl463951463995%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%K463943463969%_
                                                           _%code463998%_
                                                           _%n463991%_
                                                           _%phi463984%_
                                                           _%phi-ctx463977%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%E463942463957%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%E463942463957%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E463942463957%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%E463942463957%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%E463942463957%_)))))))
        (let ((_g467346_ (gxc#generate-meta-code _%ctx463931%_)))
          (begin
            #!void
            (let ((_%ssi-code463936%_ (##values-ref _g467346_ 0))
                  (_%phi-code463937%_ (##values-ref _g467346_ 1)))
              (begin
                (let ()
                  (declare (not safe))
                  (_%compile-ssi463933%_ _%ssi-code463936%_))
                (for-each _%compile-phi463934%_ _%phi-code463937%_))))))))
  (define gxc#__compile-ssxi-code
    (lambda (_%ctx463829%_ _%records463830%_)
      (let* ((_%ctx463839%_ _%ctx463829%_)
             (_%path463851%_
              (gxc#compile-output-file _%ctx463839%_ '#f '".ssxi"))
             (_%tmp463853%_
              (##string-append
               _%path463851%_
               '"."
               (number->string (##current-time-point)))))
        (let () (declare (not safe)) (gxc#verbose '"compile " _%path463851%_))
        (let ((__tmp467348
               (lambda ()
                 (##call-with-output-file
                  (cons 'path: (cons _%tmp463853%_ gxc#scheme-file-settings))
                  (lambda (_%port463857%_)
                    (let* ((_%id463867%_
                            (##unchecked-structure-ref
                             _%ctx463839%_
                             '1
                             '#f
                             '#f))
                           (_%records463870%_ _%records463830%_)
                           (_%port463873%_ _%port463857%_)
                           (_%id463877%_ _%id463867%_))
                      (##fast-call
                       gxc#__write-ssxi
                       _%id463877%_
                       _%records463870%_
                       _%port463873%_))))
                 (##rename-file _%tmp463853%_ _%path463851%_ '#t)
                 (let* ((_%h463890%_ gxc#compiled-ssxi-sources)
                        (_%key463893%_ (path-expand _%path463851%_))
                        (_%value463896%_ _%ctx463839%_)
                        (_%key463918%_
                         (let ((_%owner463910%_ _%h463890%_)
                               (_%candidate463912%_ _%key463893%_))
                           _%candidate463912%_))
                        (_%value463928%_
                         (let ((_%owner463920%_ _%h463890%_)
                               (_%candidate463922%_ _%value463896%_))
                           _%candidate463922%_)))
                   (##fast-call
                    __hash-put!
                    _%h463890%_
                    _%key463918%_
                    _%value463928%_))
                 (gxc#collect-compile-output! _%path463851%_)))
              (__tmp467347
               (lambda ()
                 (if (##file-exists? _%tmp463853%_)
                     (##delete-file _%tmp463853%_)
                     '#!void))))
          (##fast-call with-unwind-protect __tmp467348 __tmp467347)))))
  (define gxc#compile-ssxi-code
    (lambda (_%ctx463807%_ _%records463808%_)
      (let ((_%ctx463817%_ _%ctx463807%_))
        (gxc#__compile-ssxi-code _%ctx463817%_ _%records463808%_))))
  (define gxc#generate-meta-code
    (lambda (_%ctx463774%_)
      (let* ((_%state463776%_
              (let ((__obj467182
                     (##structure gxc#meta-state::t '#f '#f '#f '#f)))
                (let ()
                  (##fast-call
                   gxc#meta-state:::init!
                   __obj467182
                   _%ctx463774%_))
                __obj467182))
             (_%ssi-code463804%_
              (let* ((_%state463780%_ _%state463776%_)
                     (_%generate463784%_
                      (lambda ()
                        (let ((__tmp467349
                               (##structure-ref
                                _%ctx463774%_
                                '11
                                gx#module-context::t
                                '#f)))
                          (##fast-call
                           gxc#apply-generate-meta__%
                           '#f
                           _%state463776%_
                           __tmp467349))))
                     (_%state463791%_
                      (let ((_%val463788%_ _%state463780%_)) _%val463788%_))
                     (_%generate463800%_
                      (let ((_%val463797%_ _%generate463784%_))
                        _%val463797%_)))
                (##fast-call
                 gxc#__generate-meta-type-section
                 _%state463791%_
                 _%generate463800%_))))
        (values _%ssi-code463804%_
                (let () (##fast-call gxc#meta-state-end! _%state463776%_))))))
  (define gxc#lift-nested-modules
    (lambda (_%ctx463770%_)
      (let ((_%modules463772%_ (box '())))
        (let ((__tmp467350
               (##structure-ref _%ctx463770%_ '11 gx#module-context::t '#f)))
          (##fast-call
           gxc#apply-lift-modules__%
           '#f
           _%modules463772%_
           __tmp467350))
        (reverse (unbox _%modules463772%_)))))
  (define gxc#compile-scm-file__%
    (lambda (_%path463739%_ _%code463740%_ _%phi?463741%_)
      (let () (declare (not safe)) (gxc#verbose '"compile " _%path463739%_))
      (gxc#with-output-to-scheme-file
       _%path463739%_
       (lambda ()
         (pretty-print
          (cons 'declare
                (cons '(block)
                      (cons '(standard-bindings)
                            (cons '(extended-bindings)
                                  (if _%phi?463741%_
                                      '((inlining-limit 200))
                                      '()))))))
         (pretty-print _%code463740%_)))
      (if (or (let ()
                (declare (not safe))
                (gxc#current-compile-native-job-collector))
              (let () (declare (not safe)) (gxc#current-compile-invoke-gsc)))
          (let* ((_%job463747%_
                  (gxc#make-native-compile-job _%path463739%_ _%phi?463741%_))
                 (_%$e463749%_
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-native-job-collector))))
            (if _%$e463749%_
                (_%$e463749%_ _%job463747%_)
                (if (let ()
                      (declare (not safe))
                      (gxc#current-compile-parallel))
                    (gxc#queue-native-compile-job! _%job463747%_)
                    (gxc#execute-native-compile-job!__0 _%job463747%_))))
          '#!void)))
  (define gxc#compile-scm-file__0
    (lambda (_%path463761%_ _%code463762%_)
      (let ((_%phi?463764%_ '#f))
        (gxc#compile-scm-file__%
         _%path463761%_
         _%code463762%_
         _%phi?463764%_))))
  (define gxc#compile-scm-file
    (lambda (_g467351_ _g467352_ #!optional (_g467353_ '#!missing-argument))
      (cond ((##eq? _g467353_ '#!missing-argument)
             (gxc#compile-scm-file__0 _g467351_ _g467352_))
            (else (gxc#compile-scm-file__% _g467351_ _g467352_ _g467353_)))))
  (define gxc#gsc-link-options__%
    (lambda (_%phi?463640%_)
      (let _%lp463642%_ ((_%rest463644%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-compile-gsc-options)))
                         (_%opts463645%_ '()))
        (let* ((_%$%rest463646463666%_ _%rest463644%_)
               (_%$%else463650463674%_
                (lambda ()
                  (if (let () (declare (not safe)) (gxc#current-compile-debug))
                      (cons '"-debug-source"
                            (cons '"-track-scheme" (reverse _%opts463645%_)))
                      (reverse _%opts463645%_)))))
          (let ((_%$%K463660463717%_
                 (lambda (_%rest463715%_)
                   (let ()
                     (declare (not safe))
                     (_%lp463642%_ _%rest463715%_ _%opts463645%_))))
                (_%$%K463655463699%_
                 (lambda (_%rest463697%_)
                   (let ()
                     (declare (not safe))
                     (_%lp463642%_ _%rest463697%_ _%opts463645%_))))
                (_%$%K463652463681%_
                 (lambda (_%rest463678%_ _%opt463679%_)
                   (let ((__tmp467354 (cons _%opt463679%_ _%opts463645%_)))
                     (declare (not safe))
                     (_%lp463642%_ _%rest463678%_ __tmp467354)))))
            (if (pair? _%$%rest463646463666%_)
                (let ((_%$%tl463662463722%_ (##cdr _%$%rest463646463666%_))
                      (_%$%hd463661463720%_ (##car _%$%rest463646463666%_)))
                  (if (equal? _%$%hd463661463720%_ '"-cc-options")
                      (if (pair? _%$%tl463662463722%_)
                          (let* ((_%$%tl463664463725%_
                                  (##cdr _%$%tl463662463722%_))
                                 (_%rest463728%_ _%$%tl463664463725%_))
                            (declare (not safe))
                            (_%$%K463660463717%_ _%rest463728%_))
                          (let ((_%opt463689%_ _%$%hd463661463720%_)
                                (_%rest463691%_ _%$%tl463662463722%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K463652463681%_
                               _%rest463691%_
                               _%opt463689%_))))
                      (if (equal? _%$%hd463661463720%_ '"-ld-options")
                          (if (pair? _%$%tl463662463722%_)
                              (let* ((_%$%tl463659463707%_
                                      (##cdr _%$%tl463662463722%_))
                                     (_%rest463710%_ _%$%tl463659463707%_))
                                (declare (not safe))
                                (_%$%K463655463699%_ _%rest463710%_))
                              (let ((_%opt463689%_ _%$%hd463661463720%_)
                                    (_%rest463691%_ _%$%tl463662463722%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K463652463681%_
                                   _%rest463691%_
                                   _%opt463689%_))))
                          (let ((_%opt463689%_ _%$%hd463661463720%_)
                                (_%rest463691%_ _%$%tl463662463722%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K463652463681%_
                               _%rest463691%_
                               _%opt463689%_))))))
                (let () (declare (not safe)) (_%$%else463650463674%_))))))))
  (define gxc#gsc-link-options__0
    (lambda ()
      (let ((_%phi?463734%_ '#f)) (gxc#gsc-link-options__% _%phi?463734%_))))
  (define gxc#gsc-link-options
    (lambda (#!optional (_g467355_ '#!missing-argument))
      (cond ((##eq? _g467355_ '#!missing-argument) (gxc#gsc-link-options__0))
            (else (gxc#gsc-link-options__% _g467355_)))))
  (define gxc#gsc-cc-options__%__%
    (lambda (_%@@keywords463490%_ _%$%static?463486463491%_ _%phi?463492%_)
      (let ((_%static?463494%_
             (if (eq? _%$%static?463486463491%_ absent-value)
                 '#f
                 _%$%static?463486463491%_)))
        (if _%phi?463492%_
            (if (let () (declare (not safe)) (gxc#current-compile-debug))
                (cons '"-cc-options" (cons '"-g" '()))
                '())
            (let _%lp463496%_ ((_%rest463498%_
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-gsc-options)))
                               (_%opts463499%_ '()))
              (let* ((_%$%rest463500463526%_ _%rest463498%_)
                     (_%$%else463505463534%_
                      (lambda ()
                        (if (let ()
                              (declare (not safe))
                              (gxc#current-compile-debug))
                            (cons '"-cc-options"
                                  (cons '"-g" (reverse! _%opts463499%_)))
                            (reverse! _%opts463499%_)))))
                (let ((_%$%K463520463597%_
                       (lambda (_%rest463594%_ _%opt463595%_)
                         (if _%static?463494%_
                             (let ((__tmp467356
                                    (cons _%opt463595%_
                                          (cons '"-cc-options"
                                                _%opts463499%_))))
                               (declare (not safe))
                               (_%lp463496%_ _%rest463594%_ __tmp467356))
                             (let ()
                               (declare (not safe))
                               (_%lp463496%_ _%rest463594%_ _%opts463499%_)))))
                      (_%$%K463515463574%_
                       (lambda (_%rest463571%_ _%opt463572%_)
                         (let ((__tmp467357
                                (cons _%opt463572%_
                                      (cons '"-cc-options" _%opts463499%_))))
                           (declare (not safe))
                           (_%lp463496%_ _%rest463571%_ __tmp467357))))
                      (_%$%K463510463554%_
                       (lambda (_%rest463552%_)
                         (let ()
                           (declare (not safe))
                           (_%lp463496%_ _%rest463552%_ _%opts463499%_))))
                      (_%$%K463507463540%_
                       (lambda (_%rest463538%_)
                         (let ()
                           (declare (not safe))
                           (_%lp463496%_ _%rest463538%_ _%opts463499%_)))))
                  (if (pair? _%$%rest463500463526%_)
                      (let ((_%$%tl463522463602%_
                             (##cdr _%$%rest463500463526%_))
                            (_%$%hd463521463600%_
                             (##car _%$%rest463500463526%_)))
                        (if (equal? _%$%hd463521463600%_ '"-cc-options")
                            (if (pair? _%$%tl463522463602%_)
                                (let ((_%$%tl463524463607%_
                                       (##cdr _%$%tl463522463602%_))
                                      (_%$%hd463523463605%_
                                       (##car _%$%tl463522463602%_)))
                                  (if (equal? _%$%hd463523463605%_ '"-Bstatic")
                                      (let ((_%opt463610%_
                                             _%$%hd463523463605%_)
                                            (_%rest463612%_
                                             _%$%tl463524463607%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K463520463597%_
                                           _%rest463612%_
                                           _%opt463610%_)))
                                      (let ((_%opt463587%_
                                             _%$%hd463523463605%_)
                                            (_%rest463589%_
                                             _%$%tl463524463607%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K463515463574%_
                                           _%rest463589%_
                                           _%opt463587%_)))))
                                (let ((_%rest463546%_ _%$%tl463522463602%_))
                                  (declare (not safe))
                                  (_%$%K463507463540%_ _%rest463546%_)))
                            (if (equal? _%$%hd463521463600%_ '"-ld-options")
                                (if (pair? _%$%tl463522463602%_)
                                    (let* ((_%$%tl463514463562%_
                                            (##cdr _%$%tl463522463602%_))
                                           (_%rest463565%_
                                            _%$%tl463514463562%_))
                                      (declare (not safe))
                                      (_%$%K463510463554%_ _%rest463565%_))
                                    (let ((_%rest463546%_
                                           _%$%tl463522463602%_))
                                      (declare (not safe))
                                      (_%$%K463507463540%_ _%rest463546%_)))
                                (let ((_%rest463546%_ _%$%tl463522463602%_))
                                  (declare (not safe))
                                  (_%$%K463507463540%_ _%rest463546%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%else463505463534%_))))))))))
  (define gxc#gsc-cc-options__%__0
    (lambda (_%@@keywords463617%_ _%$%static?463486463618%_)
      (let ((_%phi?463620%_ '#f))
        (gxc#gsc-cc-options__%__%
         _%@@keywords463617%_
         _%$%static?463486463618%_
         _%phi?463620%_))))
  (define gxc#gsc-cc-options__%
    (lambda (_g467358_ _g467359_ #!optional (_g467360_ '#!missing-argument))
      (cond ((##eq? _g467360_ '#!missing-argument)
             (gxc#gsc-cc-options__%__0 _g467358_ _g467359_))
            (else (gxc#gsc-cc-options__%__% _g467358_ _g467359_ _g467360_)))))
  (define gxc#gsc-cc-options__@
    (letrec ((_g467362_
              (lambda (_g467363_
                       #!optional
                       (_g467365_ '#!missing-argument)
                       #!rest
                       _g467364_)
                (if (##vector? _g467363_)
                    (let _g467366_ ((_g467368_ _g467365_) (_g467369_ #f))
                      (cond ((##not (##pair? _g467368_))
                             (##apply gxc#gsc-cc-options__%
                                      #f
                                      absent-value
                                      _g467365_))
                            ((##keyword? (##car _g467368_))
                             (let _g467367_ ((_g467368_ _g467368_)
                                             (_g467361_ absent-value))
                               (if (##pair? _g467368_)
                                   (let ((_g467370_ (##car _g467368_))
                                         (_g467371_ (##cdr _g467368_)))
                                     (cond ((##not (##pair? _g467371_))
                                            (##apply keyword-dispatch
                                                     _g467363_
                                                     _g467362_
                                                     _g467365_))
                                           ((and (##eq? _g467370_ 'static:)
                                                 (##eq? _g467361_
                                                        absent-value))
                                            (_g467367_
                                             (##cdr _g467371_)
                                             (##car _g467371_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g467363_
                                                     _g467362_
                                                     _g467365_))))
                                   (if _g467369_
                                       (begin
                                         (##set-cdr! _g467369_ '())
                                         (##apply gxc#gsc-cc-options__%
                                                  #f
                                                  _g467361_
                                                  _g467365_))
                                       (gxc#gsc-cc-options__% #f _g467361_)))))
                            ((or (##eq? (##car _g467368_) '#!key)
                                 (##eq? (##car _g467368_) '#!rest))
                             (##apply keyword-dispatch
                                      _g467363_
                                      _g467362_
                                      _g467365_))
                            (else (_g467366_ (##cdr _g467368_) _g467368_))))
                    (##apply gxc#gsc-cc-options__%
                             _g467363_
                             (symbolic-table-ref
                              _g467363_
                              'static:
                              absent-value)
                             (if (##eq? _g467365_ '#!missing-argument)
                                 _g467364_
                                 (##cons _g467365_ _g467364_)))))))
      _g467362_))
  (define gxc#gsc-cc-options
    (lambda _%$%args463487463636%_
      (gxc#gsc-cc-options__@ '#(static:) _%$%args463487463636%_)))
  (define gxc#gsc-ld-options__%__%
    (lambda (_%@@keywords463336%_ _%$%static?463332463337%_ _%phi?463338%_)
      (let ((_%static?463340%_
             (if (eq? _%$%static?463332463337%_ absent-value)
                 '#f
                 _%$%static?463332463337%_)))
        (if _%phi?463338%_
            '()
            (let _%lp463342%_ ((_%rest463344%_
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-gsc-options)))
                               (_%opts463345%_ '()))
              (let* ((_%$%rest463346463372%_ _%rest463344%_)
                     (_%$%else463351463380%_
                      (lambda () (reverse! _%opts463345%_))))
                (let ((_%$%K463366463443%_
                       (lambda (_%rest463440%_ _%opt463441%_)
                         (if _%static?463340%_
                             (let ((__tmp467372
                                    (cons _%opt463441%_
                                          (cons '"-ld-options"
                                                _%opts463345%_))))
                               (declare (not safe))
                               (_%lp463342%_ _%rest463440%_ __tmp467372))
                             (let ()
                               (declare (not safe))
                               (_%lp463342%_ _%rest463440%_ _%opts463345%_)))))
                      (_%$%K463361463420%_
                       (lambda (_%rest463417%_ _%opt463418%_)
                         (let ((__tmp467373
                                (cons _%opt463418%_
                                      (cons '"-ld-options" _%opts463345%_))))
                           (declare (not safe))
                           (_%lp463342%_ _%rest463417%_ __tmp467373))))
                      (_%$%K463356463400%_
                       (lambda (_%rest463398%_)
                         (let ()
                           (declare (not safe))
                           (_%lp463342%_ _%rest463398%_ _%opts463345%_))))
                      (_%$%K463353463386%_
                       (lambda (_%rest463384%_)
                         (let ()
                           (declare (not safe))
                           (_%lp463342%_ _%rest463384%_ _%opts463345%_)))))
                  (if (pair? _%$%rest463346463372%_)
                      (let ((_%$%tl463368463448%_
                             (##cdr _%$%rest463346463372%_))
                            (_%$%hd463367463446%_
                             (##car _%$%rest463346463372%_)))
                        (if (equal? _%$%hd463367463446%_ '"-ld-options")
                            (if (pair? _%$%tl463368463448%_)
                                (let ((_%$%tl463370463453%_
                                       (##cdr _%$%tl463368463448%_))
                                      (_%$%hd463369463451%_
                                       (##car _%$%tl463368463448%_)))
                                  (if (equal? _%$%hd463369463451%_ '"-static")
                                      (let ((_%opt463456%_
                                             _%$%hd463369463451%_)
                                            (_%rest463458%_
                                             _%$%tl463370463453%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K463366463443%_
                                           _%rest463458%_
                                           _%opt463456%_)))
                                      (let ((_%opt463433%_
                                             _%$%hd463369463451%_)
                                            (_%rest463435%_
                                             _%$%tl463370463453%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K463361463420%_
                                           _%rest463435%_
                                           _%opt463433%_)))))
                                (let ((_%rest463392%_ _%$%tl463368463448%_))
                                  (declare (not safe))
                                  (_%$%K463353463386%_ _%rest463392%_)))
                            (if (equal? _%$%hd463367463446%_ '"-cc-options")
                                (if (pair? _%$%tl463368463448%_)
                                    (let* ((_%$%tl463360463408%_
                                            (##cdr _%$%tl463368463448%_))
                                           (_%rest463411%_
                                            _%$%tl463360463408%_))
                                      (declare (not safe))
                                      (_%$%K463356463400%_ _%rest463411%_))
                                    (let ((_%rest463392%_
                                           _%$%tl463368463448%_))
                                      (declare (not safe))
                                      (_%$%K463353463386%_ _%rest463392%_)))
                                (let ((_%rest463392%_ _%$%tl463368463448%_))
                                  (declare (not safe))
                                  (_%$%K463353463386%_ _%rest463392%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%else463351463380%_))))))))))
  (define gxc#gsc-ld-options__%__0
    (lambda (_%@@keywords463463%_ _%$%static?463332463464%_)
      (let ((_%phi?463466%_ '#f))
        (gxc#gsc-ld-options__%__%
         _%@@keywords463463%_
         _%$%static?463332463464%_
         _%phi?463466%_))))
  (define gxc#gsc-ld-options__%
    (lambda (_g467374_ _g467375_ #!optional (_g467376_ '#!missing-argument))
      (cond ((##eq? _g467376_ '#!missing-argument)
             (gxc#gsc-ld-options__%__0 _g467374_ _g467375_))
            (else (gxc#gsc-ld-options__%__% _g467374_ _g467375_ _g467376_)))))
  (define gxc#gsc-ld-options__@
    (letrec ((_g467378_
              (lambda (_g467379_
                       #!optional
                       (_g467381_ '#!missing-argument)
                       #!rest
                       _g467380_)
                (if (##vector? _g467379_)
                    (let _g467382_ ((_g467384_ _g467381_) (_g467385_ #f))
                      (cond ((##not (##pair? _g467384_))
                             (##apply gxc#gsc-ld-options__%
                                      #f
                                      absent-value
                                      _g467381_))
                            ((##keyword? (##car _g467384_))
                             (let _g467383_ ((_g467384_ _g467384_)
                                             (_g467377_ absent-value))
                               (if (##pair? _g467384_)
                                   (let ((_g467386_ (##car _g467384_))
                                         (_g467387_ (##cdr _g467384_)))
                                     (cond ((##not (##pair? _g467387_))
                                            (##apply keyword-dispatch
                                                     _g467379_
                                                     _g467378_
                                                     _g467381_))
                                           ((and (##eq? _g467386_ 'static:)
                                                 (##eq? _g467377_
                                                        absent-value))
                                            (_g467383_
                                             (##cdr _g467387_)
                                             (##car _g467387_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g467379_
                                                     _g467378_
                                                     _g467381_))))
                                   (if _g467385_
                                       (begin
                                         (##set-cdr! _g467385_ '())
                                         (##apply gxc#gsc-ld-options__%
                                                  #f
                                                  _g467377_
                                                  _g467381_))
                                       (gxc#gsc-ld-options__% #f _g467377_)))))
                            ((or (##eq? (##car _g467384_) '#!key)
                                 (##eq? (##car _g467384_) '#!rest))
                             (##apply keyword-dispatch
                                      _g467379_
                                      _g467378_
                                      _g467381_))
                            (else (_g467382_ (##cdr _g467384_) _g467384_))))
                    (##apply gxc#gsc-ld-options__%
                             _g467379_
                             (symbolic-table-ref
                              _g467379_
                              'static:
                              absent-value)
                             (if (##eq? _g467381_ '#!missing-argument)
                                 _g467380_
                                 (##cons _g467381_ _g467380_)))))))
      _g467378_))
  (define gxc#gsc-ld-options
    (lambda _%$%args463333463482%_
      (gxc#gsc-ld-options__@ '#(static:) _%$%args463333463482%_)))
  (define gxc#gsc-static-include-options
    (lambda (_%staticdir463327%_)
      (let ((_%user-staticdir463329%_
             (path-expand
              (path-expand '"lib/static" (let () (##fast-call gerbil-path))))))
        (cons '"-cc-options"
              (cons (string-append
                     '"-I "
                     _%staticdir463327%_
                     '" -I "
                     _%user-staticdir463329%_)
                    '())))))
  (define gxc#gcc-ld-options
    (lambda ()
      (let _%lp463239%_ ((_%rest463241%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-compile-gsc-options)))
                         (_%opts463242%_ '()))
        (let* ((_%$%rest463243463263%_ _%rest463241%_)
               (_%$%else463247463271%_ (lambda () _%opts463242%_)))
          (let ((_%$%K463257463314%_
                 (lambda (_%rest463312%_)
                   (let ()
                     (declare (not safe))
                     (_%lp463239%_ _%rest463312%_ _%opts463242%_))))
                (_%$%K463252463292%_
                 (lambda (_%rest463289%_ _%opt463290%_)
                   (let ((__tmp467388
                          (append _%opts463242%_
                                  (filter gxc#not-string-empty?
                                          (let ()
                                            (##fast-call
                                             string-split
                                             _%opt463290%_
                                             '#\space))))))
                     (declare (not safe))
                     (_%lp463239%_ _%rest463289%_ __tmp467388))))
                (_%$%K463249463277%_
                 (lambda (_%rest463275%_)
                   (let ()
                     (declare (not safe))
                     (_%lp463239%_ _%rest463275%_ _%opts463242%_)))))
            (if (pair? _%$%rest463243463263%_)
                (let ((_%$%tl463259463319%_ (##cdr _%$%rest463243463263%_))
                      (_%$%hd463258463317%_ (##car _%$%rest463243463263%_)))
                  (if (equal? _%$%hd463258463317%_ '"-cc-options")
                      (if (pair? _%$%tl463259463319%_)
                          (let* ((_%$%tl463261463322%_
                                  (##cdr _%$%tl463259463319%_))
                                 (_%rest463325%_ _%$%tl463261463322%_))
                            (declare (not safe))
                            (_%$%K463257463314%_ _%rest463325%_))
                          (let ((_%rest463283%_ _%$%tl463259463319%_))
                            (declare (not safe))
                            (_%$%K463249463277%_ _%rest463283%_)))
                      (if (equal? _%$%hd463258463317%_ '"-ld-options")
                          (if (pair? _%$%tl463259463319%_)
                              (let ((_%$%tl463256463302%_
                                     (##cdr _%$%tl463259463319%_))
                                    (_%$%hd463255463300%_
                                     (##car _%$%tl463259463319%_)))
                                (let ((_%opt463305%_ _%$%hd463255463300%_)
                                      (_%rest463307%_ _%$%tl463256463302%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%K463252463292%_
                                     _%rest463307%_
                                     _%opt463305%_))))
                              (let ((_%rest463283%_ _%$%tl463259463319%_))
                                (declare (not safe))
                                (_%$%K463249463277%_ _%rest463283%_)))
                          (let ((_%rest463283%_ _%$%tl463259463319%_))
                            (declare (not safe))
                            (_%$%K463249463277%_ _%rest463283%_)))))
                (let () (declare (not safe)) (_%$%else463247463271%_))))))))
  (define gxc#not-string-empty?
    (lambda (_%str463236%_)
      (not (let () (##fast-call string-empty? _%str463236%_)))))
  (define gxc#make-native-compile-job
    (lambda (_%path463229%_ _%phi?463230%_)
      (let ((_%gsc-link-opts463232%_ (gxc#gsc-link-options__% _%phi?463230%_))
            (_%gsc-cc-opts463233%_
             (gxc#gsc-cc-options__%__% '#f absent-value _%phi?463230%_))
            (_%gsc-ld-opts463234%_
             (gxc#gsc-ld-options__%__% '#f absent-value _%phi?463230%_)))
        (cons 'gsc
              (cons '1
                    (cons _%path463229%_
                          (cons (current-directory)
                                (cons (gxc#gerbil-gsc)
                                      (cons (append _%gsc-cc-opts463233%_
                                                    (append _%gsc-ld-opts463234%_
                                                            _%gsc-link-opts463232%_))
                                            '())))))))))
  (define gxc#execute-native-compile-job!__%
    (lambda (_%job463140%_ _%run463141%_)
      (let ()
        (let* ((_%$%job463143463161%_ _%job463140%_)
               (_%$%else463145463169%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"invalid native compile job" _%job463140%_))))
               (_%$%K463147463178%_
                (lambda (_%options463172%_
                         _%program463173%_
                         _%directory463174%_
                         _%path463175%_)
                  (let ((__tmp467389
                         (lambda ()
                           (_%run463141%_
                            _%program463173%_
                            (append _%options463172%_
                                    (cons _%path463175%_ '()))))))
                    (##fast-call
                     call-with-parameters__1
                     __tmp467389
                     current-directory
                     _%directory463174%_)))))
          (if (pair? _%$%job463143463161%_)
              (let ((_%$%hd463148463181%_ (##car _%$%job463143463161%_))
                    (_%$%tl463149463183%_ (##cdr _%$%job463143463161%_)))
                (if (##eq? _%$%hd463148463181%_ 'gsc)
                    (if (pair? _%$%tl463149463183%_)
                        (let ((_%$%hd463150463186%_
                               (##car _%$%tl463149463183%_))
                              (_%$%tl463151463188%_
                               (##cdr _%$%tl463149463183%_)))
                          (if (##eq? _%$%hd463150463186%_ '1)
                              (if (pair? _%$%tl463151463188%_)
                                  (let ((_%$%hd463152463191%_
                                         (##car _%$%tl463151463188%_))
                                        (_%$%tl463153463193%_
                                         (##cdr _%$%tl463151463188%_)))
                                    (let ((_%path463196%_
                                           _%$%hd463152463191%_))
                                      (if (pair? _%$%tl463153463193%_)
                                          (let ((_%$%hd463154463198%_
                                                 (##car _%$%tl463153463193%_))
                                                (_%$%tl463155463200%_
                                                 (##cdr _%$%tl463153463193%_)))
                                            (let ((_%directory463203%_
                                                   _%$%hd463154463198%_))
                                              (if (pair? _%$%tl463155463200%_)
                                                  (let ((_%$%hd463156463205%_
                                                         (##car _%$%tl463155463200%_))
                                                        (_%$%tl463157463207%_
                                                         (##cdr _%$%tl463155463200%_)))
                                                    (let ((_%program463210%_
                                                           _%$%hd463156463205%_))
                                                      (if (pair? _%$%tl463157463207%_)
                                                          (let ((_%$%hd463158463212%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%tl463157463207%_))
                        (_%$%tl463159463214%_ (##cdr _%$%tl463157463207%_)))
                    (let ((_%options463217%_ _%$%hd463158463212%_))
                      (if (null? _%$%tl463159463214%_)
                          (let ()
                            (declare (not safe))
                            (_%$%K463147463178%_
                             _%options463217%_
                             _%program463210%_
                             _%directory463203%_
                             _%path463196%_))
                          (let ()
                            (declare (not safe))
                            (_%$%else463145463169%_)))))
                  (let () (declare (not safe)) (_%$%else463145463169%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else463145463169%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else463145463169%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else463145463169%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else463145463169%_))))
                        (let () (declare (not safe)) (_%$%else463145463169%_)))
                    (let () (declare (not safe)) (_%$%else463145463169%_))))
              (let () (declare (not safe)) (_%$%else463145463169%_))))
        '#!void)))
  (define gxc#execute-native-compile-job!__0
    (lambda (_%job463222%_)
      (let ((_%run463224%_ gxc#invoke))
        (gxc#execute-native-compile-job!__% _%job463222%_ _%run463224%_))))
  (define gxc#execute-native-compile-job!
    (lambda (_g467390_ #!optional (_g467391_ '#!missing-argument))
      (cond ((##eq? _g467391_ '#!missing-argument)
             (gxc#execute-native-compile-job!__0 _g467390_))
            (else (gxc#execute-native-compile-job!__% _g467390_ _g467391_)))))
  (define gxc#queue-native-compile-job!
    (lambda (_%job463071%_)
      (let ()
        (let* ((_%$%job463073463091%_ _%job463071%_)
               (_%$%else463075463099%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"invalid native compile job" _%job463071%_))))
               (_%$%K463077463106%_
                (lambda (_%directory463102%_ _%path463103%_)
                  (let ((__tmp467393
                         (lambda ()
                           (gxc#execute-native-compile-job!__0 _%job463071%_)))
                        (__tmp467392
                         (file-size
                          (path-expand _%path463103%_ _%directory463102%_))))
                    (##fast-call
                     gxc#queue-compile-job!
                     __tmp467393
                     _%job463071%_
                     __tmp467392)))))
          (if (pair? _%$%job463073463091%_)
              (let ((_%$%hd463078463109%_ (##car _%$%job463073463091%_))
                    (_%$%tl463079463111%_ (##cdr _%$%job463073463091%_)))
                (if (##eq? _%$%hd463078463109%_ 'gsc)
                    (if (pair? _%$%tl463079463111%_)
                        (let ((_%$%hd463080463114%_
                               (##car _%$%tl463079463111%_))
                              (_%$%tl463081463116%_
                               (##cdr _%$%tl463079463111%_)))
                          (if (##eq? _%$%hd463080463114%_ '1)
                              (if (pair? _%$%tl463081463116%_)
                                  (let ((_%$%hd463082463119%_
                                         (##car _%$%tl463081463116%_))
                                        (_%$%tl463083463121%_
                                         (##cdr _%$%tl463081463116%_)))
                                    (let ((_%path463124%_
                                           _%$%hd463082463119%_))
                                      (if (pair? _%$%tl463083463121%_)
                                          (let ((_%$%hd463084463126%_
                                                 (##car _%$%tl463083463121%_))
                                                (_%$%tl463085463128%_
                                                 (##cdr _%$%tl463083463121%_)))
                                            (let ((_%directory463131%_
                                                   _%$%hd463084463126%_))
                                              (if (pair? _%$%tl463085463128%_)
                                                  (let ((_%$%tl463087463133%_
                                                         (##cdr _%$%tl463085463128%_)))
                                                    (if (pair? _%$%tl463087463133%_)
                                                        (let ((_%$%tl463089463136%_
                                                               (##cdr _%$%tl463087463133%_)))
                                                          (if (null? _%$%tl463089463136%_)
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (_%$%K463077463106%_
                         _%directory463131%_
                         _%path463124%_))
                      (let () (declare (not safe)) (_%$%else463075463099%_))))
                (let () (declare (not safe)) (_%$%else463075463099%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else463075463099%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else463075463099%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else463075463099%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else463075463099%_))))
                        (let () (declare (not safe)) (_%$%else463075463099%_)))
                    (let () (declare (not safe)) (_%$%else463075463099%_))))
              (let () (declare (not safe)) (_%$%else463075463099%_))))
        '#!void)))
  (define gxc#gsc-compile-file
    (lambda (_%path463068%_ _%phi?463069%_)
      (gxc#execute-native-compile-job!__0
       (gxc#make-native-compile-job _%path463068%_ _%phi?463069%_))))
  (define gxc#compile-output-file
    (lambda (_%ctx463050%_ _%n463051%_ _%ext463052%_)
      (letrec ((_%section-string463054%_
                (lambda (_%n463062%_)
                  (if (number? _%n463062%_)
                      (##number->string _%n463062%_)
                      (if (symbol? _%n463062%_)
                          (##symbol->string _%n463062%_)
                          (if (string? _%n463062%_)
                              _%n463062%_
                              (let ()
                                (declare (not safe))
                                (gxc#raise-compile-error
                                 '"Unexpected section"
                                 _%n463062%_))))))))
        (let* ((_%base463056%_
                (let ()
                  (##fast-call gxc#compile-module-output-base _%ctx463050%_)))
               (_%path463058%_
                (if _%n463051%_
                    (string-append
                     _%base463056%_
                     '"~"
                     (let ()
                       (declare (not safe))
                       (_%section-string463054%_ _%n463051%_))
                     _%ext463052%_)
                    (string-append _%base463056%_ _%ext463052%_))))
          (let ((__tmp467394
                 (lambda ()
                   (let ((__tmp467395 (path-directory _%path463058%_)))
                     (##fast-call create-directory*__0 __tmp467395)))))
            (##fast-call with-lock gxc#+driver-mutex+ __tmp467394))
          _%path463058%_))))
  (define gxc#compile-static-output-file
    (lambda (_%ctx463031%_)
      (letrec ((_%file-name463033%_
                (lambda (_%id463048%_)
                  (##string-append
                   (gxc#static-module-name _%id463048%_)
                   '".scm")))
               (_%file-path463034%_
                (lambda ()
                  (let* ((_%file463040%_
                          (let ((__tmp467396
                                 (##structure-ref
                                  _%ctx463031%_
                                  '1
                                  gx#expander-context::t
                                  '#f)))
                            (declare (not safe))
                            (_%file-name463033%_ __tmp467396)))
                         (_%$e463042%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-compile-output-dir))))
                    (if _%$e463042%_
                        (let ((_%outdir463045%_ _%$e463042%_))
                          (path-expand
                           _%file463040%_
                           (path-expand '"static" _%outdir463045%_)))
                        (path-expand _%file463040%_ '"static"))))))
        (let ((_%path463036%_
               (let () (declare (not safe)) (_%file-path463034%_))))
          (let ((__tmp467397
                 (lambda ()
                   (let ((__tmp467398 (path-directory _%path463036%_)))
                     (##fast-call create-directory*__0 __tmp467398)))))
            (##fast-call with-lock gxc#+driver-mutex+ __tmp467397))
          _%path463036%_))))
  (define gxc#compile-exe-output-file
    (lambda (_%ctx463024%_ _%opts463025%_)
      (let ((_%$e463027%_
             (let () (##fast-call pgetq__0 'output-file: _%opts463025%_))))
        (if _%$e463027%_
            _%$e463027%_
            (path-strip-directory
             (symbol->string
              (##structure-ref
               _%ctx463024%_
               '1
               gx#expander-context::t
               '#f)))))))
  (define gxc#static-module-name
    (lambda (_%idstr463014%_)
      (if (string? _%idstr463014%_)
          (let* ((_%str463017%_
                  (let ()
                    (##fast-call gxc#module-id->path-string _%idstr463014%_)))
                 (_%strs463019%_
                  (let () (##fast-call __string-split _%str463017%_ '#\/))))
            (##fast-call __string-join _%strs463019%_ '"__"))
          (if (symbol? _%idstr463014%_)
              (gxc#static-module-name (##symbol->string _%idstr463014%_))
              (let ()
                (declare (not safe))
                (error '"Bad module id" _%idstr463014%_))))))
  (define gxc#gerbil-enable-shared?
    (lambda ()
      (member '"--enable-shared"
              (let ((__tmp467399 (configure-command-string)))
                (##fast-call __string-split __tmp467399 '#\')))))
  (define gxc#invoke__%
    (lambda (_%@@keywords462980%_
             _%$%stdout-redirection462976462981%_
             _%$%stderr-redirection462977462982%_
             _%program462983%_
             _%args462984%_)
      (let* ((_%stdout-redirection462986%_
              (if (eq? _%$%stdout-redirection462976462981%_ absent-value)
                  '#f
                  _%$%stdout-redirection462976462981%_))
             (_%stderr-redirection462988%_
              (if (eq? _%$%stderr-redirection462977462982%_ absent-value)
                  '#f
                  _%$%stderr-redirection462977462982%_)))
        (let ((__tmp467400 (cons _%program462983%_ _%args462984%_)))
          (declare (not safe))
          (gxc#verbose '"invoke " __tmp467400))
        (let* ((_%proc462990%_
                (open-process
                 (cons 'path:
                       (cons _%program462983%_
                             (cons 'arguments:
                                   (cons _%args462984%_
                                         (cons 'stdout-redirection:
                                               (cons _%stdout-redirection462986%_
                                                     (cons 'stderr-redirection:
                                                           (cons _%stderr-redirection462988%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
               (_%output462995%_
                (if (or _%stdout-redirection462986%_
                        _%stderr-redirection462988%_)
                    (read-line _%proc462990%_ '#f)
                    '#f))
               (_%status462998%_ (process-status _%proc462990%_)))
          (##close-port _%proc462990%_)
          (if (zero? _%status462998%_)
              '#!void
              (begin
                (display _%output462995%_)
                (let ((__tmp467401 (cons _%program462983%_ _%args462984%_)))
                  (declare (not safe))
                  (gxc#raise-compile-error
                   '"Compilation error; process exit with nonzero status"
                   __tmp467401
                   _%status462998%_))))))))
  (define gxc#invoke__@
    (letrec ((_g467404_
              (lambda (_g467405_
                       #!optional
                       (_g467407_ '#!missing-argument)
                       #!rest
                       _g467406_)
                (if (##vector? _g467405_)
                    (let _g467408_ ((_g467410_ _g467407_) (_g467411_ #f))
                      (cond ((##not (##pair? _g467410_))
                             (##apply gxc#invoke__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g467407_))
                            ((##keyword? (##car _g467410_))
                             (let _g467409_ ((_g467410_ _g467410_)
                                             (_g467402_ absent-value)
                                             (_g467403_ absent-value))
                               (if (##pair? _g467410_)
                                   (let ((_g467412_ (##car _g467410_))
                                         (_g467413_ (##cdr _g467410_)))
                                     (cond ((##not (##pair? _g467413_))
                                            (##apply keyword-dispatch
                                                     _g467405_
                                                     _g467404_
                                                     _g467407_))
                                           ((and (##eq? _g467412_
                                                        'stdout-redirection:)
                                                 (##eq? _g467402_
                                                        absent-value))
                                            (_g467409_
                                             (##cdr _g467413_)
                                             (##car _g467413_)
                                             _g467403_))
                                           ((and (##eq? _g467412_
                                                        'stderr-redirection:)
                                                 (##eq? _g467403_
                                                        absent-value))
                                            (_g467409_
                                             (##cdr _g467413_)
                                             _g467402_
                                             (##car _g467413_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g467405_
                                                     _g467404_
                                                     _g467407_))))
                                   (if _g467411_
                                       (begin
                                         (##set-cdr! _g467411_ '())
                                         (##apply gxc#invoke__%
                                                  #f
                                                  _g467402_
                                                  _g467403_
                                                  _g467407_))
                                       (gxc#invoke__%
                                        #f
                                        _g467402_
                                        _g467403_)))))
                            ((or (##eq? (##car _g467410_) '#!key)
                                 (##eq? (##car _g467410_) '#!rest))
                             (##apply keyword-dispatch
                                      _g467405_
                                      _g467404_
                                      _g467407_))
                            (else (_g467408_ (##cdr _g467410_) _g467410_))))
                    (##apply gxc#invoke__%
                             _g467405_
                             (symbolic-table-ref
                              _g467405_
                              'stdout-redirection:
                              absent-value)
                             (symbolic-table-ref
                              _g467405_
                              'stderr-redirection:
                              absent-value)
                             (if (##eq? _g467407_ '#!missing-argument)
                                 _g467406_
                                 (##cons _g467407_ _g467406_)))))))
      _g467404_))
  (define gxc#invoke
    (lambda _%$%args462978463010%_
      (gxc#invoke__@
       '#(stderr-redirection: stdout-redirection:)
       _%$%args462978463010%_))))
