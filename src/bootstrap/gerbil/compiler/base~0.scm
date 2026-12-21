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
     (let ((_%$%verbosity257371257373%_
            (##getenv '"GERBIL_BUILD_VERBOSE" '#f)))
       (if _%$%verbosity257371257373%_
           (let* ((_%verbosity257375%_ _%$%verbosity257371257373%_)
                  (_%$e257377%_ (string->number _%verbosity257375%_)))
             (if _%$e257377%_ _%$e257377%_ _%verbosity257375%_))
           '#f))))
  (define gxc#current-compile-optimize (make-parameter '#f))
  (define gxc#native-fixnum-bounds (cons (##least-fixnum) (##greatest-fixnum)))
  (define gxc#portable-fixnum-bounds
    (let ((_%max257370%_ (macro-max-fixnum32)))
      (cons (fxnot _%max257370%_) _%max257370%_)))
  (define gxc#current-compile-fixnum-bounds
    (make-parameter gxc#native-fixnum-bounds))
  (define gxc#compile-target-fixnum?
    (lambda (_%n257366%_)
      (let ((_%bounds257368%_
             (let ()
               (declare (not safe))
               (gxc#current-compile-fixnum-bounds))))
        (if (exact-integer? _%n257366%_)
            (<= (car _%bounds257368%_) _%n257366%_ (cdr _%bounds257368%_))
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
      (letrec ((_%hash-e257362%_
                (lambda (_%id257364%_)
                  (symbol-hash (let () (##fast-call gx#stx-e _%id257364%_))))))
        (let ()
          (##fast-call
           make-hash-table__%
           '#f
           absent-value
           absent-value
           gx#bound-identifier=?
           _%hash-e257362%_
           absent-value
           absent-value
           absent-value)))))
  (define gxc#current-compile-local-env (make-parameter '()))
  (define gxc#symbol-table::t
    (let ((__tmp257461 (list)) (__tmp257460 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#symbol-table::t
       'symbol-table
       __tmp257461
       '(gensyms bindings resolutions phase-resolutions)
       __tmp257460
       ':init!)))
  (define gxc#symbol-table?
    (let () (##fast-call __make-class-predicate gxc#symbol-table::t)))
  (define gxc#make-symbol-table
    (lambda _%$args257358%_
      (##apply make-instance gxc#symbol-table::t _%$args257358%_)))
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
    (lambda (_%$obj257333%_ _%gensyms257334%_)
      (let* ((_%$obj257343%_ _%$obj257333%_)
             (_%gensyms257348%_ _%gensyms257334%_))
        (##unchecked-structure-set!
         _%$obj257343%_
         _%gensyms257348%_
         '1
         '#f
         '#f))))
  (define gxc#symbol-table-gensyms-set!
    (lambda (_%$obj257304%_ _%gensyms257305%_)
      (let* ((_%$obj257318%_
              (let ((_%val257315%_ _%$obj257304%_))
                (if (##structure-instance-of?
                     _%val257315%_
                     'gxc#symbol-table::t)
                    _%val257315%_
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
                         _%val257315%_))
                      '#!void))))
             (_%gensyms257323%_
              (let ((_g257449_ _%gensyms257305%_))
                (if (##structure-direct-instance-of? _g257449_ 'HashTable::t)
                    _g257449_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g257449_))))))
        (gxc#__symbol-table-gensyms-set! _%$obj257318%_ _%gensyms257323%_))))
  (define gxc#__symbol-table-bindings-set!
    (lambda (_%$obj257279%_ _%bindings257280%_)
      (let* ((_%$obj257289%_ _%$obj257279%_)
             (_%bindings257294%_ _%bindings257280%_))
        (##unchecked-structure-set!
         _%$obj257289%_
         _%bindings257294%_
         '2
         '#f
         '#f))))
  (define gxc#symbol-table-bindings-set!
    (lambda (_%$obj257250%_ _%bindings257251%_)
      (let* ((_%$obj257264%_
              (let ((_%val257261%_ _%$obj257250%_))
                (if (##structure-instance-of?
                     _%val257261%_
                     'gxc#symbol-table::t)
                    _%val257261%_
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
                         _%val257261%_))
                      '#!void))))
             (_%bindings257269%_
              (let ((_g257450_ _%bindings257251%_))
                (if (##structure-direct-instance-of? _g257450_ 'HashTable::t)
                    _g257450_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g257450_))))))
        (gxc#__symbol-table-bindings-set! _%$obj257264%_ _%bindings257269%_))))
  (define gxc#__symbol-table-phase-resolutions-set!
    (lambda (_%$obj257225%_ _%phase-resolutions257226%_)
      (let* ((_%$obj257235%_ _%$obj257225%_)
             (_%phase-resolutions257240%_ _%phase-resolutions257226%_))
        (##unchecked-structure-set!
         _%$obj257235%_
         _%phase-resolutions257240%_
         '4
         '#f
         '#f))))
  (define gxc#symbol-table-phase-resolutions-set!
    (lambda (_%$obj257195%_ _%phase-resolutions257197%_)
      (let* ((_%$obj257210%_
              (let ((_%val257207%_ _%$obj257195%_))
                (if (##structure-instance-of?
                     _%val257207%_
                     'gxc#symbol-table::t)
                    _%val257207%_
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
                         _%val257207%_))
                      '#!void))))
             (_%phase-resolutions257215%_
              (let ((_g257451_ _%phase-resolutions257197%_))
                (if (##structure-direct-instance-of? _g257451_ 'HashTable::t)
                    _g257451_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g257451_))))))
        (gxc#__symbol-table-phase-resolutions-set!
         _%$obj257210%_
         _%phase-resolutions257215%_))))
  (define gxc#symbol-table:::init!
    (lambda (_%self257173%_)
      (let ((_%self257183%_ _%self257173%_))
        (if (##fx< '4 (##structure-length _%self257183%_))
            (begin
              (##unchecked-structure-set!
               _%self257183%_
               (let () (declare (not safe)) (make-hash-table-eq))
               '1
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self257183%_
               (let () (declare (not safe)) (make-hash-table-eq))
               '2
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self257183%_
               (gxc#compile-make-resolution-table)
               '3
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self257183%_
               (let () (declare (not safe)) (make-hash-table-eq))
               '4
               '#f
               '#f)
              '#!void)
            (let ((__tmp257462 (##structure-length _%self257183%_)))
              (declare (not safe))
              (error '"struct-instance-init!: too many arguments for struct"
                     _%self257183%_
                     '4
                     __tmp257462))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#symbol-table::t
     ':init!
     gxc#symbol-table:::init!
     '#f))
  (define gxc#raise-compile-error
    (lambda (_%message257042%_ _%stx257043%_ . _%details257044%_)
      (let ((_%ctx257049%_
             (let ((_%$e257046%_
                    (let ()
                      (declare (not safe))
                      (gxc#current-compile-context))))
               (if _%$e257046%_ _%$e257046%_ '(compile)))))
        (##apply gx#raise-syntax-error
                 _%ctx257049%_
                 _%message257042%_
                 _%stx257043%_
                 _%details257044%_))))
  (define gxc#current-compile-warnings-as-errors (make-parameter '#f))
  (define gxc#compiler-warning-groups
    '((specializer . #t) (traversal . #t) (fixpoint . #t) (inference . #t)))
  (define gxc#current-compile-warning-groups
    (make-parameter gxc#compiler-warning-groups))
  (define gxc#compiler-warning-option
    (lambda (_%flag257033%_)
      (let* ((_%disable?257035%_ (string-prefix? '"-Wno-" _%flag257033%_))
             (_%start257037%_ (if _%disable?257035%_ '5 '2))
             (_%group257039%_
              (##string->symbol
               (substring
                _%flag257033%_
                _%start257037%_
                (string-length _%flag257033%_)))))
        (if (assq _%group257039%_ gxc#compiler-warning-groups)
            '#!void
            (let ()
              (declare (not safe))
              (error '"Unknown compiler warning group" _%flag257033%_)))
        (cons _%group257039%_ (not _%disable?257035%_)))))
  (define gxc#compile-warning
    (lambda (_%group257028%_
             _%message257029%_
             _%stx257030%_
             .
             _%details257031%_)
      (if (let ((__tmp257463
                 (let ()
                   (declare (not safe))
                   (gxc#current-compile-warning-groups))))
            (##fast-call agetq__0 _%group257028%_ __tmp257463))
          (##apply gxc#report-compile-warning
                   _%group257028%_
                   _%message257029%_
                   _%stx257030%_
                   _%details257031%_)
          '#!void)))
  (define gxc#report-compile-warning
    (lambda (_%group257008%_
             _%message257009%_
             _%stx257010%_
             .
             _%details257011%_)
      (if (let ()
            (declare (not safe))
            (gxc#current-compile-warnings-as-errors))
          (let ((_g257452_ gxc#raise-compile-error)
                (_g257453_
                 (string-append
                  _%message257009%_
                  '" [-W"
                  (symbol->string _%group257008%_)
                  '"]"))
                (_g257454_ _%stx257010%_)
                (_g257455_ _%details257011%_))
            (if (list? _g257455_)
                (##apply _g257452_ _g257453_ _g257454_ _g257455_)
                (apply _g257452_ _g257453_ _g257454_ _g257455_)))
          (let ((_%line257026%_
                 (call-with-output-string
                  '""
                  (lambda (_%out257013%_)
                    (let ((_%$e257015%_
                           (let () (##fast-call AST-locat _%stx257010%_))))
                      (if _%$e257015%_
                          (let ((_%loc257018%_ _%$e257015%_))
                            (##display-locat _%loc257018%_ '#t _%out257013%_))
                          (display (let ((_%$e257021%_
                                          (let ()
                                            (declare (not safe))
                                            (gxc#current-compile-context))))
                                     (if _%$e257021%_ _%$e257021%_ 'gxc))
                                   _%out257013%_)))
                    (display '" warning: " _%out257013%_)
                    (display _%message257009%_ _%out257013%_)
                    (for-each
                     (lambda (_%detail257024%_)
                       (display '" " _%out257013%_)
                       (write _%detail257024%_ _%out257013%_))
                     _%details257011%_)
                    (display '" [-W" _%out257013%_)
                    (display _%group257008%_ _%out257013%_)
                    (display '"]" _%out257013%_)
                    (newline _%out257013%_)))))
            (display _%line257026%_ (current-error-port))))))
  (define gxc#compile-budgets::t
    (let ((__tmp257465 (list))
          (__tmp257464
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#compile-budgets::t
       'compile-budgets
       __tmp257465
       '(fixpoint inference reported)
       __tmp257464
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
    (lambda (_%@@keywords256956%_
             _%$%fixpoint256951256957%_
             _%$%inference256952256959%_
             _%$%reported256953256961%_)
      (let* ((_%fixpoint256964%_
              (if (eq? _%$%fixpoint256951256957%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'fixpoint:))
                  _%$%fixpoint256951256957%_))
             (_%inference256966%_
              (if (eq? _%$%inference256952256959%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'inference:))
                  _%$%inference256952256959%_))
             (_%reported256968%_
              (if (eq? _%$%reported256953256961%_ absent-value)
                  '()
                  _%$%reported256953256961%_))
             (_%fixpoint256980%_ _%fixpoint256964%_)
             (_%inference256985%_ _%inference256966%_))
        (##structure
         gxc#compile-budgets::t
         _%fixpoint256980%_
         _%inference256985%_
         _%reported256968%_))))
  (define gxc#__make-compile-budgets__@
    (letrec ((_g257469_
              (lambda (_g257470_
                       #!optional
                       (_g257472_ '#!missing-argument)
                       #!rest
                       _g257471_)
                (if (##vector? _g257470_)
                    (let _g257473_ ((_g257475_ _g257472_) (_g257476_ #f))
                      (cond ((##not (##pair? _g257475_))
                             (##apply gxc#__make-compile-budgets__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g257472_))
                            ((##keyword? (##car _g257475_))
                             (let _g257474_ ((_g257475_ _g257475_)
                                             (_g257466_ absent-value)
                                             (_g257467_ absent-value)
                                             (_g257468_ absent-value))
                               (if (##pair? _g257475_)
                                   (let ((_g257477_ (##car _g257475_))
                                         (_g257478_ (##cdr _g257475_)))
                                     (cond ((##not (##pair? _g257478_))
                                            (##apply keyword-dispatch
                                                     _g257470_
                                                     _g257469_
                                                     _g257472_))
                                           ((and (##eq? _g257477_ 'fixpoint:)
                                                 (##eq? _g257466_
                                                        absent-value))
                                            (_g257474_
                                             (##cdr _g257478_)
                                             (##car _g257478_)
                                             _g257467_
                                             _g257468_))
                                           ((and (##eq? _g257477_ 'inference:)
                                                 (##eq? _g257467_
                                                        absent-value))
                                            (_g257474_
                                             (##cdr _g257478_)
                                             _g257466_
                                             (##car _g257478_)
                                             _g257468_))
                                           ((and (##eq? _g257477_ 'reported:)
                                                 (##eq? _g257468_
                                                        absent-value))
                                            (_g257474_
                                             (##cdr _g257478_)
                                             _g257466_
                                             _g257467_
                                             (##car _g257478_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g257470_
                                                     _g257469_
                                                     _g257472_))))
                                   (if _g257476_
                                       (begin
                                         (##set-cdr! _g257476_ '())
                                         (##apply gxc#__make-compile-budgets__%
                                                  #f
                                                  _g257466_
                                                  _g257467_
                                                  _g257468_
                                                  _g257472_))
                                       (gxc#__make-compile-budgets__%
                                        #f
                                        _g257466_
                                        _g257467_
                                        _g257468_)))))
                            ((or (##eq? (##car _g257475_) '#!key)
                                 (##eq? (##car _g257475_) '#!rest))
                             (##apply keyword-dispatch
                                      _g257470_
                                      _g257469_
                                      _g257472_))
                            (else (_g257473_ (##cdr _g257475_) _g257475_))))
                    (##apply gxc#__make-compile-budgets__%
                             _g257470_
                             (symbolic-table-ref
                              _g257470_
                              'fixpoint:
                              absent-value)
                             (symbolic-table-ref
                              _g257470_
                              'inference:
                              absent-value)
                             (symbolic-table-ref
                              _g257470_
                              'reported:
                              absent-value)
                             (if (##eq? _g257472_ '#!missing-argument)
                                 _g257471_
                                 (##cons _g257472_ _g257471_)))))))
      _g257469_))
  (define gxc#__make-compile-budgets
    (lambda _%$%args256954257005%_
      (gxc#__make-compile-budgets__@
       '#(inference: fixpoint: #f #f #f #f reported: #f #f)
       _%$%args256954257005%_)))
  (define gxc#make-compile-budgets__%
    (lambda (_%@@keywords256891%_
             _%$%fixpoint256886256892%_
             _%$%inference256887256894%_
             _%$%reported256888256896%_)
      (let* ((_%fixpoint256899%_
              (if (eq? _%$%fixpoint256886256892%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'fixpoint:))
                  _%$%fixpoint256886256892%_))
             (_%inference256901%_
              (if (eq? _%$%inference256887256894%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'inference:))
                  _%$%inference256887256894%_))
             (_%reported256903%_
              (if (eq? _%$%reported256888256896%_ absent-value)
                  '()
                  _%$%reported256888256896%_))
             (_%fixpoint256919%_
              (let ((_%val256916%_ _%fixpoint256899%_))
                (if (fixnum? _%val256916%_)
                    _%val256916%_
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
                         _%val256916%_))
                      '#!void))))
             (_%inference256927%_
              (let ((_%val256924%_ _%inference256901%_))
                (if (fixnum? _%val256924%_)
                    _%val256924%_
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
                         _%val256924%_))
                      '#!void)))))
        (gxc#__make-compile-budgets__%
         '#f
         _%fixpoint256919%_
         _%inference256927%_
         _%reported256903%_))))
  (define gxc#make-compile-budgets__@
    (letrec ((_g257482_
              (lambda (_g257483_
                       #!optional
                       (_g257485_ '#!missing-argument)
                       #!rest
                       _g257484_)
                (if (##vector? _g257483_)
                    (let _g257486_ ((_g257488_ _g257485_) (_g257489_ #f))
                      (cond ((##not (##pair? _g257488_))
                             (##apply gxc#make-compile-budgets__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g257485_))
                            ((##keyword? (##car _g257488_))
                             (let _g257487_ ((_g257488_ _g257488_)
                                             (_g257479_ absent-value)
                                             (_g257480_ absent-value)
                                             (_g257481_ absent-value))
                               (if (##pair? _g257488_)
                                   (let ((_g257490_ (##car _g257488_))
                                         (_g257491_ (##cdr _g257488_)))
                                     (cond ((##not (##pair? _g257491_))
                                            (##apply keyword-dispatch
                                                     _g257483_
                                                     _g257482_
                                                     _g257485_))
                                           ((and (##eq? _g257490_ 'fixpoint:)
                                                 (##eq? _g257479_
                                                        absent-value))
                                            (_g257487_
                                             (##cdr _g257491_)
                                             (##car _g257491_)
                                             _g257480_
                                             _g257481_))
                                           ((and (##eq? _g257490_ 'inference:)
                                                 (##eq? _g257480_
                                                        absent-value))
                                            (_g257487_
                                             (##cdr _g257491_)
                                             _g257479_
                                             (##car _g257491_)
                                             _g257481_))
                                           ((and (##eq? _g257490_ 'reported:)
                                                 (##eq? _g257481_
                                                        absent-value))
                                            (_g257487_
                                             (##cdr _g257491_)
                                             _g257479_
                                             _g257480_
                                             (##car _g257491_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g257483_
                                                     _g257482_
                                                     _g257485_))))
                                   (if _g257489_
                                       (begin
                                         (##set-cdr! _g257489_ '())
                                         (##apply gxc#make-compile-budgets__%
                                                  #f
                                                  _g257479_
                                                  _g257480_
                                                  _g257481_
                                                  _g257485_))
                                       (gxc#make-compile-budgets__%
                                        #f
                                        _g257479_
                                        _g257480_
                                        _g257481_)))))
                            ((or (##eq? (##car _g257488_) '#!key)
                                 (##eq? (##car _g257488_) '#!rest))
                             (##apply keyword-dispatch
                                      _g257483_
                                      _g257482_
                                      _g257485_))
                            (else (_g257486_ (##cdr _g257488_) _g257488_))))
                    (##apply gxc#make-compile-budgets__%
                             _g257483_
                             (symbolic-table-ref
                              _g257483_
                              'fixpoint:
                              absent-value)
                             (symbolic-table-ref
                              _g257483_
                              'inference:
                              absent-value)
                             (symbolic-table-ref
                              _g257483_
                              'reported:
                              absent-value)
                             (if (##eq? _g257485_ '#!missing-argument)
                                 _g257484_
                                 (##cons _g257485_ _g257484_)))))))
      _g257482_))
  (define gxc#make-compile-budgets
    (lambda _%$%args256889256947%_
      (gxc#make-compile-budgets__@
       '#(inference: fixpoint: #f #f #f #f reported: #f #f)
       _%$%args256889256947%_)))
  (define gxc#__compile-budgets-fixpoint-set!
    (lambda (_%$obj256860%_ _%fixpoint256861%_)
      (let* ((_%$obj256870%_ _%$obj256860%_)
             (_%fixpoint256875%_ _%fixpoint256861%_))
        (##unchecked-structure-set!
         _%$obj256870%_
         _%fixpoint256875%_
         '1
         '#f
         '#f))))
  (define gxc#compile-budgets-fixpoint-set!
    (lambda (_%$obj256828%_ _%fixpoint256829%_)
      (let* ((_%$obj256842%_
              (let ((_%val256839%_ _%$obj256828%_))
                (if (##structure-direct-instance-of?
                     _%val256839%_
                     'gxc#compile-budgets::t)
                    _%val256839%_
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
                         _%val256839%_))
                      '#!void))))
             (_%fixpoint256850%_
              (let ((_%val256847%_ _%fixpoint256829%_))
                (if (fixnum? _%val256847%_)
                    _%val256847%_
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
                         _%val256847%_))
                      '#!void)))))
        (gxc#__compile-budgets-fixpoint-set!
         _%$obj256842%_
         _%fixpoint256850%_))))
  (define gxc#__compile-budgets-inference-set!
    (lambda (_%$obj256803%_ _%inference256804%_)
      (let* ((_%$obj256813%_ _%$obj256803%_)
             (_%inference256818%_ _%inference256804%_))
        (##unchecked-structure-set!
         _%$obj256813%_
         _%inference256818%_
         '2
         '#f
         '#f))))
  (define gxc#compile-budgets-inference-set!
    (lambda (_%$obj256770%_ _%inference256772%_)
      (let* ((_%$obj256785%_
              (let ((_%val256782%_ _%$obj256770%_))
                (if (##structure-direct-instance-of?
                     _%val256782%_
                     'gxc#compile-budgets::t)
                    _%val256782%_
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
                         _%val256782%_))
                      '#!void))))
             (_%inference256793%_
              (let ((_%val256790%_ _%inference256772%_))
                (if (fixnum? _%val256790%_)
                    _%val256790%_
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
                         _%val256790%_))
                      '#!void)))))
        (gxc#__compile-budgets-inference-set!
         _%$obj256785%_
         _%inference256793%_))))
  (define gxc#compiler-budgets
    (lambda (_%opts256732%_)
      (letrec ((_%limit256734%_
                (lambda (_%key256765%_ _%default256766%_)
                  (let ((_%n256768%_
                         (let ()
                           (##fast-call
                            pgetq__case1
                            _%key256765%_
                            _%opts256732%_
                            _%default256766%_))))
                    (if (and (fixnum? _%n256768%_) (##fxpositive? _%n256768%_))
                        '#!void
                        (let ()
                          (declare (not safe))
                          (error '"Expected a positive compiler budget"
                                 _%key256765%_
                                 _%n256768%_)))
                    _%n256768%_))))
        (let* ((_%fixpoint256736%_
                (let ()
                  (declare (not safe))
                  (_%limit256734%_ 'fixpoint-budget: '32)))
               (_%inference256739%_
                (let ()
                  (declare (not safe))
                  (_%limit256734%_ 'inference-budget: '16384)))
               (_%reported256742%_ '())
               (_%fixpoint256749%_
                (let ((_%val256746%_ _%fixpoint256736%_)) _%val256746%_))
               (_%inference256761%_
                (let ((_%val256758%_ _%inference256739%_)) _%val256758%_)))
          (gxc#__make-compile-budgets__%
           '#f
           _%fixpoint256749%_
           _%inference256761%_
           _%reported256742%_)))))
  (define gxc#current-compile-budgets
    (make-parameter (gxc#compiler-budgets '())))
  (define gxc#warn-budget-exhausted
    (lambda (_%group256675%_
             _%limit256676%_
             _%stx256677%_
             _%message256678%_
             .
             _%details256679%_)
      (let ((_%budgets256681%_
             (let () (declare (not safe)) (gxc#current-compile-budgets))))
        (if (and (let () (declare (not safe)) (gxc#current-compile-context))
                 (let ((__tmp257492
                        (let ()
                          (declare (not safe))
                          (gxc#current-compile-warning-groups))))
                   (##fast-call agetq__0 _%group256675%_ __tmp257492))
                 (not (memq _%group256675%_
                            (##unchecked-structure-ref
                             _%budgets256681%_
                             '3
                             '#f
                             '#f))))
            (begin
              (##unchecked-structure-set!
               _%budgets256681%_
               (cons _%group256675%_
                     (##unchecked-structure-ref _%budgets256681%_ '3 '#f '#f))
               '3
               '#f
               '#f)
              (let ((_%site256730%_
                     (let ((_%$e256685%_ _%stx256677%_))
                       (if _%$e256685%_
                           _%$e256685%_
                           (let* ((_%$%g256687256699%_
                                   (let ()
                                     (declare (not safe))
                                     (gxc#current-compile-context)))
                                  (_%$%else256689256707%_ (lambda () '#f))
                                  (_%$%K256691256712%_
                                   (lambda (_%source256710%_)
                                     (let ()
                                       (##fast-call
                                        gx#stx-wrap-source
                                        _%group256675%_
                                        _%source256710%_)))))
                             (if (pair? _%$%g256687256699%_)
                                 (let ((_%$%hd256692256715%_
                                        (##car _%$%g256687256699%_)))
                                   (if (pair? _%$%hd256692256715%_)
                                       (let ((_%$%hd256694256718%_
                                              (##car _%$%hd256692256715%_))
                                             (_%$%tl256695256720%_
                                              (##cdr _%$%hd256692256715%_)))
                                         (if (##eq? _%$%hd256694256718%_ '@)
                                             (if (pair? _%$%tl256695256720%_)
                                                 (let ((_%$%hd256696256723%_
                                                        (##car _%$%tl256695256720%_))
                                                       (_%$%tl256697256725%_
                                                        (##cdr _%$%tl256695256720%_)))
                                                   (let ((_%source256728%_
                                                          _%$%hd256696256723%_))
                                                     (if (null? _%$%tl256697256725%_)
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%$%K256691256712%_
                                                            _%source256728%_))
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%$%else256689256707%_)))))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%else256689256707%_)))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else256689256707%_))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%else256689256707%_))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%else256689256707%_))))))))
                (##apply gxc#report-compile-warning
                         _%group256675%_
                         (string-append
                          '"-"
                          (symbol->string _%group256675%_)
                          '"-budget "
                          (number->string _%limit256676%_)
                          '" exhausted, "
                          _%message256678%_)
                         _%site256730%_
                         _%details256679%_)))
            '#!void))))
  (define gxc#CompilerBug::t
    (let ((__tmp257493 (list Error::t)))
      (##fast-call
       make-class-type
       'gxc#CompilerBug::t
       'CompilerBug
       __tmp257493
       '()
       '((transparent: . #t))
       ':init!)))
  (define gxc#CompilerBug?
    (let () (##fast-call __make-class-predicate gxc#CompilerBug::t)))
  (define gxc#make-CompilerBug
    (lambda _%$args256672%_
      (##apply make-instance gxc#CompilerBug::t _%$args256672%_)))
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
    (lambda (_%where256523%_
             _%origin256524%_
             _%message256525%_
             _%irritants256526%_)
      (let* ((_%message256535%_ _%message256525%_)
             (_%irritants256540%_ _%irritants256526%_)
             (__tmp257494
              (let ((__obj257458
                     (##structure gxc#CompilerBug::t '#f '#f '#f '#f)))
                (let ((__tmp257496
                       (##string-append '"BUG: " _%message256535%_))
                      (__tmp257495
                       (cons _%origin256524%_
                             (cons 'compilation-context:
                                   (cons (let ()
                                           (declare (not safe))
                                           (gxc#current-compile-context))
                                         _%irritants256540%_)))))
                  (declare (not safe))
                  (gxc#CompilerBug:::init!
                   __obj257458
                   __tmp257496
                   'where:
                   _%where256523%_
                   'irritants:
                   __tmp257495))
                __obj257458)))
        (##fast-call raise __tmp257494))))
  (define gxc#raise-compiler-bug
    (lambda (_%where256488%_
             _%origin256489%_
             _%message256490%_
             _%irritants256491%_)
      (let* ((_%message256503%_
              (let ((_%val256500%_ _%message256490%_))
                (if (string? _%val256500%_)
                    _%val256500%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/base.ss\"@204.40-204.47"
                         'contract:
                         '(string? val)
                         'value:
                         _%val256500%_))
                      '#!void))))
             (_%irritants256513%_
              (let ((_%val256508%_ _%irritants256491%_))
                (if (let () (##fast-call list-of?__1 true _%val256508%_))
                    _%val256508%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/base.ss\"@204.60-204.69"
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val256508%_))
                      '#!void)))))
        (gxc#__raise-compiler-bug
         _%where256488%_
         _%origin256489%_
         _%message256503%_
         _%irritants256513%_))))
  (define gxc#verbose
    (lambda _%args256485%_
      (if (let () (declare (not safe)) (gxc#current-compile-verbose))
          (let ((__tmp257497 (lambda () (##apply displayln _%args256485%_))))
            (##fast-call with-lock gxc#__verbose-mutex __tmp257497))
          '#!void)))
  (define gxc#__verbose-mutex (make-mutex 'compiler/driver))
  (define gxc#module-path-reserved-chars '":#<>&!?*;()[]{}|'`\"\\")
  (define gxc#module-id->path-string
    (lambda (_%id256467%_)
      (let* ((_%str256469%_
              (if (symbol? _%id256467%_)
                  (##symbol->string _%id256467%_)
                  _%id256467%_))
             (_%len256471%_ (string-length _%str256469%_))
             (_%res256473%_ (##make-string _%len256471%_)))
        (let _%lp256476%_ ((_%i256478%_ '0))
          (if (##fx< _%i256478%_ _%len256471%_)
              (let* ((_%char256480%_ (string-ref _%str256469%_ _%i256478%_))
                     (_%xchar256482%_
                      (if (let ()
                            (##fast-call
                             string-index__0
                             gxc#module-path-reserved-chars
                             _%char256480%_))
                          '#\_
                          _%char256480%_)))
                (if (and (string? _%res256473%_)
                         (##mutable? _%res256473%_)
                         (##fx< _%i256478%_ (##string-length _%res256473%_)))
                    (begin
                      (##string-set! _%res256473%_ _%i256478%_ _%xchar256482%_)
                      '#!void)
                    (string-set! _%res256473%_ _%i256478%_ _%xchar256482%_))
                (let ((__tmp257498 (fx+ _%i256478%_ '1)))
                  (declare (not safe))
                  (_%lp256476%_ __tmp257498)))
              _%res256473%_)))))
  (define gxc#compile-module-output-base
    (lambda (_%ctx256453%_)
      (let* ((_%name256455%_
              (gxc#module-id->path-string
               (##structure-ref _%ctx256453%_ '1 gx#expander-context::t '#f)))
             (_%$e256457%_
              (let () (declare (not safe)) (gxc#current-compile-output-dir))))
        (if _%$e256457%_
            (path-expand _%name256455%_ _%$e256457%_)
            (let ((_%source256465%_
                   (##structure-ref
                    _%ctx256453%_
                    '7
                    gx#module-context::t
                    '#f)))
              (path-expand
               (path-strip-directory _%name256455%_)
               (path-directory
                (if (string? _%source256465%_)
                    _%source256465%_
                    (last _%source256465%_)))))))))
  (define gxc#map*
    (lambda (_%proc256395%_ _%maybe-improper-list256396%_)
      (let _%recur256398%_ ((_%rest256400%_ _%maybe-improper-list256396%_))
        (let* ((_%$%rest256401256412%_ _%rest256400%_)
               (_%$%E256405256416%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%rest256401256412%_
                           '([hd . rest])
                           '([])
                           '(tail)))
                  '#!void)))
          (let ((_%$%K256408256441%_
                 (lambda (_%rest256438%_ _%hd256439%_)
                   (cons (_%proc256395%_ _%hd256439%_)
                         (let ()
                           (declare (not safe))
                           (_%recur256398%_ _%rest256438%_)))))
                (_%$%K256407256432%_ (lambda () '()))
                (_%$%K256406256422%_
                 (lambda (_%tail256420%_) (_%proc256395%_ _%tail256420%_))))
            (let ((_%$%try-match256403256435%_
                   (lambda ()
                     (if (null? _%$%rest256401256412%_)
                         (let () (declare (not safe)) (_%$%K256407256432%_))
                         (let ((_%tail256425%_ _%$%rest256401256412%_))
                           (declare (not safe))
                           (_%proc256395%_ _%tail256425%_))))))
              (if (pair? _%$%rest256401256412%_)
                  (let ((_%$%tl256410256446%_ (##cdr _%$%rest256401256412%_))
                        (_%$%hd256409256444%_ (##car _%$%rest256401256412%_)))
                    (let ((_%hd256449%_ _%$%hd256409256444%_)
                          (_%rest256451%_ _%$%tl256410256446%_))
                      (let ()
                        (declare (not safe))
                        (_%$%K256408256441%_ _%rest256451%_ _%hd256449%_))))
                  (let ()
                    (declare (not safe))
                    (_%$%try-match256403256435%_)))))))))
  (define gxc#symbol-in-local-scope?
    (lambda (_%sym256390%_)
      (let ((_%$e256392%_ (not (gxc#gensym-reference? _%sym256390%_))))
        (if _%$e256392%_
            _%$e256392%_
            (memq _%sym256390%_
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-local-env)))))))
  (define gxc#gensym-reference?
    (lambda (_%sym256386%_)
      (let ((_%str256388%_ (symbol->string _%sym256386%_)))
        (if (##string-prefix? '"_%" _%str256388%_)
            (##string-suffix? '"%_" _%str256388%_)
            '#f))))
  (define gxc#compile-make-resolution-table
    (lambda ()
      (letrec ((_%hash-id256368%_
                (lambda (_%id256384%_)
                  (##fxxor (symbol-hash
                            (##unchecked-structure-ref
                             _%id256384%_
                             '1
                             '#f
                             '#f))
                           (eq?-hash
                            (##unchecked-structure-ref
                             (##unchecked-structure-ref
                              _%id256384%_
                              '3
                              '#f
                              '#f)
                             '1
                             '#f
                             '#f)))))
               (_%same-marks?256369%_
                (lambda (_%x256378%_ _%y256379%_)
                  (let ((_%$e256381%_ (eq? _%x256378%_ _%y256379%_)))
                    (if _%$e256381%_
                        _%$e256381%_
                        (if (pair? _%x256378%_)
                            (if (pair? _%y256379%_)
                                (if (eq? (##car _%x256378%_)
                                         (##car _%y256379%_))
                                    (let ((__tmp257500 (##cdr _%x256378%_))
                                          (__tmp257499 (##cdr _%y256379%_)))
                                      (declare (not safe))
                                      (_%same-marks?256369%_
                                       __tmp257500
                                       __tmp257499))
                                    '#f)
                                '#f)
                            '#f)))))
               (_%same-id?256370%_
                (lambda (_%x256372%_ _%y256373%_)
                  (let ((_%$e256375%_ (eq? _%x256372%_ _%y256373%_)))
                    (if _%$e256375%_
                        _%$e256375%_
                        (if (eq? (##unchecked-structure-ref
                                  _%x256372%_
                                  '1
                                  '#f
                                  '#f)
                                 (##unchecked-structure-ref
                                  _%y256373%_
                                  '1
                                  '#f
                                  '#f))
                            (if (eq? (##unchecked-structure-ref
                                      _%x256372%_
                                      '3
                                      '#f
                                      '#f)
                                     (##unchecked-structure-ref
                                      _%y256373%_
                                      '3
                                      '#f
                                      '#f))
                                (let ((__tmp257502
                                       (##unchecked-structure-ref
                                        _%x256372%_
                                        '4
                                        '#f
                                        '#f))
                                      (__tmp257501
                                       (##unchecked-structure-ref
                                        _%y256373%_
                                        '4
                                        '#f
                                        '#f)))
                                  (declare (not safe))
                                  (_%same-marks?256369%_
                                   __tmp257502
                                   __tmp257501))
                                '#f)
                            '#f))))))
        (let ()
          (##fast-call
           make-raw-table__0
           '#f
           _%hash-id256368%_
           _%same-id?256370%_)))))
  (define gxc#compile-resolution-table
    (lambda (_%symbols256277%_ _%phi256278%_)
      (if (fxzero? _%phi256278%_)
          (##unchecked-structure-ref _%symbols256277%_ '3 '#f '#f)
          (let* ((_%phases256280%_
                  (##unchecked-structure-ref _%symbols256277%_ '4 '#f '#f))
                 (_%$e256315%_
                  (let* ((_%h256289%_ _%phases256280%_)
                         (_%key256292%_ _%phi256278%_)
                         (_%key256313%_
                          (let ((_%owner256305%_ _%h256289%_)
                                (_%candidate256307%_ _%key256292%_))
                            _%candidate256307%_)))
                    (##fast-call __hash-get _%h256289%_ _%key256313%_))))
            (if _%$e256315%_
                _%$e256315%_
                (let ((_%bindings256318%_ (gxc#compile-make-resolution-table)))
                  (let* ((_%h256327%_ _%phases256280%_)
                         (_%key256330%_ _%phi256278%_)
                         (_%value256333%_ _%bindings256318%_)
                         (_%key256355%_
                          (let ((_%owner256347%_ _%h256327%_)
                                (_%candidate256349%_ _%key256330%_))
                            _%candidate256349%_))
                         (_%value256365%_
                          (let ((_%owner256357%_ _%h256327%_)
                                (_%candidate256359%_ _%value256333%_))
                            _%candidate256359%_)))
                    (##fast-call
                     __hash-put!
                     _%h256327%_
                     _%key256355%_
                     _%value256365%_))
                  _%bindings256318%_))))))
  (define gxc#compile-resolve-identifier
    (lambda (_%id256253%_)
      (let ((_%$e256256%_
             (if (##structure-direct-instance-of?
                  _%id256253%_
                  'gx#syntax-quote::t)
                 (let ()
                   (declare (not safe))
                   (gxc#current-compile-symbol-table))
                 '#f)))
        (if _%$e256256%_
            (let* ((_%symbols256259%_ _%$e256256%_)
                   (_%phi256261%_
                    (let () (declare (not safe)) (gx#current-expander-phi)))
                   (_%$e256263%_
                    (let ()
                      (##fast-call
                       gx#core-terminal-binding
                       _%id256253%_
                       _%phi256261%_))))
              (if _%$e256263%_
                  _%$e256263%_
                  (let* ((_%table256266%_
                          (gxc#compile-resolution-table
                           _%symbols256259%_
                           _%phi256261%_))
                         (_%$e256268%_
                          (let ()
                            (##fast-call
                             raw-table-ref
                             _%table256266%_
                             _%id256253%_
                             '#f))))
                    (if _%$e256268%_
                        _%$e256268%_
                        (let ((_%$%binding256270256272%_
                               (let ()
                                 (##fast-call
                                  gx#resolve-identifier__1
                                  _%id256253%_
                                  _%phi256261%_))))
                          (if _%$%binding256270256272%_
                              (let ((_%binding256274%_
                                     _%$%binding256270256272%_))
                                (let ()
                                  (##fast-call
                                   raw-table-set!
                                   _%table256266%_
                                   _%id256253%_
                                   _%binding256274%_))
                                _%binding256274%_)
                              '#f))))))
            (let () (##fast-call gx#resolve-identifier__0 _%id256253%_))))))
  (define gxc#compile-free-identifier=?
    (lambda (_%x256250%_ _%y256251%_)
      (let ((__tmp257504 (gxc#compile-resolve-identifier _%x256250%_))
            (__tmp257503 (gxc#compile-resolve-identifier _%y256251%_)))
        (##fast-call
         gx#compile-resolved-identifier=?
         _%x256250%_
         _%y256251%_
         __tmp257504
         __tmp257503))))
  (define gxc#compile-syntax-local-e__%
    (lambda (_%stx256237%_ _%E256238%_)
      (let ((__tmp257505 (gxc#compile-resolve-identifier _%stx256237%_)))
        (##fast-call
         gx#compile-resolved-syntax-e
         _%stx256237%_
         _%E256238%_
         __tmp257505))))
  (define gxc#compile-syntax-local-e__0
    (lambda (_%stx256243%_)
      (let ((_%E256245%_ gx#raise-syntax-ref-error))
        (gxc#compile-syntax-local-e__% _%stx256243%_ _%E256245%_))))
  (define gxc#compile-syntax-local-e
    (lambda (_g257506_ #!optional (_g257507_ '#!missing-argument))
      (cond ((##eq? _g257507_ '#!missing-argument)
             (gxc#compile-syntax-local-e__0 _g257506_))
            (else (gxc#compile-syntax-local-e__% _g257506_ _g257507_)))))
  (define gxc#compile-syntax-local-value
    (lambda (_%stx256233%_ _%E256234%_)
      (let ((__tmp257508
             (gxc#compile-syntax-local-e__% _%stx256233%_ _%E256234%_)))
        (##fast-call gx#compile-unwrap-expander-value __tmp257508))))
  (define gxc#compile-bind-runtime!
    (lambda (_%id256190%_)
      (let ((_%$%prior256191256193%_
             (gxc#compile-resolve-identifier _%id256190%_)))
        (if _%$%prior256191256193%_
            (let* ((_%prior256197%_ _%$%prior256191256193%_)
                   (_%where256200%_ 'compile-bind-runtime!)
                   (_%origin256203%_ _%id256190%_)
                   (_%message256206%_
                    '"Generated identifier already has a binding")
                   (_%irritants256209%_
                    (cons (let () (##fast-call gx#stx-e _%id256190%_))
                          (cons (##unchecked-structure-ref
                                 _%prior256197%_
                                 '1
                                 '#f
                                 '#f)
                                '())))
                   (_%message256216%_
                    (let ((_%val256213%_ _%message256206%_)) _%val256213%_))
                   (_%irritants256229%_
                    (let ((_%val256224%_ _%irritants256209%_))
                      (if (let () (##fast-call list-of?__1 true _%val256224%_))
                          _%val256224%_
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
                               _%val256224%_))
                            '#!void)))))
              (gxc#__raise-compiler-bug
               _%where256200%_
               _%origin256203%_
               _%message256216%_
               _%irritants256229%_))
            '#f))
      (let () (##fast-call gx#core-bind-runtime!__0 _%id256190%_))))
  (define gxc#generate-runtime-binding-id
    (lambda (_%id256031%_)
      (let ((_%$e256033%_
             (if (##structure-direct-instance-of?
                  _%id256031%_
                  'gx#syntax-quote::t)
                 (gxc#compile-resolve-identifier _%id256031%_)
                 '#f)))
        (if _%$e256033%_
            (let ((_%bind256036%_ _%$e256033%_))
              (let ((_%eid256038%_
                     (##unchecked-structure-ref _%bind256036%_ '1 '#f '#f))
                    (_%ht256039%_
                     (##structure-ref
                      (let ()
                        (declare (not safe))
                        (gxc#current-compile-symbol-table))
                      '2
                      gxc#symbol-table::t
                      '#f)))
                (if (let () (##fast-call interned-symbol? _%eid256038%_))
                    _%eid256038%_
                    (let ((_%$e256077%_
                           (let* ((_%h256051%_ _%ht256039%_)
                                  (_%key256054%_ _%eid256038%_)
                                  (_%key256075%_
                                   (let ((_%owner256067%_ _%h256051%_)
                                         (_%candidate256069%_ _%key256054%_))
                                     _%candidate256069%_)))
                             (##fast-call
                              __hash-get
                              _%h256051%_
                              _%key256075%_))))
                      (if _%$e256077%_
                          _%$e256077%_
                          (if (##structure-instance-of?
                               _%bind256036%_
                               'gx#local-binding::t)
                              (let ((_%gid256081%_
                                     (gxc#generate-runtime-gensym-reference__0
                                      _%eid256038%_)))
                                (let* ((_%h256091%_ _%ht256039%_)
                                       (_%key256094%_ _%eid256038%_)
                                       (_%value256097%_ _%gid256081%_)
                                       (_%key256119%_
                                        (let ((_%owner256111%_ _%h256091%_)
                                              (_%candidate256113%_
                                               _%key256094%_))
                                          _%candidate256113%_))
                                       (_%value256129%_
                                        (let ((_%owner256121%_ _%h256091%_)
                                              (_%candidate256123%_
                                               _%value256097%_))
                                          _%candidate256123%_)))
                                  (##fast-call
                                   __hash-put!
                                   _%h256091%_
                                   _%key256119%_
                                   _%value256129%_))
                                _%gid256081%_)
                              (if (##structure-instance-of?
                                   _%bind256036%_
                                   'gx#module-binding::t)
                                  (let ((_%gid256138%_
                                         (let ((_%$e256132%_
                                                (##structure-ref
                                                 (##unchecked-structure-ref
                                                  _%bind256036%_
                                                  '8
                                                  '#f
                                                  '#f)
                                                 '6
                                                 gx#module-context::t
                                                 '#f)))
                                           (if _%$e256132%_
                                               (let ((_%ns256135%_
                                                      _%$e256132%_))
                                                 (declare (not safe))
                                                 (make-symbol__1
                                                  _%ns256135%_
                                                  '"#"
                                                  _%eid256038%_))
                                               (gxc#generate-runtime-gensym-reference__0
                                                _%eid256038%_)))))
                                    (let* ((_%h256147%_ _%ht256039%_)
                                           (_%key256150%_ _%eid256038%_)
                                           (_%value256153%_ _%gid256138%_)
                                           (_%key256175%_
                                            (let ((_%owner256167%_ _%h256147%_)
                                                  (_%candidate256169%_
                                                   _%key256150%_))
                                              _%candidate256169%_))
                                           (_%value256185%_
                                            (let ((_%owner256177%_ _%h256147%_)
                                                  (_%candidate256179%_
                                                   _%value256153%_))
                                              _%candidate256179%_)))
                                      (##fast-call
                                       __hash-put!
                                       _%h256147%_
                                       _%key256175%_
                                       _%value256185%_))
                                    _%gid256138%_)
                                  (gxc#raise-compile-error
                                   '"Cannot compile reference to uninterned binding"
                                   _%id256031%_
                                   _%eid256038%_
                                   _%bind256036%_))))))))
            (if (let ((__tmp257509
                       (let () (##fast-call gx#stx-e _%id256031%_))))
                  (##fast-call interned-symbol? __tmp257509))
                (let () (##fast-call gx#stx-e _%id256031%_))
                (gxc#raise-compile-error
                 '"Cannot compile reference to uninterned identifier"
                 _%id256031%_))))))
  (define gxc#generate-runtime-binding-id*
    (lambda (_%id256029%_)
      (if (let () (##fast-call gx#identifier? _%id256029%_))
          (gxc#generate-runtime-binding-id _%id256029%_)
          (gxc#generate-runtime-temporary__0))))
  (define gxc#generate-runtime-temporary__%
    (lambda (_%top256016%_)
      (if _%top256016%_
          (let ((_%ns256018%_
                 (##structure-ref
                  (let ((__tmp257510
                         (let ()
                           (declare (not safe))
                           (gx#current-expander-context))))
                    (##fast-call gx#core-context-top__1 __tmp257510))
                  '6
                  gx#module-context::t
                  '#f))
                (_%phi256019%_
                 (let () (declare (not safe)) (gx#current-expander-phi))))
            (if _%ns256018%_
                (if (fxpositive? _%phi256019%_)
                    (let ((__tmp257512 (number->string _%phi256019%_))
                          (__tmp257511 (##gensym)))
                      (declare (not safe))
                      (make-symbol__1
                       _%ns256018%_
                       '"["
                       __tmp257512
                       '"]#_"
                       __tmp257511
                       '"_"))
                    (let ((__tmp257513 (##gensym)))
                      (declare (not safe))
                      (make-symbol__1 _%ns256018%_ '"#_" __tmp257513 '"_")))
                (if (fxpositive? _%phi256019%_)
                    (let ((__tmp257515 (number->string _%phi256019%_))
                          (__tmp257514 (##gensym)))
                      (declare (not safe))
                      (make-symbol__1
                       '"["
                       __tmp257515
                       '"]#_"
                       __tmp257514
                       '"_"))
                    (let ((__tmp257516 (##gensym)))
                      (declare (not safe))
                      (make-symbol__1 '"_" __tmp257516 '"_")))))
          (let ((__tmp257517 (##gensym)))
            (declare (not safe))
            (make-symbol__1 '"_" __tmp257517 '"_")))))
  (define gxc#generate-runtime-temporary__0
    (lambda ()
      (let ((_%top256025%_ '#f))
        (gxc#generate-runtime-temporary__% _%top256025%_))))
  (define gxc#generate-runtime-temporary
    (lambda (#!optional (_g257518_ '#!missing-argument))
      (cond ((##eq? _g257518_ '#!missing-argument)
             (gxc#generate-runtime-temporary__0))
            (else (gxc#generate-runtime-temporary__% _g257518_)))))
  (define gxc#generate-runtime-gensym-reference__%
    (lambda (_%sym255831%_ _%quote?255832%_)
      (let* ((_%ht255834%_
              (##structure-ref
               (let () (declare (not safe)) (gxc#current-compile-symbol-table))
               '1
               gxc#symbol-table::t
               '#f))
             (_%$e255869%_
              (let* ((_%h255843%_ _%ht255834%_)
                     (_%key255846%_ _%sym255831%_)
                     (_%key255867%_
                      (let ((_%owner255859%_ _%h255843%_)
                            (_%candidate255861%_ _%key255846%_))
                        _%candidate255861%_)))
                (##fast-call __hash-get _%h255843%_ _%key255867%_))))
        (if _%$e255869%_
            _%$e255869%_
            (let _%loop255873%_ ((_%name255875%_ _%sym255831%_))
              (let ((_%g255877%_
                     (if _%quote?255832%_
                         (let ((__tmp257519
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-timestamp))))
                           (declare (not safe))
                           (make-symbol__1
                            '"__"
                            _%name255875%_
                            '"__"
                            __tmp257519))
                         (let ()
                           (declare (not safe))
                           (make-symbol__1 '"_%" _%name255875%_ '"%_")))))
                (if (let* ((_%h255889%_ _%ht255834%_)
                           (_%key255892%_ _%g255877%_)
                           (_%key255913%_
                            (let ((_%owner255905%_ _%h255889%_)
                                  (_%candidate255907%_ _%key255892%_))
                              _%candidate255907%_)))
                      (##fast-call __hash-get _%h255889%_ _%key255913%_))
                    (let ((__tmp257520
                           (let ()
                             (declare (not safe))
                             (make-symbol__1 _%name255875%_ '"_"))))
                      (declare (not safe))
                      (_%loop255873%_ __tmp257520))
                    (begin
                      (let* ((_%h255920%_ _%ht255834%_)
                             (_%key255923%_ _%g255877%_)
                             (_%value255926%_ _%sym255831%_)
                             (_%key255948%_
                              (let ((_%owner255940%_ _%h255920%_)
                                    (_%candidate255942%_ _%key255923%_))
                                _%candidate255942%_))
                             (_%value255958%_
                              (let ((_%owner255950%_ _%h255920%_)
                                    (_%candidate255952%_ _%value255926%_))
                                _%candidate255952%_)))
                        (##fast-call
                         __hash-put!
                         _%h255920%_
                         _%key255948%_
                         _%value255958%_))
                      (let* ((_%h255965%_ _%ht255834%_)
                             (_%key255968%_ _%sym255831%_)
                             (_%value255971%_ _%g255877%_)
                             (_%key255993%_
                              (let ((_%owner255985%_ _%h255965%_)
                                    (_%candidate255987%_ _%key255968%_))
                                _%candidate255987%_))
                             (_%value256003%_
                              (let ((_%owner255995%_ _%h255965%_)
                                    (_%candidate255997%_ _%value255971%_))
                                _%candidate255997%_)))
                        (##fast-call
                         __hash-put!
                         _%h255965%_
                         _%key255993%_
                         _%value256003%_))
                      _%g255877%_))))))))
  (define gxc#generate-runtime-gensym-reference__0
    (lambda (_%sym256008%_)
      (let ((_%quote?256010%_ '#f))
        (gxc#generate-runtime-gensym-reference__%
         _%sym256008%_
         _%quote?256010%_))))
  (define gxc#generate-runtime-gensym-reference
    (lambda (_g257521_ #!optional (_g257522_ '#!missing-argument))
      (cond ((##eq? _g257522_ '#!missing-argument)
             (gxc#generate-runtime-gensym-reference__0 _g257521_))
            (else
             (gxc#generate-runtime-gensym-reference__% _g257521_ _g257522_)))))
  (define gxc#generate-runtime-identifier
    (lambda (_%id255828%_)
      (gxc#generate-runtime-identifier-key
       (let () (##fast-call gx#core-identifier-key _%id255828%_)))))
  (define gxc#generate-runtime-identifier-key
    (lambda (_%key255745%_)
      (if (let () (##fast-call interned-symbol? _%key255745%_))
          _%key255745%_
          (if (uninterned-symbol? _%key255745%_)
              (gxc#generate-runtime-gensym-reference__0 _%key255745%_)
              (let* ((_%$%key255749255756%_ _%key255745%_)
                     (_%$%E255751255760%_
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (error '"No clause matching"
                                 _%$%key255749255756%_
                                 '([eid . mark])))
                        '#!void))
                     (_%$%K255752255816%_
                      (lambda (_%mark255763%_ _%eid255764%_)
                        (let ((_%$e255766%_
                               (##structure-ref
                                _%mark255763%_
                                '1
                                gx#expander-mark::t
                                '#f)))
                          (if _%$e255766%_
                              (let* ((_%ht255769%_ _%$e255766%_)
                                     (_%$e255809%_
                                      (let* ((_%h255783%_ _%ht255769%_)
                                             (_%key255786%_ _%eid255764%_))
                                        (if (##structure-instance-of?
                                             _%h255783%_
                                             'Table::template::t)
                                            (let ((_%key255807%_
                                                   (let ((_%owner255799%_
                                                          _%h255783%_)
                                                         (_%candidate255801%_
                                                          _%key255786%_))
                                                     ((let* ((_%obj255804%_
                                                              _%owner255799%_)
                                                             (__method257459
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         method-ref
                         _%obj255804%_
                         '|[:0:]#Table::check-argument-0|))))
                (if __method257459
                    (let ()
                      (declare (not safe))
                      (__method257459 _%obj255804%_))
                    (begin
                      (let ()
                        (declare (not safe))
                        (error '"Missing method"
                               _%obj255804%_
                               '|[:0:]#Table::check-argument-0|))
                      '#!void)))
              _%candidate255801%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (##fast-call
                                               __hash-get
                                               _%h255783%_
                                               _%key255807%_))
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
                                                 _%h255783%_))
                                              '#!void)))))
                                (if _%$e255809%_
                                    (let ((_%id255812%_ _%$e255809%_))
                                      (if (let ()
                                            (##fast-call
                                             interned-symbol?
                                             _%id255812%_))
                                          _%id255812%_
                                          (gxc#generate-runtime-gensym-reference__0
                                           _%id255812%_)))
                                    (gxc#generate-runtime-identifier-key
                                     _%eid255764%_)))
                              (gxc#generate-runtime-identifier-key
                               _%eid255764%_))))))
                (if (pair? _%$%key255749255756%_)
                    (let ((_%$%hd255753255819%_ (##car _%$%key255749255756%_))
                          (_%$%tl255754255821%_ (##cdr _%$%key255749255756%_)))
                      (let* ((_%eid255824%_ _%$%hd255753255819%_)
                             (_%mark255826%_ _%$%tl255754255821%_))
                        (declare (not safe))
                        (_%$%K255752255816%_ _%mark255826%_ _%eid255824%_)))
                    (let () (declare (not safe)) (_%$%E255751255760%_))))))))
  (define gxc#runtime-identifier=?
    (lambda (_%id1255738%_ _%id2255739%_)
      (letrec ((_%symbol-e255741%_
                (lambda (_%id255743%_)
                  (if (symbol? _%id255743%_)
                      _%id255743%_
                      (gxc#generate-runtime-binding-id _%id255743%_)))))
        (eq? (let () (declare (not safe)) (_%symbol-e255741%_ _%id1255738%_))
             (let ()
               (declare (not safe))
               (_%symbol-e255741%_ _%id2255739%_))))))
  (define gxc#mutable-binding?
    (lambda (_%id255732%_)
      (let ((_%bind255734%_ (gxc#compile-resolve-identifier _%id255732%_)))
        (if (##structure-instance-of? _%bind255734%_ 'gx#runtime-binding::t)
            (##unchecked-structure-ref _%bind255734%_ '7 '#f '#f)
            (if _%bind255734%_
                '#f
                (##structure-direct-instance-of?
                 _%id255732%_
                 'gx#syntax-quote::t))))))
  (define gxc#identifier-symbol
    (lambda (_%stx255730%_)
      (if (##structure-direct-instance-of? _%stx255730%_ 'gx#syntax-quote::t)
          (gxc#generate-runtime-binding-id _%stx255730%_)
          (let () (##fast-call gx#stx-e _%stx255730%_)))))
  (define gxc#runtime-identifier-properties__%
    (lambda (_%id255600%_ _%encode-type255601%_ _%lift-type255602%_)
      (let* ((_%bind255604%_ (gxc#compile-resolve-identifier _%id255600%_))
             (_%runtime-props255640%_
              (if (##structure-instance-of?
                   _%bind255604%_
                   'gx#runtime-binding::t)
                  (let* ((_%props255615%_
                          (let ((_%$e255609%_
                                 (##unchecked-structure-ref
                                  _%bind255604%_
                                  '6
                                  '#f
                                  '#f)))
                            (if _%$e255609%_
                                (let ((_%macro-id255612%_ _%$e255609%_))
                                  (cons 'macro:
                                        (cons (gxc#generate-runtime-identifier
                                               _%macro-id255612%_)
                                              '())))
                                '())))
                         (_%props255636%_
                          (let ((_%$e255617%_
                                 (##unchecked-structure-ref
                                  _%bind255604%_
                                  '5
                                  '#f
                                  '#f)))
                            (if _%$e255617%_
                                (let* ((_%type255620%_ _%$e255617%_)
                                       (_%$e255622%_
                                        (if _%lift-type255602%_
                                            (let ()
                                              (##fast-call
                                               method-ref
                                               _%type255620%_
                                               ':type-initializer))
                                            '#f)))
                                  (if _%$e255622%_
                                      (let ((_%initializer255625%_
                                             _%$e255622%_))
                                        (cons 'type:
                                              (cons (_%lift-type255602%_
                                                     _%id255600%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%initializer255625%_
                                                        _%type255620%_)))
                                                    _%props255615%_)))
                                      (let ((_%$e255627%_
                                             (let ()
                                               (##fast-call
                                                method-ref
                                                _%type255620%_
                                                ':repr))))
                                        (if _%$e255627%_
                                            (let* ((_%method255630%_
                                                    _%$e255627%_)
                                                   (_%repr255632%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%method255630%_
                                                       _%type255620%_))))
                                              (cons 'type:
                                                    (cons (_%encode-type255601%_
                                                           _%repr255632%_)
                                                          _%props255615%_)))
                                            (gxc#raise-compile-error
                                             '"unrepresentable type"
                                             _%id255600%_
                                             _%type255620%_)))))
                                _%props255615%_))))
                    (if (and (##structure-instance-of?
                              _%bind255604%_
                              'gx#module-binding::t)
                             (##unchecked-structure-ref
                              _%bind255604%_
                              '7
                              '#f
                              '#f))
                        (cons 'mutable: (cons '#t _%props255636%_))
                        _%props255636%_))
                  '()))
             (_%$e255643%_
              (##structure-ref _%bind255604%_ '4 gx#binding::t '#f)))
        (if _%$e255643%_
            (let ((_%props255646%_ _%$e255643%_))
              (let _%loop255648%_ ((_%tail255650%_ _%props255646%_)
                                   (_%result255651%_ _%runtime-props255640%_))
                (let* ((_%$%tail255652255663%_ _%tail255650%_)
                       (_%$%E255655255667%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (error '"No clause matching"
                                   _%$%tail255652255663%_
                                   '([key value . rest])
                                   '([])))
                          '#!void)))
                  (let ((_%$%K255657255692%_
                         (lambda (_%rest255678%_ _%value255679%_ _%key255680%_)
                           (if (eq? _%key255680%_ 'unchecked-entry:)
                               (let ()
                                 (declare (not safe))
                                 (_%loop255648%_
                                  _%rest255678%_
                                  _%result255651%_))
                               (if (memq _%key255680%_
                                         '(checked-entry: instance-selector:))
                                   (let* ((_%id255684%_
                                           (gxc#generate-runtime-identifier-key
                                            (##structure-ref
                                             (gxc#compile-resolve-identifier
                                              _%value255679%_)
                                             '2
                                             gx#binding::t
                                             '#f)))
                                          (__tmp257523
                                           (cons _%key255680%_
                                                 (cons (cons '%#quote-syntax
                                                             (cons _%id255684%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               _%result255651%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (declare (not safe))
                                     (_%loop255648%_
                                      _%rest255678%_
                                      __tmp257523))
                                   (let ((_%$e255686%_
                                          (let ()
                                            (##fast-call
                                             method-ref
                                             _%value255679%_
                                             ':repr))))
                                     (if _%$e255686%_
                                         (let* ((_%repr255689%_ _%$e255686%_)
                                                (__tmp257524
                                                 (cons _%key255680%_
                                                       (cons (_%encode-type255601%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (_%repr255689%_ _%value255679%_)))
                     _%result255651%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (declare (not safe))
                                           (_%loop255648%_
                                            _%rest255678%_
                                            __tmp257524))
                                         (let ((__tmp257525
                                                (cons _%key255680%_
                                                      (cons (cons 'quote
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%value255679%_ '()))
                    _%result255651%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (declare (not safe))
                                           (_%loop255648%_
                                            _%rest255678%_
                                            __tmp257525))))))))
                        (_%$%K255656255672%_ (lambda () _%result255651%_)))
                    (let ((_%$%try-match255654255675%_
                           (lambda ()
                             (if (null? _%$%tail255652255663%_)
                                 (let ()
                                   (declare (not safe))
                                   (_%$%K255656255672%_))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%E255655255667%_))))))
                      (if (pair? _%$%tail255652255663%_)
                          (let ((_%$%tl255659255697%_
                                 (##cdr _%$%tail255652255663%_))
                                (_%$%hd255658255695%_
                                 (##car _%$%tail255652255663%_)))
                            (if (pair? _%$%tl255659255697%_)
                                (let ((_%$%tl255661255704%_
                                       (##cdr _%$%tl255659255697%_))
                                      (_%$%hd255660255702%_
                                       (##car _%$%tl255659255697%_)))
                                  (let ((_%key255700%_ _%$%hd255658255695%_)
                                        (_%value255707%_ _%$%hd255660255702%_)
                                        (_%rest255709%_ _%$%tl255661255704%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K255657255692%_
                                       _%rest255709%_
                                       _%value255707%_
                                       _%key255700%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%E255655255667%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%try-match255654255675%_))))))))
            _%runtime-props255640%_))))
  (define gxc#runtime-identifier-properties__0
    (lambda (_%id255715%_)
      (let* ((_%encode-type255717%_ identity) (_%lift-type255719%_ '#f))
        (gxc#runtime-identifier-properties__%
         _%id255715%_
         _%encode-type255717%_
         _%lift-type255719%_))))
  (define gxc#runtime-identifier-properties__1
    (lambda (_%id255721%_ _%encode-type255722%_)
      (let ((_%lift-type255724%_ '#f))
        (gxc#runtime-identifier-properties__%
         _%id255721%_
         _%encode-type255722%_
         _%lift-type255724%_))))
  (define gxc#runtime-identifier-properties
    (lambda (_g257526_
             #!optional
             (_g257527_ '#!missing-argument)
             (_g257528_ '#!missing-argument))
      (cond ((##eq? _g257527_ '#!missing-argument)
             (gxc#runtime-identifier-properties__0 _g257526_))
            ((##eq? _g257528_ '#!missing-argument)
             (gxc#runtime-identifier-properties__1 _g257526_ _g257527_))
            (else
             (gxc#runtime-identifier-properties__%
              _g257526_
              _g257527_
              _g257528_)))))
  (define gxc#__compile-jobs '())
  (define gxc#__available-cores
    (string->number (##getenv '"GERBIL_BUILD_CORES" '"1")))
  (define gxc#__jobs-mx (make-mutex))
  (define gxc#__jobs-cv (make-condition-variable))
  (define gxc#add-compile-job!__%
    (lambda (_%thunk255586%_ _%name255587%_)
      (gxc#queue-compile-job! _%thunk255586%_ _%name255587%_ '0)))
  (define gxc#add-compile-job!__0
    (lambda (_%thunk255592%_)
      (let ((_%name255594%_
             (let () (declare (not safe)) (gxc#current-compile-context))))
        (gxc#add-compile-job!__% _%thunk255592%_ _%name255594%_))))
  (define gxc#add-compile-job!
    (lambda (_g257529_ #!optional (_g257530_ '#!missing-argument))
      (cond ((##eq? _g257530_ '#!missing-argument)
             (gxc#add-compile-job!__0 _g257529_))
            (else (gxc#add-compile-job!__% _g257529_ _g257530_)))))
  (define gxc#queue-compile-job!
    (lambda (_%thunk255579%_ _%name255580%_ _%input-size255581%_)
      (let ((_%job255583%_
             (cons _%input-size255581%_
                   (gxc#make-compile-job _%thunk255579%_ _%name255580%_))))
        (mutex-lock! gxc#__jobs-mx)
        (set! gxc#__compile-jobs (cons _%job255583%_ gxc#__compile-jobs))
        (mutex-unlock! gxc#__jobs-mx))))
  (define gxc#pending-compile-jobs
    (lambda ()
      (mutex-lock! gxc#__jobs-mx)
      (let ((_%result255574%_ (reverse! gxc#__compile-jobs)))
        (set! gxc#__compile-jobs '())
        (mutex-unlock! gxc#__jobs-mx)
        (map cdr
             (list-sort!
              (lambda (_%a255576%_ _%b255577%_)
                (> (car _%a255576%_) (car _%b255577%_)))
              _%result255574%_)))))
  (define gxc#execute-pending-compile-jobs!__%
    (lambda (_%cores255542%_)
      (if (and _%cores255542%_
               (not (and (fixnum? _%cores255542%_)
                         (##fx> _%cores255542%_ '0))))
          (let ()
            (declare (not safe))
            (error '"invalid native compilation concurrency" _%cores255542%_))
          '#!void)
      (let ((_%saved-cores255544%_ gxc#__available-cores))
        (if _%cores255542%_
            (set! gxc#__available-cores _%cores255542%_)
            '#!void)
        (let ((__tmp257532
               (lambda ()
                 (let _%drain255547%_ ()
                   (let ((_%pending255550%_ (gxc#pending-compile-jobs))
                         (_%failure255551%_ '#f))
                     (if (null? _%pending255550%_)
                         '#!void
                         (begin
                           (for-each thread-start! _%pending255550%_)
                           (for-each
                            (lambda (_%job255559%_)
                              (let ((__tmp257534
                                     (lambda (_%exn255561%_)
                                       (if _%failure255551%_
                                           '#!void
                                           (set! _%failure255551%_
                                                 (list _%exn255561%_)))))
                                    (__tmp257533
                                     (lambda () (gxc#join! _%job255559%_))))
                                (##fast-call
                                 with-catch
                                 __tmp257534
                                 __tmp257533)))
                            _%pending255550%_)
                           (if _%failure255551%_
                               (let ((__tmp257535 (car _%failure255551%_)))
                                 (##fast-call raise __tmp257535))
                               (let ()
                                 (declare (not safe))
                                 (_%drain255547%_)))))))))
              (__tmp257531
               (lambda () (set! gxc#__available-cores _%saved-cores255544%_))))
          (##fast-call with-unwind-protect __tmp257532 __tmp257531)))))
  (define gxc#execute-pending-compile-jobs!__0
    (lambda ()
      (let ((_%cores255569%_ '#f))
        (gxc#execute-pending-compile-jobs!__% _%cores255569%_))))
  (define gxc#execute-pending-compile-jobs!
    (lambda (#!optional (_g257536_ '#!missing-argument))
      (cond ((##eq? _g257536_ '#!missing-argument)
             (gxc#execute-pending-compile-jobs!__0))
            (else (gxc#execute-pending-compile-jobs!__% _g257536_)))))
  (define gxc#make-compile-job
    (lambda (_%thunk255530%_ _%name255531%_)
      (make-thread
       (lambda ()
         (let _%loop255534%_ ()
           (mutex-lock! gxc#__jobs-mx)
           (if (> gxc#__available-cores '0)
               (begin
                 (set! gxc#__available-cores (- gxc#__available-cores '1))
                 (mutex-unlock! gxc#__jobs-mx)
                 (let ((__tmp257537
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (displayln
                             '"... execute compile job "
                             _%name255531%_)))))
                   (##fast-call with-lock gxc#__verbose-mutex __tmp257537))
                 (let ((__tmp257538
                        (lambda ()
                          (let ((__tmp257540 (lambda () (_%thunk255530%_)))
                                (__tmp257539
                                 (lambda ()
                                   (mutex-lock! gxc#__jobs-mx)
                                   (set! gxc#__available-cores
                                         (fx+ gxc#__available-cores '1))
                                   (condition-variable-signal! gxc#__jobs-cv)
                                   (mutex-unlock! gxc#__jobs-mx))))
                            (##fast-call
                             with-unwind-protect
                             __tmp257540
                             __tmp257539)))))
                   (##fast-call with-catch raise __tmp257538)))
               (begin
                 (mutex-unlock! gxc#__jobs-mx gxc#__jobs-cv)
                 (let () (declare (not safe)) (_%loop255534%_))))))
       _%name255531%_)))
  (define gxc#join!
    (lambda (_%thread255525%_)
      (let ((__tmp257542
             (lambda (_%exn255527%_)
               (if (let () (##fast-call uncaught-exception? _%exn255527%_))
                   (let ((__tmp257543
                          (let ()
                            (##fast-call
                             uncaught-exception-reason
                             _%exn255527%_))))
                     (##fast-call raise __tmp257543))
                   (let () (##fast-call raise _%exn255527%_)))))
            (__tmp257541 (lambda () (thread-join! _%thread255525%_))))
        (##fast-call with-catch __tmp257542 __tmp257541)))))
