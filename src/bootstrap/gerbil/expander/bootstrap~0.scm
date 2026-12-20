(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define bootstrap-compile
    (lambda (_%stx253319%_)
      (__compile
       (let () (##fast-call gx#core-compile-top-syntax _%stx253319%_)))))
  (define __AST-id?
    (lambda (_%stx253317%_)
      (symbol? (let () (##fast-call __AST-e _%stx253317%_)))))
  (define __raise-syntax-error
    (lambda (_%where253312%_
             _%message253313%_
             _%stx253314%_
             .
             _%details253315%_)
      (let ((__tmp253632
             (let ((__tmp253633 (cons _%stx253314%_ _%details253315%_)))
               (##fast-call
                make-syntax-error
                _%message253313%_
                __tmp253633
                _%where253312%_
                '#f
                '#f
                '#f))))
        (##fast-call raise __tmp253632))))
  (define __syntax::t
    (let ((__tmp253635 (list)) (__tmp253634 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       '__syntax::t
       '__syntax
       __tmp253635
       '(e id)
       __tmp253634
       '#f)))
  (define __syntax? (let () (##fast-call __make-class-predicate __syntax::t)))
  (define make-__syntax
    (lambda _%$args253309%_
      (##apply make-instance __syntax::t _%$args253309%_)))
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
    (let ((__tmp253637 (list __syntax::t))
          (__tmp253636 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       '__core-form::t
       '__core-form
       __tmp253637
       '()
       __tmp253636
       '#f)))
  (define __core-form?
    (let () (##fast-call __make-class-predicate __core-form::t)))
  (define make-__core-form
    (lambda _%$args253306%_
      (##apply make-instance __core-form::t _%$args253306%_)))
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
    (let ((__tmp253639 (list __core-form::t))
          (__tmp253638 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       '__core-expression::t
       '__core-expression
       __tmp253639
       '()
       __tmp253638
       '#f)))
  (define __core-expression?
    (let () (##fast-call __make-class-predicate __core-expression::t)))
  (define make-__core-expression
    (lambda _%$args253303%_
      (##apply make-instance __core-expression::t _%$args253303%_)))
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
    (let ((__tmp253641 (list __core-form::t))
          (__tmp253640 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       '__core-special-form::t
       '__core-special-form
       __tmp253641
       '()
       __tmp253640
       '#f)))
  (define __core-special-form?
    (let () (##fast-call __make-class-predicate __core-special-form::t)))
  (define make-__core-special-form
    (lambda _%$args253300%_
      (##apply make-instance __core-special-form::t _%$args253300%_)))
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
    (lambda (_%id253266%_)
      (let* ((_%h253274%_ __core)
             (_%key253277%_ (let () (##fast-call __AST-e _%id253266%_)))
             (_%key253298%_
              (let ((_%owner253290%_ _%h253274%_)
                    (_%candidate253292%_ _%key253277%_))
                _%candidate253292%_)))
        (##fast-call __hash-get _%h253274%_ _%key253298%_))))
  (define __core-bound-id?__%
    (lambda (_%id253249%_ _%is?253250%_)
      (let ((_%$e253252%_ (__core-resolve _%id253249%_)))
        (if _%$e253252%_ (_%is?253250%_ _%$e253252%_) '#f))))
  (define __core-bound-id?__0
    (lambda (_%id253259%_)
      (let ((_%is?253261%_ true))
        (__core-bound-id?__% _%id253259%_ _%is?253261%_))))
  (define __core-bound-id?
    (lambda (_g253642_ #!optional (_g253643_ '#!missing-argument))
      (cond ((##eq? _g253643_ '#!missing-argument)
             (__core-bound-id?__0 _g253642_))
            (else (__core-bound-id?__% _g253642_ _g253643_)))))
  (define __core-bind-syntax!__%
    (lambda (_%id253186%_ _%e253187%_ _%make253188%_)
      (let* ((_%h253196%_ __core)
             (_%key253199%_ _%id253186%_)
             (_%value253202%_
              (if (##structure-instance-of? _%e253187%_ '__syntax::t)
                  _%e253187%_
                  (_%make253188%_ _%e253187%_ _%id253186%_)))
             (_%key253224%_
              (let ((_%owner253216%_ _%h253196%_)
                    (_%candidate253218%_ _%key253199%_))
                _%candidate253218%_))
             (_%value253234%_
              (let ((_%owner253226%_ _%h253196%_)
                    (_%candidate253228%_ _%value253202%_))
                _%candidate253228%_)))
        (##fast-call __hash-put! _%h253196%_ _%key253224%_ _%value253234%_))))
  (define __core-bind-syntax!__0
    (lambda (_%id253239%_ _%e253240%_)
      (let ((_%make253242%_ make-__syntax))
        (__core-bind-syntax!__% _%id253239%_ _%e253240%_ _%make253242%_))))
  (define __core-bind-syntax!
    (lambda (_g253644_ _g253645_ #!optional (_g253646_ '#!missing-argument))
      (cond ((##eq? _g253646_ '#!missing-argument)
             (__core-bind-syntax!__0 _g253644_ _g253645_))
            (else (__core-bind-syntax!__% _g253644_ _g253645_ _g253646_)))))
  (define __SRC__%
    (lambda (_%e253166%_ _%src-stx253167%_)
      (if (or (pair? _%e253166%_) (symbol? _%e253166%_))
          (##make-source
           _%e253166%_
           (let () (##fast-call AST-locat _%src-stx253167%_)))
          (if (##structure-instance-of? _%e253166%_ 'AST::t)
              (##make-source
               (##unchecked-structure-ref _%e253166%_ '1 '#f '#f)
               (let () (##fast-call AST-locat _%e253166%_)))
              (let ()
                (declare (not safe))
                (error '"BUG! Cannot sourcify object" _%e253166%_))))))
  (define __SRC__0
    (lambda (_%e253178%_)
      (let ((_%src-stx253180%_ '#f))
        (__SRC__% _%e253178%_ _%src-stx253180%_))))
  (define __SRC
    (lambda (_g253647_ #!optional (_g253648_ '#!missing-argument))
      (cond ((##eq? _g253648_ '#!missing-argument) (__SRC__0 _g253647_))
            (else (__SRC__% _g253647_ _g253648_)))))
  (define ____check-values
    (lambda (_%obj253139%_ _%k253140%_)
      (let* ((_%k253149%_ _%k253140%_)
             (_%count253161%_
              (if (##values? _%obj253139%_)
                  (##values-length _%obj253139%_)
                  '1)))
        (if (##fx= _%count253161%_ _%k253149%_)
            '#!void
            (let ((__tmp253650
                   (if (##fx< _%count253161%_ _%k253149%_)
                       '"Too few values for context"
                       '"Too many values for context"))
                  (__tmp253649
                   (if (##values? _%obj253139%_)
                       (##values->list _%obj253139%_)
                       _%obj253139%_)))
              (declare (not safe))
              (error __tmp253650 __tmp253649 _%k253149%_))))))
  (define __check-values
    (lambda (_%obj253114%_ _%k253115%_)
      (let ((_%k253127%_
             (let ((_%val253124%_ _%k253115%_))
               (if (fixnum? _%val253124%_)
                   _%val253124%_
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
                        _%val253124%_))
                     '#!void)))))
        (____check-values _%obj253114%_ _%k253127%_))))
  (define __compile
    (lambda (_%stx253085%_)
      (let* ((_%$e253087%_ _%stx253085%_)
             (_%$%$E253089253095%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e253087%_)))
             (_%$%$tgt253090253098%_
              (let () (##fast-call __AST-e _%$e253087%_))))
        (if (pair? _%$%$tgt253090253098%_)
            (let ((_%$%$hd253091253101%_ (##car _%$%$tgt253090253098%_))
                  (_%$%$tl253092253103%_ (##cdr _%$%$tgt253090253098%_)))
              (let* ((_%form253106%_ _%$%$hd253091253101%_)
                     (_%$e253108%_ (__core-resolve _%form253106%_)))
                (if _%$e253108%_
                    (let ((_%bind253111%_ _%$e253108%_))
                      ((##structure-ref _%bind253111%_ '1 __syntax::t '#f)
                       _%stx253085%_))
                    (__raise-syntax-error
                     '#f
                     '"Bad syntax; cannot resolve form"
                     _%stx253085%_
                     _%form253106%_))))
            (let () (declare (not safe)) (_%$%$E253089253095%_))))))
  (define __compile-error__%
    (lambda (_%stx253072%_ _%detail253073%_)
      (__raise-syntax-error
       'compile
       '"Bad syntax; cannot compile"
       _%stx253072%_
       _%detail253073%_)))
  (define __compile-error__0
    (lambda (_%stx253078%_)
      (let ((_%detail253080%_ '#f))
        (__compile-error__% _%stx253078%_ _%detail253080%_))))
  (define __compile-error
    (lambda (_g253651_ #!optional (_g253652_ '#!missing-argument))
      (cond ((##eq? _g253652_ '#!missing-argument)
             (__compile-error__0 _g253651_))
            (else (__compile-error__% _g253651_ _g253652_)))))
  (define __compile-ignore%
    (lambda (_%stx253069%_) (__SRC__% ''#!void _%stx253069%_)))
  (define __compile-begin%
    (lambda (_%stx253046%_)
      (let* ((_%$e253048%_ _%stx253046%_)
             (_%$%$E253050253056%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e253048%_)))
             (_%$%$tgt253051253059%_
              (let () (##fast-call __AST-e _%$e253048%_))))
        (if (pair? _%$%$tgt253051253059%_)
            (let ((_%$%$hd253052253062%_ (##car _%$%$tgt253051253059%_))
                  (_%$%$tl253053253064%_ (##cdr _%$%$tgt253051253059%_)))
              (let ((_%body253067%_ _%$%$tl253053253064%_))
                (__SRC__%
                 (cons 'begin (map __compile _%body253067%_))
                 _%stx253046%_)))
            (let () (declare (not safe)) (_%$%$E253050253056%_))))))
  (define __compile-begin-foreign%
    (lambda (_%stx253023%_)
      (let* ((_%$e253025%_ _%stx253023%_)
             (_%$%$E253027253033%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e253025%_)))
             (_%$%$tgt253028253036%_
              (let () (##fast-call __AST-e _%$e253025%_))))
        (if (pair? _%$%$tgt253028253036%_)
            (let ((_%$%$hd253029253039%_ (##car _%$%$tgt253028253036%_))
                  (_%$%$tl253030253041%_ (##cdr _%$%$tgt253028253036%_)))
              (let ((_%body253044%_ _%$%$tl253030253041%_))
                (__SRC__%
                 (cons 'begin
                       (let () (##fast-call __AST->datum _%body253044%_)))
                 _%stx253023%_)))
            (let () (declare (not safe)) (_%$%$E253027253033%_))))))
  (define __compile-import%
    (lambda (_%stx253000%_)
      (let* ((_%$e253002%_ _%stx253000%_)
             (_%$%$E253004253010%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e253002%_)))
             (_%$%$tgt253005253013%_
              (let () (##fast-call __AST-e _%$e253002%_))))
        (if (pair? _%$%$tgt253005253013%_)
            (let ((_%$%$hd253006253016%_ (##car _%$%$tgt253005253013%_))
                  (_%$%$tl253007253018%_ (##cdr _%$%$tgt253005253013%_)))
              (let ((_%body253021%_ _%$%$tl253007253018%_))
                (__SRC__%
                 (list '__eval-import (list 'quote _%body253021%_))
                 _%stx253000%_)))
            (let () (declare (not safe)) (_%$%$E253004253010%_))))))
  (define __compile-begin-annotation%
    (lambda (_%stx252953%_)
      (let* ((_%$e252955%_ _%stx252953%_)
             (_%$%$E252957252969%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e252955%_)))
             (_%$%$tgt252958252972%_
              (let () (##fast-call __AST-e _%$e252955%_))))
        (if (pair? _%$%$tgt252958252972%_)
            (let ((_%$%$hd252959252975%_ (##car _%$%$tgt252958252972%_))
                  (_%$%$tl252960252977%_ (##cdr _%$%$tgt252958252972%_)))
              (let ((_%$%$tgt252961252980%_
                     (let () (##fast-call __AST-e _%$%$tl252960252977%_))))
                (if (pair? _%$%$tgt252961252980%_)
                    (let ((_%$%$hd252962252983%_
                           (##car _%$%$tgt252961252980%_))
                          (_%$%$tl252963252985%_
                           (##cdr _%$%$tgt252961252980%_)))
                      (let* ((_%ann252988%_ _%$%$hd252962252983%_)
                             (_%$%$tgt252964252990%_
                              (let ()
                                (##fast-call __AST-e _%$%$tl252963252985%_))))
                        (if (pair? _%$%$tgt252964252990%_)
                            (let ((_%$%$hd252965252993%_
                                   (##car _%$%$tgt252964252990%_))
                                  (_%$%$tl252966252995%_
                                   (##cdr _%$%$tgt252964252990%_)))
                              (let ((_%expr252998%_ _%$%$hd252965252993%_))
                                (if (equal? (let ()
                                              (##fast-call
                                               __AST-e
                                               _%$%$tl252966252995%_))
                                            '())
                                    (__compile _%expr252998%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%$E252957252969%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E252957252969%_)))))
                    (let () (declare (not safe)) (_%$%$E252957252969%_)))))
            (let () (declare (not safe)) (_%$%$E252957252969%_))))))
  (define __compile-define-values%
    (lambda (_%stx252812%_)
      (let* ((_%$e252814%_ _%stx252812%_)
             (_%$%$E252816252828%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e252814%_)))
             (_%$%$tgt252817252831%_
              (let () (##fast-call __AST-e _%$e252814%_))))
        (if (pair? _%$%$tgt252817252831%_)
            (let ((_%$%$hd252818252834%_ (##car _%$%$tgt252817252831%_))
                  (_%$%$tl252819252836%_ (##cdr _%$%$tgt252817252831%_)))
              (let ((_%$%$tgt252820252839%_
                     (let () (##fast-call __AST-e _%$%$tl252819252836%_))))
                (if (pair? _%$%$tgt252820252839%_)
                    (let ((_%$%$hd252821252842%_
                           (##car _%$%$tgt252820252839%_))
                          (_%$%$tl252822252844%_
                           (##cdr _%$%$tgt252820252839%_)))
                      (let* ((_%hd252847%_ _%$%$hd252821252842%_)
                             (_%$%$tgt252823252849%_
                              (let ()
                                (##fast-call __AST-e _%$%$tl252822252844%_))))
                        (if (pair? _%$%$tgt252823252849%_)
                            (let ((_%$%$hd252824252852%_
                                   (##car _%$%$tgt252823252849%_))
                                  (_%$%$tl252825252854%_
                                   (##cdr _%$%$tgt252823252849%_)))
                              (let ((_%expr252857%_ _%$%$hd252824252852%_))
                                (if (equal? (let ()
                                              (##fast-call
                                               __AST-e
                                               _%$%$tl252825252854%_))
                                            '())
                                    (let* ((_%$e252859%_ _%hd252847%_)
                                           (_%$%$E252861252942%_
                                            (lambda ()
                                              (let* ((_%$%$E252862252929%_
                                                      (lambda ()
                                                        (let* ((_%$%$E252863252874%_
                                                                (lambda ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (__raise-syntax-error
                           '#f
                           '"Bad syntax; malformed ast clause"
                           _%$e252859%_)))
                       (_%ids252877%_ _%hd252847%_)
                       (_%len252879%_ (length _%ids252877%_))
                       (_%tmp252881%_ (__SRC__0 (##gensym))))
                  (__SRC__%
                   (cons 'begin
                         (cons (__SRC__%
                                (list 'define
                                      _%tmp252881%_
                                      (__compile _%expr252857%_))
                                _%stx252812%_)
                               (cons (__SRC__%
                                      (list '__check-values
                                            _%tmp252881%_
                                            _%len252879%_)
                                      _%stx252812%_)
                                     (let* ((_%f252917%_
                                             (lambda (_%id252914%_ _%k252915%_)
                                               (if (let ()
                                                     (##fast-call
                                                      __AST-e
                                                      _%id252914%_))
                                                   (__SRC__%
                                                    (list 'define
                                                          (__SRC__0
                                                           _%id252914%_)
                                                          (list '##values-ref
                                                                _%tmp252881%_
                                                                _%k252915%_))
                                                    _%stx252812%_)
                                                   '#f)))
                                            (_%lst1252920%_ _%ids252877%_)
                                            (_%lst2252923%_
                                             (##iota _%len252879%_)))
                                       (##fast-call
                                        __filter-map__case1
                                        _%f252917%_
                                        _%lst1252920%_
                                        _%lst2252923%_)))))
                   _%stx252812%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%$tgt252864252932%_
                                                      (let ()
                                                        (##fast-call
                                                         __AST-e
                                                         _%$e252859%_))))
                                                (if (pair? _%$%$tgt252864252932%_)
                                                    (let ((_%$%$hd252865252935%_
                                                           (##car _%$%$tgt252864252932%_))
                                                          (_%$%$tl252866252937%_
                                                           (##cdr _%$%$tgt252864252932%_)))
                                                      (let ((_%id252940%_
                                                             _%$%$hd252865252935%_))
                                                        (if (equal? (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##fast-call __AST-e _%$%$tl252866252937%_))
                            '())
                    (__SRC__%
                     (list 'define
                           (__SRC__0 _%id252940%_)
                           (__compile _%expr252857%_))
                     _%stx252812%_)
                    (let () (declare (not safe)) (_%$%$E252862252929%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%$E252862252929%_))))))
                                           (_%$%$tgt252867252945%_
                                            (let ()
                                              (##fast-call
                                               __AST-e
                                               _%$e252859%_))))
                                      (if (pair? _%$%$tgt252867252945%_)
                                          (let ((_%$%$hd252868252948%_
                                                 (##car _%$%$tgt252867252945%_))
                                                (_%$%$tl252869252950%_
                                                 (##cdr _%$%$tgt252867252945%_)))
                                            (if (equal? (let ()
                                                          (##fast-call
                                                           __AST-e
                                                           _%$%$hd252868252948%_))
                                                        '#f)
                                                (if (equal? (let ()
                                                              (##fast-call
                                                               __AST-e
                                                               _%$%$tl252869252950%_))
                                                            '())
                                                    (__compile _%expr252857%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%$E252861252942%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%$E252861252942%_))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%$E252861252942%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%$E252816252828%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E252816252828%_)))))
                    (let () (declare (not safe)) (_%$%$E252816252828%_)))))
            (let () (declare (not safe)) (_%$%$E252816252828%_))))))
  (define __compile-head-id
    (lambda (_%e252810%_)
      (__SRC__0
       (if (let () (##fast-call __AST-e _%e252810%_))
           _%e252810%_
           (##gensym)))))
  (define __compile-lambda-head
    (lambda (_%hd252769%_)
      (let _%recur252771%_ ((_%rest252773%_ _%hd252769%_))
        (let* ((_%$e252775%_ _%rest252773%_)
               (_%$%$E252777252795%_
                (lambda ()
                  (let ((_%$%$E252778252792%_
                         (lambda ()
                           (let* ((_%$%$E252779252787%_
                                   (lambda ()
                                     (__raise-syntax-error
                                      '#f
                                      '"Bad syntax; malformed ast clause"
                                      _%$e252775%_)))
                                  (_%tail252790%_ _%$e252775%_))
                             (__compile-head-id _%tail252790%_)))))
                    (if (equal? (let () (##fast-call __AST-e _%$e252775%_))
                                '())
                        '()
                        (let ()
                          (declare (not safe))
                          (_%$%$E252778252792%_))))))
               (_%$%$tgt252780252798%_
                (let () (##fast-call __AST-e _%$e252775%_))))
          (if (pair? _%$%$tgt252780252798%_)
              (let ((_%$%$hd252781252801%_ (##car _%$%$tgt252780252798%_))
                    (_%$%$tl252782252803%_ (##cdr _%$%$tgt252780252798%_)))
                (let* ((_%hd252806%_ _%$%$hd252781252801%_)
                       (_%rest252808%_ _%$%$tl252782252803%_))
                  (cons (__compile-head-id _%hd252806%_)
                        (let ()
                          (declare (not safe))
                          (_%recur252771%_ _%rest252808%_)))))
              (let () (declare (not safe)) (_%$%$E252777252795%_)))))))
  (define __compile-lambda%
    (lambda (_%stx252722%_)
      (let* ((_%$e252724%_ _%stx252722%_)
             (_%$%$E252726252738%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e252724%_)))
             (_%$%$tgt252727252741%_
              (let () (##fast-call __AST-e _%$e252724%_))))
        (if (pair? _%$%$tgt252727252741%_)
            (let ((_%$%$hd252728252744%_ (##car _%$%$tgt252727252741%_))
                  (_%$%$tl252729252746%_ (##cdr _%$%$tgt252727252741%_)))
              (let ((_%$%$tgt252730252749%_
                     (let () (##fast-call __AST-e _%$%$tl252729252746%_))))
                (if (pair? _%$%$tgt252730252749%_)
                    (let ((_%$%$hd252731252752%_
                           (##car _%$%$tgt252730252749%_))
                          (_%$%$tl252732252754%_
                           (##cdr _%$%$tgt252730252749%_)))
                      (let* ((_%hd252757%_ _%$%$hd252731252752%_)
                             (_%$%$tgt252733252759%_
                              (let ()
                                (##fast-call __AST-e _%$%$tl252732252754%_))))
                        (if (pair? _%$%$tgt252733252759%_)
                            (let ((_%$%$hd252734252762%_
                                   (##car _%$%$tgt252733252759%_))
                                  (_%$%$tl252735252764%_
                                   (##cdr _%$%$tgt252733252759%_)))
                              (let ((_%body252767%_ _%$%$hd252734252762%_))
                                (if (equal? (let ()
                                              (##fast-call
                                               __AST-e
                                               _%$%$tl252735252764%_))
                                            '())
                                    (__SRC__%
                                     (list 'lambda
                                           (__compile-lambda-head _%hd252757%_)
                                           (__compile _%body252767%_))
                                     _%stx252722%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%$E252726252738%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E252726252738%_)))))
                    (let () (declare (not safe)) (_%$%$E252726252738%_)))))
            (let () (declare (not safe)) (_%$%$E252726252738%_))))))
  (define __compile-case-lambda%
    (lambda (_%stx252507%_)
      (letrec ((_%variadic?252509%_
                (lambda (_%hd252689%_)
                  (let* ((_%$e252691%_ _%hd252689%_)
                         (_%$%$E252693252709%_
                          (lambda ()
                            (let ((_%$%$E252694252706%_
                                   (lambda ()
                                     (let ((_%$%$E252695252703%_
                                            (lambda ()
                                              (__raise-syntax-error
                                               '#f
                                               '"Bad syntax; malformed ast clause"
                                               _%$e252691%_))))
                                       '#t))))
                              (if (equal? (let ()
                                            (##fast-call __AST-e _%$e252691%_))
                                          '())
                                  '#f
                                  (let ()
                                    (declare (not safe))
                                    (_%$%$E252694252706%_))))))
                         (_%$%$tgt252696252712%_
                          (let () (##fast-call __AST-e _%$e252691%_))))
                    (if (pair? _%$%$tgt252696252712%_)
                        (let ((_%$%$hd252697252715%_
                               (##car _%$%$tgt252696252712%_))
                              (_%$%$tl252698252717%_
                               (##cdr _%$%$tgt252696252712%_)))
                          (let ((_%rest252720%_ _%$%$tl252698252717%_))
                            (declare (not safe))
                            (_%variadic?252509%_ _%rest252720%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%$E252693252709%_))))))
               (_%arity252510%_
                (lambda (_%hd252633%_)
                  (let _%lp252635%_ ((_%k252637%_ '0)
                                     (_%rest252638%_ _%hd252633%_))
                    (let* ((_%k252651%_ _%k252637%_)
                           (_%$e252663%_ _%rest252638%_)
                           (_%$%$E252665252676%_
                            (lambda ()
                              (let ((_%$%$E252666252673%_
                                     (lambda ()
                                       (__raise-syntax-error
                                        '#f
                                        '"Bad syntax; malformed ast clause"
                                        _%$e252663%_))))
                                _%k252651%_)))
                           (_%$%$tgt252667252679%_
                            (let () (##fast-call __AST-e _%$e252663%_))))
                      (if (pair? _%$%$tgt252667252679%_)
                          (let ((_%$%$hd252668252682%_
                                 (##car _%$%$tgt252667252679%_))
                                (_%$%$tl252669252684%_
                                 (##cdr _%$%$tgt252667252679%_)))
                            (let* ((_%rest252687%_ _%$%$tl252669252684%_)
                                   (__tmp253653 (##fx+ _%k252651%_ '1)))
                              (declare (not safe))
                              (_%lp252635%_ __tmp253653 _%rest252687%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%$E252665252676%_)))))))
               (_%generate252511%_
                (lambda (_%rest252566%_ _%args252567%_ _%len252568%_)
                  (let* ((_%$e252570%_ _%rest252566%_)
                         (_%$%$E252572252583%_
                          (lambda ()
                            (let ((_%$%$E252573252580%_
                                   (lambda ()
                                     (__raise-syntax-error
                                      '#f
                                      '"Bad syntax; malformed ast clause"
                                      _%$e252570%_))))
                              (__SRC__%
                               (list 'error
                                     '"No clause matching arguments"
                                     _%args252567%_)
                               _%stx252507%_))))
                         (_%$%$tgt252574252586%_
                          (let () (##fast-call __AST-e _%$e252570%_))))
                    (if (pair? _%$%$tgt252574252586%_)
                        (let ((_%$%$hd252575252589%_
                               (##car _%$%$tgt252574252586%_))
                              (_%$%$tl252576252591%_
                               (##cdr _%$%$tgt252574252586%_)))
                          (let* ((_%clause252594%_ _%$%$hd252575252589%_)
                                 (_%rest252596%_ _%$%$tl252576252591%_)
                                 (_%$e252598%_ _%clause252594%_)
                                 (_%$%$E252600252609%_
                                  (lambda ()
                                    (__raise-syntax-error
                                     '#f
                                     '"Bad syntax; malformed ast clause"
                                     _%$e252598%_)))
                                 (_%$%$tgt252601252612%_
                                  (let () (##fast-call __AST-e _%$e252598%_))))
                            (if (pair? _%$%$tgt252601252612%_)
                                (let ((_%$%$hd252602252615%_
                                       (##car _%$%$tgt252601252612%_))
                                      (_%$%$tl252603252617%_
                                       (##cdr _%$%$tgt252601252612%_)))
                                  (let* ((_%hd252620%_ _%$%$hd252602252615%_)
                                         (_%$%$tgt252604252622%_
                                          (let ()
                                            (##fast-call
                                             __AST-e
                                             _%$%$tl252603252617%_))))
                                    (if (pair? _%$%$tgt252604252622%_)
                                        (let ((_%$%$hd252605252625%_
                                               (##car _%$%$tgt252604252622%_))
                                              (_%$%$tl252606252627%_
                                               (##cdr _%$%$tgt252604252622%_)))
                                          (if (equal? (let ()
                                                        (##fast-call
                                                         __AST-e
                                                         _%$%$tl252606252627%_))
                                                      '())
                                              (let ((_%clen252630%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%arity252510%_
                                                        _%hd252620%_)))
                                                    (_%cmp252631%_
                                                     (if (let ()
                                                           (declare (not safe))
                                                           (_%variadic?252509%_
                                                            _%hd252620%_))
                                                         'fx>=
                                                         'fx=)))
                                                (__SRC__%
                                                 (list 'if
                                                       (list _%cmp252631%_
                                                             _%len252568%_
                                                             _%clen252630%_)
                                                       (__SRC__%
                                                        (list '##apply
                                                              (__compile-lambda%
                                                               (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%clause252594%_))
                      _%args252567%_)
                _%stx252507%_)
               (let ()
                 (declare (not safe))
                 (_%generate252511%_
                  _%rest252596%_
                  _%args252567%_
                  _%len252568%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 _%stx252507%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%$E252600252609%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%$E252600252609%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%$E252600252609%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%$E252572252583%_)))))))
        (let* ((_%$e252513%_ _%stx252507%_)
               (_%$%$E252515252545%_
                (lambda ()
                  (let* ((_%$%$E252516252529%_
                          (lambda ()
                            (__raise-syntax-error
                             '#f
                             '"Bad syntax; malformed ast clause"
                             _%$e252513%_)))
                         (_%$%$tgt252517252532%_
                          (let () (##fast-call __AST-e _%$e252513%_))))
                    (if (pair? _%$%$tgt252517252532%_)
                        (let ((_%$%$hd252518252535%_
                               (##car _%$%$tgt252517252532%_))
                              (_%$%$tl252519252537%_
                               (##cdr _%$%$tgt252517252532%_)))
                          (let ((_%clauses252540%_ _%$%$tl252519252537%_))
                            (let ((_%args252542%_
                                   (__SRC__% (##gensym) _%stx252507%_))
                                  (_%len252543%_
                                   (__SRC__% (##gensym) _%stx252507%_)))
                              (__SRC__%
                               (list 'lambda
                                     _%args252542%_
                                     (__SRC__%
                                      (list 'let
                                            (list (list _%len252543%_
                                                        (__SRC__%
                                                         (list '##length
                                                               _%args252542%_)
                                                         _%stx252507%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%generate252511%_
                                               _%clauses252540%_
                                               _%args252542%_
                                               _%len252543%_)))
                                      _%stx252507%_))
                               _%stx252507%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%$E252516252529%_))))))
               (_%$%$tgt252520252548%_
                (let () (##fast-call __AST-e _%$e252513%_))))
          (if (pair? _%$%$tgt252520252548%_)
              (let ((_%$%$hd252521252551%_ (##car _%$%$tgt252520252548%_))
                    (_%$%$tl252522252553%_ (##cdr _%$%$tgt252520252548%_)))
                (let ((_%$%$tgt252523252556%_
                       (let () (##fast-call __AST-e _%$%$tl252522252553%_))))
                  (if (pair? _%$%$tgt252523252556%_)
                      (let ((_%$%$hd252524252559%_
                             (##car _%$%$tgt252523252556%_))
                            (_%$%$tl252525252561%_
                             (##cdr _%$%$tgt252523252556%_)))
                        (let ((_%clause252564%_ _%$%$hd252524252559%_))
                          (if (equal? (let ()
                                        (##fast-call
                                         __AST-e
                                         _%$%$tl252525252561%_))
                                      '())
                              (__compile-lambda%
                               (cons '%#lambda _%clause252564%_))
                              (let ()
                                (declare (not safe))
                                (_%$%$E252515252545%_)))))
                      (let () (declare (not safe)) (_%$%$E252515252545%_)))))
              (let () (declare (not safe)) (_%$%$E252515252545%_)))))))
  (define __compile-let-form
    (lambda (_%stx252261%_ _%compile-simple252262%_ _%compile-values252263%_)
      (letrec ((_%simple-bind?252265%_
                (lambda (_%hd252465%_)
                  (let* ((_%$%hd252466252476%_ _%hd252465%_)
                         (_%$%else252469252484%_ (lambda () '#f)))
                    (let ((_%$%K252472252497%_ (lambda (_%id252495%_) '#t))
                          (_%$%K252471252489%_ (lambda () '#t)))
                      (let ((_%$%try-match252468252492%_
                             (lambda ()
                               (if (##eq? _%$%hd252466252476%_ '#f)
                                   (let ()
                                     (declare (not safe))
                                     (_%$%K252471252489%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%else252469252484%_))))))
                        (if (pair? _%$%hd252466252476%_)
                            (let ((_%$%tl252474252502%_
                                   (##cdr _%$%hd252466252476%_))
                                  (_%$%hd252473252500%_
                                   (##car _%$%hd252466252476%_)))
                              (if (null? _%$%tl252474252502%_)
                                  (let ((_%id252505%_ _%$%hd252473252500%_))
                                    (declare (not safe))
                                    (_%$%K252472252497%_ _%id252505%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%try-match252468252492%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%try-match252468252492%_))))))))
               (_%car-e252266%_
                (lambda (_%hd252463%_)
                  (if (pair? _%hd252463%_)
                      (##car _%hd252463%_)
                      _%hd252463%_))))
        (let* ((_%$e252268%_ _%stx252261%_)
               (_%$%$E252270252434%_
                (lambda ()
                  (let* ((_%$%$E252271252293%_
                          (lambda ()
                            (__raise-syntax-error
                             '#f
                             '"Bad syntax; malformed ast clause"
                             _%$e252268%_)))
                         (_%$%$tgt252272252296%_
                          (let () (##fast-call __AST-e _%$e252268%_))))
                    (if (pair? _%$%$tgt252272252296%_)
                        (let ((_%$%$hd252273252299%_
                               (##car _%$%$tgt252272252296%_))
                              (_%$%$tl252274252301%_
                               (##cdr _%$%$tgt252272252296%_)))
                          (let ((_%$%$tgt252275252304%_
                                 (let ()
                                   (##fast-call
                                    __AST-e
                                    _%$%$tl252274252301%_))))
                            (if (pair? _%$%$tgt252275252304%_)
                                (let ((_%$%$hd252276252307%_
                                       (##car _%$%$tgt252275252304%_))
                                      (_%$%$tl252277252309%_
                                       (##cdr _%$%$tgt252275252304%_)))
                                  (let* ((_%hd252312%_ _%$%$hd252276252307%_)
                                         (_%$%$tgt252278252314%_
                                          (let ()
                                            (##fast-call
                                             __AST-e
                                             _%$%$tl252277252309%_))))
                                    (if (pair? _%$%$tgt252278252314%_)
                                        (let ((_%$%$hd252279252317%_
                                               (##car _%$%$tgt252278252314%_))
                                              (_%$%$tl252280252319%_
                                               (##cdr _%$%$tgt252278252314%_)))
                                          (let ((_%body252322%_
                                                 _%$%$hd252279252317%_))
                                            (if (equal? (let ()
                                                          (##fast-call
                                                           __AST-e
                                                           _%$%$tl252280252319%_))
                                                        '())
                                                (let* ((_%hd-ids252358%_
                                                        (map (lambda (_%bind252324%_)
                                                               (let* ((_%$e252326%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%bind252324%_)
                              (_%$%$E252328252337%_
                               (lambda ()
                                 (__raise-syntax-error
                                  '#f
                                  '"Bad syntax; malformed ast clause"
                                  _%$e252326%_)))
                              (_%$%$tgt252329252340%_
                               (let () (##fast-call __AST-e _%$e252326%_))))
                         (if (pair? _%$%$tgt252329252340%_)
                             (let ((_%$%$hd252330252343%_
                                    (##car _%$%$tgt252329252340%_))
                                   (_%$%$tl252331252345%_
                                    (##cdr _%$%$tgt252329252340%_)))
                               (let* ((_%ids252348%_ _%$%$hd252330252343%_)
                                      (_%$%$tgt252332252350%_
                                       (let ()
                                         (##fast-call
                                          __AST-e
                                          _%$%$tl252331252345%_))))
                                 (if (pair? _%$%$tgt252332252350%_)
                                     (let ((_%$%$hd252333252353%_
                                            (##car _%$%$tgt252332252350%_))
                                           (_%$%$tl252334252355%_
                                            (##cdr _%$%$tgt252332252350%_)))
                                       (if (equal? (let ()
                                                     (##fast-call
                                                      __AST-e
                                                      _%$%$tl252334252355%_))
                                                   '())
                                           _%ids252348%_
                                           (let ()
                                             (declare (not safe))
                                             (_%$%$E252328252337%_))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%$E252328252337%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%$E252328252337%_)))))
                     _%hd252312%_))
               (_%exprs252394%_
                (map (lambda (_%bind252360%_)
                       (let* ((_%$e252362%_ _%bind252360%_)
                              (_%$%$E252364252373%_
                               (lambda ()
                                 (__raise-syntax-error
                                  '#f
                                  '"Bad syntax; malformed ast clause"
                                  _%$e252362%_)))
                              (_%$%$tgt252365252376%_
                               (let () (##fast-call __AST-e _%$e252362%_))))
                         (if (pair? _%$%$tgt252365252376%_)
                             (let ((_%$%$hd252366252379%_
                                    (##car _%$%$tgt252365252376%_))
                                   (_%$%$tl252367252381%_
                                    (##cdr _%$%$tgt252365252376%_)))
                               (let ((_%$%$tgt252368252384%_
                                      (let ()
                                        (##fast-call
                                         __AST-e
                                         _%$%$tl252367252381%_))))
                                 (if (pair? _%$%$tgt252368252384%_)
                                     (let ((_%$%$hd252369252387%_
                                            (##car _%$%$tgt252368252384%_))
                                           (_%$%$tl252370252389%_
                                            (##cdr _%$%$tgt252368252384%_)))
                                       (let ((_%expr252392%_
                                              _%$%$hd252369252387%_))
                                         (if (equal? (let ()
                                                       (##fast-call
                                                        __AST-e
                                                        _%$%$tl252370252389%_))
                                                     '())
                                             (__compile _%expr252392%_)
                                             (let ()
                                               (declare (not safe))
                                               (_%$%$E252364252373%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%$E252364252373%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%$E252364252373%_)))))
                     _%hd252312%_))
               (_%body252396%_ (__compile _%body252322%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (let* ((_%f252425%_
                                                              _%simple-bind?252265%_)
                                                             (_%lst252428%_
                                                              _%hd-ids252358%_))
                                                        (##fast-call
                                                         __andmap__case0
                                                         _%f252425%_
                                                         _%lst252428%_))
                                                      (_%compile-simple252262%_
                                                       (map _%car-e252266%_
                                                            _%hd-ids252358%_)
                                                       _%exprs252394%_
                                                       _%body252396%_)
                                                      (_%compile-values252263%_
                                                       _%hd-ids252358%_
                                                       _%exprs252394%_
                                                       _%body252396%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%$E252271252293%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%$E252271252293%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%$E252271252293%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%$E252271252293%_))))))
               (_%$%$tgt252281252437%_
                (let () (##fast-call __AST-e _%$e252268%_))))
          (if (pair? _%$%$tgt252281252437%_)
              (let ((_%$%$hd252282252440%_ (##car _%$%$tgt252281252437%_))
                    (_%$%$tl252283252442%_ (##cdr _%$%$tgt252281252437%_)))
                (let ((_%$%$tgt252284252445%_
                       (let () (##fast-call __AST-e _%$%$tl252283252442%_))))
                  (if (pair? _%$%$tgt252284252445%_)
                      (let ((_%$%$hd252285252448%_
                             (##car _%$%$tgt252284252445%_))
                            (_%$%$tl252286252450%_
                             (##cdr _%$%$tgt252284252445%_)))
                        (if (equal? (let ()
                                      (##fast-call
                                       __AST-e
                                       _%$%$hd252285252448%_))
                                    '())
                            (let ((_%$%$tgt252287252453%_
                                   (let ()
                                     (##fast-call
                                      __AST-e
                                      _%$%$tl252286252450%_))))
                              (if (pair? _%$%$tgt252287252453%_)
                                  (let ((_%$%$hd252288252456%_
                                         (##car _%$%$tgt252287252453%_))
                                        (_%$%$tl252289252458%_
                                         (##cdr _%$%$tgt252287252453%_)))
                                    (let ((_%body252461%_
                                           _%$%$hd252288252456%_))
                                      (if (equal? (let ()
                                                    (##fast-call
                                                     __AST-e
                                                     _%$%$tl252289252458%_))
                                                  '())
                                          (__compile _%body252461%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%$E252270252434%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%$E252270252434%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E252270252434%_))))
                      (let () (declare (not safe)) (_%$%$E252270252434%_)))))
              (let () (declare (not safe)) (_%$%$E252270252434%_)))))))
  (define __compile-let-values%
    (lambda (_%stx252004%_)
      (letrec ((_%compile-simple252006%_
                (lambda (_%hd-ids252257%_ _%exprs252258%_ _%body252259%_)
                  (__SRC__%
                   (list 'let
                         (map list
                              (map __compile-head-id _%hd-ids252257%_)
                              _%exprs252258%_)
                         _%body252259%_)
                   _%stx252004%_)))
               (_%compile-values252007%_
                (lambda (_%hd-ids252137%_ _%exprs252138%_ _%body252139%_)
                  (let _%lp252141%_ ((_%rest252143%_ _%hd-ids252137%_)
                                     (_%exprs252144%_ _%exprs252138%_)
                                     (_%bind252145%_ '())
                                     (_%post252146%_ '()))
                    (let* ((_%$%rest252147252161%_ _%rest252143%_)
                           (_%$%else252150252169%_
                            (lambda ()
                              (__SRC__%
                               (list 'let
                                     (reverse _%bind252145%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%compile-post252008%_
                                        _%post252146%_
                                        _%body252139%_)))
                               _%stx252004%_))))
                      (let ((_%$%K252155252240%_
                             (lambda (_%rest252237%_ _%id252238%_)
                               (let ((__tmp253655 (cdr _%exprs252144%_))
                                     (__tmp253654
                                      (cons (list (__compile-head-id
                                                   _%id252238%_)
                                                  (car _%exprs252144%_))
                                            _%bind252145%_)))
                                 (declare (not safe))
                                 (_%lp252141%_
                                  _%rest252237%_
                                  __tmp253655
                                  __tmp253654
                                  _%post252146%_))))
                            (_%$%K252152252222%_
                             (lambda (_%rest252173%_ _%hd252174%_)
                               (if (__AST-id? _%hd252174%_)
                                   (let ((__tmp253657 (cdr _%exprs252144%_))
                                         (__tmp253656
                                          (cons (list (__compile-head-id
                                                       _%hd252174%_)
                                                      (list 'values->list
                                                            (car _%exprs252144%_)))
                                                _%bind252145%_)))
                                     (declare (not safe))
                                     (_%lp252141%_
                                      _%rest252173%_
                                      __tmp253657
                                      __tmp253656
                                      _%post252146%_))
                                   (if (list? _%hd252174%_)
                                       (let* ((_%len252178%_
                                               (##length _%hd252174%_))
                                              (_%tmp252180%_
                                               (__SRC__0 (##gensym))))
                                         (let ((__tmp253660
                                                (cdr _%exprs252144%_))
                                               (__tmp253659
                                                (cons (list _%tmp252180%_
                                                            (car _%exprs252144%_))
                                                      _%bind252145%_))
                                               (__tmp253658
                                                (cons (cons _%tmp252180%_
                                                            (cons _%len252178%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let* ((_%f252209%_
                                  (lambda (_%id252206%_ _%k252207%_)
                                    (if (let ()
                                          (##fast-call __AST-e _%id252206%_))
                                        (cons (__SRC__0 _%id252206%_)
                                              _%k252207%_)
                                        '#f)))
                                 (_%lst1252212%_ _%hd252174%_)
                                 (_%lst2252215%_ (##iota _%len252178%_)))
                            (##fast-call
                             __filter-map__case1
                             _%f252209%_
                             _%lst1252212%_
                             _%lst2252215%_))))
              _%post252146%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (declare (not safe))
                                           (_%lp252141%_
                                            _%rest252173%_
                                            __tmp253660
                                            __tmp253659
                                            __tmp253658)))
                                       (__compile-error__%
                                        _%stx252004%_
                                        _%hd252174%_))))))
                        (if (pair? _%$%rest252147252161%_)
                            (let ((_%$%tl252157252245%_
                                   (##cdr _%$%rest252147252161%_))
                                  (_%$%hd252156252243%_
                                   (##car _%$%rest252147252161%_)))
                              (if (pair? _%$%hd252156252243%_)
                                  (let ((_%$%tl252159252250%_
                                         (##cdr _%$%hd252156252243%_))
                                        (_%$%hd252158252248%_
                                         (##car _%$%hd252156252243%_)))
                                    (if (null? _%$%tl252159252250%_)
                                        (let ((_%id252253%_
                                               _%$%hd252158252248%_)
                                              (_%rest252255%_
                                               _%$%tl252157252245%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K252155252240%_
                                             _%rest252255%_
                                             _%id252253%_)))
                                        (let ((_%hd252230%_
                                               _%$%hd252156252243%_)
                                              (_%rest252232%_
                                               _%$%tl252157252245%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K252152252222%_
                                             _%rest252232%_
                                             _%hd252230%_)))))
                                  (let ((_%hd252230%_ _%$%hd252156252243%_)
                                        (_%rest252232%_ _%$%tl252157252245%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K252152252222%_
                                       _%rest252232%_
                                       _%hd252230%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%else252150252169%_))))))))
               (_%compile-post252008%_
                (lambda (_%post252010%_ _%body252011%_)
                  (let _%lp252013%_ ((_%rest252015%_ _%post252010%_)
                                     (_%check252016%_ '())
                                     (_%bind252017%_ '()))
                    (let* ((_%$%rest252018252030%_ _%rest252015%_)
                           (_%$%else252020252038%_
                            (lambda ()
                              (__SRC__%
                               (cons 'begin
                                     (append _%check252016%_
                                             (list (__SRC__%
                                                    (list 'let
                                                          _%bind252017%_
                                                          _%body252011%_)
                                                    _%stx252004%_))))
                               _%stx252004%_)))
                           (_%$%K252022252111%_
                            (lambda (_%rest252041%_
                                     _%init252042%_
                                     _%len252043%_
                                     _%tmp252044%_)
                              (let ((__tmp253662
                                     (cons (__SRC__%
                                            (list '__check-values
                                                  _%tmp252044%_
                                                  _%len252043%_)
                                            _%stx252004%_)
                                           _%check252016%_))
                                    (__tmp253661
                                     (let* ((_%f252099%_
                                             (lambda (_%hd252068%_ _%r252069%_)
                                               (let* ((_%$%hd252070252077%_
                                                       _%hd252068%_)
                                                      (_%$%E252072252081%_
                                                       (lambda ()
                                                         (let ()
                                                           (declare (not safe))
                                                           (error '"No clause matching"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd252070252077%_
                          '([id . k])))
                 '#!void))
              (_%$%K252073252087%_
               (lambda (_%k252084%_ _%id252085%_)
                 (cons (list _%id252085%_
                             (list '##values-ref _%tmp252044%_ _%k252084%_))
                       _%r252069%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (pair? _%$%hd252070252077%_)
                                                     (let ((_%$%hd252074252090%_
                                                            (##car _%$%hd252070252077%_))
                                                           (_%$%tl252075252092%_
                                                            (##cdr _%$%hd252070252077%_)))
                                                       (let* ((_%id252095%_
                                                               _%$%hd252074252090%_)
                                                              (_%k252097%_
                                                               _%$%tl252075252092%_))
                                                         (declare (not safe))
                                                         (_%$%K252073252087%_
                                                          _%k252097%_
                                                          _%id252095%_)))
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E252072252081%_))))))
                                            (_%iv252102%_ _%bind252017%_)
                                            (_%lst252105%_ _%init252042%_))
                                       (##fast-call
                                        __foldr__case0
                                        _%f252099%_
                                        _%iv252102%_
                                        _%lst252105%_))))
                                (declare (not safe))
                                (_%lp252013%_
                                 _%rest252041%_
                                 __tmp253662
                                 __tmp253661)))))
                      (if (pair? _%$%rest252018252030%_)
                          (let ((_%$%hd252023252114%_
                                 (##car _%$%rest252018252030%_))
                                (_%$%tl252024252116%_
                                 (##cdr _%$%rest252018252030%_)))
                            (if (pair? _%$%hd252023252114%_)
                                (let ((_%$%hd252025252119%_
                                       (##car _%$%hd252023252114%_))
                                      (_%$%tl252026252121%_
                                       (##cdr _%$%hd252023252114%_)))
                                  (let ((_%tmp252124%_ _%$%hd252025252119%_))
                                    (if (pair? _%$%tl252026252121%_)
                                        (let ((_%$%hd252027252126%_
                                               (##car _%$%tl252026252121%_))
                                              (_%$%tl252028252128%_
                                               (##cdr _%$%tl252026252121%_)))
                                          (let* ((_%len252131%_
                                                  _%$%hd252027252126%_)
                                                 (_%init252133%_
                                                  _%$%tl252028252128%_)
                                                 (_%rest252135%_
                                                  _%$%tl252024252116%_))
                                            (declare (not safe))
                                            (_%$%K252022252111%_
                                             _%rest252135%_
                                             _%init252133%_
                                             _%len252131%_
                                             _%tmp252124%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else252020252038%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else252020252038%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else252020252038%_))))))))
        (__compile-let-form
         _%stx252004%_
         _%compile-simple252006%_
         _%compile-values252007%_))))
  (define __compile-letrec-values%
    (lambda (_%stx251707%_)
      (letrec ((_%compile-simple251709%_
                (lambda (_%hd-ids252000%_ _%exprs252001%_ _%body252002%_)
                  (__SRC__%
                   (list 'letrec
                         (map list
                              (map __compile-head-id _%hd-ids252000%_)
                              _%exprs252001%_)
                         _%body252002%_)
                   _%stx251707%_)))
               (_%compile-values251710%_
                (lambda (_%hd-ids251851%_ _%exprs251852%_ _%body251853%_)
                  (let _%lp251855%_ ((_%rest251857%_ _%hd-ids251851%_)
                                     (_%exprs251858%_ _%exprs251852%_)
                                     (_%pre251859%_ '())
                                     (_%bind251860%_ '())
                                     (_%post251861%_ '()))
                    (let* ((_%$%rest251862251876%_ _%rest251857%_)
                           (_%$%else251865251884%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (_%compile-inner251711%_
                                 _%pre251859%_
                                 _%bind251860%_
                                 _%post251861%_
                                 _%body251853%_)))))
                      (let ((_%$%K251870251983%_
                             (lambda (_%rest251980%_ _%id251981%_)
                               (let ((__tmp253664 (cdr _%exprs251858%_))
                                     (__tmp253663
                                      (cons (list (__compile-head-id
                                                   _%id251981%_)
                                                  (car _%exprs251858%_))
                                            _%bind251860%_)))
                                 (declare (not safe))
                                 (_%lp251855%_
                                  _%rest251980%_
                                  __tmp253664
                                  _%pre251859%_
                                  __tmp253663
                                  _%post251861%_))))
                            (_%$%K251867251965%_
                             (lambda (_%rest251888%_ _%hd251889%_)
                               (if (__AST-id? _%hd251889%_)
                                   (let ((__tmp253666 (cdr _%exprs251858%_))
                                         (__tmp253665
                                          (cons (list (__compile-head-id
                                                       _%hd251889%_)
                                                      (list 'values->list
                                                            (car _%exprs251858%_)))
                                                _%bind251860%_)))
                                     (declare (not safe))
                                     (_%lp251855%_
                                      _%rest251888%_
                                      __tmp253666
                                      _%pre251859%_
                                      __tmp253665
                                      _%post251861%_))
                                   (if (list? _%hd251889%_)
                                       (let* ((_%len251893%_
                                               (##length _%hd251889%_))
                                              (_%tmp251895%_
                                               (__SRC__0 (##gensym))))
                                         (let ((__tmp253670
                                                (cdr _%exprs251858%_))
                                               (__tmp253669
                                                (let* ((_%f251926%_
                                                        (lambda (_%id251923%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%r251924%_)
                  (if (let () (##fast-call __AST-e _%id251923%_))
                      (cons (cons (__SRC__0 _%id251923%_) '('#!void))
                            _%r251924%_)
                      _%r251924%_)))
               (_%iv251929%_ _%pre251859%_)
               (_%lst251932%_ _%hd251889%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   __foldl__case0
                                                   _%f251926%_
                                                   _%iv251929%_
                                                   _%lst251932%_)))
                                               (__tmp253668
                                                (cons (list _%tmp251895%_
                                                            (car _%exprs251858%_))
                                                      _%bind251860%_))
                                               (__tmp253667
                                                (cons (cons _%tmp251895%_
                                                            (cons _%len251893%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let* ((_%f251952%_
                                  (lambda (_%id251949%_ _%k251950%_)
                                    (if (let ()
                                          (##fast-call __AST-e _%id251949%_))
                                        (cons (__SRC__0 _%id251949%_)
                                              _%k251950%_)
                                        '#f)))
                                 (_%lst1251955%_ _%hd251889%_)
                                 (_%lst2251958%_ (##iota _%len251893%_)))
                            (##fast-call
                             __filter-map__case1
                             _%f251952%_
                             _%lst1251955%_
                             _%lst2251958%_))))
              _%post251861%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (declare (not safe))
                                           (_%lp251855%_
                                            _%rest251888%_
                                            __tmp253670
                                            __tmp253669
                                            __tmp253668
                                            __tmp253667)))
                                       (__compile-error__%
                                        _%stx251707%_
                                        _%hd251889%_))))))
                        (if (pair? _%$%rest251862251876%_)
                            (let ((_%$%tl251872251988%_
                                   (##cdr _%$%rest251862251876%_))
                                  (_%$%hd251871251986%_
                                   (##car _%$%rest251862251876%_)))
                              (if (pair? _%$%hd251871251986%_)
                                  (let ((_%$%tl251874251993%_
                                         (##cdr _%$%hd251871251986%_))
                                        (_%$%hd251873251991%_
                                         (##car _%$%hd251871251986%_)))
                                    (if (null? _%$%tl251874251993%_)
                                        (let ((_%id251996%_
                                               _%$%hd251873251991%_)
                                              (_%rest251998%_
                                               _%$%tl251872251988%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K251870251983%_
                                             _%rest251998%_
                                             _%id251996%_)))
                                        (let ((_%hd251973%_
                                               _%$%hd251871251986%_)
                                              (_%rest251975%_
                                               _%$%tl251872251988%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K251867251965%_
                                             _%rest251975%_
                                             _%hd251973%_)))))
                                  (let ((_%hd251973%_ _%$%hd251871251986%_)
                                        (_%rest251975%_ _%$%tl251872251988%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K251867251965%_
                                       _%rest251975%_
                                       _%hd251973%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%else251865251884%_))))))))
               (_%compile-inner251711%_
                (lambda (_%pre251846%_
                         _%bind251847%_
                         _%post251848%_
                         _%body251849%_)
                  (if (null? _%pre251846%_)
                      (let ()
                        (declare (not safe))
                        (_%compile-bind251712%_
                         _%bind251847%_
                         _%post251848%_
                         _%body251849%_))
                      (__SRC__%
                       (list 'let
                             (reverse _%pre251846%_)
                             (let ()
                               (declare (not safe))
                               (_%compile-bind251712%_
                                _%bind251847%_
                                _%post251848%_
                                _%body251849%_)))
                       _%stx251707%_))))
               (_%compile-bind251712%_
                (lambda (_%bind251842%_ _%post251843%_ _%body251844%_)
                  (__SRC__%
                   (list 'letrec
                         (reverse _%bind251842%_)
                         (let ()
                           (declare (not safe))
                           (_%compile-post251713%_
                            _%post251843%_
                            _%body251844%_)))
                   _%stx251707%_)))
               (_%compile-post251713%_
                (lambda (_%post251715%_ _%body251716%_)
                  (let _%lp251718%_ ((_%rest251720%_ _%post251715%_)
                                     (_%check251721%_ '())
                                     (_%bind251722%_ '()))
                    (let* ((_%$%rest251723251735%_ _%rest251720%_)
                           (_%$%else251725251743%_
                            (lambda ()
                              (__SRC__%
                               (cons 'begin
                                     (append _%check251721%_
                                             _%bind251722%_
                                             (list _%body251716%_)))
                               _%stx251707%_)))
                           (_%$%K251727251816%_
                            (lambda (_%rest251746%_
                                     _%init251747%_
                                     _%len251748%_
                                     _%tmp251749%_)
                              (let ((__tmp253672
                                     (cons (__SRC__%
                                            (list '__check-values
                                                  _%tmp251749%_
                                                  _%len251748%_)
                                            _%stx251707%_)
                                           _%check251721%_))
                                    (__tmp253671
                                     (let* ((_%f251804%_
                                             (lambda (_%hd251773%_ _%r251774%_)
                                               (let* ((_%$%hd251775251782%_
                                                       _%hd251773%_)
                                                      (_%$%E251777251786%_
                                                       (lambda ()
                                                         (let ()
                                                           (declare (not safe))
                                                           (error '"No clause matching"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd251775251782%_
                          '([id . k])))
                 '#!void))
              (_%$%K251778251792%_
               (lambda (_%k251789%_ _%id251790%_)
                 (cons (list 'set!
                             _%id251790%_
                             (list '##values-ref _%tmp251749%_ _%k251789%_))
                       _%r251774%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (pair? _%$%hd251775251782%_)
                                                     (let ((_%$%hd251779251795%_
                                                            (##car _%$%hd251775251782%_))
                                                           (_%$%tl251780251797%_
                                                            (##cdr _%$%hd251775251782%_)))
                                                       (let* ((_%id251800%_
                                                               _%$%hd251779251795%_)
                                                              (_%k251802%_
                                                               _%$%tl251780251797%_))
                                                         (declare (not safe))
                                                         (_%$%K251778251792%_
                                                          _%k251802%_
                                                          _%id251800%_)))
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E251777251786%_))))))
                                            (_%iv251807%_ _%bind251722%_)
                                            (_%lst251810%_ _%init251747%_))
                                       (##fast-call
                                        __foldr__case0
                                        _%f251804%_
                                        _%iv251807%_
                                        _%lst251810%_))))
                                (declare (not safe))
                                (_%lp251718%_
                                 _%rest251746%_
                                 __tmp253672
                                 __tmp253671)))))
                      (if (pair? _%$%rest251723251735%_)
                          (let ((_%$%hd251728251819%_
                                 (##car _%$%rest251723251735%_))
                                (_%$%tl251729251821%_
                                 (##cdr _%$%rest251723251735%_)))
                            (if (pair? _%$%hd251728251819%_)
                                (let ((_%$%hd251730251824%_
                                       (##car _%$%hd251728251819%_))
                                      (_%$%tl251731251826%_
                                       (##cdr _%$%hd251728251819%_)))
                                  (let ((_%tmp251829%_ _%$%hd251730251824%_))
                                    (if (pair? _%$%tl251731251826%_)
                                        (let ((_%$%hd251732251831%_
                                               (##car _%$%tl251731251826%_))
                                              (_%$%tl251733251833%_
                                               (##cdr _%$%tl251731251826%_)))
                                          (let* ((_%len251836%_
                                                  _%$%hd251732251831%_)
                                                 (_%init251838%_
                                                  _%$%tl251733251833%_)
                                                 (_%rest251840%_
                                                  _%$%tl251729251821%_))
                                            (declare (not safe))
                                            (_%$%K251727251816%_
                                             _%rest251840%_
                                             _%init251838%_
                                             _%len251836%_
                                             _%tmp251829%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else251725251743%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else251725251743%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else251725251743%_))))))))
        (__compile-let-form
         _%stx251707%_
         _%compile-simple251709%_
         _%compile-values251710%_))))
  (define __compile-letrec*-values%
    (lambda (_%stx251370%_)
      (letrec ((_%compile-simple251372%_
                (lambda (_%hd-ids251703%_ _%exprs251704%_ _%body251705%_)
                  (__SRC__%
                   (list 'letrec*
                         (map list
                              (map __compile-head-id _%hd-ids251703%_)
                              _%exprs251704%_)
                         _%body251705%_)
                   _%stx251370%_)))
               (_%compile-values251373%_
                (lambda (_%hd-ids251550%_ _%exprs251551%_ _%body251552%_)
                  (let _%lp251554%_ ((_%rest251556%_ _%hd-ids251550%_)
                                     (_%exprs251557%_ _%exprs251551%_)
                                     (_%bind251558%_ '())
                                     (_%post251559%_ '()))
                    (let* ((_%$%rest251560251574%_ _%rest251556%_)
                           (_%$%else251563251582%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (_%compile-bind251374%_
                                 _%bind251558%_
                                 _%post251559%_
                                 _%body251552%_)))))
                      (let ((_%$%K251568251686%_
                             (lambda (_%rest251681%_ _%hd251682%_)
                               (if (__AST-id? _%hd251682%_)
                                   (let ((_%id251684%_
                                          (__SRC__0 _%hd251682%_)))
                                     (let ((__tmp253675 (cdr _%exprs251557%_))
                                           (__tmp253674
                                            (cons (cons _%id251684%_
                                                        '('#!void))
                                                  _%bind251558%_))
                                           (__tmp253673
                                            (cons (list _%id251684%_
                                                        (car _%exprs251557%_))
                                                  _%post251559%_)))
                                       (declare (not safe))
                                       (_%lp251554%_
                                        _%rest251681%_
                                        __tmp253675
                                        __tmp253674
                                        __tmp253673)))
                                   (let ((__tmp253677 (cdr _%exprs251557%_))
                                         (__tmp253676
                                          (cons (list '#f
                                                      (car _%exprs251557%_))
                                                _%post251559%_)))
                                     (declare (not safe))
                                     (_%lp251554%_
                                      _%rest251681%_
                                      __tmp253677
                                      _%bind251558%_
                                      __tmp253676)))))
                            (_%$%K251565251666%_
                             (lambda (_%rest251586%_ _%hd251587%_)
                               (if (__AST-id? _%hd251587%_)
                                   (let ((_%id251590%_
                                          (__SRC__0 _%hd251587%_)))
                                     (let ((__tmp253680 (cdr _%exprs251557%_))
                                           (__tmp253679
                                            (cons (cons _%id251590%_
                                                        '('#!void))
                                                  _%bind251558%_))
                                           (__tmp253678
                                            (cons (list _%id251590%_
                                                        (list 'values->list
                                                              (car _%exprs251557%_)))
                                                  _%post251559%_)))
                                       (declare (not safe))
                                       (_%lp251554%_
                                        _%rest251586%_
                                        __tmp253680
                                        __tmp253679
                                        __tmp253678)))
                                   (if (let ()
                                         (##fast-call __AST-e _%hd251587%_))
                                       (if (list? _%hd251587%_)
                                           (let* ((_%len251594%_
                                                   (##length _%hd251587%_))
                                                  (_%tmp251596%_
                                                   (__SRC__0 (##gensym))))
                                             (let ((__tmp253683
                                                    (cdr _%exprs251557%_))
                                                   (__tmp253682
                                                    (let* ((_%f251627%_
                                                            (lambda (_%id251624%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%r251625%_)
                      (if (let () (##fast-call __AST-e _%id251624%_))
                          (cons (cons (__SRC__0 _%id251624%_) '('#!void))
                                _%r251625%_)
                          _%r251625%_)))
                   (_%iv251630%_ _%bind251558%_)
                   (_%lst251633%_ _%hd251587%_))
              (##fast-call
               __foldl__case0
               _%f251627%_
               _%iv251630%_
               _%lst251633%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp253681
                                                    (cons (cons _%tmp251596%_
                                                                (cons (car _%exprs251557%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%len251594%_
                                    (let* ((_%f251653%_
                                            (lambda (_%id251650%_ _%k251651%_)
                                              (if (let ()
                                                    (##fast-call
                                                     __AST-e
                                                     _%id251650%_))
                                                  (cons (__SRC__0 _%id251650%_)
                                                        _%k251651%_)
                                                  '#f)))
                                           (_%lst1251656%_ _%hd251587%_)
                                           (_%lst2251659%_
                                            (##iota _%len251594%_)))
                                      (##fast-call
                                       __filter-map__case1
                                       _%f251653%_
                                       _%lst1251656%_
                                       _%lst2251659%_)))))
                  _%post251559%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (declare (not safe))
                                               (_%lp251554%_
                                                _%rest251586%_
                                                __tmp253683
                                                __tmp253682
                                                __tmp253681)))
                                           (__compile-error__%
                                            _%stx251370%_
                                            _%hd251587%_))
                                       (let ((__tmp253685
                                              (cdr _%exprs251557%_))
                                             (__tmp253684
                                              (cons (list '#f
                                                          (car _%exprs251557%_))
                                                    _%post251559%_)))
                                         (declare (not safe))
                                         (_%lp251554%_
                                          _%rest251586%_
                                          __tmp253685
                                          _%bind251558%_
                                          __tmp253684)))))))
                        (if (pair? _%$%rest251560251574%_)
                            (let ((_%$%tl251570251691%_
                                   (##cdr _%$%rest251560251574%_))
                                  (_%$%hd251569251689%_
                                   (##car _%$%rest251560251574%_)))
                              (if (pair? _%$%hd251569251689%_)
                                  (let ((_%$%tl251572251696%_
                                         (##cdr _%$%hd251569251689%_))
                                        (_%$%hd251571251694%_
                                         (##car _%$%hd251569251689%_)))
                                    (if (null? _%$%tl251572251696%_)
                                        (let ((_%hd251699%_
                                               _%$%hd251571251694%_)
                                              (_%rest251701%_
                                               _%$%tl251570251691%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K251568251686%_
                                             _%rest251701%_
                                             _%hd251699%_)))
                                        (let ((_%hd251674%_
                                               _%$%hd251569251689%_)
                                              (_%rest251676%_
                                               _%$%tl251570251691%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K251565251666%_
                                             _%rest251676%_
                                             _%hd251674%_)))))
                                  (let ((_%hd251674%_ _%$%hd251569251689%_)
                                        (_%rest251676%_ _%$%tl251570251691%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K251565251666%_
                                       _%rest251676%_
                                       _%hd251674%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%else251563251582%_))))))))
               (_%compile-bind251374%_
                (lambda (_%bind251546%_ _%post251547%_ _%body251548%_)
                  (__SRC__%
                   (list 'let
                         (reverse _%bind251546%_)
                         (let ()
                           (declare (not safe))
                           (_%compile-post251375%_
                            _%post251547%_
                            _%body251548%_)))
                   _%stx251370%_)))
               (_%compile-post251375%_
                (lambda (_%post251377%_ _%body251378%_)
                  (__SRC__%
                   (cons 'begin
                         (let* ((_%f251534%_
                                 (lambda (_%hd251396%_ _%r251397%_)
                                   (let* ((_%$%hd251398251421%_ _%hd251396%_)
                                          (_%$%E251402251425%_
                                           (lambda ()
                                             (let ()
                                               (declare (not safe))
                                               (error '"No clause matching"
                                                      _%$%hd251398251421%_
                                                      '([#f expr])
                                                      '([id expr])
                                                      '([tmp
                                                         expr
                                                         len
                                                         .
                                                         init])))
                                             '#!void)))
                                     (let ((_%$%K251415251519%_
                                            (lambda (_%expr251517%_)
                                              (cons _%expr251517%_
                                                    _%r251397%_)))
                                           (_%$%K251410251497%_
                                            (lambda (_%expr251494%_
                                                     _%id251495%_)
                                              (cons (__SRC__%
                                                     (list 'set!
                                                           _%id251495%_
                                                           _%expr251494%_)
                                                     _%stx251370%_)
                                                    _%r251397%_)))
                                           (_%$%K251403251464%_
                                            (lambda (_%init251429%_
                                                     _%len251430%_
                                                     _%expr251431%_
                                                     _%tmp251432%_)
                                              (cons (__SRC__%
                                                     (cons 'let
                                                           (cons (list (list _%tmp251432%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%expr251431%_))
                         (cons (__SRC__%
                                (list '__check-values
                                      _%tmp251432%_
                                      _%len251430%_)
                                _%stx251370%_)
                               (map (lambda (_%hd251434%_)
                                      (let* ((_%$%hd251435251442%_
                                              _%hd251434%_)
                                             (_%$%E251437251446%_
                                              (lambda ()
                                                (let ()
                                                  (declare (not safe))
                                                  (error '"No clause matching"
                                                         _%$%hd251435251442%_
                                                         '([id . k])))
                                                '#!void))
                                             (_%$%K251438251452%_
                                              (lambda (_%k251449%_
                                                       _%id251450%_)
                                                (__SRC__%
                                                 (list 'set!
                                                       _%id251450%_
                                                       (list '##values-ref
                                                             _%tmp251432%_
                                                             _%k251449%_))
                                                 _%stx251370%_))))
                                        (if (pair? _%$%hd251435251442%_)
                                            (let ((_%$%hd251439251455%_
                                                   (##car _%$%hd251435251442%_))
                                                  (_%$%tl251440251457%_
                                                   (##cdr _%$%hd251435251442%_)))
                                              (let* ((_%id251460%_
                                                      _%$%hd251439251455%_)
                                                     (_%k251462%_
                                                      _%$%tl251440251457%_))
                                                (declare (not safe))
                                                (_%$%K251438251452%_
                                                 _%k251462%_
                                                 _%id251460%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E251437251446%_)))))
                                    _%init251429%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%stx251370%_)
                                                    _%r251397%_))))
                                       (let* ((_%__match253530253531%_
                                               (lambda (_%$%hd251404251467%_
                                                        _%$%tl251405251469%_
                                                        _%$%hd251406251474%_
                                                        _%$%tl251407251476%_)
                                                 (let ((_%tmp251472%_
                                                        _%$%hd251404251467%_)
                                                       (_%expr251479%_
                                                        _%$%hd251406251474%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%E251402251425%_)))))
                                              (_%__match253524253525%_
                                               (lambda (_%$%hd251404251467%_
                                                        _%$%tl251405251469%_)
                                                 (let ((_%tmp251472%_
                                                        _%$%hd251404251467%_))
                                                   (declare (not safe))
                                                   (_%$%E251402251425%_)))))
                                         (if (pair? _%$%hd251398251421%_)
                                             (let ((_%$%tl251417251524%_
                                                    (##cdr _%$%hd251398251421%_))
                                                   (_%$%hd251416251522%_
                                                    (##car _%$%hd251398251421%_)))
                                               (if (##eq? _%$%hd251416251522%_
                                                          '#f)
                                                   (if (pair? _%$%tl251417251524%_)
                                                       (let ((_%$%tl251419251529%_
                                                              (##cdr _%$%tl251417251524%_))
                                                             (_%$%hd251418251527%_
                                                              (##car _%$%tl251417251524%_)))
                                                         (if (null? _%$%tl251419251529%_)
                                                             (let ((_%expr251532%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%hd251418251527%_))
                       (declare (not safe))
                       (_%$%K251415251519%_ _%expr251532%_))
                     (if (pair? _%$%tl251419251529%_)
                         (let ((_%$%tl251409251483%_
                                (##cdr _%$%tl251419251529%_))
                               (_%$%hd251408251481%_
                                (##car _%$%tl251419251529%_)))
                           (let ((_%tmp251472%_ _%$%hd251416251522%_)
                                 (_%expr251479%_ _%$%hd251418251527%_)
                                 (_%len251486%_ _%$%hd251408251481%_)
                                 (_%init251488%_ _%$%tl251409251483%_))
                             (let ()
                               (declare (not safe))
                               (_%$%K251403251464%_
                                _%init251488%_
                                _%len251486%_
                                _%expr251479%_
                                _%tmp251472%_))))
                         (_%__match253530253531%_
                          _%$%hd251416251522%_
                          _%$%tl251417251524%_
                          _%$%hd251418251527%_
                          _%$%tl251419251529%_))))
               (_%__match253524253525%_
                _%$%hd251416251522%_
                _%$%tl251417251524%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (if (pair? _%$%tl251417251524%_)
                                                       (let ((_%$%tl251414251509%_
                                                              (##cdr _%$%tl251417251524%_))
                                                             (_%$%hd251413251507%_
                                                              (##car _%$%tl251417251524%_)))
                                                         (if (null? _%$%tl251414251509%_)
                                                             (let ((_%id251505%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%hd251416251522%_)
                           (_%expr251512%_ _%$%hd251413251507%_))
                       (let ()
                         (declare (not safe))
                         (_%$%K251410251497%_ _%expr251512%_ _%id251505%_)))
                     (if (pair? _%$%tl251414251509%_)
                         (let ((_%$%tl251409251483%_
                                (##cdr _%$%tl251414251509%_))
                               (_%$%hd251408251481%_
                                (##car _%$%tl251414251509%_)))
                           (let ((_%tmp251472%_ _%$%hd251416251522%_)
                                 (_%expr251479%_ _%$%hd251413251507%_)
                                 (_%len251486%_ _%$%hd251408251481%_)
                                 (_%init251488%_ _%$%tl251409251483%_))
                             (let ()
                               (declare (not safe))
                               (_%$%K251403251464%_
                                _%init251488%_
                                _%len251486%_
                                _%expr251479%_
                                _%tmp251472%_))))
                         (_%__match253530253531%_
                          _%$%hd251416251522%_
                          _%$%tl251417251524%_
                          _%$%hd251413251507%_
                          _%$%tl251414251509%_))))
               (_%__match253524253525%_
                _%$%hd251416251522%_
                _%$%tl251417251524%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%$%E251402251425%_))))))))
                                (_%iv251537%_ (list _%body251378%_))
                                (_%lst251540%_ _%post251377%_))
                           (##fast-call
                            __foldl__case0
                            _%f251534%_
                            _%iv251537%_
                            _%lst251540%_)))
                   _%stx251370%_))))
        (__compile-let-form
         _%stx251370%_
         _%compile-simple251372%_
         _%compile-values251373%_))))
  (define __compile-call%
    (lambda (_%stx251334%_)
      (let* ((_%$e251336%_ _%stx251334%_)
             (_%$%$E251338251347%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e251336%_)))
             (_%$%$tgt251339251350%_
              (let () (##fast-call __AST-e _%$e251336%_))))
        (if (pair? _%$%$tgt251339251350%_)
            (let ((_%$%$hd251340251353%_ (##car _%$%$tgt251339251350%_))
                  (_%$%$tl251341251355%_ (##cdr _%$%$tgt251339251350%_)))
              (let ((_%$%$tgt251342251358%_
                     (let () (##fast-call __AST-e _%$%$tl251341251355%_))))
                (if (pair? _%$%$tgt251342251358%_)
                    (let ((_%$%$hd251343251361%_
                           (##car _%$%$tgt251342251358%_))
                          (_%$%$tl251344251363%_
                           (##cdr _%$%$tgt251342251358%_)))
                      (let* ((_%rator251366%_ _%$%$hd251343251361%_)
                             (_%rands251368%_ _%$%$tl251344251363%_))
                        (__SRC__%
                         (cons (__compile _%rator251366%_)
                               (map __compile _%rands251368%_))
                         _%stx251334%_)))
                    (let () (declare (not safe)) (_%$%$E251338251347%_)))))
            (let () (declare (not safe)) (_%$%$E251338251347%_))))))
  (define __compile-ref%
    (lambda (_%stx251300%_)
      (let* ((_%$e251302%_ _%stx251300%_)
             (_%$%$E251304251313%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e251302%_)))
             (_%$%$tgt251305251316%_
              (let () (##fast-call __AST-e _%$e251302%_))))
        (if (pair? _%$%$tgt251305251316%_)
            (let ((_%$%$hd251306251319%_ (##car _%$%$tgt251305251316%_))
                  (_%$%$tl251307251321%_ (##cdr _%$%$tgt251305251316%_)))
              (let ((_%$%$tgt251308251324%_
                     (let () (##fast-call __AST-e _%$%$tl251307251321%_))))
                (if (pair? _%$%$tgt251308251324%_)
                    (let ((_%$%$hd251309251327%_
                           (##car _%$%$tgt251308251324%_))
                          (_%$%$tl251310251329%_
                           (##cdr _%$%$tgt251308251324%_)))
                      (let ((_%id251332%_ _%$%$hd251309251327%_))
                        (if (equal? (let ()
                                      (##fast-call
                                       __AST-e
                                       _%$%$tl251310251329%_))
                                    '())
                            (__SRC__% _%id251332%_ _%stx251300%_)
                            (let ()
                              (declare (not safe))
                              (_%$%$E251304251313%_)))))
                    (let () (declare (not safe)) (_%$%$E251304251313%_)))))
            (let () (declare (not safe)) (_%$%$E251304251313%_))))))
  (define __compile-setq%
    (lambda (_%stx251253%_)
      (let* ((_%$e251255%_ _%stx251253%_)
             (_%$%$E251257251269%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e251255%_)))
             (_%$%$tgt251258251272%_
              (let () (##fast-call __AST-e _%$e251255%_))))
        (if (pair? _%$%$tgt251258251272%_)
            (let ((_%$%$hd251259251275%_ (##car _%$%$tgt251258251272%_))
                  (_%$%$tl251260251277%_ (##cdr _%$%$tgt251258251272%_)))
              (let ((_%$%$tgt251261251280%_
                     (let () (##fast-call __AST-e _%$%$tl251260251277%_))))
                (if (pair? _%$%$tgt251261251280%_)
                    (let ((_%$%$hd251262251283%_
                           (##car _%$%$tgt251261251280%_))
                          (_%$%$tl251263251285%_
                           (##cdr _%$%$tgt251261251280%_)))
                      (let* ((_%id251288%_ _%$%$hd251262251283%_)
                             (_%$%$tgt251264251290%_
                              (let ()
                                (##fast-call __AST-e _%$%$tl251263251285%_))))
                        (if (pair? _%$%$tgt251264251290%_)
                            (let ((_%$%$hd251265251293%_
                                   (##car _%$%$tgt251264251290%_))
                                  (_%$%$tl251266251295%_
                                   (##cdr _%$%$tgt251264251290%_)))
                              (let ((_%expr251298%_ _%$%$hd251265251293%_))
                                (if (equal? (let ()
                                              (##fast-call
                                               __AST-e
                                               _%$%$tl251266251295%_))
                                            '())
                                    (__SRC__%
                                     (list 'set!
                                           (__SRC__%
                                            _%id251288%_
                                            _%stx251253%_)
                                           (__compile _%expr251298%_))
                                     _%stx251253%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%$E251257251269%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E251257251269%_)))))
                    (let () (declare (not safe)) (_%$%$E251257251269%_)))))
            (let () (declare (not safe)) (_%$%$E251257251269%_))))))
  (define __compile-if%
    (lambda (_%stx251193%_)
      (let* ((_%$e251195%_ _%stx251193%_)
             (_%$%$E251197251212%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e251195%_)))
             (_%$%$tgt251198251215%_
              (let () (##fast-call __AST-e _%$e251195%_))))
        (if (pair? _%$%$tgt251198251215%_)
            (let ((_%$%$hd251199251218%_ (##car _%$%$tgt251198251215%_))
                  (_%$%$tl251200251220%_ (##cdr _%$%$tgt251198251215%_)))
              (let ((_%$%$tgt251201251223%_
                     (let () (##fast-call __AST-e _%$%$tl251200251220%_))))
                (if (pair? _%$%$tgt251201251223%_)
                    (let ((_%$%$hd251202251226%_
                           (##car _%$%$tgt251201251223%_))
                          (_%$%$tl251203251228%_
                           (##cdr _%$%$tgt251201251223%_)))
                      (let* ((_%p251231%_ _%$%$hd251202251226%_)
                             (_%$%$tgt251204251233%_
                              (let ()
                                (##fast-call __AST-e _%$%$tl251203251228%_))))
                        (if (pair? _%$%$tgt251204251233%_)
                            (let ((_%$%$hd251205251236%_
                                   (##car _%$%$tgt251204251233%_))
                                  (_%$%$tl251206251238%_
                                   (##cdr _%$%$tgt251204251233%_)))
                              (let* ((_%t251241%_ _%$%$hd251205251236%_)
                                     (_%$%$tgt251207251243%_
                                      (let ()
                                        (##fast-call
                                         __AST-e
                                         _%$%$tl251206251238%_))))
                                (if (pair? _%$%$tgt251207251243%_)
                                    (let ((_%$%$hd251208251246%_
                                           (##car _%$%$tgt251207251243%_))
                                          (_%$%$tl251209251248%_
                                           (##cdr _%$%$tgt251207251243%_)))
                                      (let ((_%f251251%_
                                             _%$%$hd251208251246%_))
                                        (if (equal? (let ()
                                                      (##fast-call
                                                       __AST-e
                                                       _%$%$tl251209251248%_))
                                                    '())
                                            (__SRC__%
                                             (list 'if
                                                   (__compile _%p251231%_)
                                                   (__compile _%t251241%_)
                                                   (__compile _%f251251%_))
                                             _%stx251193%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%$E251197251212%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%$E251197251212%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E251197251212%_)))))
                    (let () (declare (not safe)) (_%$%$E251197251212%_)))))
            (let () (declare (not safe)) (_%$%$E251197251212%_))))))
  (define __compile-quote%
    (lambda (_%stx251159%_)
      (let* ((_%$e251161%_ _%stx251159%_)
             (_%$%$E251163251172%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e251161%_)))
             (_%$%$tgt251164251175%_
              (let () (##fast-call __AST-e _%$e251161%_))))
        (if (pair? _%$%$tgt251164251175%_)
            (let ((_%$%$hd251165251178%_ (##car _%$%$tgt251164251175%_))
                  (_%$%$tl251166251180%_ (##cdr _%$%$tgt251164251175%_)))
              (let ((_%$%$tgt251167251183%_
                     (let () (##fast-call __AST-e _%$%$tl251166251180%_))))
                (if (pair? _%$%$tgt251167251183%_)
                    (let ((_%$%$hd251168251186%_
                           (##car _%$%$tgt251167251183%_))
                          (_%$%$tl251169251188%_
                           (##cdr _%$%$tgt251167251183%_)))
                      (let ((_%e251191%_ _%$%$hd251168251186%_))
                        (if (equal? (let ()
                                      (##fast-call
                                       __AST-e
                                       _%$%$tl251169251188%_))
                                    '())
                            (__SRC__%
                             (list 'quote
                                   (let ()
                                     (##fast-call __AST->datum _%e251191%_)))
                             _%stx251159%_)
                            (let ()
                              (declare (not safe))
                              (_%$%$E251163251172%_)))))
                    (let () (declare (not safe)) (_%$%$E251163251172%_)))))
            (let () (declare (not safe)) (_%$%$E251163251172%_))))))
  (define __compile-quote-syntax%
    (lambda (_%stx251125%_)
      (let* ((_%$e251127%_ _%stx251125%_)
             (_%$%$E251129251138%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e251127%_)))
             (_%$%$tgt251130251141%_
              (let () (##fast-call __AST-e _%$e251127%_))))
        (if (pair? _%$%$tgt251130251141%_)
            (let ((_%$%$hd251131251144%_ (##car _%$%$tgt251130251141%_))
                  (_%$%$tl251132251146%_ (##cdr _%$%$tgt251130251141%_)))
              (let ((_%$%$tgt251133251149%_
                     (let () (##fast-call __AST-e _%$%$tl251132251146%_))))
                (if (pair? _%$%$tgt251133251149%_)
                    (let ((_%$%$hd251134251152%_
                           (##car _%$%$tgt251133251149%_))
                          (_%$%$tl251135251154%_
                           (##cdr _%$%$tgt251133251149%_)))
                      (let ((_%e251157%_ _%$%$hd251134251152%_))
                        (if (equal? (let ()
                                      (##fast-call
                                       __AST-e
                                       _%$%$tl251135251154%_))
                                    '())
                            (__SRC__% (list 'quote _%e251157%_) _%stx251125%_)
                            (let ()
                              (declare (not safe))
                              (_%$%$E251129251138%_)))))
                    (let () (declare (not safe)) (_%$%$E251129251138%_)))))
            (let () (declare (not safe)) (_%$%$E251129251138%_))))))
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
