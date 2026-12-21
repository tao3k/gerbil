(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define bootstrap-compile
    (lambda (_%stx254102%_)
      (__compile
       (let () (##fast-call gx#core-compile-top-syntax _%stx254102%_)))))
  (define __AST-id?
    (lambda (_%stx254100%_)
      (symbol? (let () (##fast-call __AST-e _%stx254100%_)))))
  (define __raise-syntax-error
    (lambda (_%where254095%_
             _%message254096%_
             _%stx254097%_
             .
             _%details254098%_)
      (let ((__tmp254415
             (let ((__tmp254416 (cons _%stx254097%_ _%details254098%_)))
               (##fast-call
                make-syntax-error
                _%message254096%_
                __tmp254416
                _%where254095%_
                '#f
                '#f
                '#f))))
        (##fast-call raise __tmp254415))))
  (define __syntax::t
    (let ((__tmp254418 (list)) (__tmp254417 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       '__syntax::t
       '__syntax
       __tmp254418
       '(e id)
       __tmp254417
       '#f)))
  (define __syntax? (let () (##fast-call __make-class-predicate __syntax::t)))
  (define make-__syntax
    (lambda _%$args254092%_
      (##apply make-instance __syntax::t _%$args254092%_)))
  (define __syntax-e
    (let () (##fast-call __make-class-slot-accessor __syntax::t 'e)))
  (define __syntax-id
    (let () (##fast-call __make-class-slot-accessor __syntax::t 'id)))
  (define __syntax-e-set!
    (let () (##fast-call __make-class-slot-mutator __syntax::t 'e)))
  (define __syntax-id-set!
    (let () (##fast-call __make-class-slot-mutator __syntax::t 'id)))
  (define &__syntax-e
    (let () (##fast-call __make-class-slot-unchecked-accessor __syntax::t 'e)))
  (define &__syntax-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor __syntax::t 'id)))
  (define &__syntax-e-set!
    (let () (##fast-call __make-class-slot-unchecked-mutator __syntax::t 'e)))
  (define &__syntax-id-set!
    (let () (##fast-call __make-class-slot-unchecked-mutator __syntax::t 'id)))
  (define __core-form::t
    (let ((__tmp254420 (list __syntax::t))
          (__tmp254419 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       '__core-form::t
       '__core-form
       __tmp254420
       '()
       __tmp254419
       '#f)))
  (define __core-form?
    (let () (##fast-call __make-class-predicate __core-form::t)))
  (define make-__core-form
    (lambda _%$args254089%_
      (##apply make-instance __core-form::t _%$args254089%_)))
  (define __core-form-e
    (let () (##fast-call __make-class-slot-accessor __core-form::t 'e)))
  (define __core-form-id
    (let () (##fast-call __make-class-slot-accessor __core-form::t 'id)))
  (define __core-form-e-set!
    (let () (##fast-call __make-class-slot-mutator __core-form::t 'e)))
  (define __core-form-id-set!
    (let () (##fast-call __make-class-slot-mutator __core-form::t 'id)))
  (define &__core-form-e
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor __core-form::t 'e)))
  (define &__core-form-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor __core-form::t 'id)))
  (define &__core-form-e-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator __core-form::t 'e)))
  (define &__core-form-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator __core-form::t 'id)))
  (define __core-expression::t
    (let ((__tmp254422 (list __core-form::t))
          (__tmp254421 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       '__core-expression::t
       '__core-expression
       __tmp254422
       '()
       __tmp254421
       '#f)))
  (define __core-expression?
    (let () (##fast-call __make-class-predicate __core-expression::t)))
  (define make-__core-expression
    (lambda _%$args254086%_
      (##apply make-instance __core-expression::t _%$args254086%_)))
  (define __core-expression-e
    (let () (##fast-call __make-class-slot-accessor __core-expression::t 'e)))
  (define __core-expression-id
    (let () (##fast-call __make-class-slot-accessor __core-expression::t 'id)))
  (define __core-expression-e-set!
    (let () (##fast-call __make-class-slot-mutator __core-expression::t 'e)))
  (define __core-expression-id-set!
    (let () (##fast-call __make-class-slot-mutator __core-expression::t 'id)))
  (define &__core-expression-e
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       __core-expression::t
       'e)))
  (define &__core-expression-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       __core-expression::t
       'id)))
  (define &__core-expression-e-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       __core-expression::t
       'e)))
  (define &__core-expression-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       __core-expression::t
       'id)))
  (define __core-special-form::t
    (let ((__tmp254424 (list __core-form::t))
          (__tmp254423 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       '__core-special-form::t
       '__core-special-form
       __tmp254424
       '()
       __tmp254423
       '#f)))
  (define __core-special-form?
    (let () (##fast-call __make-class-predicate __core-special-form::t)))
  (define make-__core-special-form
    (lambda _%$args254083%_
      (##apply make-instance __core-special-form::t _%$args254083%_)))
  (define __core-special-form-e
    (let ()
      (##fast-call __make-class-slot-accessor __core-special-form::t 'e)))
  (define __core-special-form-id
    (let ()
      (##fast-call __make-class-slot-accessor __core-special-form::t 'id)))
  (define __core-special-form-e-set!
    (let () (##fast-call __make-class-slot-mutator __core-special-form::t 'e)))
  (define __core-special-form-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator __core-special-form::t 'id)))
  (define &__core-special-form-e
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       __core-special-form::t
       'e)))
  (define &__core-special-form-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       __core-special-form::t
       'id)))
  (define &__core-special-form-e-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       __core-special-form::t
       'e)))
  (define &__core-special-form-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       __core-special-form::t
       'id)))
  (define __core (let () (declare (not safe)) (make-hash-table-eq)))
  (define __core-resolve
    (lambda (_%id254049%_)
      (let* ((_%h254057%_ __core)
             (_%key254060%_ (let () (##fast-call __AST-e _%id254049%_)))
             (_%key254081%_
              (let ((_%owner254073%_ _%h254057%_)
                    (_%candidate254075%_ _%key254060%_))
                _%candidate254075%_)))
        (##fast-call __hash-get _%h254057%_ _%key254081%_))))
  (define __core-bound-id?__%
    (lambda (_%id254032%_ _%is?254033%_)
      (let ((_%$e254035%_ (__core-resolve _%id254032%_)))
        (if _%$e254035%_ (_%is?254033%_ _%$e254035%_) '#f))))
  (define __core-bound-id?__0
    (lambda (_%id254042%_)
      (let ((_%is?254044%_ true))
        (__core-bound-id?__% _%id254042%_ _%is?254044%_))))
  (define __core-bound-id?
    (lambda (_g254425_ #!optional (_g254426_ '#!missing-argument))
      (cond ((##eq? _g254426_ '#!missing-argument)
             (__core-bound-id?__0 _g254425_))
            (else (__core-bound-id?__% _g254425_ _g254426_)))))
  (define __core-bind-syntax!__%
    (lambda (_%id253969%_ _%e253970%_ _%make253971%_)
      (let* ((_%h253979%_ __core)
             (_%key253982%_ _%id253969%_)
             (_%value253985%_
              (if (##structure-instance-of? _%e253970%_ '__syntax::t)
                  _%e253970%_
                  (_%make253971%_ _%e253970%_ _%id253969%_)))
             (_%key254007%_
              (let ((_%owner253999%_ _%h253979%_)
                    (_%candidate254001%_ _%key253982%_))
                _%candidate254001%_))
             (_%value254017%_
              (let ((_%owner254009%_ _%h253979%_)
                    (_%candidate254011%_ _%value253985%_))
                _%candidate254011%_)))
        (##fast-call __hash-put! _%h253979%_ _%key254007%_ _%value254017%_))))
  (define __core-bind-syntax!__0
    (lambda (_%id254022%_ _%e254023%_)
      (let ((_%make254025%_ make-__syntax))
        (__core-bind-syntax!__% _%id254022%_ _%e254023%_ _%make254025%_))))
  (define __core-bind-syntax!
    (lambda (_g254427_ _g254428_ #!optional (_g254429_ '#!missing-argument))
      (cond ((##eq? _g254429_ '#!missing-argument)
             (__core-bind-syntax!__0 _g254427_ _g254428_))
            (else (__core-bind-syntax!__% _g254427_ _g254428_ _g254429_)))))
  (define __SRC__%
    (lambda (_%e253949%_ _%src-stx253950%_)
      (if (or (pair? _%e253949%_) (symbol? _%e253949%_))
          (##make-source
           _%e253949%_
           (let () (##fast-call AST-locat _%src-stx253950%_)))
          (if (##structure-instance-of? _%e253949%_ 'AST::t)
              (##make-source
               (##unchecked-structure-ref _%e253949%_ '1 '#f '#f)
               (let () (##fast-call AST-locat _%e253949%_)))
              (let ()
                (declare (not safe))
                (error '"BUG! Cannot sourcify object" _%e253949%_))))))
  (define __SRC__0
    (lambda (_%e253961%_)
      (let ((_%src-stx253963%_ '#f))
        (__SRC__% _%e253961%_ _%src-stx253963%_))))
  (define __SRC
    (lambda (_g254430_ #!optional (_g254431_ '#!missing-argument))
      (cond ((##eq? _g254431_ '#!missing-argument) (__SRC__0 _g254430_))
            (else (__SRC__% _g254430_ _g254431_)))))
  (define ____check-values
    (lambda (_%obj253922%_ _%k253923%_)
      (let* ((_%k253932%_ _%k253923%_)
             (_%count253944%_
              (if (##values? _%obj253922%_)
                  (##values-length _%obj253922%_)
                  '1)))
        (if (##fx= _%count253944%_ _%k253932%_)
            '#!void
            (let ((__tmp254433
                   (if (##fx< _%count253944%_ _%k253932%_)
                       '"Too few values for context"
                       '"Too many values for context"))
                  (__tmp254432
                   (if (##values? _%obj253922%_)
                       (##values->list _%obj253922%_)
                       _%obj253922%_)))
              (declare (not safe))
              (error __tmp254433 __tmp254432 _%k253932%_))))))
  (define __check-values
    (lambda (_%obj253897%_ _%k253898%_)
      (let ((_%k253910%_
             (let ((_%val253907%_ _%k253898%_))
               (if (fixnum? _%val253907%_)
                   _%val253907%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/expander/bootstrap.ss\"@107.23-107.24"
                        'contract:
                        '(fixnum? val)
                        'value:
                        _%val253907%_))
                     '#!void)))))
        (____check-values _%obj253897%_ _%k253910%_))))
  (define __compile
    (lambda (_%stx253868%_)
      (let* ((_%$e253870%_ _%stx253868%_)
             (_%$%$E253872253878%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e253870%_)))
             (_%$%$tgt253873253881%_
              (let () (##fast-call __AST-e _%$e253870%_))))
        (if (pair? _%$%$tgt253873253881%_)
            (let ((_%$%$hd253874253884%_ (##car _%$%$tgt253873253881%_))
                  (_%$%$tl253875253886%_ (##cdr _%$%$tgt253873253881%_)))
              (let* ((_%form253889%_ _%$%$hd253874253884%_)
                     (_%$e253891%_ (__core-resolve _%form253889%_)))
                (if _%$e253891%_
                    (let ((_%bind253894%_ _%$e253891%_))
                      ((##structure-ref _%bind253894%_ '1 __syntax::t '#f)
                       _%stx253868%_))
                    (__raise-syntax-error
                     '#f
                     '"Bad syntax; cannot resolve form"
                     _%stx253868%_
                     _%form253889%_))))
            (let () (declare (not safe)) (_%$%$E253872253878%_))))))
  (define __compile-error__%
    (lambda (_%stx253855%_ _%detail253856%_)
      (__raise-syntax-error
       'compile
       '"Bad syntax; cannot compile"
       _%stx253855%_
       _%detail253856%_)))
  (define __compile-error__0
    (lambda (_%stx253861%_)
      (let ((_%detail253863%_ '#f))
        (__compile-error__% _%stx253861%_ _%detail253863%_))))
  (define __compile-error
    (lambda (_g254434_ #!optional (_g254435_ '#!missing-argument))
      (cond ((##eq? _g254435_ '#!missing-argument)
             (__compile-error__0 _g254434_))
            (else (__compile-error__% _g254434_ _g254435_)))))
  (define __compile-ignore%
    (lambda (_%stx253852%_) (__SRC__% ''#!void _%stx253852%_)))
  (define __compile-begin%
    (lambda (_%stx253829%_)
      (let* ((_%$e253831%_ _%stx253829%_)
             (_%$%$E253833253839%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e253831%_)))
             (_%$%$tgt253834253842%_
              (let () (##fast-call __AST-e _%$e253831%_))))
        (if (pair? _%$%$tgt253834253842%_)
            (let ((_%$%$hd253835253845%_ (##car _%$%$tgt253834253842%_))
                  (_%$%$tl253836253847%_ (##cdr _%$%$tgt253834253842%_)))
              (let ((_%body253850%_ _%$%$tl253836253847%_))
                (__SRC__%
                 (cons 'begin (map __compile _%body253850%_))
                 _%stx253829%_)))
            (let () (declare (not safe)) (_%$%$E253833253839%_))))))
  (define __compile-begin-foreign%
    (lambda (_%stx253806%_)
      (let* ((_%$e253808%_ _%stx253806%_)
             (_%$%$E253810253816%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e253808%_)))
             (_%$%$tgt253811253819%_
              (let () (##fast-call __AST-e _%$e253808%_))))
        (if (pair? _%$%$tgt253811253819%_)
            (let ((_%$%$hd253812253822%_ (##car _%$%$tgt253811253819%_))
                  (_%$%$tl253813253824%_ (##cdr _%$%$tgt253811253819%_)))
              (let ((_%body253827%_ _%$%$tl253813253824%_))
                (__SRC__%
                 (cons 'begin
                       (let () (##fast-call __AST->datum _%body253827%_)))
                 _%stx253806%_)))
            (let () (declare (not safe)) (_%$%$E253810253816%_))))))
  (define __compile-import%
    (lambda (_%stx253783%_)
      (let* ((_%$e253785%_ _%stx253783%_)
             (_%$%$E253787253793%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e253785%_)))
             (_%$%$tgt253788253796%_
              (let () (##fast-call __AST-e _%$e253785%_))))
        (if (pair? _%$%$tgt253788253796%_)
            (let ((_%$%$hd253789253799%_ (##car _%$%$tgt253788253796%_))
                  (_%$%$tl253790253801%_ (##cdr _%$%$tgt253788253796%_)))
              (let ((_%body253804%_ _%$%$tl253790253801%_))
                (__SRC__%
                 (list '__eval-import (list 'quote _%body253804%_))
                 _%stx253783%_)))
            (let () (declare (not safe)) (_%$%$E253787253793%_))))))
  (define __compile-begin-annotation%
    (lambda (_%stx253736%_)
      (let* ((_%$e253738%_ _%stx253736%_)
             (_%$%$E253740253752%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e253738%_)))
             (_%$%$tgt253741253755%_
              (let () (##fast-call __AST-e _%$e253738%_))))
        (if (pair? _%$%$tgt253741253755%_)
            (let ((_%$%$hd253742253758%_ (##car _%$%$tgt253741253755%_))
                  (_%$%$tl253743253760%_ (##cdr _%$%$tgt253741253755%_)))
              (let ((_%$%$tgt253744253763%_
                     (let () (##fast-call __AST-e _%$%$tl253743253760%_))))
                (if (pair? _%$%$tgt253744253763%_)
                    (let ((_%$%$hd253745253766%_
                           (##car _%$%$tgt253744253763%_))
                          (_%$%$tl253746253768%_
                           (##cdr _%$%$tgt253744253763%_)))
                      (let* ((_%ann253771%_ _%$%$hd253745253766%_)
                             (_%$%$tgt253747253773%_
                              (let ()
                                (##fast-call __AST-e _%$%$tl253746253768%_))))
                        (if (pair? _%$%$tgt253747253773%_)
                            (let ((_%$%$hd253748253776%_
                                   (##car _%$%$tgt253747253773%_))
                                  (_%$%$tl253749253778%_
                                   (##cdr _%$%$tgt253747253773%_)))
                              (let ((_%expr253781%_ _%$%$hd253748253776%_))
                                (if (equal? (let ()
                                              (##fast-call
                                               __AST-e
                                               _%$%$tl253749253778%_))
                                            '())
                                    (__compile _%expr253781%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%$E253740253752%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E253740253752%_)))))
                    (let () (declare (not safe)) (_%$%$E253740253752%_)))))
            (let () (declare (not safe)) (_%$%$E253740253752%_))))))
  (define __compile-define-values%
    (lambda (_%stx253595%_)
      (let* ((_%$e253597%_ _%stx253595%_)
             (_%$%$E253599253611%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e253597%_)))
             (_%$%$tgt253600253614%_
              (let () (##fast-call __AST-e _%$e253597%_))))
        (if (pair? _%$%$tgt253600253614%_)
            (let ((_%$%$hd253601253617%_ (##car _%$%$tgt253600253614%_))
                  (_%$%$tl253602253619%_ (##cdr _%$%$tgt253600253614%_)))
              (let ((_%$%$tgt253603253622%_
                     (let () (##fast-call __AST-e _%$%$tl253602253619%_))))
                (if (pair? _%$%$tgt253603253622%_)
                    (let ((_%$%$hd253604253625%_
                           (##car _%$%$tgt253603253622%_))
                          (_%$%$tl253605253627%_
                           (##cdr _%$%$tgt253603253622%_)))
                      (let* ((_%hd253630%_ _%$%$hd253604253625%_)
                             (_%$%$tgt253606253632%_
                              (let ()
                                (##fast-call __AST-e _%$%$tl253605253627%_))))
                        (if (pair? _%$%$tgt253606253632%_)
                            (let ((_%$%$hd253607253635%_
                                   (##car _%$%$tgt253606253632%_))
                                  (_%$%$tl253608253637%_
                                   (##cdr _%$%$tgt253606253632%_)))
                              (let ((_%expr253640%_ _%$%$hd253607253635%_))
                                (if (equal? (let ()
                                              (##fast-call
                                               __AST-e
                                               _%$%$tl253608253637%_))
                                            '())
                                    (let* ((_%$e253642%_ _%hd253630%_)
                                           (_%$%$E253644253725%_
                                            (lambda ()
                                              (let* ((_%$%$E253645253712%_
                                                      (lambda ()
                                                        (let* ((_%$%$E253646253657%_
                                                                (lambda ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (__raise-syntax-error
                           '#f
                           '"Bad syntax; malformed ast clause"
                           _%$e253642%_)))
                       (_%ids253660%_ _%hd253630%_)
                       (_%len253662%_ (length _%ids253660%_))
                       (_%tmp253664%_ (__SRC__0 (##gensym))))
                  (__SRC__%
                   (cons 'begin
                         (cons (__SRC__%
                                (list 'define
                                      _%tmp253664%_
                                      (__compile _%expr253640%_))
                                _%stx253595%_)
                               (cons (__SRC__%
                                      (list '__check-values
                                            _%tmp253664%_
                                            _%len253662%_)
                                      _%stx253595%_)
                                     (let* ((_%f253700%_
                                             (lambda (_%id253697%_ _%k253698%_)
                                               (if (let ()
                                                     (##fast-call
                                                      __AST-e
                                                      _%id253697%_))
                                                   (__SRC__%
                                                    (list 'define
                                                          (__SRC__0
                                                           _%id253697%_)
                                                          (list '##values-ref
                                                                _%tmp253664%_
                                                                _%k253698%_))
                                                    _%stx253595%_)
                                                   '#f)))
                                            (_%lst1253703%_ _%ids253660%_)
                                            (_%lst2253706%_
                                             (##iota _%len253662%_)))
                                       (##fast-call
                                        __filter-map__case1
                                        _%f253700%_
                                        _%lst1253703%_
                                        _%lst2253706%_)))))
                   _%stx253595%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%$tgt253647253715%_
                                                      (let ()
                                                        (##fast-call
                                                         __AST-e
                                                         _%$e253642%_))))
                                                (if (pair? _%$%$tgt253647253715%_)
                                                    (let ((_%$%$hd253648253718%_
                                                           (##car _%$%$tgt253647253715%_))
                                                          (_%$%$tl253649253720%_
                                                           (##cdr _%$%$tgt253647253715%_)))
                                                      (let ((_%id253723%_
                                                             _%$%$hd253648253718%_))
                                                        (if (equal? (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##fast-call __AST-e _%$%$tl253649253720%_))
                            '())
                    (__SRC__%
                     (list 'define
                           (__SRC__0 _%id253723%_)
                           (__compile _%expr253640%_))
                     _%stx253595%_)
                    (let () (declare (not safe)) (_%$%$E253645253712%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%$E253645253712%_))))))
                                           (_%$%$tgt253650253728%_
                                            (let ()
                                              (##fast-call
                                               __AST-e
                                               _%$e253642%_))))
                                      (if (pair? _%$%$tgt253650253728%_)
                                          (let ((_%$%$hd253651253731%_
                                                 (##car _%$%$tgt253650253728%_))
                                                (_%$%$tl253652253733%_
                                                 (##cdr _%$%$tgt253650253728%_)))
                                            (if (equal? (let ()
                                                          (##fast-call
                                                           __AST-e
                                                           _%$%$hd253651253731%_))
                                                        '#f)
                                                (if (equal? (let ()
                                                              (##fast-call
                                                               __AST-e
                                                               _%$%$tl253652253733%_))
                                                            '())
                                                    (__compile _%expr253640%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%$E253644253725%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%$E253644253725%_))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%$E253644253725%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%$E253599253611%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E253599253611%_)))))
                    (let () (declare (not safe)) (_%$%$E253599253611%_)))))
            (let () (declare (not safe)) (_%$%$E253599253611%_))))))
  (define __compile-head-id
    (lambda (_%e253593%_)
      (__SRC__0
       (if (let () (##fast-call __AST-e _%e253593%_))
           _%e253593%_
           (##gensym)))))
  (define __compile-lambda-head
    (lambda (_%hd253552%_)
      (let _%recur253554%_ ((_%rest253556%_ _%hd253552%_))
        (let* ((_%$e253558%_ _%rest253556%_)
               (_%$%$E253560253578%_
                (lambda ()
                  (let ((_%$%$E253561253575%_
                         (lambda ()
                           (let* ((_%$%$E253562253570%_
                                   (lambda ()
                                     (__raise-syntax-error
                                      '#f
                                      '"Bad syntax; malformed ast clause"
                                      _%$e253558%_)))
                                  (_%tail253573%_ _%$e253558%_))
                             (__compile-head-id _%tail253573%_)))))
                    (if (equal? (let () (##fast-call __AST-e _%$e253558%_))
                                '())
                        '()
                        (let ()
                          (declare (not safe))
                          (_%$%$E253561253575%_))))))
               (_%$%$tgt253563253581%_
                (let () (##fast-call __AST-e _%$e253558%_))))
          (if (pair? _%$%$tgt253563253581%_)
              (let ((_%$%$hd253564253584%_ (##car _%$%$tgt253563253581%_))
                    (_%$%$tl253565253586%_ (##cdr _%$%$tgt253563253581%_)))
                (let* ((_%hd253589%_ _%$%$hd253564253584%_)
                       (_%rest253591%_ _%$%$tl253565253586%_))
                  (cons (__compile-head-id _%hd253589%_)
                        (let ()
                          (declare (not safe))
                          (_%recur253554%_ _%rest253591%_)))))
              (let () (declare (not safe)) (_%$%$E253560253578%_)))))))
  (define __compile-lambda%
    (lambda (_%stx253505%_)
      (let* ((_%$e253507%_ _%stx253505%_)
             (_%$%$E253509253521%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e253507%_)))
             (_%$%$tgt253510253524%_
              (let () (##fast-call __AST-e _%$e253507%_))))
        (if (pair? _%$%$tgt253510253524%_)
            (let ((_%$%$hd253511253527%_ (##car _%$%$tgt253510253524%_))
                  (_%$%$tl253512253529%_ (##cdr _%$%$tgt253510253524%_)))
              (let ((_%$%$tgt253513253532%_
                     (let () (##fast-call __AST-e _%$%$tl253512253529%_))))
                (if (pair? _%$%$tgt253513253532%_)
                    (let ((_%$%$hd253514253535%_
                           (##car _%$%$tgt253513253532%_))
                          (_%$%$tl253515253537%_
                           (##cdr _%$%$tgt253513253532%_)))
                      (let* ((_%hd253540%_ _%$%$hd253514253535%_)
                             (_%$%$tgt253516253542%_
                              (let ()
                                (##fast-call __AST-e _%$%$tl253515253537%_))))
                        (if (pair? _%$%$tgt253516253542%_)
                            (let ((_%$%$hd253517253545%_
                                   (##car _%$%$tgt253516253542%_))
                                  (_%$%$tl253518253547%_
                                   (##cdr _%$%$tgt253516253542%_)))
                              (let ((_%body253550%_ _%$%$hd253517253545%_))
                                (if (equal? (let ()
                                              (##fast-call
                                               __AST-e
                                               _%$%$tl253518253547%_))
                                            '())
                                    (__SRC__%
                                     (list 'lambda
                                           (__compile-lambda-head _%hd253540%_)
                                           (__compile _%body253550%_))
                                     _%stx253505%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%$E253509253521%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E253509253521%_)))))
                    (let () (declare (not safe)) (_%$%$E253509253521%_)))))
            (let () (declare (not safe)) (_%$%$E253509253521%_))))))
  (define __compile-case-lambda%
    (lambda (_%stx253290%_)
      (letrec ((_%variadic?253292%_
                (lambda (_%hd253472%_)
                  (let* ((_%$e253474%_ _%hd253472%_)
                         (_%$%$E253476253492%_
                          (lambda ()
                            (let ((_%$%$E253477253489%_
                                   (lambda ()
                                     (let ((_%$%$E253478253486%_
                                            (lambda ()
                                              (__raise-syntax-error
                                               '#f
                                               '"Bad syntax; malformed ast clause"
                                               _%$e253474%_))))
                                       '#t))))
                              (if (equal? (let ()
                                            (##fast-call __AST-e _%$e253474%_))
                                          '())
                                  '#f
                                  (let ()
                                    (declare (not safe))
                                    (_%$%$E253477253489%_))))))
                         (_%$%$tgt253479253495%_
                          (let () (##fast-call __AST-e _%$e253474%_))))
                    (if (pair? _%$%$tgt253479253495%_)
                        (let ((_%$%$hd253480253498%_
                               (##car _%$%$tgt253479253495%_))
                              (_%$%$tl253481253500%_
                               (##cdr _%$%$tgt253479253495%_)))
                          (let ((_%rest253503%_ _%$%$tl253481253500%_))
                            (declare (not safe))
                            (_%variadic?253292%_ _%rest253503%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%$E253476253492%_))))))
               (_%arity253293%_
                (lambda (_%hd253416%_)
                  (let _%lp253418%_ ((_%k253420%_ '0)
                                     (_%rest253421%_ _%hd253416%_))
                    (let* ((_%k253434%_ _%k253420%_)
                           (_%$e253446%_ _%rest253421%_)
                           (_%$%$E253448253459%_
                            (lambda ()
                              (let ((_%$%$E253449253456%_
                                     (lambda ()
                                       (__raise-syntax-error
                                        '#f
                                        '"Bad syntax; malformed ast clause"
                                        _%$e253446%_))))
                                _%k253434%_)))
                           (_%$%$tgt253450253462%_
                            (let () (##fast-call __AST-e _%$e253446%_))))
                      (if (pair? _%$%$tgt253450253462%_)
                          (let ((_%$%$hd253451253465%_
                                 (##car _%$%$tgt253450253462%_))
                                (_%$%$tl253452253467%_
                                 (##cdr _%$%$tgt253450253462%_)))
                            (let* ((_%rest253470%_ _%$%$tl253452253467%_)
                                   (__tmp254436 (##fx+ _%k253434%_ '1)))
                              (declare (not safe))
                              (_%lp253418%_ __tmp254436 _%rest253470%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%$E253448253459%_)))))))
               (_%generate253294%_
                (lambda (_%rest253349%_ _%args253350%_ _%len253351%_)
                  (let* ((_%$e253353%_ _%rest253349%_)
                         (_%$%$E253355253366%_
                          (lambda ()
                            (let ((_%$%$E253356253363%_
                                   (lambda ()
                                     (__raise-syntax-error
                                      '#f
                                      '"Bad syntax; malformed ast clause"
                                      _%$e253353%_))))
                              (__SRC__%
                               (list 'error
                                     '"No clause matching arguments"
                                     _%args253350%_)
                               _%stx253290%_))))
                         (_%$%$tgt253357253369%_
                          (let () (##fast-call __AST-e _%$e253353%_))))
                    (if (pair? _%$%$tgt253357253369%_)
                        (let ((_%$%$hd253358253372%_
                               (##car _%$%$tgt253357253369%_))
                              (_%$%$tl253359253374%_
                               (##cdr _%$%$tgt253357253369%_)))
                          (let* ((_%clause253377%_ _%$%$hd253358253372%_)
                                 (_%rest253379%_ _%$%$tl253359253374%_)
                                 (_%$e253381%_ _%clause253377%_)
                                 (_%$%$E253383253392%_
                                  (lambda ()
                                    (__raise-syntax-error
                                     '#f
                                     '"Bad syntax; malformed ast clause"
                                     _%$e253381%_)))
                                 (_%$%$tgt253384253395%_
                                  (let () (##fast-call __AST-e _%$e253381%_))))
                            (if (pair? _%$%$tgt253384253395%_)
                                (let ((_%$%$hd253385253398%_
                                       (##car _%$%$tgt253384253395%_))
                                      (_%$%$tl253386253400%_
                                       (##cdr _%$%$tgt253384253395%_)))
                                  (let* ((_%hd253403%_ _%$%$hd253385253398%_)
                                         (_%$%$tgt253387253405%_
                                          (let ()
                                            (##fast-call
                                             __AST-e
                                             _%$%$tl253386253400%_))))
                                    (if (pair? _%$%$tgt253387253405%_)
                                        (let ((_%$%$hd253388253408%_
                                               (##car _%$%$tgt253387253405%_))
                                              (_%$%$tl253389253410%_
                                               (##cdr _%$%$tgt253387253405%_)))
                                          (if (equal? (let ()
                                                        (##fast-call
                                                         __AST-e
                                                         _%$%$tl253389253410%_))
                                                      '())
                                              (let ((_%clen253413%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%arity253293%_
                                                        _%hd253403%_)))
                                                    (_%cmp253414%_
                                                     (if (let ()
                                                           (declare (not safe))
                                                           (_%variadic?253292%_
                                                            _%hd253403%_))
                                                         'fx>=
                                                         'fx=)))
                                                (__SRC__%
                                                 (list 'if
                                                       (list _%cmp253414%_
                                                             _%len253351%_
                                                             _%clen253413%_)
                                                       (__SRC__%
                                                        (list '##apply
                                                              (__compile-lambda%
                                                               (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%clause253377%_))
                      _%args253350%_)
                _%stx253290%_)
               (let ()
                 (declare (not safe))
                 (_%generate253294%_
                  _%rest253379%_
                  _%args253350%_
                  _%len253351%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 _%stx253290%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%$E253383253392%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%$E253383253392%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%$E253383253392%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%$E253355253366%_)))))))
        (let* ((_%$e253296%_ _%stx253290%_)
               (_%$%$E253298253328%_
                (lambda ()
                  (let* ((_%$%$E253299253312%_
                          (lambda ()
                            (__raise-syntax-error
                             '#f
                             '"Bad syntax; malformed ast clause"
                             _%$e253296%_)))
                         (_%$%$tgt253300253315%_
                          (let () (##fast-call __AST-e _%$e253296%_))))
                    (if (pair? _%$%$tgt253300253315%_)
                        (let ((_%$%$hd253301253318%_
                               (##car _%$%$tgt253300253315%_))
                              (_%$%$tl253302253320%_
                               (##cdr _%$%$tgt253300253315%_)))
                          (let ((_%clauses253323%_ _%$%$tl253302253320%_))
                            (let ((_%args253325%_
                                   (__SRC__% (##gensym) _%stx253290%_))
                                  (_%len253326%_
                                   (__SRC__% (##gensym) _%stx253290%_)))
                              (__SRC__%
                               (list 'lambda
                                     _%args253325%_
                                     (__SRC__%
                                      (list 'let
                                            (list (list _%len253326%_
                                                        (__SRC__%
                                                         (list '##length
                                                               _%args253325%_)
                                                         _%stx253290%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%generate253294%_
                                               _%clauses253323%_
                                               _%args253325%_
                                               _%len253326%_)))
                                      _%stx253290%_))
                               _%stx253290%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%$E253299253312%_))))))
               (_%$%$tgt253303253331%_
                (let () (##fast-call __AST-e _%$e253296%_))))
          (if (pair? _%$%$tgt253303253331%_)
              (let ((_%$%$hd253304253334%_ (##car _%$%$tgt253303253331%_))
                    (_%$%$tl253305253336%_ (##cdr _%$%$tgt253303253331%_)))
                (let ((_%$%$tgt253306253339%_
                       (let () (##fast-call __AST-e _%$%$tl253305253336%_))))
                  (if (pair? _%$%$tgt253306253339%_)
                      (let ((_%$%$hd253307253342%_
                             (##car _%$%$tgt253306253339%_))
                            (_%$%$tl253308253344%_
                             (##cdr _%$%$tgt253306253339%_)))
                        (let ((_%clause253347%_ _%$%$hd253307253342%_))
                          (if (equal? (let ()
                                        (##fast-call
                                         __AST-e
                                         _%$%$tl253308253344%_))
                                      '())
                              (__compile-lambda%
                               (cons '%#lambda _%clause253347%_))
                              (let ()
                                (declare (not safe))
                                (_%$%$E253298253328%_)))))
                      (let () (declare (not safe)) (_%$%$E253298253328%_)))))
              (let () (declare (not safe)) (_%$%$E253298253328%_)))))))
  (define __compile-let-form
    (lambda (_%stx253044%_ _%compile-simple253045%_ _%compile-values253046%_)
      (letrec ((_%simple-bind?253048%_
                (lambda (_%hd253248%_)
                  (let* ((_%$%hd253249253259%_ _%hd253248%_)
                         (_%$%else253252253267%_ (lambda () '#f)))
                    (let ((_%$%K253255253280%_ (lambda (_%id253278%_) '#t))
                          (_%$%K253254253272%_ (lambda () '#t)))
                      (let ((_%$%try-match253251253275%_
                             (lambda ()
                               (if (##eq? _%$%hd253249253259%_ '#f)
                                   (let ()
                                     (declare (not safe))
                                     (_%$%K253254253272%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%else253252253267%_))))))
                        (if (pair? _%$%hd253249253259%_)
                            (let ((_%$%tl253257253285%_
                                   (##cdr _%$%hd253249253259%_))
                                  (_%$%hd253256253283%_
                                   (##car _%$%hd253249253259%_)))
                              (if (null? _%$%tl253257253285%_)
                                  (let ((_%id253288%_ _%$%hd253256253283%_))
                                    (declare (not safe))
                                    (_%$%K253255253280%_ _%id253288%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%try-match253251253275%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%try-match253251253275%_))))))))
               (_%car-e253049%_
                (lambda (_%hd253246%_)
                  (if (pair? _%hd253246%_)
                      (##car _%hd253246%_)
                      _%hd253246%_))))
        (let* ((_%$e253051%_ _%stx253044%_)
               (_%$%$E253053253217%_
                (lambda ()
                  (let* ((_%$%$E253054253076%_
                          (lambda ()
                            (__raise-syntax-error
                             '#f
                             '"Bad syntax; malformed ast clause"
                             _%$e253051%_)))
                         (_%$%$tgt253055253079%_
                          (let () (##fast-call __AST-e _%$e253051%_))))
                    (if (pair? _%$%$tgt253055253079%_)
                        (let ((_%$%$hd253056253082%_
                               (##car _%$%$tgt253055253079%_))
                              (_%$%$tl253057253084%_
                               (##cdr _%$%$tgt253055253079%_)))
                          (let ((_%$%$tgt253058253087%_
                                 (let ()
                                   (##fast-call
                                    __AST-e
                                    _%$%$tl253057253084%_))))
                            (if (pair? _%$%$tgt253058253087%_)
                                (let ((_%$%$hd253059253090%_
                                       (##car _%$%$tgt253058253087%_))
                                      (_%$%$tl253060253092%_
                                       (##cdr _%$%$tgt253058253087%_)))
                                  (let* ((_%hd253095%_ _%$%$hd253059253090%_)
                                         (_%$%$tgt253061253097%_
                                          (let ()
                                            (##fast-call
                                             __AST-e
                                             _%$%$tl253060253092%_))))
                                    (if (pair? _%$%$tgt253061253097%_)
                                        (let ((_%$%$hd253062253100%_
                                               (##car _%$%$tgt253061253097%_))
                                              (_%$%$tl253063253102%_
                                               (##cdr _%$%$tgt253061253097%_)))
                                          (let ((_%body253105%_
                                                 _%$%$hd253062253100%_))
                                            (if (equal? (let ()
                                                          (##fast-call
                                                           __AST-e
                                                           _%$%$tl253063253102%_))
                                                        '())
                                                (let* ((_%hd-ids253141%_
                                                        (map (lambda (_%bind253107%_)
                                                               (let* ((_%$e253109%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%bind253107%_)
                              (_%$%$E253111253120%_
                               (lambda ()
                                 (__raise-syntax-error
                                  '#f
                                  '"Bad syntax; malformed ast clause"
                                  _%$e253109%_)))
                              (_%$%$tgt253112253123%_
                               (let () (##fast-call __AST-e _%$e253109%_))))
                         (if (pair? _%$%$tgt253112253123%_)
                             (let ((_%$%$hd253113253126%_
                                    (##car _%$%$tgt253112253123%_))
                                   (_%$%$tl253114253128%_
                                    (##cdr _%$%$tgt253112253123%_)))
                               (let* ((_%ids253131%_ _%$%$hd253113253126%_)
                                      (_%$%$tgt253115253133%_
                                       (let ()
                                         (##fast-call
                                          __AST-e
                                          _%$%$tl253114253128%_))))
                                 (if (pair? _%$%$tgt253115253133%_)
                                     (let ((_%$%$hd253116253136%_
                                            (##car _%$%$tgt253115253133%_))
                                           (_%$%$tl253117253138%_
                                            (##cdr _%$%$tgt253115253133%_)))
                                       (if (equal? (let ()
                                                     (##fast-call
                                                      __AST-e
                                                      _%$%$tl253117253138%_))
                                                   '())
                                           _%ids253131%_
                                           (let ()
                                             (declare (not safe))
                                             (_%$%$E253111253120%_))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%$E253111253120%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%$E253111253120%_)))))
                     _%hd253095%_))
               (_%exprs253177%_
                (map (lambda (_%bind253143%_)
                       (let* ((_%$e253145%_ _%bind253143%_)
                              (_%$%$E253147253156%_
                               (lambda ()
                                 (__raise-syntax-error
                                  '#f
                                  '"Bad syntax; malformed ast clause"
                                  _%$e253145%_)))
                              (_%$%$tgt253148253159%_
                               (let () (##fast-call __AST-e _%$e253145%_))))
                         (if (pair? _%$%$tgt253148253159%_)
                             (let ((_%$%$hd253149253162%_
                                    (##car _%$%$tgt253148253159%_))
                                   (_%$%$tl253150253164%_
                                    (##cdr _%$%$tgt253148253159%_)))
                               (let ((_%$%$tgt253151253167%_
                                      (let ()
                                        (##fast-call
                                         __AST-e
                                         _%$%$tl253150253164%_))))
                                 (if (pair? _%$%$tgt253151253167%_)
                                     (let ((_%$%$hd253152253170%_
                                            (##car _%$%$tgt253151253167%_))
                                           (_%$%$tl253153253172%_
                                            (##cdr _%$%$tgt253151253167%_)))
                                       (let ((_%expr253175%_
                                              _%$%$hd253152253170%_))
                                         (if (equal? (let ()
                                                       (##fast-call
                                                        __AST-e
                                                        _%$%$tl253153253172%_))
                                                     '())
                                             (__compile _%expr253175%_)
                                             (let ()
                                               (declare (not safe))
                                               (_%$%$E253147253156%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%$E253147253156%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%$E253147253156%_)))))
                     _%hd253095%_))
               (_%body253179%_ (__compile _%body253105%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (let* ((_%f253208%_
                                                              _%simple-bind?253048%_)
                                                             (_%lst253211%_
                                                              _%hd-ids253141%_))
                                                        (##fast-call
                                                         __andmap__case0
                                                         _%f253208%_
                                                         _%lst253211%_))
                                                      (_%compile-simple253045%_
                                                       (map _%car-e253049%_
                                                            _%hd-ids253141%_)
                                                       _%exprs253177%_
                                                       _%body253179%_)
                                                      (_%compile-values253046%_
                                                       _%hd-ids253141%_
                                                       _%exprs253177%_
                                                       _%body253179%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%$E253054253076%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%$E253054253076%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%$E253054253076%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%$E253054253076%_))))))
               (_%$%$tgt253064253220%_
                (let () (##fast-call __AST-e _%$e253051%_))))
          (if (pair? _%$%$tgt253064253220%_)
              (let ((_%$%$hd253065253223%_ (##car _%$%$tgt253064253220%_))
                    (_%$%$tl253066253225%_ (##cdr _%$%$tgt253064253220%_)))
                (let ((_%$%$tgt253067253228%_
                       (let () (##fast-call __AST-e _%$%$tl253066253225%_))))
                  (if (pair? _%$%$tgt253067253228%_)
                      (let ((_%$%$hd253068253231%_
                             (##car _%$%$tgt253067253228%_))
                            (_%$%$tl253069253233%_
                             (##cdr _%$%$tgt253067253228%_)))
                        (if (equal? (let ()
                                      (##fast-call
                                       __AST-e
                                       _%$%$hd253068253231%_))
                                    '())
                            (let ((_%$%$tgt253070253236%_
                                   (let ()
                                     (##fast-call
                                      __AST-e
                                      _%$%$tl253069253233%_))))
                              (if (pair? _%$%$tgt253070253236%_)
                                  (let ((_%$%$hd253071253239%_
                                         (##car _%$%$tgt253070253236%_))
                                        (_%$%$tl253072253241%_
                                         (##cdr _%$%$tgt253070253236%_)))
                                    (let ((_%body253244%_
                                           _%$%$hd253071253239%_))
                                      (if (equal? (let ()
                                                    (##fast-call
                                                     __AST-e
                                                     _%$%$tl253072253241%_))
                                                  '())
                                          (__compile _%body253244%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%$E253053253217%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%$E253053253217%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E253053253217%_))))
                      (let () (declare (not safe)) (_%$%$E253053253217%_)))))
              (let () (declare (not safe)) (_%$%$E253053253217%_)))))))
  (define __compile-let-values%
    (lambda (_%stx252787%_)
      (letrec ((_%compile-simple252789%_
                (lambda (_%hd-ids253040%_ _%exprs253041%_ _%body253042%_)
                  (__SRC__%
                   (list 'let
                         (map list
                              (map __compile-head-id _%hd-ids253040%_)
                              _%exprs253041%_)
                         _%body253042%_)
                   _%stx252787%_)))
               (_%compile-values252790%_
                (lambda (_%hd-ids252920%_ _%exprs252921%_ _%body252922%_)
                  (let _%lp252924%_ ((_%rest252926%_ _%hd-ids252920%_)
                                     (_%exprs252927%_ _%exprs252921%_)
                                     (_%bind252928%_ '())
                                     (_%post252929%_ '()))
                    (let* ((_%$%rest252930252944%_ _%rest252926%_)
                           (_%$%else252933252952%_
                            (lambda ()
                              (__SRC__%
                               (list 'let
                                     (reverse _%bind252928%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%compile-post252791%_
                                        _%post252929%_
                                        _%body252922%_)))
                               _%stx252787%_))))
                      (let ((_%$%K252938253023%_
                             (lambda (_%rest253020%_ _%id253021%_)
                               (let ((__tmp254438 (cdr _%exprs252927%_))
                                     (__tmp254437
                                      (cons (list (__compile-head-id
                                                   _%id253021%_)
                                                  (car _%exprs252927%_))
                                            _%bind252928%_)))
                                 (declare (not safe))
                                 (_%lp252924%_
                                  _%rest253020%_
                                  __tmp254438
                                  __tmp254437
                                  _%post252929%_))))
                            (_%$%K252935253005%_
                             (lambda (_%rest252956%_ _%hd252957%_)
                               (if (__AST-id? _%hd252957%_)
                                   (let ((__tmp254440 (cdr _%exprs252927%_))
                                         (__tmp254439
                                          (cons (list (__compile-head-id
                                                       _%hd252957%_)
                                                      (list 'values->list
                                                            (car _%exprs252927%_)))
                                                _%bind252928%_)))
                                     (declare (not safe))
                                     (_%lp252924%_
                                      _%rest252956%_
                                      __tmp254440
                                      __tmp254439
                                      _%post252929%_))
                                   (if (list? _%hd252957%_)
                                       (let* ((_%len252961%_
                                               (##length _%hd252957%_))
                                              (_%tmp252963%_
                                               (__SRC__0 (##gensym))))
                                         (let ((__tmp254443
                                                (cdr _%exprs252927%_))
                                               (__tmp254442
                                                (cons (list _%tmp252963%_
                                                            (car _%exprs252927%_))
                                                      _%bind252928%_))
                                               (__tmp254441
                                                (cons (cons _%tmp252963%_
                                                            (cons _%len252961%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let* ((_%f252992%_
                                  (lambda (_%id252989%_ _%k252990%_)
                                    (if (let ()
                                          (##fast-call __AST-e _%id252989%_))
                                        (cons (__SRC__0 _%id252989%_)
                                              _%k252990%_)
                                        '#f)))
                                 (_%lst1252995%_ _%hd252957%_)
                                 (_%lst2252998%_ (##iota _%len252961%_)))
                            (##fast-call
                             __filter-map__case1
                             _%f252992%_
                             _%lst1252995%_
                             _%lst2252998%_))))
              _%post252929%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (declare (not safe))
                                           (_%lp252924%_
                                            _%rest252956%_
                                            __tmp254443
                                            __tmp254442
                                            __tmp254441)))
                                       (__compile-error__%
                                        _%stx252787%_
                                        _%hd252957%_))))))
                        (if (pair? _%$%rest252930252944%_)
                            (let ((_%$%tl252940253028%_
                                   (##cdr _%$%rest252930252944%_))
                                  (_%$%hd252939253026%_
                                   (##car _%$%rest252930252944%_)))
                              (if (pair? _%$%hd252939253026%_)
                                  (let ((_%$%tl252942253033%_
                                         (##cdr _%$%hd252939253026%_))
                                        (_%$%hd252941253031%_
                                         (##car _%$%hd252939253026%_)))
                                    (if (null? _%$%tl252942253033%_)
                                        (let ((_%id253036%_
                                               _%$%hd252941253031%_)
                                              (_%rest253038%_
                                               _%$%tl252940253028%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K252938253023%_
                                             _%rest253038%_
                                             _%id253036%_)))
                                        (let ((_%hd253013%_
                                               _%$%hd252939253026%_)
                                              (_%rest253015%_
                                               _%$%tl252940253028%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K252935253005%_
                                             _%rest253015%_
                                             _%hd253013%_)))))
                                  (let ((_%hd253013%_ _%$%hd252939253026%_)
                                        (_%rest253015%_ _%$%tl252940253028%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K252935253005%_
                                       _%rest253015%_
                                       _%hd253013%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%else252933252952%_))))))))
               (_%compile-post252791%_
                (lambda (_%post252793%_ _%body252794%_)
                  (let _%lp252796%_ ((_%rest252798%_ _%post252793%_)
                                     (_%check252799%_ '())
                                     (_%bind252800%_ '()))
                    (let* ((_%$%rest252801252813%_ _%rest252798%_)
                           (_%$%else252803252821%_
                            (lambda ()
                              (__SRC__%
                               (cons 'begin
                                     (append _%check252799%_
                                             (list (__SRC__%
                                                    (list 'let
                                                          _%bind252800%_
                                                          _%body252794%_)
                                                    _%stx252787%_))))
                               _%stx252787%_)))
                           (_%$%K252805252894%_
                            (lambda (_%rest252824%_
                                     _%init252825%_
                                     _%len252826%_
                                     _%tmp252827%_)
                              (let ((__tmp254445
                                     (cons (__SRC__%
                                            (list '__check-values
                                                  _%tmp252827%_
                                                  _%len252826%_)
                                            _%stx252787%_)
                                           _%check252799%_))
                                    (__tmp254444
                                     (let* ((_%f252882%_
                                             (lambda (_%hd252851%_ _%r252852%_)
                                               (let* ((_%$%hd252853252860%_
                                                       _%hd252851%_)
                                                      (_%$%E252855252864%_
                                                       (lambda ()
                                                         (let ()
                                                           (declare (not safe))
                                                           (error '"No clause matching"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd252853252860%_
                          '([id . k])))
                 '#!void))
              (_%$%K252856252870%_
               (lambda (_%k252867%_ _%id252868%_)
                 (cons (list _%id252868%_
                             (list '##values-ref _%tmp252827%_ _%k252867%_))
                       _%r252852%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (pair? _%$%hd252853252860%_)
                                                     (let ((_%$%hd252857252873%_
                                                            (##car _%$%hd252853252860%_))
                                                           (_%$%tl252858252875%_
                                                            (##cdr _%$%hd252853252860%_)))
                                                       (let* ((_%id252878%_
                                                               _%$%hd252857252873%_)
                                                              (_%k252880%_
                                                               _%$%tl252858252875%_))
                                                         (declare (not safe))
                                                         (_%$%K252856252870%_
                                                          _%k252880%_
                                                          _%id252878%_)))
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E252855252864%_))))))
                                            (_%iv252885%_ _%bind252800%_)
                                            (_%lst252888%_ _%init252825%_))
                                       (##fast-call
                                        __foldr__case0
                                        _%f252882%_
                                        _%iv252885%_
                                        _%lst252888%_))))
                                (declare (not safe))
                                (_%lp252796%_
                                 _%rest252824%_
                                 __tmp254445
                                 __tmp254444)))))
                      (if (pair? _%$%rest252801252813%_)
                          (let ((_%$%hd252806252897%_
                                 (##car _%$%rest252801252813%_))
                                (_%$%tl252807252899%_
                                 (##cdr _%$%rest252801252813%_)))
                            (if (pair? _%$%hd252806252897%_)
                                (let ((_%$%hd252808252902%_
                                       (##car _%$%hd252806252897%_))
                                      (_%$%tl252809252904%_
                                       (##cdr _%$%hd252806252897%_)))
                                  (let ((_%tmp252907%_ _%$%hd252808252902%_))
                                    (if (pair? _%$%tl252809252904%_)
                                        (let ((_%$%hd252810252909%_
                                               (##car _%$%tl252809252904%_))
                                              (_%$%tl252811252911%_
                                               (##cdr _%$%tl252809252904%_)))
                                          (let* ((_%len252914%_
                                                  _%$%hd252810252909%_)
                                                 (_%init252916%_
                                                  _%$%tl252811252911%_)
                                                 (_%rest252918%_
                                                  _%$%tl252807252899%_))
                                            (declare (not safe))
                                            (_%$%K252805252894%_
                                             _%rest252918%_
                                             _%init252916%_
                                             _%len252914%_
                                             _%tmp252907%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else252803252821%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else252803252821%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else252803252821%_))))))))
        (__compile-let-form
         _%stx252787%_
         _%compile-simple252789%_
         _%compile-values252790%_))))
  (define __compile-letrec-values%
    (lambda (_%stx252490%_)
      (letrec ((_%compile-simple252492%_
                (lambda (_%hd-ids252783%_ _%exprs252784%_ _%body252785%_)
                  (__SRC__%
                   (list 'letrec
                         (map list
                              (map __compile-head-id _%hd-ids252783%_)
                              _%exprs252784%_)
                         _%body252785%_)
                   _%stx252490%_)))
               (_%compile-values252493%_
                (lambda (_%hd-ids252634%_ _%exprs252635%_ _%body252636%_)
                  (let _%lp252638%_ ((_%rest252640%_ _%hd-ids252634%_)
                                     (_%exprs252641%_ _%exprs252635%_)
                                     (_%pre252642%_ '())
                                     (_%bind252643%_ '())
                                     (_%post252644%_ '()))
                    (let* ((_%$%rest252645252659%_ _%rest252640%_)
                           (_%$%else252648252667%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (_%compile-inner252494%_
                                 _%pre252642%_
                                 _%bind252643%_
                                 _%post252644%_
                                 _%body252636%_)))))
                      (let ((_%$%K252653252766%_
                             (lambda (_%rest252763%_ _%id252764%_)
                               (let ((__tmp254447 (cdr _%exprs252641%_))
                                     (__tmp254446
                                      (cons (list (__compile-head-id
                                                   _%id252764%_)
                                                  (car _%exprs252641%_))
                                            _%bind252643%_)))
                                 (declare (not safe))
                                 (_%lp252638%_
                                  _%rest252763%_
                                  __tmp254447
                                  _%pre252642%_
                                  __tmp254446
                                  _%post252644%_))))
                            (_%$%K252650252748%_
                             (lambda (_%rest252671%_ _%hd252672%_)
                               (if (__AST-id? _%hd252672%_)
                                   (let ((__tmp254449 (cdr _%exprs252641%_))
                                         (__tmp254448
                                          (cons (list (__compile-head-id
                                                       _%hd252672%_)
                                                      (list 'values->list
                                                            (car _%exprs252641%_)))
                                                _%bind252643%_)))
                                     (declare (not safe))
                                     (_%lp252638%_
                                      _%rest252671%_
                                      __tmp254449
                                      _%pre252642%_
                                      __tmp254448
                                      _%post252644%_))
                                   (if (list? _%hd252672%_)
                                       (let* ((_%len252676%_
                                               (##length _%hd252672%_))
                                              (_%tmp252678%_
                                               (__SRC__0 (##gensym))))
                                         (let ((__tmp254453
                                                (cdr _%exprs252641%_))
                                               (__tmp254452
                                                (let* ((_%f252709%_
                                                        (lambda (_%id252706%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%r252707%_)
                  (if (let () (##fast-call __AST-e _%id252706%_))
                      (cons (cons (__SRC__0 _%id252706%_) '('#!void))
                            _%r252707%_)
                      _%r252707%_)))
               (_%iv252712%_ _%pre252642%_)
               (_%lst252715%_ _%hd252672%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   __foldl__case0
                                                   _%f252709%_
                                                   _%iv252712%_
                                                   _%lst252715%_)))
                                               (__tmp254451
                                                (cons (list _%tmp252678%_
                                                            (car _%exprs252641%_))
                                                      _%bind252643%_))
                                               (__tmp254450
                                                (cons (cons _%tmp252678%_
                                                            (cons _%len252676%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let* ((_%f252735%_
                                  (lambda (_%id252732%_ _%k252733%_)
                                    (if (let ()
                                          (##fast-call __AST-e _%id252732%_))
                                        (cons (__SRC__0 _%id252732%_)
                                              _%k252733%_)
                                        '#f)))
                                 (_%lst1252738%_ _%hd252672%_)
                                 (_%lst2252741%_ (##iota _%len252676%_)))
                            (##fast-call
                             __filter-map__case1
                             _%f252735%_
                             _%lst1252738%_
                             _%lst2252741%_))))
              _%post252644%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (declare (not safe))
                                           (_%lp252638%_
                                            _%rest252671%_
                                            __tmp254453
                                            __tmp254452
                                            __tmp254451
                                            __tmp254450)))
                                       (__compile-error__%
                                        _%stx252490%_
                                        _%hd252672%_))))))
                        (if (pair? _%$%rest252645252659%_)
                            (let ((_%$%tl252655252771%_
                                   (##cdr _%$%rest252645252659%_))
                                  (_%$%hd252654252769%_
                                   (##car _%$%rest252645252659%_)))
                              (if (pair? _%$%hd252654252769%_)
                                  (let ((_%$%tl252657252776%_
                                         (##cdr _%$%hd252654252769%_))
                                        (_%$%hd252656252774%_
                                         (##car _%$%hd252654252769%_)))
                                    (if (null? _%$%tl252657252776%_)
                                        (let ((_%id252779%_
                                               _%$%hd252656252774%_)
                                              (_%rest252781%_
                                               _%$%tl252655252771%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K252653252766%_
                                             _%rest252781%_
                                             _%id252779%_)))
                                        (let ((_%hd252756%_
                                               _%$%hd252654252769%_)
                                              (_%rest252758%_
                                               _%$%tl252655252771%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K252650252748%_
                                             _%rest252758%_
                                             _%hd252756%_)))))
                                  (let ((_%hd252756%_ _%$%hd252654252769%_)
                                        (_%rest252758%_ _%$%tl252655252771%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K252650252748%_
                                       _%rest252758%_
                                       _%hd252756%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%else252648252667%_))))))))
               (_%compile-inner252494%_
                (lambda (_%pre252629%_
                         _%bind252630%_
                         _%post252631%_
                         _%body252632%_)
                  (if (null? _%pre252629%_)
                      (let ()
                        (declare (not safe))
                        (_%compile-bind252495%_
                         _%bind252630%_
                         _%post252631%_
                         _%body252632%_))
                      (__SRC__%
                       (list 'let
                             (reverse _%pre252629%_)
                             (let ()
                               (declare (not safe))
                               (_%compile-bind252495%_
                                _%bind252630%_
                                _%post252631%_
                                _%body252632%_)))
                       _%stx252490%_))))
               (_%compile-bind252495%_
                (lambda (_%bind252625%_ _%post252626%_ _%body252627%_)
                  (__SRC__%
                   (list 'letrec
                         (reverse _%bind252625%_)
                         (let ()
                           (declare (not safe))
                           (_%compile-post252496%_
                            _%post252626%_
                            _%body252627%_)))
                   _%stx252490%_)))
               (_%compile-post252496%_
                (lambda (_%post252498%_ _%body252499%_)
                  (let _%lp252501%_ ((_%rest252503%_ _%post252498%_)
                                     (_%check252504%_ '())
                                     (_%bind252505%_ '()))
                    (let* ((_%$%rest252506252518%_ _%rest252503%_)
                           (_%$%else252508252526%_
                            (lambda ()
                              (__SRC__%
                               (cons 'begin
                                     (append _%check252504%_
                                             _%bind252505%_
                                             (list _%body252499%_)))
                               _%stx252490%_)))
                           (_%$%K252510252599%_
                            (lambda (_%rest252529%_
                                     _%init252530%_
                                     _%len252531%_
                                     _%tmp252532%_)
                              (let ((__tmp254455
                                     (cons (__SRC__%
                                            (list '__check-values
                                                  _%tmp252532%_
                                                  _%len252531%_)
                                            _%stx252490%_)
                                           _%check252504%_))
                                    (__tmp254454
                                     (let* ((_%f252587%_
                                             (lambda (_%hd252556%_ _%r252557%_)
                                               (let* ((_%$%hd252558252565%_
                                                       _%hd252556%_)
                                                      (_%$%E252560252569%_
                                                       (lambda ()
                                                         (let ()
                                                           (declare (not safe))
                                                           (error '"No clause matching"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd252558252565%_
                          '([id . k])))
                 '#!void))
              (_%$%K252561252575%_
               (lambda (_%k252572%_ _%id252573%_)
                 (cons (list 'set!
                             _%id252573%_
                             (list '##values-ref _%tmp252532%_ _%k252572%_))
                       _%r252557%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (pair? _%$%hd252558252565%_)
                                                     (let ((_%$%hd252562252578%_
                                                            (##car _%$%hd252558252565%_))
                                                           (_%$%tl252563252580%_
                                                            (##cdr _%$%hd252558252565%_)))
                                                       (let* ((_%id252583%_
                                                               _%$%hd252562252578%_)
                                                              (_%k252585%_
                                                               _%$%tl252563252580%_))
                                                         (declare (not safe))
                                                         (_%$%K252561252575%_
                                                          _%k252585%_
                                                          _%id252583%_)))
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E252560252569%_))))))
                                            (_%iv252590%_ _%bind252505%_)
                                            (_%lst252593%_ _%init252530%_))
                                       (##fast-call
                                        __foldr__case0
                                        _%f252587%_
                                        _%iv252590%_
                                        _%lst252593%_))))
                                (declare (not safe))
                                (_%lp252501%_
                                 _%rest252529%_
                                 __tmp254455
                                 __tmp254454)))))
                      (if (pair? _%$%rest252506252518%_)
                          (let ((_%$%hd252511252602%_
                                 (##car _%$%rest252506252518%_))
                                (_%$%tl252512252604%_
                                 (##cdr _%$%rest252506252518%_)))
                            (if (pair? _%$%hd252511252602%_)
                                (let ((_%$%hd252513252607%_
                                       (##car _%$%hd252511252602%_))
                                      (_%$%tl252514252609%_
                                       (##cdr _%$%hd252511252602%_)))
                                  (let ((_%tmp252612%_ _%$%hd252513252607%_))
                                    (if (pair? _%$%tl252514252609%_)
                                        (let ((_%$%hd252515252614%_
                                               (##car _%$%tl252514252609%_))
                                              (_%$%tl252516252616%_
                                               (##cdr _%$%tl252514252609%_)))
                                          (let* ((_%len252619%_
                                                  _%$%hd252515252614%_)
                                                 (_%init252621%_
                                                  _%$%tl252516252616%_)
                                                 (_%rest252623%_
                                                  _%$%tl252512252604%_))
                                            (declare (not safe))
                                            (_%$%K252510252599%_
                                             _%rest252623%_
                                             _%init252621%_
                                             _%len252619%_
                                             _%tmp252612%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else252508252526%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else252508252526%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else252508252526%_))))))))
        (__compile-let-form
         _%stx252490%_
         _%compile-simple252492%_
         _%compile-values252493%_))))
  (define __compile-letrec*-values%
    (lambda (_%stx252153%_)
      (letrec ((_%compile-simple252155%_
                (lambda (_%hd-ids252486%_ _%exprs252487%_ _%body252488%_)
                  (__SRC__%
                   (list 'letrec*
                         (map list
                              (map __compile-head-id _%hd-ids252486%_)
                              _%exprs252487%_)
                         _%body252488%_)
                   _%stx252153%_)))
               (_%compile-values252156%_
                (lambda (_%hd-ids252333%_ _%exprs252334%_ _%body252335%_)
                  (let _%lp252337%_ ((_%rest252339%_ _%hd-ids252333%_)
                                     (_%exprs252340%_ _%exprs252334%_)
                                     (_%bind252341%_ '())
                                     (_%post252342%_ '()))
                    (let* ((_%$%rest252343252357%_ _%rest252339%_)
                           (_%$%else252346252365%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (_%compile-bind252157%_
                                 _%bind252341%_
                                 _%post252342%_
                                 _%body252335%_)))))
                      (let ((_%$%K252351252469%_
                             (lambda (_%rest252464%_ _%hd252465%_)
                               (if (__AST-id? _%hd252465%_)
                                   (let ((_%id252467%_
                                          (__SRC__0 _%hd252465%_)))
                                     (let ((__tmp254458 (cdr _%exprs252340%_))
                                           (__tmp254457
                                            (cons (cons _%id252467%_
                                                        '('#!void))
                                                  _%bind252341%_))
                                           (__tmp254456
                                            (cons (list _%id252467%_
                                                        (car _%exprs252340%_))
                                                  _%post252342%_)))
                                       (declare (not safe))
                                       (_%lp252337%_
                                        _%rest252464%_
                                        __tmp254458
                                        __tmp254457
                                        __tmp254456)))
                                   (let ((__tmp254460 (cdr _%exprs252340%_))
                                         (__tmp254459
                                          (cons (list '#f
                                                      (car _%exprs252340%_))
                                                _%post252342%_)))
                                     (declare (not safe))
                                     (_%lp252337%_
                                      _%rest252464%_
                                      __tmp254460
                                      _%bind252341%_
                                      __tmp254459)))))
                            (_%$%K252348252449%_
                             (lambda (_%rest252369%_ _%hd252370%_)
                               (if (__AST-id? _%hd252370%_)
                                   (let ((_%id252373%_
                                          (__SRC__0 _%hd252370%_)))
                                     (let ((__tmp254463 (cdr _%exprs252340%_))
                                           (__tmp254462
                                            (cons (cons _%id252373%_
                                                        '('#!void))
                                                  _%bind252341%_))
                                           (__tmp254461
                                            (cons (list _%id252373%_
                                                        (list 'values->list
                                                              (car _%exprs252340%_)))
                                                  _%post252342%_)))
                                       (declare (not safe))
                                       (_%lp252337%_
                                        _%rest252369%_
                                        __tmp254463
                                        __tmp254462
                                        __tmp254461)))
                                   (if (let ()
                                         (##fast-call __AST-e _%hd252370%_))
                                       (if (list? _%hd252370%_)
                                           (let* ((_%len252377%_
                                                   (##length _%hd252370%_))
                                                  (_%tmp252379%_
                                                   (__SRC__0 (##gensym))))
                                             (let ((__tmp254466
                                                    (cdr _%exprs252340%_))
                                                   (__tmp254465
                                                    (let* ((_%f252410%_
                                                            (lambda (_%id252407%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%r252408%_)
                      (if (let () (##fast-call __AST-e _%id252407%_))
                          (cons (cons (__SRC__0 _%id252407%_) '('#!void))
                                _%r252408%_)
                          _%r252408%_)))
                   (_%iv252413%_ _%bind252341%_)
                   (_%lst252416%_ _%hd252370%_))
              (##fast-call
               __foldl__case0
               _%f252410%_
               _%iv252413%_
               _%lst252416%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp254464
                                                    (cons (cons _%tmp252379%_
                                                                (cons (car _%exprs252340%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%len252377%_
                                    (let* ((_%f252436%_
                                            (lambda (_%id252433%_ _%k252434%_)
                                              (if (let ()
                                                    (##fast-call
                                                     __AST-e
                                                     _%id252433%_))
                                                  (cons (__SRC__0 _%id252433%_)
                                                        _%k252434%_)
                                                  '#f)))
                                           (_%lst1252439%_ _%hd252370%_)
                                           (_%lst2252442%_
                                            (##iota _%len252377%_)))
                                      (##fast-call
                                       __filter-map__case1
                                       _%f252436%_
                                       _%lst1252439%_
                                       _%lst2252442%_)))))
                  _%post252342%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (declare (not safe))
                                               (_%lp252337%_
                                                _%rest252369%_
                                                __tmp254466
                                                __tmp254465
                                                __tmp254464)))
                                           (__compile-error__%
                                            _%stx252153%_
                                            _%hd252370%_))
                                       (let ((__tmp254468
                                              (cdr _%exprs252340%_))
                                             (__tmp254467
                                              (cons (list '#f
                                                          (car _%exprs252340%_))
                                                    _%post252342%_)))
                                         (declare (not safe))
                                         (_%lp252337%_
                                          _%rest252369%_
                                          __tmp254468
                                          _%bind252341%_
                                          __tmp254467)))))))
                        (if (pair? _%$%rest252343252357%_)
                            (let ((_%$%tl252353252474%_
                                   (##cdr _%$%rest252343252357%_))
                                  (_%$%hd252352252472%_
                                   (##car _%$%rest252343252357%_)))
                              (if (pair? _%$%hd252352252472%_)
                                  (let ((_%$%tl252355252479%_
                                         (##cdr _%$%hd252352252472%_))
                                        (_%$%hd252354252477%_
                                         (##car _%$%hd252352252472%_)))
                                    (if (null? _%$%tl252355252479%_)
                                        (let ((_%hd252482%_
                                               _%$%hd252354252477%_)
                                              (_%rest252484%_
                                               _%$%tl252353252474%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K252351252469%_
                                             _%rest252484%_
                                             _%hd252482%_)))
                                        (let ((_%hd252457%_
                                               _%$%hd252352252472%_)
                                              (_%rest252459%_
                                               _%$%tl252353252474%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K252348252449%_
                                             _%rest252459%_
                                             _%hd252457%_)))))
                                  (let ((_%hd252457%_ _%$%hd252352252472%_)
                                        (_%rest252459%_ _%$%tl252353252474%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K252348252449%_
                                       _%rest252459%_
                                       _%hd252457%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%else252346252365%_))))))))
               (_%compile-bind252157%_
                (lambda (_%bind252329%_ _%post252330%_ _%body252331%_)
                  (__SRC__%
                   (list 'let
                         (reverse _%bind252329%_)
                         (let ()
                           (declare (not safe))
                           (_%compile-post252158%_
                            _%post252330%_
                            _%body252331%_)))
                   _%stx252153%_)))
               (_%compile-post252158%_
                (lambda (_%post252160%_ _%body252161%_)
                  (__SRC__%
                   (cons 'begin
                         (let* ((_%f252317%_
                                 (lambda (_%hd252179%_ _%r252180%_)
                                   (let* ((_%$%hd252181252204%_ _%hd252179%_)
                                          (_%$%E252185252208%_
                                           (lambda ()
                                             (let ()
                                               (declare (not safe))
                                               (error '"No clause matching"
                                                      _%$%hd252181252204%_
                                                      '([#f expr])
                                                      '([id expr])
                                                      '([tmp
                                                         expr
                                                         len
                                                         .
                                                         init])))
                                             '#!void)))
                                     (let ((_%$%K252198252302%_
                                            (lambda (_%expr252300%_)
                                              (cons _%expr252300%_
                                                    _%r252180%_)))
                                           (_%$%K252193252280%_
                                            (lambda (_%expr252277%_
                                                     _%id252278%_)
                                              (cons (__SRC__%
                                                     (list 'set!
                                                           _%id252278%_
                                                           _%expr252277%_)
                                                     _%stx252153%_)
                                                    _%r252180%_)))
                                           (_%$%K252186252247%_
                                            (lambda (_%init252212%_
                                                     _%len252213%_
                                                     _%expr252214%_
                                                     _%tmp252215%_)
                                              (cons (__SRC__%
                                                     (cons 'let
                                                           (cons (list (list _%tmp252215%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%expr252214%_))
                         (cons (__SRC__%
                                (list '__check-values
                                      _%tmp252215%_
                                      _%len252213%_)
                                _%stx252153%_)
                               (map (lambda (_%hd252217%_)
                                      (let* ((_%$%hd252218252225%_
                                              _%hd252217%_)
                                             (_%$%E252220252229%_
                                              (lambda ()
                                                (let ()
                                                  (declare (not safe))
                                                  (error '"No clause matching"
                                                         _%$%hd252218252225%_
                                                         '([id . k])))
                                                '#!void))
                                             (_%$%K252221252235%_
                                              (lambda (_%k252232%_
                                                       _%id252233%_)
                                                (__SRC__%
                                                 (list 'set!
                                                       _%id252233%_
                                                       (list '##values-ref
                                                             _%tmp252215%_
                                                             _%k252232%_))
                                                 _%stx252153%_))))
                                        (if (pair? _%$%hd252218252225%_)
                                            (let ((_%$%hd252222252238%_
                                                   (##car _%$%hd252218252225%_))
                                                  (_%$%tl252223252240%_
                                                   (##cdr _%$%hd252218252225%_)))
                                              (let* ((_%id252243%_
                                                      _%$%hd252222252238%_)
                                                     (_%k252245%_
                                                      _%$%tl252223252240%_))
                                                (declare (not safe))
                                                (_%$%K252221252235%_
                                                 _%k252245%_
                                                 _%id252243%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E252220252229%_)))))
                                    _%init252212%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%stx252153%_)
                                                    _%r252180%_))))
                                       (let* ((_%__match254313254314%_
                                               (lambda (_%$%hd252187252250%_
                                                        _%$%tl252188252252%_
                                                        _%$%hd252189252257%_
                                                        _%$%tl252190252259%_)
                                                 (let ((_%tmp252255%_
                                                        _%$%hd252187252250%_)
                                                       (_%expr252262%_
                                                        _%$%hd252189252257%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%E252185252208%_)))))
                                              (_%__match254307254308%_
                                               (lambda (_%$%hd252187252250%_
                                                        _%$%tl252188252252%_)
                                                 (let ((_%tmp252255%_
                                                        _%$%hd252187252250%_))
                                                   (declare (not safe))
                                                   (_%$%E252185252208%_)))))
                                         (if (pair? _%$%hd252181252204%_)
                                             (let ((_%$%tl252200252307%_
                                                    (##cdr _%$%hd252181252204%_))
                                                   (_%$%hd252199252305%_
                                                    (##car _%$%hd252181252204%_)))
                                               (if (##eq? _%$%hd252199252305%_
                                                          '#f)
                                                   (if (pair? _%$%tl252200252307%_)
                                                       (let ((_%$%tl252202252312%_
                                                              (##cdr _%$%tl252200252307%_))
                                                             (_%$%hd252201252310%_
                                                              (##car _%$%tl252200252307%_)))
                                                         (if (null? _%$%tl252202252312%_)
                                                             (let ((_%expr252315%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%hd252201252310%_))
                       (declare (not safe))
                       (_%$%K252198252302%_ _%expr252315%_))
                     (if (pair? _%$%tl252202252312%_)
                         (let ((_%$%tl252192252266%_
                                (##cdr _%$%tl252202252312%_))
                               (_%$%hd252191252264%_
                                (##car _%$%tl252202252312%_)))
                           (let ((_%tmp252255%_ _%$%hd252199252305%_)
                                 (_%expr252262%_ _%$%hd252201252310%_)
                                 (_%len252269%_ _%$%hd252191252264%_)
                                 (_%init252271%_ _%$%tl252192252266%_))
                             (let ()
                               (declare (not safe))
                               (_%$%K252186252247%_
                                _%init252271%_
                                _%len252269%_
                                _%expr252262%_
                                _%tmp252255%_))))
                         (_%__match254313254314%_
                          _%$%hd252199252305%_
                          _%$%tl252200252307%_
                          _%$%hd252201252310%_
                          _%$%tl252202252312%_))))
               (_%__match254307254308%_
                _%$%hd252199252305%_
                _%$%tl252200252307%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (if (pair? _%$%tl252200252307%_)
                                                       (let ((_%$%tl252197252292%_
                                                              (##cdr _%$%tl252200252307%_))
                                                             (_%$%hd252196252290%_
                                                              (##car _%$%tl252200252307%_)))
                                                         (if (null? _%$%tl252197252292%_)
                                                             (let ((_%id252288%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%hd252199252305%_)
                           (_%expr252295%_ _%$%hd252196252290%_))
                       (let ()
                         (declare (not safe))
                         (_%$%K252193252280%_ _%expr252295%_ _%id252288%_)))
                     (if (pair? _%$%tl252197252292%_)
                         (let ((_%$%tl252192252266%_
                                (##cdr _%$%tl252197252292%_))
                               (_%$%hd252191252264%_
                                (##car _%$%tl252197252292%_)))
                           (let ((_%tmp252255%_ _%$%hd252199252305%_)
                                 (_%expr252262%_ _%$%hd252196252290%_)
                                 (_%len252269%_ _%$%hd252191252264%_)
                                 (_%init252271%_ _%$%tl252192252266%_))
                             (let ()
                               (declare (not safe))
                               (_%$%K252186252247%_
                                _%init252271%_
                                _%len252269%_
                                _%expr252262%_
                                _%tmp252255%_))))
                         (_%__match254313254314%_
                          _%$%hd252199252305%_
                          _%$%tl252200252307%_
                          _%$%hd252196252290%_
                          _%$%tl252197252292%_))))
               (_%__match254307254308%_
                _%$%hd252199252305%_
                _%$%tl252200252307%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%$%E252185252208%_))))))))
                                (_%iv252320%_ (list _%body252161%_))
                                (_%lst252323%_ _%post252160%_))
                           (##fast-call
                            __foldl__case0
                            _%f252317%_
                            _%iv252320%_
                            _%lst252323%_)))
                   _%stx252153%_))))
        (__compile-let-form
         _%stx252153%_
         _%compile-simple252155%_
         _%compile-values252156%_))))
  (define __compile-call%
    (lambda (_%stx252117%_)
      (let* ((_%$e252119%_ _%stx252117%_)
             (_%$%$E252121252130%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e252119%_)))
             (_%$%$tgt252122252133%_
              (let () (##fast-call __AST-e _%$e252119%_))))
        (if (pair? _%$%$tgt252122252133%_)
            (let ((_%$%$hd252123252136%_ (##car _%$%$tgt252122252133%_))
                  (_%$%$tl252124252138%_ (##cdr _%$%$tgt252122252133%_)))
              (let ((_%$%$tgt252125252141%_
                     (let () (##fast-call __AST-e _%$%$tl252124252138%_))))
                (if (pair? _%$%$tgt252125252141%_)
                    (let ((_%$%$hd252126252144%_
                           (##car _%$%$tgt252125252141%_))
                          (_%$%$tl252127252146%_
                           (##cdr _%$%$tgt252125252141%_)))
                      (let* ((_%rator252149%_ _%$%$hd252126252144%_)
                             (_%rands252151%_ _%$%$tl252127252146%_))
                        (__SRC__%
                         (cons (__compile _%rator252149%_)
                               (map __compile _%rands252151%_))
                         _%stx252117%_)))
                    (let () (declare (not safe)) (_%$%$E252121252130%_)))))
            (let () (declare (not safe)) (_%$%$E252121252130%_))))))
  (define __compile-ref%
    (lambda (_%stx252083%_)
      (let* ((_%$e252085%_ _%stx252083%_)
             (_%$%$E252087252096%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e252085%_)))
             (_%$%$tgt252088252099%_
              (let () (##fast-call __AST-e _%$e252085%_))))
        (if (pair? _%$%$tgt252088252099%_)
            (let ((_%$%$hd252089252102%_ (##car _%$%$tgt252088252099%_))
                  (_%$%$tl252090252104%_ (##cdr _%$%$tgt252088252099%_)))
              (let ((_%$%$tgt252091252107%_
                     (let () (##fast-call __AST-e _%$%$tl252090252104%_))))
                (if (pair? _%$%$tgt252091252107%_)
                    (let ((_%$%$hd252092252110%_
                           (##car _%$%$tgt252091252107%_))
                          (_%$%$tl252093252112%_
                           (##cdr _%$%$tgt252091252107%_)))
                      (let ((_%id252115%_ _%$%$hd252092252110%_))
                        (if (equal? (let ()
                                      (##fast-call
                                       __AST-e
                                       _%$%$tl252093252112%_))
                                    '())
                            (__SRC__% _%id252115%_ _%stx252083%_)
                            (let ()
                              (declare (not safe))
                              (_%$%$E252087252096%_)))))
                    (let () (declare (not safe)) (_%$%$E252087252096%_)))))
            (let () (declare (not safe)) (_%$%$E252087252096%_))))))
  (define __compile-setq%
    (lambda (_%stx252036%_)
      (let* ((_%$e252038%_ _%stx252036%_)
             (_%$%$E252040252052%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e252038%_)))
             (_%$%$tgt252041252055%_
              (let () (##fast-call __AST-e _%$e252038%_))))
        (if (pair? _%$%$tgt252041252055%_)
            (let ((_%$%$hd252042252058%_ (##car _%$%$tgt252041252055%_))
                  (_%$%$tl252043252060%_ (##cdr _%$%$tgt252041252055%_)))
              (let ((_%$%$tgt252044252063%_
                     (let () (##fast-call __AST-e _%$%$tl252043252060%_))))
                (if (pair? _%$%$tgt252044252063%_)
                    (let ((_%$%$hd252045252066%_
                           (##car _%$%$tgt252044252063%_))
                          (_%$%$tl252046252068%_
                           (##cdr _%$%$tgt252044252063%_)))
                      (let* ((_%id252071%_ _%$%$hd252045252066%_)
                             (_%$%$tgt252047252073%_
                              (let ()
                                (##fast-call __AST-e _%$%$tl252046252068%_))))
                        (if (pair? _%$%$tgt252047252073%_)
                            (let ((_%$%$hd252048252076%_
                                   (##car _%$%$tgt252047252073%_))
                                  (_%$%$tl252049252078%_
                                   (##cdr _%$%$tgt252047252073%_)))
                              (let ((_%expr252081%_ _%$%$hd252048252076%_))
                                (if (equal? (let ()
                                              (##fast-call
                                               __AST-e
                                               _%$%$tl252049252078%_))
                                            '())
                                    (__SRC__%
                                     (list 'set!
                                           (__SRC__%
                                            _%id252071%_
                                            _%stx252036%_)
                                           (__compile _%expr252081%_))
                                     _%stx252036%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%$E252040252052%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E252040252052%_)))))
                    (let () (declare (not safe)) (_%$%$E252040252052%_)))))
            (let () (declare (not safe)) (_%$%$E252040252052%_))))))
  (define __compile-if%
    (lambda (_%stx251976%_)
      (let* ((_%$e251978%_ _%stx251976%_)
             (_%$%$E251980251995%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e251978%_)))
             (_%$%$tgt251981251998%_
              (let () (##fast-call __AST-e _%$e251978%_))))
        (if (pair? _%$%$tgt251981251998%_)
            (let ((_%$%$hd251982252001%_ (##car _%$%$tgt251981251998%_))
                  (_%$%$tl251983252003%_ (##cdr _%$%$tgt251981251998%_)))
              (let ((_%$%$tgt251984252006%_
                     (let () (##fast-call __AST-e _%$%$tl251983252003%_))))
                (if (pair? _%$%$tgt251984252006%_)
                    (let ((_%$%$hd251985252009%_
                           (##car _%$%$tgt251984252006%_))
                          (_%$%$tl251986252011%_
                           (##cdr _%$%$tgt251984252006%_)))
                      (let* ((_%p252014%_ _%$%$hd251985252009%_)
                             (_%$%$tgt251987252016%_
                              (let ()
                                (##fast-call __AST-e _%$%$tl251986252011%_))))
                        (if (pair? _%$%$tgt251987252016%_)
                            (let ((_%$%$hd251988252019%_
                                   (##car _%$%$tgt251987252016%_))
                                  (_%$%$tl251989252021%_
                                   (##cdr _%$%$tgt251987252016%_)))
                              (let* ((_%t252024%_ _%$%$hd251988252019%_)
                                     (_%$%$tgt251990252026%_
                                      (let ()
                                        (##fast-call
                                         __AST-e
                                         _%$%$tl251989252021%_))))
                                (if (pair? _%$%$tgt251990252026%_)
                                    (let ((_%$%$hd251991252029%_
                                           (##car _%$%$tgt251990252026%_))
                                          (_%$%$tl251992252031%_
                                           (##cdr _%$%$tgt251990252026%_)))
                                      (let ((_%f252034%_
                                             _%$%$hd251991252029%_))
                                        (if (equal? (let ()
                                                      (##fast-call
                                                       __AST-e
                                                       _%$%$tl251992252031%_))
                                                    '())
                                            (__SRC__%
                                             (list 'if
                                                   (__compile _%p252014%_)
                                                   (__compile _%t252024%_)
                                                   (__compile _%f252034%_))
                                             _%stx251976%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%$E251980251995%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%$E251980251995%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E251980251995%_)))))
                    (let () (declare (not safe)) (_%$%$E251980251995%_)))))
            (let () (declare (not safe)) (_%$%$E251980251995%_))))))
  (define __compile-quote%
    (lambda (_%stx251942%_)
      (let* ((_%$e251944%_ _%stx251942%_)
             (_%$%$E251946251955%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e251944%_)))
             (_%$%$tgt251947251958%_
              (let () (##fast-call __AST-e _%$e251944%_))))
        (if (pair? _%$%$tgt251947251958%_)
            (let ((_%$%$hd251948251961%_ (##car _%$%$tgt251947251958%_))
                  (_%$%$tl251949251963%_ (##cdr _%$%$tgt251947251958%_)))
              (let ((_%$%$tgt251950251966%_
                     (let () (##fast-call __AST-e _%$%$tl251949251963%_))))
                (if (pair? _%$%$tgt251950251966%_)
                    (let ((_%$%$hd251951251969%_
                           (##car _%$%$tgt251950251966%_))
                          (_%$%$tl251952251971%_
                           (##cdr _%$%$tgt251950251966%_)))
                      (let ((_%e251974%_ _%$%$hd251951251969%_))
                        (if (equal? (let ()
                                      (##fast-call
                                       __AST-e
                                       _%$%$tl251952251971%_))
                                    '())
                            (__SRC__%
                             (list 'quote
                                   (let ()
                                     (##fast-call __AST->datum _%e251974%_)))
                             _%stx251942%_)
                            (let ()
                              (declare (not safe))
                              (_%$%$E251946251955%_)))))
                    (let () (declare (not safe)) (_%$%$E251946251955%_)))))
            (let () (declare (not safe)) (_%$%$E251946251955%_))))))
  (define __compile-quote-syntax%
    (lambda (_%stx251908%_)
      (let* ((_%$e251910%_ _%stx251908%_)
             (_%$%$E251912251921%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e251910%_)))
             (_%$%$tgt251913251924%_
              (let () (##fast-call __AST-e _%$e251910%_))))
        (if (pair? _%$%$tgt251913251924%_)
            (let ((_%$%$hd251914251927%_ (##car _%$%$tgt251913251924%_))
                  (_%$%$tl251915251929%_ (##cdr _%$%$tgt251913251924%_)))
              (let ((_%$%$tgt251916251932%_
                     (let () (##fast-call __AST-e _%$%$tl251915251929%_))))
                (if (pair? _%$%$tgt251916251932%_)
                    (let ((_%$%$hd251917251935%_
                           (##car _%$%$tgt251916251932%_))
                          (_%$%$tl251918251937%_
                           (##cdr _%$%$tgt251916251932%_)))
                      (let ((_%e251940%_ _%$%$hd251917251935%_))
                        (if (equal? (let ()
                                      (##fast-call
                                       __AST-e
                                       _%$%$tl251918251937%_))
                                    '())
                            (__SRC__% (list 'quote _%e251940%_) _%stx251908%_)
                            (let ()
                              (declare (not safe))
                              (_%$%$E251912251921%_)))))
                    (let () (declare (not safe)) (_%$%$E251912251921%_)))))
            (let () (declare (not safe)) (_%$%$E251912251921%_))))))
  (__core-bind-syntax!__% '%#begin __compile-begin% make-__core-special-form)
  (__core-bind-syntax!__%
   '%#begin-syntax
   __compile-ignore%
   make-__core-special-form)
  (__core-bind-syntax!__%
   '%#begin-foreign
   __compile-begin-foreign%
   make-__core-special-form)
  (__core-bind-syntax!__% '%#module __compile-ignore% make-__core-special-form)
  (__core-bind-syntax!__% '%#import __compile-import% make-__core-special-form)
  (__core-bind-syntax!__% '%#export __compile-ignore% make-__core-special-form)
  (__core-bind-syntax!__%
   '%#provide
   __compile-ignore%
   make-__core-special-form)
  (__core-bind-syntax!__%
   '%#define-values
   __compile-define-values%
   make-__core-special-form)
  (__core-bind-syntax!__%
   '%#define-syntax
   __compile-ignore%
   make-__core-special-form)
  (__core-bind-syntax!__%
   '%#define-alias
   __compile-ignore%
   make-__core-special-form)
  (__core-bind-syntax!__%
   '%#define-runtime
   __compile-ignore%
   make-__core-special-form)
  (__core-bind-syntax!__% '%#extern __compile-ignore% make-__core-special-form)
  (__core-bind-syntax!__%
   '%#declare
   __compile-ignore%
   make-__core-special-form)
  (__core-bind-syntax!__%
   '%#begin-annotation
   __compile-begin-annotation%
   make-__core-expression)
  (__core-bind-syntax!__% '%#quote __compile-quote% make-__core-expression)
  (__core-bind-syntax!__%
   '%#quote-syntax
   __compile-quote-syntax%
   make-__core-expression)
  (__core-bind-syntax!__% '%#lambda __compile-lambda% make-__core-expression)
  (__core-bind-syntax!__%
   '%#case-lambda
   __compile-case-lambda%
   make-__core-expression)
  (__core-bind-syntax!__%
   '%#let-values
   __compile-let-values%
   make-__core-expression)
  (__core-bind-syntax!__%
   '%#letrec-values
   __compile-letrec-values%
   make-__core-expression)
  (__core-bind-syntax!__%
   '%#letrec*-values
   __compile-letrec*-values%
   make-__core-expression)
  (__core-bind-syntax!__% '%#call __compile-call% make-__core-expression)
  (__core-bind-syntax!__% '%#if __compile-if% make-__core-expression)
  (__core-bind-syntax!__% '%#ref __compile-ref% make-__core-expression)
  (__core-bind-syntax!__% '%#set! __compile-setq% make-__core-expression)
  (__core-bind-syntax!__% '%#cond-expand __compile-error make-__core-form)
  (__core-bind-syntax!__% '%#include __compile-error make-__core-form)
  (__core-bind-syntax!__% '%#let-syntax __compile-error make-__core-form)
  (__core-bind-syntax!__% '%#letrec-syntax __compile-error make-__core-form))
