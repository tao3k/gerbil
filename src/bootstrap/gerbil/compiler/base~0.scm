(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#__DEBUG-COMPILE
    (if (string? __DEBUG) (##string-contains __DEBUG '"compilation") '#f))
  (define gxc#current-compile-symbol-table (make-parameter '#f))
  (define gxc#current-compile-runtime-sections (make-parameter '#f))
  (define gxc#current-compile-keyword-entries (make-parameter '#f))
  (define gxc#current-compile-runtime-names (make-parameter '#f))
  (define gxc#current-compile-output-dir (make-parameter '#f))
  (define gxc#current-compile-invoke-gsc (make-parameter '#f))
  (define gxc#current-compile-gsc-options (make-parameter '#f))
  (define gxc#current-compile-keep-scm (make-parameter '#f))
  (define gxc#current-compile-verbose
    (make-parameter
     (let ((_%$%verbosity256584256586%_
            (##getenv '"GERBIL_BUILD_VERBOSE" '#f)))
       (if _%$%verbosity256584256586%_
           (let* ((_%verbosity256588%_ _%$%verbosity256584256586%_)
                  (_%$e256590%_ (string->number _%verbosity256588%_)))
             (if _%$e256590%_ _%$e256590%_ _%verbosity256588%_))
           '#f))))
  (define gxc#current-compile-optimize (make-parameter '#f))
  (define gxc#native-fixnum-bounds (cons (##least-fixnum) (##greatest-fixnum)))
  (define gxc#portable-fixnum-bounds '(-536870912 . 536870911))
  (define gxc#current-compile-fixnum-bounds
    (make-parameter gxc#native-fixnum-bounds))
  (define gxc#compile-target-fixnum?
    (lambda (_%n256581%_)
      (let ((_%bounds256583%_
             (let ()
               (declare (not safe))
               (gxc#current-compile-fixnum-bounds))))
        (if (exact-integer? _%n256581%_)
            (<= (car _%bounds256583%_) _%n256581%_ (cdr _%bounds256583%_))
            '#f))))
  (define gxc#current-compile-debug (make-parameter '#f))
  (define gxc#current-compile-static (make-parameter '#f))
  (define gxc#current-compile-timestamp (make-parameter '#f))
  (define gxc#current-compile-decls (make-parameter '#f))
  (define gxc#current-compile-context (make-parameter '#f))
  (define gxc#current-compile-parallel (make-parameter '#f))
  (define gxc#current-compile-lift (make-parameter '#f))
  (define gxc#current-compile-marks (make-parameter '#f))
  (define gxc#current-compile-identifiers (make-parameter '#f))
  (define gxc#current-compile-boolean-context (make-parameter '#f))
  (define gxc#make-bound-identifier-table
    (lambda ()
      (letrec ((_%hash-e256577%_
                (lambda (_%id256579%_)
                  (symbol-hash (let () (##fast-call gx#stx-e _%id256579%_))))))
        (let ()
          (##fast-call
           make-hash-table__%
           '#f
           absent-value
           absent-value
           gx#bound-identifier=?
           _%hash-e256577%_
           absent-value
           absent-value
           absent-value)))))
  (define gxc#current-compile-local-env (make-parameter '()))
  (define gxc#symbol-table::t
    (let ((__tmp256674 (list)) (__tmp256673 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#symbol-table::t
       'symbol-table
       __tmp256674
       '(gensyms bindings resolutions phase-resolutions)
       __tmp256673
       ':init!)))
  (define gxc#symbol-table?
    (let () (##fast-call __make-class-predicate gxc#symbol-table::t)))
  (define gxc#make-symbol-table
    (lambda _%$args256573%_
      (##apply make-instance gxc#symbol-table::t _%$args256573%_)))
  (define gxc#symbol-table-gensyms
    (let ()
      (##fast-call __make-class-slot-accessor gxc#symbol-table::t 'gensyms)))
  (define gxc#symbol-table-bindings
    (let ()
      (##fast-call __make-class-slot-accessor gxc#symbol-table::t 'bindings)))
  (define gxc#symbol-table-resolutions
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#symbol-table::t
       'resolutions)))
  (define gxc#symbol-table-phase-resolutions
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#symbol-table::t
       'phase-resolutions)))
  (define gxc#symbol-table-unchecked-gensyms-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#symbol-table::t 'gensyms)))
  (define gxc#symbol-table-unchecked-bindings-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#symbol-table::t 'bindings)))
  (define gxc#symbol-table-resolutions-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#symbol-table::t
       'resolutions)))
  (define gxc#symbol-table-unchecked-phase-resolutions-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#symbol-table::t
       'phase-resolutions)))
  (define gxc#&symbol-table-gensyms
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#symbol-table::t
       'gensyms)))
  (define gxc#&symbol-table-bindings
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#symbol-table::t
       'bindings)))
  (define gxc#&symbol-table-resolutions
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#symbol-table::t
       'resolutions)))
  (define gxc#&symbol-table-phase-resolutions
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#symbol-table::t
       'phase-resolutions)))
  (define gxc#&symbol-table-unchecked-gensyms-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#symbol-table::t
       'gensyms)))
  (define gxc#&symbol-table-unchecked-bindings-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#symbol-table::t
       'bindings)))
  (define gxc#&symbol-table-resolutions-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#symbol-table::t
       'resolutions)))
  (define gxc#&symbol-table-unchecked-phase-resolutions-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#symbol-table::t
       'phase-resolutions)))
  (define gxc#__symbol-table-gensyms-set!
    (lambda (_%$obj256548%_ _%gensyms256549%_)
      (let* ((_%$obj256558%_ _%$obj256548%_)
             (_%gensyms256563%_ _%gensyms256549%_))
        (##unchecked-structure-set!
         _%$obj256558%_
         _%gensyms256563%_
         '1
         '#f
         '#f))))
  (define gxc#symbol-table-gensyms-set!
    (lambda (_%$obj256519%_ _%gensyms256520%_)
      (let* ((_%$obj256533%_
              (let ((_%val256530%_ _%$obj256519%_))
                (if (##structure-instance-of?
                     _%val256530%_
                     'gxc#symbol-table::t)
                    _%val256530%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/base
                         'contract:
                         '(symbol-table? val)
                         'value:
                         _%val256530%_))
                      '#!void))))
             (_%gensyms256538%_
              (let ((_g256662_ _%gensyms256520%_))
                (if (##structure-direct-instance-of? _g256662_ 'HashTable::t)
                    _g256662_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g256662_))))))
        (gxc#__symbol-table-gensyms-set! _%$obj256533%_ _%gensyms256538%_))))
  (define gxc#__symbol-table-bindings-set!
    (lambda (_%$obj256494%_ _%bindings256495%_)
      (let* ((_%$obj256504%_ _%$obj256494%_)
             (_%bindings256509%_ _%bindings256495%_))
        (##unchecked-structure-set!
         _%$obj256504%_
         _%bindings256509%_
         '2
         '#f
         '#f))))
  (define gxc#symbol-table-bindings-set!
    (lambda (_%$obj256465%_ _%bindings256466%_)
      (let* ((_%$obj256479%_
              (let ((_%val256476%_ _%$obj256465%_))
                (if (##structure-instance-of?
                     _%val256476%_
                     'gxc#symbol-table::t)
                    _%val256476%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/base
                         'contract:
                         '(symbol-table? val)
                         'value:
                         _%val256476%_))
                      '#!void))))
             (_%bindings256484%_
              (let ((_g256663_ _%bindings256466%_))
                (if (##structure-direct-instance-of? _g256663_ 'HashTable::t)
                    _g256663_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g256663_))))))
        (gxc#__symbol-table-bindings-set! _%$obj256479%_ _%bindings256484%_))))
  (define gxc#__symbol-table-phase-resolutions-set!
    (lambda (_%$obj256440%_ _%phase-resolutions256441%_)
      (let* ((_%$obj256450%_ _%$obj256440%_)
             (_%phase-resolutions256455%_ _%phase-resolutions256441%_))
        (##unchecked-structure-set!
         _%$obj256450%_
         _%phase-resolutions256455%_
         '4
         '#f
         '#f))))
  (define gxc#symbol-table-phase-resolutions-set!
    (lambda (_%$obj256410%_ _%phase-resolutions256412%_)
      (let* ((_%$obj256425%_
              (let ((_%val256422%_ _%$obj256410%_))
                (if (##structure-instance-of?
                     _%val256422%_
                     'gxc#symbol-table::t)
                    _%val256422%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/base
                         'contract:
                         '(symbol-table? val)
                         'value:
                         _%val256422%_))
                      '#!void))))
             (_%phase-resolutions256430%_
              (let ((_g256664_ _%phase-resolutions256412%_))
                (if (##structure-direct-instance-of? _g256664_ 'HashTable::t)
                    _g256664_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g256664_))))))
        (gxc#__symbol-table-phase-resolutions-set!
         _%$obj256425%_
         _%phase-resolutions256430%_))))
  (define gxc#symbol-table:::init!
    (lambda (_%self256388%_)
      (let ((_%self256398%_ _%self256388%_))
        (if (##fx< '4 (##structure-length _%self256398%_))
            (begin
              (##unchecked-structure-set!
               _%self256398%_
               (let () (declare (not safe)) (make-hash-table-eq))
               '1
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self256398%_
               (let () (declare (not safe)) (make-hash-table-eq))
               '2
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self256398%_
               (gxc#compile-make-resolution-table)
               '3
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self256398%_
               (let () (declare (not safe)) (make-hash-table-eq))
               '4
               '#f
               '#f)
              '#!void)
            (let ((__tmp256675 (##structure-length _%self256398%_)))
              (declare (not safe))
              (error '"struct-instance-init!: too many arguments for struct"
                     _%self256398%_
                     '4
                     __tmp256675))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#symbol-table::t
     ':init!
     gxc#symbol-table:::init!
     '#f))
  (define gxc#raise-compile-error
    (lambda (_%message256257%_ _%stx256258%_ . _%details256259%_)
      (let ((_%ctx256264%_
             (let ((_%$e256261%_
                    (let ()
                      (declare (not safe))
                      (gxc#current-compile-context))))
               (if _%$e256261%_ _%$e256261%_ '(compile)))))
        (##apply gx#raise-syntax-error
                 _%ctx256264%_
                 _%message256257%_
                 _%stx256258%_
                 _%details256259%_))))
  (define gxc#current-compile-warnings-as-errors (make-parameter '#f))
  (define gxc#compiler-warning-groups
    '((specializer . #t) (traversal . #t) (fixpoint . #t) (inference . #t)))
  (define gxc#current-compile-warning-groups
    (make-parameter gxc#compiler-warning-groups))
  (define gxc#compiler-warning-option
    (lambda (_%flag256248%_)
      (let* ((_%disable?256250%_ (string-prefix? '"-Wno-" _%flag256248%_))
             (_%start256252%_ (if _%disable?256250%_ '5 '2))
             (_%group256254%_
              (##string->symbol
               (substring
                _%flag256248%_
                _%start256252%_
                (string-length _%flag256248%_)))))
        (if (assq _%group256254%_ gxc#compiler-warning-groups)
            '#!void
            (let ()
              (declare (not safe))
              (error '"Unknown compiler warning group" _%flag256248%_)))
        (cons _%group256254%_ (not _%disable?256250%_)))))
  (define gxc#compile-warning
    (lambda (_%group256243%_
             _%message256244%_
             _%stx256245%_
             .
             _%details256246%_)
      (if (let ((__tmp256676
                 (let ()
                   (declare (not safe))
                   (gxc#current-compile-warning-groups))))
            (##fast-call agetq__0 _%group256243%_ __tmp256676))
          (##apply gxc#report-compile-warning
                   _%group256243%_
                   _%message256244%_
                   _%stx256245%_
                   _%details256246%_)
          '#!void)))
  (define gxc#report-compile-warning
    (lambda (_%group256223%_
             _%message256224%_
             _%stx256225%_
             .
             _%details256226%_)
      (if (let ()
            (declare (not safe))
            (gxc#current-compile-warnings-as-errors))
          (let ((_g256665_ gxc#raise-compile-error)
                (_g256666_
                 (string-append
                  _%message256224%_
                  '" [-W"
                  (symbol->string _%group256223%_)
                  '"]"))
                (_g256667_ _%stx256225%_)
                (_g256668_ _%details256226%_))
            (if (list? _g256668_)
                (##apply _g256665_ _g256666_ _g256667_ _g256668_)
                (apply _g256665_ _g256666_ _g256667_ _g256668_)))
          (let ((_%line256241%_
                 (call-with-output-string
                  '""
                  (lambda (_%out256228%_)
                    (let ((_%$e256230%_
                           (let () (##fast-call AST-locat _%stx256225%_))))
                      (if _%$e256230%_
                          (let ((_%loc256233%_ _%$e256230%_))
                            (##display-locat _%loc256233%_ '#t _%out256228%_))
                          (display (let ((_%$e256236%_
                                          (let ()
                                            (declare (not safe))
                                            (gxc#current-compile-context))))
                                     (if _%$e256236%_ _%$e256236%_ 'gxc))
                                   _%out256228%_)))
                    (display '" warning: " _%out256228%_)
                    (display _%message256224%_ _%out256228%_)
                    (for-each
                     (lambda (_%detail256239%_)
                       (display '" " _%out256228%_)
                       (write _%detail256239%_ _%out256228%_))
                     _%details256226%_)
                    (display '" [-W" _%out256228%_)
                    (display _%group256223%_ _%out256228%_)
                    (display '"]" _%out256228%_)
                    (newline _%out256228%_)))))
            (display _%line256241%_ (current-error-port))))))
  (define gxc#compile-budgets::t
    (let ((__tmp256678 (list))
          (__tmp256677
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#compile-budgets::t
       'compile-budgets
       __tmp256678
       '(fixpoint inference reported)
       __tmp256677
       '#f)))
  (define gxc#compile-budgets?
    (let () (##fast-call __make-class-predicate gxc#compile-budgets::t)))
  (define gxc#compile-budgets-fixpoint
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#compile-budgets::t
       'fixpoint)))
  (define gxc#compile-budgets-inference
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#compile-budgets::t
       'inference)))
  (define gxc#compile-budgets-reported
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#compile-budgets::t
       'reported)))
  (define gxc#compile-budgets-unchecked-fixpoint-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#compile-budgets::t
       'fixpoint)))
  (define gxc#compile-budgets-unchecked-inference-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#compile-budgets::t
       'inference)))
  (define gxc#compile-budgets-reported-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#compile-budgets::t
       'reported)))
  (define gxc#&compile-budgets-fixpoint
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#compile-budgets::t
       'fixpoint)))
  (define gxc#&compile-budgets-inference
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#compile-budgets::t
       'inference)))
  (define gxc#&compile-budgets-reported
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#compile-budgets::t
       'reported)))
  (define gxc#&compile-budgets-unchecked-fixpoint-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#compile-budgets::t
       'fixpoint)))
  (define gxc#&compile-budgets-unchecked-inference-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#compile-budgets::t
       'inference)))
  (define gxc#&compile-budgets-reported-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#compile-budgets::t
       'reported)))
  (define gxc#__make-compile-budgets__%
    (lambda (_%@@keywords256171%_
             _%$%fixpoint256166256172%_
             _%$%inference256167256174%_
             _%$%reported256168256176%_)
      (let* ((_%fixpoint256179%_
              (if (eq? _%$%fixpoint256166256172%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'fixpoint:))
                  _%$%fixpoint256166256172%_))
             (_%inference256181%_
              (if (eq? _%$%inference256167256174%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'inference:))
                  _%$%inference256167256174%_))
             (_%reported256183%_
              (if (eq? _%$%reported256168256176%_ absent-value)
                  '()
                  _%$%reported256168256176%_))
             (_%fixpoint256195%_ _%fixpoint256179%_)
             (_%inference256200%_ _%inference256181%_))
        (##structure
         gxc#compile-budgets::t
         _%fixpoint256195%_
         _%inference256200%_
         _%reported256183%_))))
  (define gxc#__make-compile-budgets__@
    (letrec ((_g256682_
              (lambda (_g256683_
                       #!optional
                       (_g256685_ '#!missing-argument)
                       #!rest
                       _g256684_)
                (if (##vector? _g256683_)
                    (let _g256686_ ((_g256688_ _g256685_) (_g256689_ #f))
                      (cond ((##not (##pair? _g256688_))
                             (##apply gxc#__make-compile-budgets__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g256685_))
                            ((##keyword? (##car _g256688_))
                             (let _g256687_ ((_g256688_ _g256688_)
                                             (_g256679_ absent-value)
                                             (_g256680_ absent-value)
                                             (_g256681_ absent-value))
                               (if (##pair? _g256688_)
                                   (let ((_g256690_ (##car _g256688_))
                                         (_g256691_ (##cdr _g256688_)))
                                     (cond ((##not (##pair? _g256691_))
                                            (##apply keyword-dispatch
                                                     _g256683_
                                                     _g256682_
                                                     _g256685_))
                                           ((and (##eq? _g256690_ 'fixpoint:)
                                                 (##eq? _g256679_
                                                        absent-value))
                                            (_g256687_
                                             (##cdr _g256691_)
                                             (##car _g256691_)
                                             _g256680_
                                             _g256681_))
                                           ((and (##eq? _g256690_ 'inference:)
                                                 (##eq? _g256680_
                                                        absent-value))
                                            (_g256687_
                                             (##cdr _g256691_)
                                             _g256679_
                                             (##car _g256691_)
                                             _g256681_))
                                           ((and (##eq? _g256690_ 'reported:)
                                                 (##eq? _g256681_
                                                        absent-value))
                                            (_g256687_
                                             (##cdr _g256691_)
                                             _g256679_
                                             _g256680_
                                             (##car _g256691_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g256683_
                                                     _g256682_
                                                     _g256685_))))
                                   (if _g256689_
                                       (begin
                                         (##set-cdr! _g256689_ '())
                                         (##apply gxc#__make-compile-budgets__%
                                                  #f
                                                  _g256679_
                                                  _g256680_
                                                  _g256681_
                                                  _g256685_))
                                       (gxc#__make-compile-budgets__%
                                        #f
                                        _g256679_
                                        _g256680_
                                        _g256681_)))))
                            ((or (##eq? (##car _g256688_) '#!key)
                                 (##eq? (##car _g256688_) '#!rest))
                             (##apply keyword-dispatch
                                      _g256683_
                                      _g256682_
                                      _g256685_))
                            (else (_g256686_ (##cdr _g256688_) _g256688_))))
                    (##apply gxc#__make-compile-budgets__%
                             _g256683_
                             (symbolic-table-ref
                              _g256683_
                              'fixpoint:
                              absent-value)
                             (symbolic-table-ref
                              _g256683_
                              'inference:
                              absent-value)
                             (symbolic-table-ref
                              _g256683_
                              'reported:
                              absent-value)
                             (if (##eq? _g256685_ '#!missing-argument)
                                 _g256684_
                                 (##cons _g256685_ _g256684_)))))))
      _g256682_))
  (define gxc#__make-compile-budgets
    (lambda _%$%args256169256220%_
      (gxc#__make-compile-budgets__@
       '#(inference: fixpoint: #f #f #f #f reported: #f #f)
       _%$%args256169256220%_)))
  (define gxc#make-compile-budgets__%
    (lambda (_%@@keywords256106%_
             _%$%fixpoint256101256107%_
             _%$%inference256102256109%_
             _%$%reported256103256111%_)
      (let* ((_%fixpoint256114%_
              (if (eq? _%$%fixpoint256101256107%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'fixpoint:))
                  _%$%fixpoint256101256107%_))
             (_%inference256116%_
              (if (eq? _%$%inference256102256109%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'inference:))
                  _%$%inference256102256109%_))
             (_%reported256118%_
              (if (eq? _%$%reported256103256111%_ absent-value)
                  '()
                  _%$%reported256103256111%_))
             (_%fixpoint256134%_
              (let ((_%val256131%_ _%fixpoint256114%_))
                (if (fixnum? _%val256131%_)
                    _%val256131%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/base
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val256131%_))
                      '#!void))))
             (_%inference256142%_
              (let ((_%val256139%_ _%inference256116%_))
                (if (fixnum? _%val256139%_)
                    _%val256139%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/base
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val256139%_))
                      '#!void)))))
        (gxc#__make-compile-budgets__%
         '#f
         _%fixpoint256134%_
         _%inference256142%_
         _%reported256118%_))))
  (define gxc#make-compile-budgets__@
    (letrec ((_g256695_
              (lambda (_g256696_
                       #!optional
                       (_g256698_ '#!missing-argument)
                       #!rest
                       _g256697_)
                (if (##vector? _g256696_)
                    (let _g256699_ ((_g256701_ _g256698_) (_g256702_ #f))
                      (cond ((##not (##pair? _g256701_))
                             (##apply gxc#make-compile-budgets__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g256698_))
                            ((##keyword? (##car _g256701_))
                             (let _g256700_ ((_g256701_ _g256701_)
                                             (_g256692_ absent-value)
                                             (_g256693_ absent-value)
                                             (_g256694_ absent-value))
                               (if (##pair? _g256701_)
                                   (let ((_g256703_ (##car _g256701_))
                                         (_g256704_ (##cdr _g256701_)))
                                     (cond ((##not (##pair? _g256704_))
                                            (##apply keyword-dispatch
                                                     _g256696_
                                                     _g256695_
                                                     _g256698_))
                                           ((and (##eq? _g256703_ 'fixpoint:)
                                                 (##eq? _g256692_
                                                        absent-value))
                                            (_g256700_
                                             (##cdr _g256704_)
                                             (##car _g256704_)
                                             _g256693_
                                             _g256694_))
                                           ((and (##eq? _g256703_ 'inference:)
                                                 (##eq? _g256693_
                                                        absent-value))
                                            (_g256700_
                                             (##cdr _g256704_)
                                             _g256692_
                                             (##car _g256704_)
                                             _g256694_))
                                           ((and (##eq? _g256703_ 'reported:)
                                                 (##eq? _g256694_
                                                        absent-value))
                                            (_g256700_
                                             (##cdr _g256704_)
                                             _g256692_
                                             _g256693_
                                             (##car _g256704_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g256696_
                                                     _g256695_
                                                     _g256698_))))
                                   (if _g256702_
                                       (begin
                                         (##set-cdr! _g256702_ '())
                                         (##apply gxc#make-compile-budgets__%
                                                  #f
                                                  _g256692_
                                                  _g256693_
                                                  _g256694_
                                                  _g256698_))
                                       (gxc#make-compile-budgets__%
                                        #f
                                        _g256692_
                                        _g256693_
                                        _g256694_)))))
                            ((or (##eq? (##car _g256701_) '#!key)
                                 (##eq? (##car _g256701_) '#!rest))
                             (##apply keyword-dispatch
                                      _g256696_
                                      _g256695_
                                      _g256698_))
                            (else (_g256699_ (##cdr _g256701_) _g256701_))))
                    (##apply gxc#make-compile-budgets__%
                             _g256696_
                             (symbolic-table-ref
                              _g256696_
                              'fixpoint:
                              absent-value)
                             (symbolic-table-ref
                              _g256696_
                              'inference:
                              absent-value)
                             (symbolic-table-ref
                              _g256696_
                              'reported:
                              absent-value)
                             (if (##eq? _g256698_ '#!missing-argument)
                                 _g256697_
                                 (##cons _g256698_ _g256697_)))))))
      _g256695_))
  (define gxc#make-compile-budgets
    (lambda _%$%args256104256162%_
      (gxc#make-compile-budgets__@
       '#(inference: fixpoint: #f #f #f #f reported: #f #f)
       _%$%args256104256162%_)))
  (define gxc#__compile-budgets-fixpoint-set!
    (lambda (_%$obj256075%_ _%fixpoint256076%_)
      (let* ((_%$obj256085%_ _%$obj256075%_)
             (_%fixpoint256090%_ _%fixpoint256076%_))
        (##unchecked-structure-set!
         _%$obj256085%_
         _%fixpoint256090%_
         '1
         '#f
         '#f))))
  (define gxc#compile-budgets-fixpoint-set!
    (lambda (_%$obj256043%_ _%fixpoint256044%_)
      (let* ((_%$obj256057%_
              (let ((_%val256054%_ _%$obj256043%_))
                (if (##structure-direct-instance-of?
                     _%val256054%_
                     'gxc#compile-budgets::t)
                    _%val256054%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/base
                         'contract:
                         '(compile-budgets? val)
                         'value:
                         _%val256054%_))
                      '#!void))))
             (_%fixpoint256065%_
              (let ((_%val256062%_ _%fixpoint256044%_))
                (if (fixnum? _%val256062%_)
                    _%val256062%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/base
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val256062%_))
                      '#!void)))))
        (gxc#__compile-budgets-fixpoint-set!
         _%$obj256057%_
         _%fixpoint256065%_))))
  (define gxc#__compile-budgets-inference-set!
    (lambda (_%$obj256018%_ _%inference256019%_)
      (let* ((_%$obj256028%_ _%$obj256018%_)
             (_%inference256033%_ _%inference256019%_))
        (##unchecked-structure-set!
         _%$obj256028%_
         _%inference256033%_
         '2
         '#f
         '#f))))
  (define gxc#compile-budgets-inference-set!
    (lambda (_%$obj255985%_ _%inference255987%_)
      (let* ((_%$obj256000%_
              (let ((_%val255997%_ _%$obj255985%_))
                (if (##structure-direct-instance-of?
                     _%val255997%_
                     'gxc#compile-budgets::t)
                    _%val255997%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/base
                         'contract:
                         '(compile-budgets? val)
                         'value:
                         _%val255997%_))
                      '#!void))))
             (_%inference256008%_
              (let ((_%val256005%_ _%inference255987%_))
                (if (fixnum? _%val256005%_)
                    _%val256005%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/base
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val256005%_))
                      '#!void)))))
        (gxc#__compile-budgets-inference-set!
         _%$obj256000%_
         _%inference256008%_))))
  (define gxc#compiler-budgets
    (lambda (_%opts255947%_)
      (letrec ((_%limit255949%_
                (lambda (_%key255980%_ _%default255981%_)
                  (let ((_%n255983%_
                         (let ()
                           (##fast-call
                            pgetq__case1
                            _%key255980%_
                            _%opts255947%_
                            _%default255981%_))))
                    (if (and (fixnum? _%n255983%_) (##fxpositive? _%n255983%_))
                        '#!void
                        (let ()
                          (declare (not safe))
                          (error '"Expected a positive compiler budget"
                                 _%key255980%_
                                 _%n255983%_)))
                    _%n255983%_))))
        (let* ((_%fixpoint255951%_
                (let ()
                  (declare (not safe))
                  (_%limit255949%_ 'fixpoint-budget: '32)))
               (_%inference255954%_
                (let ()
                  (declare (not safe))
                  (_%limit255949%_ 'inference-budget: '4096)))
               (_%reported255957%_ '())
               (_%fixpoint255964%_
                (let ((_%val255961%_ _%fixpoint255951%_)) _%val255961%_))
               (_%inference255976%_
                (let ((_%val255973%_ _%inference255954%_)) _%val255973%_)))
          (gxc#__make-compile-budgets__%
           '#f
           _%fixpoint255964%_
           _%inference255976%_
           _%reported255957%_)))))
  (define gxc#current-compile-budgets
    (make-parameter (gxc#compiler-budgets '())))
  (define gxc#warn-budget-exhausted
    (lambda (_%group255890%_
             _%limit255891%_
             _%stx255892%_
             _%message255893%_
             .
             _%details255894%_)
      (let ((_%budgets255896%_
             (let () (declare (not safe)) (gxc#current-compile-budgets))))
        (if (and (let () (declare (not safe)) (gxc#current-compile-context))
                 (let ((__tmp256705
                        (let ()
                          (declare (not safe))
                          (gxc#current-compile-warning-groups))))
                   (##fast-call agetq__0 _%group255890%_ __tmp256705))
                 (not (memq _%group255890%_
                            (##unchecked-structure-ref
                             _%budgets255896%_
                             '3
                             '#f
                             '#f))))
            (begin
              (##unchecked-structure-set!
               _%budgets255896%_
               (cons _%group255890%_
                     (##unchecked-structure-ref _%budgets255896%_ '3 '#f '#f))
               '3
               '#f
               '#f)
              (let ((_%site255945%_
                     (let ((_%$e255900%_ _%stx255892%_))
                       (if _%$e255900%_
                           _%$e255900%_
                           (let* ((_%$%g255902255914%_
                                   (let ()
                                     (declare (not safe))
                                     (gxc#current-compile-context)))
                                  (_%$%else255904255922%_ (lambda () '#f))
                                  (_%$%K255906255927%_
                                   (lambda (_%source255925%_)
                                     (let ()
                                       (##fast-call
                                        gx#stx-wrap-source
                                        _%group255890%_
                                        _%source255925%_)))))
                             (if (pair? _%$%g255902255914%_)
                                 (let ((_%$%hd255907255930%_
                                        (##car _%$%g255902255914%_)))
                                   (if (pair? _%$%hd255907255930%_)
                                       (let ((_%$%hd255909255933%_
                                              (##car _%$%hd255907255930%_))
                                             (_%$%tl255910255935%_
                                              (##cdr _%$%hd255907255930%_)))
                                         (if (##eq? _%$%hd255909255933%_ '@)
                                             (if (pair? _%$%tl255910255935%_)
                                                 (let ((_%$%hd255911255938%_
                                                        (##car _%$%tl255910255935%_))
                                                       (_%$%tl255912255940%_
                                                        (##cdr _%$%tl255910255935%_)))
                                                   (let ((_%source255943%_
                                                          _%$%hd255911255938%_))
                                                     (if (null? _%$%tl255912255940%_)
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%$%K255906255927%_
                                                            _%source255943%_))
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%$%else255904255922%_)))))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%else255904255922%_)))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else255904255922%_))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%else255904255922%_))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%else255904255922%_))))))))
                (##apply gxc#report-compile-warning
                         _%group255890%_
                         (string-append
                          '"-"
                          (symbol->string _%group255890%_)
                          '"-budget "
                          (number->string _%limit255891%_)
                          '" exhausted, "
                          _%message255893%_)
                         _%site255945%_
                         _%details255894%_)))
            '#!void))))
  (define gxc#CompilerBug::t
    (let ((__tmp256706 (list Error::t)))
      (##fast-call
       make-class-type
       'gxc#CompilerBug::t
       'CompilerBug
       __tmp256706
       '()
       '((transparent: . #t))
       ':init!)))
  (define gxc#CompilerBug?
    (let () (##fast-call __make-class-predicate gxc#CompilerBug::t)))
  (define gxc#make-CompilerBug
    (lambda _%$args255887%_
      (##apply make-instance gxc#CompilerBug::t _%$args255887%_)))
  (define gxc#CompilerBug-continuation
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#CompilerBug::t
       'continuation)))
  (define gxc#CompilerBug-message
    (let ()
      (##fast-call __make-class-slot-accessor gxc#CompilerBug::t 'message)))
  (define gxc#CompilerBug-irritants
    (let ()
      (##fast-call __make-class-slot-accessor gxc#CompilerBug::t 'irritants)))
  (define gxc#CompilerBug-where
    (let ()
      (##fast-call __make-class-slot-accessor gxc#CompilerBug::t 'where)))
  (define gxc#CompilerBug-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#CompilerBug::t
       'continuation)))
  (define gxc#CompilerBug-message-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#CompilerBug::t 'message)))
  (define gxc#CompilerBug-irritants-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#CompilerBug::t 'irritants)))
  (define gxc#CompilerBug-where-set!
    (let () (##fast-call __make-class-slot-mutator gxc#CompilerBug::t 'where)))
  (define gxc#&CompilerBug-continuation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#CompilerBug::t
       'continuation)))
  (define gxc#&CompilerBug-message
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#CompilerBug::t
       'message)))
  (define gxc#&CompilerBug-irritants
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#CompilerBug::t
       'irritants)))
  (define gxc#&CompilerBug-where
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#CompilerBug::t
       'where)))
  (define gxc#&CompilerBug-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#CompilerBug::t
       'continuation)))
  (define gxc#&CompilerBug-message-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#CompilerBug::t
       'message)))
  (define gxc#&CompilerBug-irritants-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#CompilerBug::t
       'irritants)))
  (define gxc#&CompilerBug-where-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#CompilerBug::t
       'where)))
  (define gxc#CompilerBug:::init! Error:::init!)
  (let ()
    (##fast-call
     bind-method!__%
     gxc#CompilerBug::t
     ':init!
     gxc#CompilerBug:::init!
     '#f))
  (define gxc#__raise-compiler-bug
    (lambda (_%where255738%_
             _%origin255739%_
             _%message255740%_
             _%irritants255741%_)
      (let* ((_%message255750%_ _%message255740%_)
             (_%irritants255755%_ _%irritants255741%_)
             (__tmp256707
              (let ((__obj256671
                     (##structure gxc#CompilerBug::t '#f '#f '#f '#f)))
                (let ((__tmp256709
                       (##string-append '"BUG: " _%message255750%_))
                      (__tmp256708
                       (cons _%origin255739%_
                             (cons 'compilation-context:
                                   (cons (let ()
                                           (declare (not safe))
                                           (gxc#current-compile-context))
                                         _%irritants255755%_)))))
                  (declare (not safe))
                  (gxc#CompilerBug:::init!
                   __obj256671
                   __tmp256709
                   'where:
                   _%where255738%_
                   'irritants:
                   __tmp256708))
                __obj256671)))
        (##fast-call raise __tmp256707))))
  (define gxc#raise-compiler-bug
    (lambda (_%where255703%_
             _%origin255704%_
             _%message255705%_
             _%irritants255706%_)
      (let* ((_%message255718%_
              (let ((_%val255715%_ _%message255705%_))
                (if (string? _%val255715%_)
                    _%val255715%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/base.ss\"@201.40-201.47"
                         'contract:
                         '(string? val)
                         'value:
                         _%val255715%_))
                      '#!void))))
             (_%irritants255728%_
              (let ((_%val255723%_ _%irritants255706%_))
                (if (let () (##fast-call list-of?__1 true _%val255723%_))
                    _%val255723%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/base.ss\"@201.60-201.69"
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val255723%_))
                      '#!void)))))
        (gxc#__raise-compiler-bug
         _%where255703%_
         _%origin255704%_
         _%message255718%_
         _%irritants255728%_))))
  (define gxc#verbose
    (lambda _%args255700%_
      (if (let () (declare (not safe)) (gxc#current-compile-verbose))
          (let ((__tmp256710 (lambda () (##apply displayln _%args255700%_))))
            (##fast-call with-lock gxc#__verbose-mutex __tmp256710))
          '#!void)))
  (define gxc#__verbose-mutex (make-mutex 'compiler/driver))
  (define gxc#module-path-reserved-chars '":#<>&!?*;()[]{}|'`\"\\")
  (define gxc#module-id->path-string
    (lambda (_%id255682%_)
      (let* ((_%str255684%_
              (if (symbol? _%id255682%_)
                  (##symbol->string _%id255682%_)
                  _%id255682%_))
             (_%len255686%_ (string-length _%str255684%_))
             (_%res255688%_ (##make-string _%len255686%_)))
        (let _%lp255691%_ ((_%i255693%_ '0))
          (if (##fx< _%i255693%_ _%len255686%_)
              (let* ((_%char255695%_ (string-ref _%str255684%_ _%i255693%_))
                     (_%xchar255697%_
                      (if (let ()
                            (##fast-call
                             string-index__0
                             gxc#module-path-reserved-chars
                             _%char255695%_))
                          '#\_
                          _%char255695%_)))
                (if (and (string? _%res255688%_)
                         (##mutable? _%res255688%_)
                         (##fx< _%i255693%_ (##string-length _%res255688%_)))
                    (begin
                      (##string-set! _%res255688%_ _%i255693%_ _%xchar255697%_)
                      '#!void)
                    (string-set! _%res255688%_ _%i255693%_ _%xchar255697%_))
                (let ((__tmp256711 (fx+ _%i255693%_ '1)))
                  (declare (not safe))
                  (_%lp255691%_ __tmp256711)))
              _%res255688%_)))))
  (define gxc#compile-module-output-base
    (lambda (_%ctx255668%_)
      (let* ((_%name255670%_
              (gxc#module-id->path-string
               (##structure-ref _%ctx255668%_ '1 gx#expander-context::t '#f)))
             (_%$e255672%_
              (let () (declare (not safe)) (gxc#current-compile-output-dir))))
        (if _%$e255672%_
            (path-expand _%name255670%_ _%$e255672%_)
            (let ((_%source255680%_
                   (##structure-ref
                    _%ctx255668%_
                    '7
                    gx#module-context::t
                    '#f)))
              (path-expand
               (path-strip-directory _%name255670%_)
               (path-directory
                (if (string? _%source255680%_)
                    _%source255680%_
                    (last _%source255680%_)))))))))
  (define gxc#map*
    (lambda (_%proc255610%_ _%maybe-improper-list255611%_)
      (let _%recur255613%_ ((_%rest255615%_ _%maybe-improper-list255611%_))
        (let* ((_%$%rest255616255627%_ _%rest255615%_)
               (_%$%E255620255631%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%rest255616255627%_
                           '([hd . rest])
                           '([])
                           '(tail)))
                  '#!void)))
          (let ((_%$%K255623255656%_
                 (lambda (_%rest255653%_ _%hd255654%_)
                   (cons (_%proc255610%_ _%hd255654%_)
                         (let ()
                           (declare (not safe))
                           (_%recur255613%_ _%rest255653%_)))))
                (_%$%K255622255647%_ (lambda () '()))
                (_%$%K255621255637%_
                 (lambda (_%tail255635%_) (_%proc255610%_ _%tail255635%_))))
            (let ((_%$%try-match255618255650%_
                   (lambda ()
                     (if (null? _%$%rest255616255627%_)
                         (let () (declare (not safe)) (_%$%K255622255647%_))
                         (let ((_%tail255640%_ _%$%rest255616255627%_))
                           (declare (not safe))
                           (_%proc255610%_ _%tail255640%_))))))
              (if (pair? _%$%rest255616255627%_)
                  (let ((_%$%tl255625255661%_ (##cdr _%$%rest255616255627%_))
                        (_%$%hd255624255659%_ (##car _%$%rest255616255627%_)))
                    (let ((_%hd255664%_ _%$%hd255624255659%_)
                          (_%rest255666%_ _%$%tl255625255661%_))
                      (let ()
                        (declare (not safe))
                        (_%$%K255623255656%_ _%rest255666%_ _%hd255664%_))))
                  (let ()
                    (declare (not safe))
                    (_%$%try-match255618255650%_)))))))))
  (define gxc#symbol-in-local-scope?
    (lambda (_%sym255605%_)
      (let ((_%$e255607%_ (not (gxc#gensym-reference? _%sym255605%_))))
        (if _%$e255607%_
            _%$e255607%_
            (memq _%sym255605%_
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-local-env)))))))
  (define gxc#gensym-reference?
    (lambda (_%sym255601%_)
      (let ((_%str255603%_ (symbol->string _%sym255601%_)))
        (if (##string-prefix? '"_%" _%str255603%_)
            (##string-suffix? '"%_" _%str255603%_)
            '#f))))
  (define gxc#compile-make-resolution-table
    (lambda ()
      (letrec ((_%hash-id255583%_
                (lambda (_%id255599%_)
                  (##fxxor (symbol-hash
                            (##unchecked-structure-ref
                             _%id255599%_
                             '1
                             '#f
                             '#f))
                           (eq?-hash
                            (##unchecked-structure-ref
                             (##unchecked-structure-ref
                              _%id255599%_
                              '3
                              '#f
                              '#f)
                             '1
                             '#f
                             '#f)))))
               (_%same-marks?255584%_
                (lambda (_%x255593%_ _%y255594%_)
                  (let ((_%$e255596%_ (eq? _%x255593%_ _%y255594%_)))
                    (if _%$e255596%_
                        _%$e255596%_
                        (if (pair? _%x255593%_)
                            (if (pair? _%y255594%_)
                                (if (eq? (##car _%x255593%_)
                                         (##car _%y255594%_))
                                    (let ((__tmp256713 (##cdr _%x255593%_))
                                          (__tmp256712 (##cdr _%y255594%_)))
                                      (declare (not safe))
                                      (_%same-marks?255584%_
                                       __tmp256713
                                       __tmp256712))
                                    '#f)
                                '#f)
                            '#f)))))
               (_%same-id?255585%_
                (lambda (_%x255587%_ _%y255588%_)
                  (let ((_%$e255590%_ (eq? _%x255587%_ _%y255588%_)))
                    (if _%$e255590%_
                        _%$e255590%_
                        (if (eq? (##unchecked-structure-ref
                                  _%x255587%_
                                  '1
                                  '#f
                                  '#f)
                                 (##unchecked-structure-ref
                                  _%y255588%_
                                  '1
                                  '#f
                                  '#f))
                            (if (eq? (##unchecked-structure-ref
                                      _%x255587%_
                                      '3
                                      '#f
                                      '#f)
                                     (##unchecked-structure-ref
                                      _%y255588%_
                                      '3
                                      '#f
                                      '#f))
                                (let ((__tmp256715
                                       (##unchecked-structure-ref
                                        _%x255587%_
                                        '4
                                        '#f
                                        '#f))
                                      (__tmp256714
                                       (##unchecked-structure-ref
                                        _%y255588%_
                                        '4
                                        '#f
                                        '#f)))
                                  (declare (not safe))
                                  (_%same-marks?255584%_
                                   __tmp256715
                                   __tmp256714))
                                '#f)
                            '#f))))))
        (let ()
          (##fast-call
           make-raw-table__0
           '#f
           _%hash-id255583%_
           _%same-id?255585%_)))))
  (define gxc#compile-resolution-table
    (lambda (_%symbols255492%_ _%phi255493%_)
      (if (fxzero? _%phi255493%_)
          (##unchecked-structure-ref _%symbols255492%_ '3 '#f '#f)
          (let* ((_%phases255495%_
                  (##unchecked-structure-ref _%symbols255492%_ '4 '#f '#f))
                 (_%$e255530%_
                  (let* ((_%h255504%_ _%phases255495%_)
                         (_%key255507%_ _%phi255493%_)
                         (_%key255528%_
                          (let ((_%owner255520%_ _%h255504%_)
                                (_%candidate255522%_ _%key255507%_))
                            _%candidate255522%_)))
                    (##fast-call __hash-get _%h255504%_ _%key255528%_))))
            (if _%$e255530%_
                _%$e255530%_
                (let ((_%bindings255533%_ (gxc#compile-make-resolution-table)))
                  (let* ((_%h255542%_ _%phases255495%_)
                         (_%key255545%_ _%phi255493%_)
                         (_%value255548%_ _%bindings255533%_)
                         (_%key255570%_
                          (let ((_%owner255562%_ _%h255542%_)
                                (_%candidate255564%_ _%key255545%_))
                            _%candidate255564%_))
                         (_%value255580%_
                          (let ((_%owner255572%_ _%h255542%_)
                                (_%candidate255574%_ _%value255548%_))
                            _%candidate255574%_)))
                    (##fast-call
                     __hash-put!
                     _%h255542%_
                     _%key255570%_
                     _%value255580%_))
                  _%bindings255533%_))))))
  (define gxc#compile-resolve-identifier
    (lambda (_%id255468%_)
      (let ((_%$e255471%_
             (if (##structure-direct-instance-of?
                  _%id255468%_
                  'gx#syntax-quote::t)
                 (let ()
                   (declare (not safe))
                   (gxc#current-compile-symbol-table))
                 '#f)))
        (if _%$e255471%_
            (let* ((_%symbols255474%_ _%$e255471%_)
                   (_%phi255476%_
                    (let () (declare (not safe)) (gx#current-expander-phi)))
                   (_%$e255478%_
                    (let ()
                      (##fast-call
                       gx#core-terminal-binding
                       _%id255468%_
                       _%phi255476%_))))
              (if _%$e255478%_
                  _%$e255478%_
                  (let* ((_%table255481%_
                          (gxc#compile-resolution-table
                           _%symbols255474%_
                           _%phi255476%_))
                         (_%$e255483%_
                          (let ()
                            (##fast-call
                             raw-table-ref
                             _%table255481%_
                             _%id255468%_
                             '#f))))
                    (if _%$e255483%_
                        _%$e255483%_
                        (let ((_%$%binding255485255487%_
                               (let ()
                                 (##fast-call
                                  gx#resolve-identifier__1
                                  _%id255468%_
                                  _%phi255476%_))))
                          (if _%$%binding255485255487%_
                              (let ((_%binding255489%_
                                     _%$%binding255485255487%_))
                                (let ()
                                  (##fast-call
                                   raw-table-set!
                                   _%table255481%_
                                   _%id255468%_
                                   _%binding255489%_))
                                _%binding255489%_)
                              '#f))))))
            (let () (##fast-call gx#resolve-identifier__0 _%id255468%_))))))
  (define gxc#compile-free-identifier=?
    (lambda (_%x255465%_ _%y255466%_)
      (let ((__tmp256717 (gxc#compile-resolve-identifier _%x255465%_))
            (__tmp256716 (gxc#compile-resolve-identifier _%y255466%_)))
        (##fast-call
         gx#compile-resolved-identifier=?
         _%x255465%_
         _%y255466%_
         __tmp256717
         __tmp256716))))
  (define gxc#compile-syntax-local-e__%
    (lambda (_%stx255452%_ _%E255453%_)
      (let ((__tmp256718 (gxc#compile-resolve-identifier _%stx255452%_)))
        (##fast-call
         gx#compile-resolved-syntax-e
         _%stx255452%_
         _%E255453%_
         __tmp256718))))
  (define gxc#compile-syntax-local-e__0
    (lambda (_%stx255458%_)
      (let ((_%E255460%_ gx#raise-syntax-ref-error))
        (gxc#compile-syntax-local-e__% _%stx255458%_ _%E255460%_))))
  (define gxc#compile-syntax-local-e
    (lambda (_g256719_ #!optional (_g256720_ '#!missing-argument))
      (cond ((##eq? _g256720_ '#!missing-argument)
             (gxc#compile-syntax-local-e__0 _g256719_))
            (else (gxc#compile-syntax-local-e__% _g256719_ _g256720_)))))
  (define gxc#compile-syntax-local-value
    (lambda (_%stx255448%_ _%E255449%_)
      (let ((__tmp256721
             (gxc#compile-syntax-local-e__% _%stx255448%_ _%E255449%_)))
        (##fast-call gx#compile-unwrap-expander-value __tmp256721))))
  (define gxc#compile-bind-runtime!
    (lambda (_%id255405%_)
      (let ((_%$%prior255406255408%_
             (gxc#compile-resolve-identifier _%id255405%_)))
        (if _%$%prior255406255408%_
            (let* ((_%prior255412%_ _%$%prior255406255408%_)
                   (_%where255415%_ 'compile-bind-runtime!)
                   (_%origin255418%_ _%id255405%_)
                   (_%message255421%_
                    '"Generated identifier already has a binding")
                   (_%irritants255424%_
                    (cons (let () (##fast-call gx#stx-e _%id255405%_))
                          (cons (##unchecked-structure-ref
                                 _%prior255412%_
                                 '1
                                 '#f
                                 '#f)
                                '())))
                   (_%message255431%_
                    (let ((_%val255428%_ _%message255421%_)) _%val255428%_))
                   (_%irritants255444%_
                    (let ((_%val255439%_ _%irritants255424%_))
                      (if (let () (##fast-call list-of?__1 true _%val255439%_))
                          _%val255439%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (raise-contract-violation-error
                               '"contract violation"
                               'context:
                               'gerbil/compiler/base
                               'contract:
                               '((lambda (val)
                                   (and (true val) (list-of? true val)))
                                 val)
                               'value:
                               _%val255439%_))
                            '#!void)))))
              (gxc#__raise-compiler-bug
               _%where255415%_
               _%origin255418%_
               _%message255431%_
               _%irritants255444%_))
            '#f))
      (let () (##fast-call gx#core-bind-runtime!__0 _%id255405%_))))
  (define gxc#generate-runtime-binding-id
    (lambda (_%id255246%_)
      (let ((_%$e255248%_
             (if (##structure-direct-instance-of?
                  _%id255246%_
                  'gx#syntax-quote::t)
                 (gxc#compile-resolve-identifier _%id255246%_)
                 '#f)))
        (if _%$e255248%_
            (let ((_%bind255251%_ _%$e255248%_))
              (let ((_%eid255253%_
                     (##unchecked-structure-ref _%bind255251%_ '1 '#f '#f))
                    (_%ht255254%_
                     (##structure-ref
                      (let ()
                        (declare (not safe))
                        (gxc#current-compile-symbol-table))
                      '2
                      gxc#symbol-table::t
                      '#f)))
                (if (let () (##fast-call interned-symbol? _%eid255253%_))
                    _%eid255253%_
                    (let ((_%$e255292%_
                           (let* ((_%h255266%_ _%ht255254%_)
                                  (_%key255269%_ _%eid255253%_)
                                  (_%key255290%_
                                   (let ((_%owner255282%_ _%h255266%_)
                                         (_%candidate255284%_ _%key255269%_))
                                     _%candidate255284%_)))
                             (##fast-call
                              __hash-get
                              _%h255266%_
                              _%key255290%_))))
                      (if _%$e255292%_
                          _%$e255292%_
                          (if (##structure-instance-of?
                               _%bind255251%_
                               'gx#local-binding::t)
                              (let ((_%gid255296%_
                                     (gxc#generate-runtime-gensym-reference__0
                                      _%eid255253%_)))
                                (let* ((_%h255306%_ _%ht255254%_)
                                       (_%key255309%_ _%eid255253%_)
                                       (_%value255312%_ _%gid255296%_)
                                       (_%key255334%_
                                        (let ((_%owner255326%_ _%h255306%_)
                                              (_%candidate255328%_
                                               _%key255309%_))
                                          _%candidate255328%_))
                                       (_%value255344%_
                                        (let ((_%owner255336%_ _%h255306%_)
                                              (_%candidate255338%_
                                               _%value255312%_))
                                          _%candidate255338%_)))
                                  (##fast-call
                                   __hash-put!
                                   _%h255306%_
                                   _%key255334%_
                                   _%value255344%_))
                                _%gid255296%_)
                              (if (##structure-instance-of?
                                   _%bind255251%_
                                   'gx#module-binding::t)
                                  (let ((_%gid255353%_
                                         (let ((_%$e255347%_
                                                (##structure-ref
                                                 (##unchecked-structure-ref
                                                  _%bind255251%_
                                                  '8
                                                  '#f
                                                  '#f)
                                                 '6
                                                 gx#module-context::t
                                                 '#f)))
                                           (if _%$e255347%_
                                               (let ((_%ns255350%_
                                                      _%$e255347%_))
                                                 (declare (not safe))
                                                 (make-symbol__1
                                                  _%ns255350%_
                                                  '"#"
                                                  _%eid255253%_))
                                               (gxc#generate-runtime-gensym-reference__0
                                                _%eid255253%_)))))
                                    (let* ((_%h255362%_ _%ht255254%_)
                                           (_%key255365%_ _%eid255253%_)
                                           (_%value255368%_ _%gid255353%_)
                                           (_%key255390%_
                                            (let ((_%owner255382%_ _%h255362%_)
                                                  (_%candidate255384%_
                                                   _%key255365%_))
                                              _%candidate255384%_))
                                           (_%value255400%_
                                            (let ((_%owner255392%_ _%h255362%_)
                                                  (_%candidate255394%_
                                                   _%value255368%_))
                                              _%candidate255394%_)))
                                      (##fast-call
                                       __hash-put!
                                       _%h255362%_
                                       _%key255390%_
                                       _%value255400%_))
                                    _%gid255353%_)
                                  (gxc#raise-compile-error
                                   '"Cannot compile reference to uninterned binding"
                                   _%id255246%_
                                   _%eid255253%_
                                   _%bind255251%_))))))))
            (if (let ((__tmp256722
                       (let () (##fast-call gx#stx-e _%id255246%_))))
                  (##fast-call interned-symbol? __tmp256722))
                (let () (##fast-call gx#stx-e _%id255246%_))
                (gxc#raise-compile-error
                 '"Cannot compile reference to uninterned identifier"
                 _%id255246%_))))))
  (define gxc#generate-runtime-binding-id*
    (lambda (_%id255244%_)
      (if (let () (##fast-call gx#identifier? _%id255244%_))
          (gxc#generate-runtime-binding-id _%id255244%_)
          (gxc#generate-runtime-temporary__0))))
  (define gxc#generate-runtime-temporary__%
    (lambda (_%top255231%_)
      (if _%top255231%_
          (let ((_%ns255233%_
                 (##structure-ref
                  (let ((__tmp256723
                         (let ()
                           (declare (not safe))
                           (gx#current-expander-context))))
                    (##fast-call gx#core-context-top__1 __tmp256723))
                  '6
                  gx#module-context::t
                  '#f))
                (_%phi255234%_
                 (let () (declare (not safe)) (gx#current-expander-phi))))
            (if _%ns255233%_
                (if (fxpositive? _%phi255234%_)
                    (let ((__tmp256725 (number->string _%phi255234%_))
                          (__tmp256724 (##gensym)))
                      (declare (not safe))
                      (make-symbol__1
                       _%ns255233%_
                       '"["
                       __tmp256725
                       '"]#_"
                       __tmp256724
                       '"_"))
                    (let ((__tmp256726 (##gensym)))
                      (declare (not safe))
                      (make-symbol__1 _%ns255233%_ '"#_" __tmp256726 '"_")))
                (if (fxpositive? _%phi255234%_)
                    (let ((__tmp256728 (number->string _%phi255234%_))
                          (__tmp256727 (##gensym)))
                      (declare (not safe))
                      (make-symbol__1
                       '"["
                       __tmp256728
                       '"]#_"
                       __tmp256727
                       '"_"))
                    (let ((__tmp256729 (##gensym)))
                      (declare (not safe))
                      (make-symbol__1 '"_" __tmp256729 '"_")))))
          (let ((__tmp256730 (##gensym)))
            (declare (not safe))
            (make-symbol__1 '"_" __tmp256730 '"_")))))
  (define gxc#generate-runtime-temporary__0
    (lambda ()
      (let ((_%top255240%_ '#f))
        (gxc#generate-runtime-temporary__% _%top255240%_))))
  (define gxc#generate-runtime-temporary
    (lambda (#!optional (_g256731_ '#!missing-argument))
      (cond ((##eq? _g256731_ '#!missing-argument)
             (gxc#generate-runtime-temporary__0))
            (else (gxc#generate-runtime-temporary__% _g256731_)))))
  (define gxc#generate-runtime-gensym-reference__%
    (lambda (_%sym255046%_ _%quote?255047%_)
      (let* ((_%ht255049%_
              (##structure-ref
               (let () (declare (not safe)) (gxc#current-compile-symbol-table))
               '1
               gxc#symbol-table::t
               '#f))
             (_%$e255084%_
              (let* ((_%h255058%_ _%ht255049%_)
                     (_%key255061%_ _%sym255046%_)
                     (_%key255082%_
                      (let ((_%owner255074%_ _%h255058%_)
                            (_%candidate255076%_ _%key255061%_))
                        _%candidate255076%_)))
                (##fast-call __hash-get _%h255058%_ _%key255082%_))))
        (if _%$e255084%_
            _%$e255084%_
            (let _%loop255088%_ ((_%name255090%_ _%sym255046%_))
              (let ((_%g255092%_
                     (if _%quote?255047%_
                         (let ((__tmp256732
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-timestamp))))
                           (declare (not safe))
                           (make-symbol__1
                            '"__"
                            _%name255090%_
                            '"__"
                            __tmp256732))
                         (let ()
                           (declare (not safe))
                           (make-symbol__1 '"_%" _%name255090%_ '"%_")))))
                (if (let* ((_%h255104%_ _%ht255049%_)
                           (_%key255107%_ _%g255092%_)
                           (_%key255128%_
                            (let ((_%owner255120%_ _%h255104%_)
                                  (_%candidate255122%_ _%key255107%_))
                              _%candidate255122%_)))
                      (##fast-call __hash-get _%h255104%_ _%key255128%_))
                    (let ((__tmp256733
                           (let ()
                             (declare (not safe))
                             (make-symbol__1 _%name255090%_ '"_"))))
                      (declare (not safe))
                      (_%loop255088%_ __tmp256733))
                    (begin
                      (let* ((_%h255135%_ _%ht255049%_)
                             (_%key255138%_ _%g255092%_)
                             (_%value255141%_ _%sym255046%_)
                             (_%key255163%_
                              (let ((_%owner255155%_ _%h255135%_)
                                    (_%candidate255157%_ _%key255138%_))
                                _%candidate255157%_))
                             (_%value255173%_
                              (let ((_%owner255165%_ _%h255135%_)
                                    (_%candidate255167%_ _%value255141%_))
                                _%candidate255167%_)))
                        (##fast-call
                         __hash-put!
                         _%h255135%_
                         _%key255163%_
                         _%value255173%_))
                      (let* ((_%h255180%_ _%ht255049%_)
                             (_%key255183%_ _%sym255046%_)
                             (_%value255186%_ _%g255092%_)
                             (_%key255208%_
                              (let ((_%owner255200%_ _%h255180%_)
                                    (_%candidate255202%_ _%key255183%_))
                                _%candidate255202%_))
                             (_%value255218%_
                              (let ((_%owner255210%_ _%h255180%_)
                                    (_%candidate255212%_ _%value255186%_))
                                _%candidate255212%_)))
                        (##fast-call
                         __hash-put!
                         _%h255180%_
                         _%key255208%_
                         _%value255218%_))
                      _%g255092%_))))))))
  (define gxc#generate-runtime-gensym-reference__0
    (lambda (_%sym255223%_)
      (let ((_%quote?255225%_ '#f))
        (gxc#generate-runtime-gensym-reference__%
         _%sym255223%_
         _%quote?255225%_))))
  (define gxc#generate-runtime-gensym-reference
    (lambda (_g256734_ #!optional (_g256735_ '#!missing-argument))
      (cond ((##eq? _g256735_ '#!missing-argument)
             (gxc#generate-runtime-gensym-reference__0 _g256734_))
            (else
             (gxc#generate-runtime-gensym-reference__% _g256734_ _g256735_)))))
  (define gxc#generate-runtime-identifier
    (lambda (_%id255043%_)
      (gxc#generate-runtime-identifier-key
       (let () (##fast-call gx#core-identifier-key _%id255043%_)))))
  (define gxc#generate-runtime-identifier-key
    (lambda (_%key254960%_)
      (if (let () (##fast-call interned-symbol? _%key254960%_))
          _%key254960%_
          (if (uninterned-symbol? _%key254960%_)
              (gxc#generate-runtime-gensym-reference__0 _%key254960%_)
              (let* ((_%$%key254964254971%_ _%key254960%_)
                     (_%$%E254966254975%_
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (error '"No clause matching"
                                 _%$%key254964254971%_
                                 '([eid . mark])))
                        '#!void))
                     (_%$%K254967255031%_
                      (lambda (_%mark254978%_ _%eid254979%_)
                        (let ((_%$e254981%_
                               (##structure-ref
                                _%mark254978%_
                                '1
                                gx#expander-mark::t
                                '#f)))
                          (if _%$e254981%_
                              (let* ((_%ht254984%_ _%$e254981%_)
                                     (_%$e255024%_
                                      (let* ((_%h254998%_ _%ht254984%_)
                                             (_%key255001%_ _%eid254979%_))
                                        (if (##structure-instance-of?
                                             _%h254998%_
                                             'Table::template::t)
                                            (let ((_%key255022%_
                                                   (let ((_%owner255014%_
                                                          _%h254998%_)
                                                         (_%candidate255016%_
                                                          _%key255001%_))
                                                     ((let* ((_%obj255019%_
                                                              _%owner255014%_)
                                                             (__method256672
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         method-ref
                         _%obj255019%_
                         '|[:0:]#Table::check-argument-0|))))
                (if __method256672
                    (let ()
                      (declare (not safe))
                      (__method256672 _%obj255019%_))
                    (begin
                      (let ()
                        (declare (not safe))
                        (error '"Missing method"
                               _%obj255019%_
                               '|[:0:]#Table::check-argument-0|))
                      '#!void)))
              _%candidate255016%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (##fast-call
                                               __hash-get
                                               _%h254998%_
                                               _%key255022%_))
                                            (begin
                                              (let ()
                                                (declare (not safe))
                                                (raise-contract-violation-error
                                                 '"contract violation"
                                                 'context:
                                                 'gerbil/compiler/base
                                                 'contract:
                                                 '(Table::template? h)
                                                 'value:
                                                 _%h254998%_))
                                              '#!void)))))
                                (if _%$e255024%_
                                    (let ((_%id255027%_ _%$e255024%_))
                                      (if (let ()
                                            (##fast-call
                                             interned-symbol?
                                             _%id255027%_))
                                          _%id255027%_
                                          (gxc#generate-runtime-gensym-reference__0
                                           _%id255027%_)))
                                    (gxc#generate-runtime-identifier-key
                                     _%eid254979%_)))
                              (gxc#generate-runtime-identifier-key
                               _%eid254979%_))))))
                (if (pair? _%$%key254964254971%_)
                    (let ((_%$%hd254968255034%_ (##car _%$%key254964254971%_))
                          (_%$%tl254969255036%_ (##cdr _%$%key254964254971%_)))
                      (let* ((_%eid255039%_ _%$%hd254968255034%_)
                             (_%mark255041%_ _%$%tl254969255036%_))
                        (declare (not safe))
                        (_%$%K254967255031%_ _%mark255041%_ _%eid255039%_)))
                    (let () (declare (not safe)) (_%$%E254966254975%_))))))))
  (define gxc#runtime-identifier=?
    (lambda (_%id1254953%_ _%id2254954%_)
      (letrec ((_%symbol-e254956%_
                (lambda (_%id254958%_)
                  (if (symbol? _%id254958%_)
                      _%id254958%_
                      (gxc#generate-runtime-binding-id _%id254958%_)))))
        (eq? (let () (declare (not safe)) (_%symbol-e254956%_ _%id1254953%_))
             (let ()
               (declare (not safe))
               (_%symbol-e254956%_ _%id2254954%_))))))
  (define gxc#mutable-binding?
    (lambda (_%id254947%_)
      (let ((_%bind254949%_ (gxc#compile-resolve-identifier _%id254947%_)))
        (if (##structure-instance-of? _%bind254949%_ 'gx#runtime-binding::t)
            (##unchecked-structure-ref _%bind254949%_ '7 '#f '#f)
            (if _%bind254949%_
                '#f
                (##structure-direct-instance-of?
                 _%id254947%_
                 'gx#syntax-quote::t))))))
  (define gxc#identifier-symbol
    (lambda (_%stx254945%_)
      (if (##structure-direct-instance-of? _%stx254945%_ 'gx#syntax-quote::t)
          (gxc#generate-runtime-binding-id _%stx254945%_)
          (let () (##fast-call gx#stx-e _%stx254945%_)))))
  (define gxc#runtime-identifier-properties__%
    (lambda (_%id254815%_ _%encode-type254816%_ _%lift-type254817%_)
      (let* ((_%bind254819%_ (gxc#compile-resolve-identifier _%id254815%_))
             (_%runtime-props254855%_
              (if (##structure-instance-of?
                   _%bind254819%_
                   'gx#runtime-binding::t)
                  (let* ((_%props254830%_
                          (let ((_%$e254824%_
                                 (##unchecked-structure-ref
                                  _%bind254819%_
                                  '6
                                  '#f
                                  '#f)))
                            (if _%$e254824%_
                                (let ((_%macro-id254827%_ _%$e254824%_))
                                  (cons 'macro:
                                        (cons (gxc#generate-runtime-identifier
                                               _%macro-id254827%_)
                                              '())))
                                '())))
                         (_%props254851%_
                          (let ((_%$e254832%_
                                 (##unchecked-structure-ref
                                  _%bind254819%_
                                  '5
                                  '#f
                                  '#f)))
                            (if _%$e254832%_
                                (let* ((_%type254835%_ _%$e254832%_)
                                       (_%$e254837%_
                                        (if _%lift-type254817%_
                                            (let ()
                                              (##fast-call
                                               method-ref
                                               _%type254835%_
                                               ':type-initializer))
                                            '#f)))
                                  (if _%$e254837%_
                                      (let ((_%initializer254840%_
                                             _%$e254837%_))
                                        (cons 'type:
                                              (cons (_%lift-type254817%_
                                                     _%id254815%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%initializer254840%_
                                                        _%type254835%_)))
                                                    _%props254830%_)))
                                      (let ((_%$e254842%_
                                             (let ()
                                               (##fast-call
                                                method-ref
                                                _%type254835%_
                                                ':repr))))
                                        (if _%$e254842%_
                                            (let* ((_%method254845%_
                                                    _%$e254842%_)
                                                   (_%repr254847%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%method254845%_
                                                       _%type254835%_))))
                                              (cons 'type:
                                                    (cons (_%encode-type254816%_
                                                           _%repr254847%_)
                                                          _%props254830%_)))
                                            (gxc#raise-compile-error
                                             '"unrepresentable type"
                                             _%id254815%_
                                             _%type254835%_)))))
                                _%props254830%_))))
                    (if (and (##structure-instance-of?
                              _%bind254819%_
                              'gx#module-binding::t)
                             (##unchecked-structure-ref
                              _%bind254819%_
                              '7
                              '#f
                              '#f))
                        (cons 'mutable: (cons '#t _%props254851%_))
                        _%props254851%_))
                  '()))
             (_%$e254858%_
              (##structure-ref _%bind254819%_ '4 gx#binding::t '#f)))
        (if _%$e254858%_
            (let ((_%props254861%_ _%$e254858%_))
              (let _%loop254863%_ ((_%tail254865%_ _%props254861%_)
                                   (_%result254866%_ _%runtime-props254855%_))
                (let* ((_%$%tail254867254878%_ _%tail254865%_)
                       (_%$%E254870254882%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (error '"No clause matching"
                                   _%$%tail254867254878%_
                                   '([key value . rest])
                                   '([])))
                          '#!void)))
                  (let ((_%$%K254872254907%_
                         (lambda (_%rest254893%_ _%value254894%_ _%key254895%_)
                           (if (eq? _%key254895%_ 'unchecked-entry:)
                               (let ()
                                 (declare (not safe))
                                 (_%loop254863%_
                                  _%rest254893%_
                                  _%result254866%_))
                               (if (memq _%key254895%_
                                         '(checked-entry: instance-selector:))
                                   (let* ((_%id254899%_
                                           (gxc#generate-runtime-identifier-key
                                            (##structure-ref
                                             (gxc#compile-resolve-identifier
                                              _%value254894%_)
                                             '2
                                             gx#binding::t
                                             '#f)))
                                          (__tmp256736
                                           (cons _%key254895%_
                                                 (cons (cons '%#quote-syntax
                                                             (cons _%id254899%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               _%result254866%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (declare (not safe))
                                     (_%loop254863%_
                                      _%rest254893%_
                                      __tmp256736))
                                   (let ((_%$e254901%_
                                          (let ()
                                            (##fast-call
                                             method-ref
                                             _%value254894%_
                                             ':repr))))
                                     (if _%$e254901%_
                                         (let* ((_%repr254904%_ _%$e254901%_)
                                                (__tmp256737
                                                 (cons _%key254895%_
                                                       (cons (_%encode-type254816%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (_%repr254904%_ _%value254894%_)))
                     _%result254866%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (declare (not safe))
                                           (_%loop254863%_
                                            _%rest254893%_
                                            __tmp256737))
                                         (let ((__tmp256738
                                                (cons _%key254895%_
                                                      (cons (cons 'quote
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%value254894%_ '()))
                    _%result254866%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (declare (not safe))
                                           (_%loop254863%_
                                            _%rest254893%_
                                            __tmp256738))))))))
                        (_%$%K254871254887%_ (lambda () _%result254866%_)))
                    (let ((_%$%try-match254869254890%_
                           (lambda ()
                             (if (null? _%$%tail254867254878%_)
                                 (let ()
                                   (declare (not safe))
                                   (_%$%K254871254887%_))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%E254870254882%_))))))
                      (if (pair? _%$%tail254867254878%_)
                          (let ((_%$%tl254874254912%_
                                 (##cdr _%$%tail254867254878%_))
                                (_%$%hd254873254910%_
                                 (##car _%$%tail254867254878%_)))
                            (if (pair? _%$%tl254874254912%_)
                                (let ((_%$%tl254876254919%_
                                       (##cdr _%$%tl254874254912%_))
                                      (_%$%hd254875254917%_
                                       (##car _%$%tl254874254912%_)))
                                  (let ((_%key254915%_ _%$%hd254873254910%_)
                                        (_%value254922%_ _%$%hd254875254917%_)
                                        (_%rest254924%_ _%$%tl254876254919%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K254872254907%_
                                       _%rest254924%_
                                       _%value254922%_
                                       _%key254915%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%E254870254882%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%try-match254869254890%_))))))))
            _%runtime-props254855%_))))
  (define gxc#runtime-identifier-properties__0
    (lambda (_%id254930%_)
      (let* ((_%encode-type254932%_ identity) (_%lift-type254934%_ '#f))
        (gxc#runtime-identifier-properties__%
         _%id254930%_
         _%encode-type254932%_
         _%lift-type254934%_))))
  (define gxc#runtime-identifier-properties__1
    (lambda (_%id254936%_ _%encode-type254937%_)
      (let ((_%lift-type254939%_ '#f))
        (gxc#runtime-identifier-properties__%
         _%id254936%_
         _%encode-type254937%_
         _%lift-type254939%_))))
  (define gxc#runtime-identifier-properties
    (lambda (_g256739_
             #!optional
             (_g256740_ '#!missing-argument)
             (_g256741_ '#!missing-argument))
      (cond ((##eq? _g256740_ '#!missing-argument)
             (gxc#runtime-identifier-properties__0 _g256739_))
            ((##eq? _g256741_ '#!missing-argument)
             (gxc#runtime-identifier-properties__1 _g256739_ _g256740_))
            (else
             (gxc#runtime-identifier-properties__%
              _g256739_
              _g256740_
              _g256741_)))))
  (define gxc#__compile-jobs '())
  (define gxc#__available-cores
    (string->number (##getenv '"GERBIL_BUILD_CORES" '"1")))
  (define gxc#__jobs-mx (make-mutex))
  (define gxc#__jobs-cv (make-condition-variable))
  (define gxc#add-compile-job!__%
    (lambda (_%thunk254801%_ _%name254802%_)
      (gxc#queue-compile-job! _%thunk254801%_ _%name254802%_ '0)))
  (define gxc#add-compile-job!__0
    (lambda (_%thunk254807%_)
      (let ((_%name254809%_
             (let () (declare (not safe)) (gxc#current-compile-context))))
        (gxc#add-compile-job!__% _%thunk254807%_ _%name254809%_))))
  (define gxc#add-compile-job!
    (lambda (_g256742_ #!optional (_g256743_ '#!missing-argument))
      (cond ((##eq? _g256743_ '#!missing-argument)
             (gxc#add-compile-job!__0 _g256742_))
            (else (gxc#add-compile-job!__% _g256742_ _g256743_)))))
  (define gxc#queue-compile-job!
    (lambda (_%thunk254794%_ _%name254795%_ _%input-size254796%_)
      (let ((_%job254798%_
             (cons _%input-size254796%_
                   (gxc#make-compile-job _%thunk254794%_ _%name254795%_))))
        (mutex-lock! gxc#__jobs-mx)
        (set! gxc#__compile-jobs (cons _%job254798%_ gxc#__compile-jobs))
        (mutex-unlock! gxc#__jobs-mx))))
  (define gxc#pending-compile-jobs
    (lambda ()
      (mutex-lock! gxc#__jobs-mx)
      (let ((_%result254789%_ (reverse! gxc#__compile-jobs)))
        (set! gxc#__compile-jobs '())
        (mutex-unlock! gxc#__jobs-mx)
        (map cdr
             (list-sort!
              (lambda (_%a254791%_ _%b254792%_)
                (> (car _%a254791%_) (car _%b254792%_)))
              _%result254789%_)))))
  (define gxc#execute-pending-compile-jobs!__%
    (lambda (_%cores254757%_)
      (if (and _%cores254757%_
               (not (and (fixnum? _%cores254757%_)
                         (##fx> _%cores254757%_ '0))))
          (let ()
            (declare (not safe))
            (error '"invalid native compilation concurrency" _%cores254757%_))
          '#!void)
      (let ((_%saved-cores254759%_ gxc#__available-cores))
        (if _%cores254757%_
            (set! gxc#__available-cores _%cores254757%_)
            '#!void)
        (let ((__tmp256745
               (lambda ()
                 (let _%drain254762%_ ()
                   (let ((_%pending254765%_ (gxc#pending-compile-jobs))
                         (_%failure254766%_ '#f))
                     (if (null? _%pending254765%_)
                         '#!void
                         (begin
                           (for-each thread-start! _%pending254765%_)
                           (for-each
                            (lambda (_%job254774%_)
                              (let ((__tmp256747
                                     (lambda (_%exn254776%_)
                                       (if _%failure254766%_
                                           '#!void
                                           (set! _%failure254766%_
                                                 (list _%exn254776%_)))))
                                    (__tmp256746
                                     (lambda () (gxc#join! _%job254774%_))))
                                (##fast-call
                                 with-catch
                                 __tmp256747
                                 __tmp256746)))
                            _%pending254765%_)
                           (if _%failure254766%_
                               (let ((__tmp256748 (car _%failure254766%_)))
                                 (##fast-call raise __tmp256748))
                               (let ()
                                 (declare (not safe))
                                 (_%drain254762%_)))))))))
              (__tmp256744
               (lambda () (set! gxc#__available-cores _%saved-cores254759%_))))
          (##fast-call with-unwind-protect __tmp256745 __tmp256744)))))
  (define gxc#execute-pending-compile-jobs!__0
    (lambda ()
      (let ((_%cores254784%_ '#f))
        (gxc#execute-pending-compile-jobs!__% _%cores254784%_))))
  (define gxc#execute-pending-compile-jobs!
    (lambda (#!optional (_g256749_ '#!missing-argument))
      (cond ((##eq? _g256749_ '#!missing-argument)
             (gxc#execute-pending-compile-jobs!__0))
            (else (gxc#execute-pending-compile-jobs!__% _g256749_)))))
  (define gxc#make-compile-job
    (lambda (_%thunk254745%_ _%name254746%_)
      (make-thread
       (lambda ()
         (let _%loop254749%_ ()
           (mutex-lock! gxc#__jobs-mx)
           (if (> gxc#__available-cores '0)
               (begin
                 (set! gxc#__available-cores (- gxc#__available-cores '1))
                 (mutex-unlock! gxc#__jobs-mx)
                 (let ((__tmp256750
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (displayln
                             '"... execute compile job "
                             _%name254746%_)))))
                   (##fast-call with-lock gxc#__verbose-mutex __tmp256750))
                 (let ((__tmp256751
                        (lambda ()
                          (let ((__tmp256753 (lambda () (_%thunk254745%_)))
                                (__tmp256752
                                 (lambda ()
                                   (mutex-lock! gxc#__jobs-mx)
                                   (set! gxc#__available-cores
                                         (fx+ gxc#__available-cores '1))
                                   (condition-variable-signal! gxc#__jobs-cv)
                                   (mutex-unlock! gxc#__jobs-mx))))
                            (##fast-call
                             with-unwind-protect
                             __tmp256753
                             __tmp256752)))))
                   (##fast-call with-catch raise __tmp256751)))
               (begin
                 (mutex-unlock! gxc#__jobs-mx gxc#__jobs-cv)
                 (let () (declare (not safe)) (_%loop254749%_))))))
       _%name254746%_)))
  (define gxc#join!
    (lambda (_%thread254740%_)
      (let ((__tmp256755
             (lambda (_%exn254742%_)
               (if (let () (##fast-call uncaught-exception? _%exn254742%_))
                   (let ((__tmp256756
                          (let ()
                            (##fast-call
                             uncaught-exception-reason
                             _%exn254742%_))))
                     (##fast-call raise __tmp256756))
                   (let () (##fast-call raise _%exn254742%_)))))
            (__tmp256754 (lambda () (thread-join! _%thread254740%_))))
        (##fast-call with-catch __tmp256755 __tmp256754)))))
