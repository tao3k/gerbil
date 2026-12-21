(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#current-compile-method (make-parameter '#f))
  (define gxc#compile-e__0
    (lambda (_%stx262343%_)
      (if gxc#__DEBUG-COMPILE
          (let ((__tmp262594
                 (let () (##fast-call gx#syntax->datum _%stx262343%_))))
            (declare (not safe))
            (displayln '"@compile " __tmp262594))
          '#!void)
      (let* ((_%self262345%_
              (let () (declare (not safe)) (gxc#current-compile-method)))
             (_%$e262347%_
              (let ((__tmp262595 (gxc#stx-car-e _%stx262343%_)))
                (##fast-call method-ref _%self262345%_ __tmp262595))))
        (if _%$e262347%_
            (let ((_%method262350%_ _%$e262347%_))
              (declare (not safe))
              (let ((_%$e262353%_ (##fast-call gx#stx-source _%stx262343%_)))
                (if _%$e262353%_
                    (let ((_%source262356%_ _%$e262353%_))
                      (##fast-call
                       call-with-parameters__1
                       (lambda ()
                         (_%method262350%_ _%self262345%_ _%stx262343%_))
                       gxc#current-compile-context
                       (cons (list '@ _%source262356%_)
                             (let ((_%$e262360%_
                                    (gxc#current-compile-context)))
                               (if _%$e262360%_ _%$e262360%_ '())))))
                    (_%method262350%_ _%self262345%_ _%stx262343%_))))
            (let ((__tmp262597 (gxc#stx-car-e _%stx262343%_))
                  (__tmp262596
                   (let () (##fast-call gx#syntax->datum _%stx262343%_))))
              (declare (not safe))
              (error '"missing method"
                     _%self262345%_
                     __tmp262597
                     __tmp262596))))))
  (define gxc#compile-e__1
    (lambda (_%self262365%_ _%stx262366%_)
      (if gxc#__DEBUG-COMPILE
          (let ((__tmp262598
                 (let () (##fast-call gx#syntax->datum _%stx262366%_))))
            (declare (not safe))
            (displayln '"@compile " __tmp262598))
          '#!void)
      (let ((_%$e262368%_
             (let ((__tmp262599 (gxc#stx-car-e _%stx262366%_)))
               (##fast-call method-ref _%self262365%_ __tmp262599))))
        (if _%$e262368%_
            (let ((_%method262371%_ _%$e262368%_))
              (declare (not safe))
              (let ((_%$e262374%_ (##fast-call gx#stx-source _%stx262366%_)))
                (if _%$e262374%_
                    (let ((_%source262377%_ _%$e262374%_))
                      (##fast-call
                       call-with-parameters__1
                       (lambda ()
                         (_%method262371%_ _%self262365%_ _%stx262366%_))
                       gxc#current-compile-context
                       (cons (list '@ _%source262377%_)
                             (let ((_%$e262381%_
                                    (gxc#current-compile-context)))
                               (if _%$e262381%_ _%$e262381%_ '())))))
                    (_%method262371%_ _%self262365%_ _%stx262366%_))))
            (let ((__tmp262601 (gxc#stx-car-e _%stx262366%_))
                  (__tmp262600
                   (let () (##fast-call gx#syntax->datum _%stx262366%_))))
              (declare (not safe))
              (error '"missing method"
                     _%self262365%_
                     __tmp262601
                     __tmp262600))))))
  (define gxc#compile-e
    (lambda (_g262602_ #!optional (_g262603_ '#!missing-argument))
      (cond ((##eq? _g262603_ '#!missing-argument)
             (gxc#compile-e__0 _g262602_))
            (else (gxc#compile-e__1 _g262602_ _g262603_)))))
  (define gxc#stx-car-e
    (lambda (_%stx262341%_)
      (let ((__tmp262604
             (##car (let () (##fast-call gx#stx-e _%stx262341%_)))))
        (##fast-call gx#stx-e __tmp262604))))
  (define gxc#void-method (lambda (_%self262338%_ _%stx262339%_) '#!void))
  (define gxc#false-method (lambda (_%self262335%_ _%stx262336%_) '#f))
  (define gxc#true-method (lambda (_%self262332%_ _%stx262333%_) '#t))
  (define gxc#identity-method
    (lambda (_%self262329%_ _%stx262330%_) _%stx262330%_))
  (define gxc#::void-expression::t
    (let ((__tmp262605 (list)))
      (##fast-call
       make-class-type
       'gxc#::void-expression::t
       '::void-expression
       __tmp262605
       '()
       '()
       '#f)))
  (define gxc#::void-expression?
    (let () (##fast-call __make-class-predicate gxc#::void-expression::t)))
  (define gxc#make-::void-expression
    (lambda _%$args262326%_
      (##apply make-instance gxc#::void-expression::t _%$args262326%_)))
  (define gxc#::void-expression-bind-methods!
    (let ((__tmp262606
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#begin-annotation
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#lambda
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#case-lambda
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#let-values
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#letrec-values
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#letrec*-values
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#quote
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#quote-syntax
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#call
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#call-unchecked
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#if
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#ref
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#set!
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-instance?
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-direct-instance?
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-ref
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-set!
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-direct-ref
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-direct-set!
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-unchecked-ref
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-unchecked-set!
                gxc#void-method))
             (let () (##fast-call __seal-class! gxc#::void-expression::t)))))
      (##fast-call make-atomic-promise __tmp262606)))
  (define gxc#::void-special-form::t
    (let ((__tmp262607 (list)))
      (##fast-call
       make-class-type
       'gxc#::void-special-form::t
       '::void-special-form
       __tmp262607
       '()
       '()
       '#f)))
  (define gxc#::void-special-form?
    (let () (##fast-call __make-class-predicate gxc#::void-special-form::t)))
  (define gxc#make-::void-special-form
    (lambda _%$args262322%_
      (##apply make-instance gxc#::void-special-form::t _%$args262322%_)))
  (define gxc#::void-special-form-bind-methods!
    (let ((__tmp262608
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#begin
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#begin-syntax
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#begin-foreign
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#module
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#import
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#export
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#provide
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#extern
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#define-values
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#define-syntax
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#define-alias
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#define-runtime
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#declare
                gxc#void-method))
             (let () (##fast-call __seal-class! gxc#::void-special-form::t)))))
      (##fast-call make-atomic-promise __tmp262608)))
  (define gxc#::void::t
    (let ((__tmp262609
           (list gxc#::void-special-form::t gxc#::void-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::void::t
       '::void
       __tmp262609
       '()
       '()
       '#f)))
  (define gxc#::void?
    (let () (##fast-call __make-class-predicate gxc#::void::t)))
  (define gxc#make-::void
    (lambda _%$args262318%_
      (##apply make-instance gxc#::void::t _%$args262318%_)))
  (define gxc#::void-bind-methods!
    (let ((__tmp262610
           (lambda ()
             (force gxc#::void-special-form-bind-methods!)
             (force gxc#::void-expression-bind-methods!)
             (let () (##fast-call __seal-class! gxc#::void::t)))))
      (##fast-call make-atomic-promise __tmp262610)))
  (define gxc#::walk-expression::t
    (let ((__tmp262611 (list gxc#::void-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::walk-expression::t
       '::walk-expression
       __tmp262611
       '()
       '()
       '#f)))
  (define gxc#::walk-expression?
    (let () (##fast-call __make-class-predicate gxc#::walk-expression::t)))
  (define gxc#make-::walk-expression
    (lambda _%$args262314%_
      (##apply make-instance gxc#::walk-expression::t _%$args262314%_)))
  (define gxc#::walk-expression-bind-methods!
    (let ((__tmp262612
           (lambda ()
             (force gxc#::void-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#begin
                gxc#apply-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#begin-annotation
                gxc#apply-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#lambda
                gxc#apply-body-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#case-lambda
                gxc#apply-body-case-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#let-values
                gxc#apply-body-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#letrec-values
                gxc#apply-body-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#letrec*-values
                gxc#apply-body-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#call
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#call-unchecked
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#if
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#set!
                gxc#apply-body-setq%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-instance?
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-direct-instance?
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-ref
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-set!
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-direct-ref
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-direct-set!
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-unchecked-ref
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-unchecked-set!
                gxc#apply-operands))
             (let () (##fast-call __seal-class! gxc#::walk-expression::t)))))
      (##fast-call make-atomic-promise __tmp262612)))
  (define gxc#::false-expression::t
    (let ((__tmp262613 (list)))
      (##fast-call
       make-class-type
       'gxc#::false-expression::t
       '::false-expression
       __tmp262613
       '()
       '()
       '#f)))
  (define gxc#::false-expression?
    (let () (##fast-call __make-class-predicate gxc#::false-expression::t)))
  (define gxc#make-::false-expression
    (lambda _%$args262310%_
      (##apply make-instance gxc#::false-expression::t _%$args262310%_)))
  (define gxc#::false-expression-bind-methods!
    (let ((__tmp262614
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#begin-annotation
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#lambda
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#case-lambda
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#let-values
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#letrec-values
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#letrec*-values
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#quote
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#quote-syntax
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#call
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#call-unchecked
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#if
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#ref
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#set!
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-instance?
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-direct-instance?
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-ref
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-set!
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-direct-ref
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-direct-set!
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-unchecked-ref
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-unchecked-set!
                gxc#false-method))
             (let () (##fast-call __seal-class! gxc#::false-expression::t)))))
      (##fast-call make-atomic-promise __tmp262614)))
  (define gxc#::false-special-form::t
    (let ((__tmp262615 (list)))
      (##fast-call
       make-class-type
       'gxc#::false-special-form::t
       '::false-special-form
       __tmp262615
       '()
       '()
       '#f)))
  (define gxc#::false-special-form?
    (let () (##fast-call __make-class-predicate gxc#::false-special-form::t)))
  (define gxc#make-::false-special-form
    (lambda _%$args262306%_
      (##apply make-instance gxc#::false-special-form::t _%$args262306%_)))
  (define gxc#::false-special-form-bind-methods!
    (let ((__tmp262616
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#begin
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#begin-syntax
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#begin-foreign
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#module
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#import
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#export
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#provide
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#extern
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#define-values
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#define-syntax
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#define-alias
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#define-runtime
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#declare
                gxc#false-method))
             (let ()
               (##fast-call __seal-class! gxc#::false-special-form::t)))))
      (##fast-call make-atomic-promise __tmp262616)))
  (define gxc#::false::t
    (let ((__tmp262617
           (list gxc#::false-special-form::t gxc#::false-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::false::t
       '::false
       __tmp262617
       '()
       '()
       '#f)))
  (define gxc#::false?
    (let () (##fast-call __make-class-predicate gxc#::false::t)))
  (define gxc#make-::false
    (lambda _%$args262302%_
      (##apply make-instance gxc#::false::t _%$args262302%_)))
  (define gxc#::false-bind-methods!
    (let ((__tmp262618
           (lambda ()
             (force gxc#::false-special-form-bind-methods!)
             (force gxc#::false-expression-bind-methods!)
             (let () (##fast-call __seal-class! gxc#::false::t)))))
      (##fast-call make-atomic-promise __tmp262618)))
  (define gxc#::identity-expression::t
    (let ((__tmp262619 (list)))
      (##fast-call
       make-class-type
       'gxc#::identity-expression::t
       '::identity-expression
       __tmp262619
       '()
       '()
       '#f)))
  (define gxc#::identity-expression?
    (let () (##fast-call __make-class-predicate gxc#::identity-expression::t)))
  (define gxc#make-::identity-expression
    (lambda _%$args262298%_
      (##apply make-instance gxc#::identity-expression::t _%$args262298%_)))
  (define gxc#::identity-expression-bind-methods!
    (let ((__tmp262620
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#begin-annotation
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#lambda
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#case-lambda
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#let-values
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#letrec-values
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#letrec*-values
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#quote
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#quote-syntax
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#call
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#call-unchecked
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#if
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#ref
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#set!
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-instance?
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-direct-instance?
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-ref
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-set!
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-direct-ref
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-direct-set!
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-unchecked-ref
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-unchecked-set!
                gxc#identity-method))
             (let ()
               (##fast-call __seal-class! gxc#::identity-expression::t)))))
      (##fast-call make-atomic-promise __tmp262620)))
  (define gxc#::identity-special-form::t
    (let ((__tmp262621 (list)))
      (##fast-call
       make-class-type
       'gxc#::identity-special-form::t
       '::identity-special-form
       __tmp262621
       '()
       '()
       '#f)))
  (define gxc#::identity-special-form?
    (let ()
      (##fast-call __make-class-predicate gxc#::identity-special-form::t)))
  (define gxc#make-::identity-special-form
    (lambda _%$args262294%_
      (##apply make-instance gxc#::identity-special-form::t _%$args262294%_)))
  (define gxc#::identity-special-form-bind-methods!
    (let ((__tmp262622
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#begin
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#begin-syntax
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#begin-foreign
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#module
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#import
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#export
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#provide
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#extern
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#define-values
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#define-syntax
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#define-alias
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#define-runtime
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#declare
                gxc#identity-method))
             (let ()
               (##fast-call __seal-class! gxc#::identity-special-form::t)))))
      (##fast-call make-atomic-promise __tmp262622)))
  (define gxc#::identity::t
    (let ((__tmp262623
           (list gxc#::identity-special-form::t gxc#::identity-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::identity::t
       '::identity
       __tmp262623
       '()
       '()
       '#f)))
  (define gxc#::identity?
    (let () (##fast-call __make-class-predicate gxc#::identity::t)))
  (define gxc#make-::identity
    (lambda _%$args262290%_
      (##apply make-instance gxc#::identity::t _%$args262290%_)))
  (define gxc#::identity-bind-methods!
    (let ((__tmp262624
           (lambda ()
             (force gxc#::identity-special-form-bind-methods!)
             (force gxc#::identity-expression-bind-methods!)
             (let () (##fast-call __seal-class! gxc#::identity::t)))))
      (##fast-call make-atomic-promise __tmp262624)))
  (define gxc#::module-proof-definitions::t
    (let ((__tmp262625 (list gxc#::void::t)))
      (##fast-call
       make-class-type
       'gxc#::module-proof-definitions::t
       '::module-proof-definitions
       __tmp262625
       '(visit)
       '()
       '#f)))
  (define gxc#::module-proof-definitions?
    (let ()
      (##fast-call __make-class-predicate gxc#::module-proof-definitions::t)))
  (define gxc#::module-proof-definitions-visit
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::module-proof-definitions::t
       'visit)))
  (define gxc#::module-proof-definitions-unchecked-visit-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::module-proof-definitions::t
       'visit)))
  (define gxc#&::module-proof-definitions-visit
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::module-proof-definitions::t
       'visit)))
  (define gxc#&::module-proof-definitions-unchecked-visit-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::module-proof-definitions::t
       'visit)))
  (define gxc#__make-::module-proof-definitions__%
    (lambda (_%@@keywords262250%_ _%$%visit262247262251%_)
      (let* ((_%visit262254%_
              (if (eq? _%$%visit262247262251%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit262247262251%_))
             (_%visit262264%_ _%visit262254%_))
        (##structure gxc#::module-proof-definitions::t _%visit262264%_))))
  (define gxc#__make-::module-proof-definitions__@
    (letrec ((_g262627_
              (lambda (_g262628_
                       #!optional
                       (_g262630_ '#!missing-argument)
                       #!rest
                       _g262629_)
                (if (##vector? _g262628_)
                    (let _g262631_ ((_g262633_ _g262630_) (_g262634_ #f))
                      (cond ((##not (##pair? _g262633_))
                             (##apply gxc#__make-::module-proof-definitions__%
                                      #f
                                      absent-value
                                      _g262630_))
                            ((##keyword? (##car _g262633_))
                             (let _g262632_ ((_g262633_ _g262633_)
                                             (_g262626_ absent-value))
                               (if (##pair? _g262633_)
                                   (let ((_g262635_ (##car _g262633_))
                                         (_g262636_ (##cdr _g262633_)))
                                     (cond ((##not (##pair? _g262636_))
                                            (##apply keyword-dispatch
                                                     _g262628_
                                                     _g262627_
                                                     _g262630_))
                                           ((and (##eq? _g262635_ 'visit:)
                                                 (##eq? _g262626_
                                                        absent-value))
                                            (_g262632_
                                             (##cdr _g262636_)
                                             (##car _g262636_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g262628_
                                                     _g262627_
                                                     _g262630_))))
                                   (if _g262634_
                                       (begin
                                         (##set-cdr! _g262634_ '())
                                         (##apply gxc#__make-::module-proof-definitions__%
                                                  #f
                                                  _g262626_
                                                  _g262630_))
                                       (gxc#__make-::module-proof-definitions__%
                                        #f
                                        _g262626_)))))
                            ((or (##eq? (##car _g262633_) '#!key)
                                 (##eq? (##car _g262633_) '#!rest))
                             (##apply keyword-dispatch
                                      _g262628_
                                      _g262627_
                                      _g262630_))
                            (else (_g262631_ (##cdr _g262633_) _g262633_))))
                    (##apply gxc#__make-::module-proof-definitions__%
                             _g262628_
                             (symbolic-table-ref
                              _g262628_
                              'visit:
                              absent-value)
                             (if (##eq? _g262630_ '#!missing-argument)
                                 _g262629_
                                 (##cons _g262630_ _g262629_)))))))
      _g262627_))
  (define gxc#__make-::module-proof-definitions
    (lambda _%$%args262248262286%_
      (gxc#__make-::module-proof-definitions__@
       '#(visit:)
       _%$%args262248262286%_)))
  (define gxc#make-::module-proof-definitions__%
    (lambda (_%@@keywords262204%_ _%$%visit262201262205%_)
      (let* ((_%visit262208%_
              (if (eq? _%$%visit262201262205%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit262201262205%_))
             (_%visit262221%_
              (let ((_%val262218%_ _%visit262208%_))
                (if (procedure? _%val262218%_)
                    _%val262218%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/method
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val262218%_))
                      '#!void)))))
        (gxc#__make-::module-proof-definitions__% '#f _%visit262221%_))))
  (define gxc#make-::module-proof-definitions__@
    (letrec ((_g262638_
              (lambda (_g262639_
                       #!optional
                       (_g262641_ '#!missing-argument)
                       #!rest
                       _g262640_)
                (if (##vector? _g262639_)
                    (let _g262642_ ((_g262644_ _g262641_) (_g262645_ #f))
                      (cond ((##not (##pair? _g262644_))
                             (##apply gxc#make-::module-proof-definitions__%
                                      #f
                                      absent-value
                                      _g262641_))
                            ((##keyword? (##car _g262644_))
                             (let _g262643_ ((_g262644_ _g262644_)
                                             (_g262637_ absent-value))
                               (if (##pair? _g262644_)
                                   (let ((_g262646_ (##car _g262644_))
                                         (_g262647_ (##cdr _g262644_)))
                                     (cond ((##not (##pair? _g262647_))
                                            (##apply keyword-dispatch
                                                     _g262639_
                                                     _g262638_
                                                     _g262641_))
                                           ((and (##eq? _g262646_ 'visit:)
                                                 (##eq? _g262637_
                                                        absent-value))
                                            (_g262643_
                                             (##cdr _g262647_)
                                             (##car _g262647_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g262639_
                                                     _g262638_
                                                     _g262641_))))
                                   (if _g262645_
                                       (begin
                                         (##set-cdr! _g262645_ '())
                                         (##apply gxc#make-::module-proof-definitions__%
                                                  #f
                                                  _g262637_
                                                  _g262641_))
                                       (gxc#make-::module-proof-definitions__%
                                        #f
                                        _g262637_)))))
                            ((or (##eq? (##car _g262644_) '#!key)
                                 (##eq? (##car _g262644_) '#!rest))
                             (##apply keyword-dispatch
                                      _g262639_
                                      _g262638_
                                      _g262641_))
                            (else (_g262642_ (##cdr _g262644_) _g262644_))))
                    (##apply gxc#make-::module-proof-definitions__%
                             _g262639_
                             (symbolic-table-ref
                              _g262639_
                              'visit:
                              absent-value)
                             (if (##eq? _g262641_ '#!missing-argument)
                                 _g262640_
                                 (##cons _g262641_ _g262640_)))))))
      _g262638_))
  (define gxc#make-::module-proof-definitions
    (lambda _%$%args262202262243%_
      (gxc#make-::module-proof-definitions__@
       '#(visit:)
       _%$%args262202262243%_)))
  (define gxc#__::module-proof-definitions-visit-set!
    (lambda (_%$obj262175%_ _%visit262176%_)
      (let* ((_%$obj262185%_ _%$obj262175%_) (_%visit262190%_ _%visit262176%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj262185%_
         'visit
         _%visit262190%_))))
  (define gxc#::module-proof-definitions-visit-set!
    (lambda (_%$obj262142%_ _%visit262144%_)
      (let* ((_%$obj262157%_
              (let ((_%val262154%_ _%$obj262142%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::module-proof-definitions::t
                       _%val262154%_))
                    _%val262154%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/method
                         'contract:
                         '(::module-proof-definitions? val)
                         'value:
                         _%val262154%_))
                      '#!void))))
             (_%visit262165%_
              (let ((_%val262162%_ _%visit262144%_))
                (if (procedure? _%val262162%_)
                    _%val262162%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/method
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val262162%_))
                      '#!void)))))
        (gxc#__::module-proof-definitions-visit-set!
         _%$obj262157%_
         _%visit262165%_))))
  (define gxc#::module-proof-definitions-bind-methods!
    (let ((__tmp262648
           (lambda ()
             (force gxc#::void-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::module-proof-definitions::t
                '%#begin
                gxc#apply-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::module-proof-definitions::t
                '%#module
                gxc#apply-module%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::module-proof-definitions::t
                '%#begin-syntax
                gxc#apply-begin-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::module-proof-definitions::t
                '%#begin-annotation
                gxc#apply-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::module-proof-definitions::t
                '%#define-values
                gxc#visit-proof-define-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::module-proof-definitions::t
                '%#set!
                gxc#visit-proof-setq%))
             (let ()
               (##fast-call
                __seal-class!
                gxc#::module-proof-definitions::t)))))
      (##fast-call make-atomic-promise __tmp262648)))
  (define gxc#__apply-module-proof-definitions__%
    (lambda (_%@@keywords262083%_ _%$%visit262080262084%_ _%stx262085%_)
      (let* ((_%visit262087%_
              (if (eq? _%$%visit262080262084%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit262080262084%_))
             (_%visit262097%_ _%visit262087%_))
        (force gxc#::module-proof-definitions-bind-methods!)
        (let* ((_%self262123%_
                (let* ((_%visit262109%_ _%visit262097%_)
                       (_%visit262116%_
                        (let ((_%val262113%_ _%visit262109%_)) _%val262113%_)))
                  (gxc#__make-::module-proof-definitions__%
                   '#f
                   _%visit262116%_)))
               (__tmp262649
                (lambda () (gxc#compile-e__1 _%self262123%_ _%stx262085%_))))
          (##fast-call
           call-with-parameters__1
           __tmp262649
           gxc#current-compile-method
           _%self262123%_)))))
  (define gxc#__apply-module-proof-definitions__@
    (letrec ((_g262651_
              (lambda (_g262652_
                       #!optional
                       (_g262654_ '#!missing-argument)
                       #!rest
                       _g262653_)
                (if (##vector? _g262652_)
                    (let _g262655_ ((_g262657_ _g262654_) (_g262658_ #f))
                      (cond ((##not (##pair? _g262657_))
                             (##apply gxc#__apply-module-proof-definitions__%
                                      #f
                                      absent-value
                                      _g262654_))
                            ((##keyword? (##car _g262657_))
                             (let _g262656_ ((_g262657_ _g262657_)
                                             (_g262650_ absent-value))
                               (if (##pair? _g262657_)
                                   (let ((_g262659_ (##car _g262657_))
                                         (_g262660_ (##cdr _g262657_)))
                                     (cond ((##not (##pair? _g262660_))
                                            (##apply keyword-dispatch
                                                     _g262652_
                                                     _g262651_
                                                     _g262654_))
                                           ((and (##eq? _g262659_ 'visit:)
                                                 (##eq? _g262650_
                                                        absent-value))
                                            (_g262656_
                                             (##cdr _g262660_)
                                             (##car _g262660_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g262652_
                                                     _g262651_
                                                     _g262654_))))
                                   (if _g262658_
                                       (begin
                                         (##set-cdr! _g262658_ '())
                                         (##apply gxc#__apply-module-proof-definitions__%
                                                  #f
                                                  _g262650_
                                                  _g262654_))
                                       (gxc#__apply-module-proof-definitions__%
                                        #f
                                        _g262650_)))))
                            ((or (##eq? (##car _g262657_) '#!key)
                                 (##eq? (##car _g262657_) '#!rest))
                             (##apply keyword-dispatch
                                      _g262652_
                                      _g262651_
                                      _g262654_))
                            (else (_g262655_ (##cdr _g262657_) _g262657_))))
                    (##apply gxc#__apply-module-proof-definitions__%
                             _g262652_
                             (symbolic-table-ref
                              _g262652_
                              'visit:
                              absent-value)
                             (if (##eq? _g262654_ '#!missing-argument)
                                 _g262653_
                                 (##cons _g262654_ _g262653_)))))))
      _g262651_))
  (define gxc#__apply-module-proof-definitions
    (lambda _%$%args262081262138%_
      (gxc#__apply-module-proof-definitions__@
       '#(visit:)
       _%$%args262081262138%_)))
  (define gxc#apply-module-proof-definitions__%
    (lambda (_%@@keywords262036%_ _%$%visit262033262037%_ _%stx262038%_)
      (let* ((_%visit262041%_
              (if (eq? _%$%visit262033262037%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit262033262037%_))
             (_%visit262054%_
              (let ((_%val262051%_ _%visit262041%_))
                (if (procedure? _%val262051%_)
                    _%val262051%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/method
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val262051%_))
                      '#!void)))))
        (gxc#__apply-module-proof-definitions__%
         '#f
         _%visit262054%_
         _%stx262038%_))))
  (define gxc#apply-module-proof-definitions__@
    (letrec ((_g262662_
              (lambda (_g262663_
                       #!optional
                       (_g262665_ '#!missing-argument)
                       #!rest
                       _g262664_)
                (if (##vector? _g262663_)
                    (let _g262666_ ((_g262668_ _g262665_) (_g262669_ #f))
                      (cond ((##not (##pair? _g262668_))
                             (##apply gxc#apply-module-proof-definitions__%
                                      #f
                                      absent-value
                                      _g262665_))
                            ((##keyword? (##car _g262668_))
                             (let _g262667_ ((_g262668_ _g262668_)
                                             (_g262661_ absent-value))
                               (if (##pair? _g262668_)
                                   (let ((_g262670_ (##car _g262668_))
                                         (_g262671_ (##cdr _g262668_)))
                                     (cond ((##not (##pair? _g262671_))
                                            (##apply keyword-dispatch
                                                     _g262663_
                                                     _g262662_
                                                     _g262665_))
                                           ((and (##eq? _g262670_ 'visit:)
                                                 (##eq? _g262661_
                                                        absent-value))
                                            (_g262667_
                                             (##cdr _g262671_)
                                             (##car _g262671_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g262663_
                                                     _g262662_
                                                     _g262665_))))
                                   (if _g262669_
                                       (begin
                                         (##set-cdr! _g262669_ '())
                                         (##apply gxc#apply-module-proof-definitions__%
                                                  #f
                                                  _g262661_
                                                  _g262665_))
                                       (gxc#apply-module-proof-definitions__%
                                        #f
                                        _g262661_)))))
                            ((or (##eq? (##car _g262668_) '#!key)
                                 (##eq? (##car _g262668_) '#!rest))
                             (##apply keyword-dispatch
                                      _g262663_
                                      _g262662_
                                      _g262665_))
                            (else (_g262666_ (##cdr _g262668_) _g262668_))))
                    (##apply gxc#apply-module-proof-definitions__%
                             _g262663_
                             (symbolic-table-ref
                              _g262663_
                              'visit:
                              absent-value)
                             (if (##eq? _g262665_ '#!missing-argument)
                                 _g262664_
                                 (##cons _g262665_ _g262664_)))))))
      _g262662_))
  (define gxc#apply-module-proof-definitions
    (lambda _%$%args262034262076%_
      (gxc#apply-module-proof-definitions__@
       '#(visit:)
       _%$%args262034262076%_)))
  (define gxc#__visit-proof-define-values%
    (lambda (_%self261943%_ _%stx261944%_)
      (let* ((_%self261953%_ _%self261943%_)
             (_%$%g261965261982%_
              (lambda (_%$%g261966261979%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g261966261979%_))))
             (_%$%g261964262029%_
              (lambda (_%$%g261966261985%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g261966261985%_))
                    (let ((_%$%e261969261987%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g261966261985%_))))
                      (let ((_%$%hd261970261990%_ (##car _%$%e261969261987%_))
                            (_%$%tl261971261992%_ (##cdr _%$%e261969261987%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl261971261992%_))
                            (let ((_%$%e261972261995%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl261971261992%_))))
                              (let ((_%$%hd261973261998%_
                                     (##car _%$%e261972261995%_))
                                    (_%$%tl261974262000%_
                                     (##cdr _%$%e261972261995%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl261974262000%_))
                                    (let ((_%$%e261975262003%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl261974262000%_))))
                                      (let ((_%$%hd261976262006%_
                                             (##car _%$%e261975262003%_))
                                            (_%$%tl261977262008%_
                                             (##cdr _%$%e261975262003%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl261977262008%_))
                                            (let ((__tmp262672
                                                   (let ()
                                                     (##fast-call
                                                      unchecked-slot-ref
                                                      _%self261953%_
                                                      'visit))))
                                              (declare (not safe))
                                              (__tmp262672
                                               _%$%hd261973261998%_
                                               _%$%hd261976262006%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g261965261982%_
                                               _%$%g261966261985%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g261965261982%_
                                       _%$%g261966261985%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g261965261982%_ _%$%g261966261985%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g261965261982%_ _%$%g261966261985%_))))))
        (declare (not safe))
        (_%$%g261964262029%_ _%stx261944%_))))
  (define gxc#visit-proof-define-values%
    (lambda (_%self261921%_ _%stx261922%_)
      (let ((_%self261931%_ _%self261921%_))
        (gxc#__visit-proof-define-values% _%self261931%_ _%stx261922%_))))
  (define gxc#__visit-proof-setq%
    (lambda (_%self261832%_ _%stx261833%_)
      (let* ((_%self261842%_ _%self261832%_)
             (_%$%g261854261871%_
              (lambda (_%$%g261855261868%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g261855261868%_))))
             (_%$%g261853261918%_
              (lambda (_%$%g261855261874%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g261855261874%_))
                    (let ((_%$%e261858261876%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g261855261874%_))))
                      (let ((_%$%hd261859261879%_ (##car _%$%e261858261876%_))
                            (_%$%tl261860261881%_ (##cdr _%$%e261858261876%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl261860261881%_))
                            (let ((_%$%e261861261884%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl261860261881%_))))
                              (let ((_%$%hd261862261887%_
                                     (##car _%$%e261861261884%_))
                                    (_%$%tl261863261889%_
                                     (##cdr _%$%e261861261884%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl261863261889%_))
                                    (let ((_%$%e261864261892%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl261863261889%_))))
                                      (let ((_%$%hd261865261895%_
                                             (##car _%$%e261864261892%_))
                                            (_%$%tl261866261897%_
                                             (##cdr _%$%e261864261892%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl261866261897%_))
                                            (let ((__tmp262674
                                                   (let ()
                                                     (##fast-call
                                                      unchecked-slot-ref
                                                      _%self261842%_
                                                      'visit)))
                                                  (__tmp262673
                                                   (cons _%$%hd261862261887%_
                                                         '())))
                                              (declare (not safe))
                                              (__tmp262674
                                               __tmp262673
                                               _%$%hd261865261895%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g261854261871%_
                                               _%$%g261855261874%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g261854261871%_
                                       _%$%g261855261874%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g261854261871%_ _%$%g261855261874%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g261854261871%_ _%$%g261855261874%_))))))
        (declare (not safe))
        (_%$%g261853261918%_ _%stx261833%_))))
  (define gxc#visit-proof-setq%
    (lambda (_%self261810%_ _%stx261811%_)
      (let ((_%self261820%_ _%self261810%_))
        (gxc#__visit-proof-setq% _%self261820%_ _%stx261811%_))))
  (define gxc#visit-proof-bindings
    (lambda (_%visit261804%_ _%hd261805%_ _%rhs261806%_)
      (let ((__tmp262675
             (lambda (_%id261808%_)
               (if (let () (##fast-call gx#identifier? _%id261808%_))
                   (_%visit261804%_
                    (let () (##fast-call gxc#identifier-symbol _%id261808%_))
                    _%rhs261806%_)
                   '#!void))))
        (##fast-call gx#stx-for-each1 __tmp262675 _%hd261805%_))))
  (define gxc#::collect-proof-bindings::t
    (let ((__tmp262676
           (list gxc#::walk-expression::t gxc#::module-proof-definitions::t)))
      (##fast-call
       make-class-type
       'gxc#::collect-proof-bindings::t
       '::collect-proof-bindings
       __tmp262676
       '()
       '()
       '#f)))
  (define gxc#::collect-proof-bindings?
    (let ()
      (##fast-call __make-class-predicate gxc#::collect-proof-bindings::t)))
  (define gxc#::collect-proof-bindings-visit
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::collect-proof-bindings::t
       'visit)))
  (define gxc#::collect-proof-bindings-unchecked-visit-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::collect-proof-bindings::t
       'visit)))
  (define gxc#&::collect-proof-bindings-visit
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::collect-proof-bindings::t
       'visit)))
  (define gxc#&::collect-proof-bindings-unchecked-visit-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::collect-proof-bindings::t
       'visit)))
  (define gxc#__make-::collect-proof-bindings__%
    (lambda (_%@@keywords261765%_ _%$%visit261762261766%_)
      (let* ((_%visit261769%_
              (if (eq? _%$%visit261762261766%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit261762261766%_))
             (_%visit261779%_ _%visit261769%_))
        (##structure gxc#::collect-proof-bindings::t _%visit261779%_))))
  (define gxc#__make-::collect-proof-bindings__@
    (letrec ((_g262678_
              (lambda (_g262679_
                       #!optional
                       (_g262681_ '#!missing-argument)
                       #!rest
                       _g262680_)
                (if (##vector? _g262679_)
                    (let _g262682_ ((_g262684_ _g262681_) (_g262685_ #f))
                      (cond ((##not (##pair? _g262684_))
                             (##apply gxc#__make-::collect-proof-bindings__%
                                      #f
                                      absent-value
                                      _g262681_))
                            ((##keyword? (##car _g262684_))
                             (let _g262683_ ((_g262684_ _g262684_)
                                             (_g262677_ absent-value))
                               (if (##pair? _g262684_)
                                   (let ((_g262686_ (##car _g262684_))
                                         (_g262687_ (##cdr _g262684_)))
                                     (cond ((##not (##pair? _g262687_))
                                            (##apply keyword-dispatch
                                                     _g262679_
                                                     _g262678_
                                                     _g262681_))
                                           ((and (##eq? _g262686_ 'visit:)
                                                 (##eq? _g262677_
                                                        absent-value))
                                            (_g262683_
                                             (##cdr _g262687_)
                                             (##car _g262687_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g262679_
                                                     _g262678_
                                                     _g262681_))))
                                   (if _g262685_
                                       (begin
                                         (##set-cdr! _g262685_ '())
                                         (##apply gxc#__make-::collect-proof-bindings__%
                                                  #f
                                                  _g262677_
                                                  _g262681_))
                                       (gxc#__make-::collect-proof-bindings__%
                                        #f
                                        _g262677_)))))
                            ((or (##eq? (##car _g262684_) '#!key)
                                 (##eq? (##car _g262684_) '#!rest))
                             (##apply keyword-dispatch
                                      _g262679_
                                      _g262678_
                                      _g262681_))
                            (else (_g262682_ (##cdr _g262684_) _g262684_))))
                    (##apply gxc#__make-::collect-proof-bindings__%
                             _g262679_
                             (symbolic-table-ref
                              _g262679_
                              'visit:
                              absent-value)
                             (if (##eq? _g262681_ '#!missing-argument)
                                 _g262680_
                                 (##cons _g262681_ _g262680_)))))))
      _g262678_))
  (define gxc#__make-::collect-proof-bindings
    (lambda _%$%args261763261801%_
      (gxc#__make-::collect-proof-bindings__@
       '#(visit:)
       _%$%args261763261801%_)))
  (define gxc#make-::collect-proof-bindings__%
    (lambda (_%@@keywords261719%_ _%$%visit261716261720%_)
      (let* ((_%visit261723%_
              (if (eq? _%$%visit261716261720%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit261716261720%_))
             (_%visit261736%_
              (let ((_%val261733%_ _%visit261723%_))
                (if (procedure? _%val261733%_)
                    _%val261733%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/method
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val261733%_))
                      '#!void)))))
        (gxc#__make-::collect-proof-bindings__% '#f _%visit261736%_))))
  (define gxc#make-::collect-proof-bindings__@
    (letrec ((_g262689_
              (lambda (_g262690_
                       #!optional
                       (_g262692_ '#!missing-argument)
                       #!rest
                       _g262691_)
                (if (##vector? _g262690_)
                    (let _g262693_ ((_g262695_ _g262692_) (_g262696_ #f))
                      (cond ((##not (##pair? _g262695_))
                             (##apply gxc#make-::collect-proof-bindings__%
                                      #f
                                      absent-value
                                      _g262692_))
                            ((##keyword? (##car _g262695_))
                             (let _g262694_ ((_g262695_ _g262695_)
                                             (_g262688_ absent-value))
                               (if (##pair? _g262695_)
                                   (let ((_g262697_ (##car _g262695_))
                                         (_g262698_ (##cdr _g262695_)))
                                     (cond ((##not (##pair? _g262698_))
                                            (##apply keyword-dispatch
                                                     _g262690_
                                                     _g262689_
                                                     _g262692_))
                                           ((and (##eq? _g262697_ 'visit:)
                                                 (##eq? _g262688_
                                                        absent-value))
                                            (_g262694_
                                             (##cdr _g262698_)
                                             (##car _g262698_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g262690_
                                                     _g262689_
                                                     _g262692_))))
                                   (if _g262696_
                                       (begin
                                         (##set-cdr! _g262696_ '())
                                         (##apply gxc#make-::collect-proof-bindings__%
                                                  #f
                                                  _g262688_
                                                  _g262692_))
                                       (gxc#make-::collect-proof-bindings__%
                                        #f
                                        _g262688_)))))
                            ((or (##eq? (##car _g262695_) '#!key)
                                 (##eq? (##car _g262695_) '#!rest))
                             (##apply keyword-dispatch
                                      _g262690_
                                      _g262689_
                                      _g262692_))
                            (else (_g262693_ (##cdr _g262695_) _g262695_))))
                    (##apply gxc#make-::collect-proof-bindings__%
                             _g262690_
                             (symbolic-table-ref
                              _g262690_
                              'visit:
                              absent-value)
                             (if (##eq? _g262692_ '#!missing-argument)
                                 _g262691_
                                 (##cons _g262692_ _g262691_)))))))
      _g262689_))
  (define gxc#make-::collect-proof-bindings
    (lambda _%$%args261717261758%_
      (gxc#make-::collect-proof-bindings__@
       '#(visit:)
       _%$%args261717261758%_)))
  (define gxc#__::collect-proof-bindings-visit-set!
    (lambda (_%$obj261690%_ _%visit261691%_)
      (let* ((_%$obj261700%_ _%$obj261690%_) (_%visit261705%_ _%visit261691%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj261700%_
         'visit
         _%visit261705%_))))
  (define gxc#::collect-proof-bindings-visit-set!
    (lambda (_%$obj261657%_ _%visit261659%_)
      (let* ((_%$obj261672%_
              (let ((_%val261669%_ _%$obj261657%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::collect-proof-bindings::t
                       _%val261669%_))
                    _%val261669%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/method
                         'contract:
                         '(::collect-proof-bindings? val)
                         'value:
                         _%val261669%_))
                      '#!void))))
             (_%visit261680%_
              (let ((_%val261677%_ _%visit261659%_))
                (if (procedure? _%val261677%_)
                    _%val261677%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/method
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val261677%_))
                      '#!void)))))
        (gxc#__::collect-proof-bindings-visit-set!
         _%$obj261672%_
         _%visit261680%_))))
  (define gxc#::collect-proof-bindings-bind-methods!
    (let ((__tmp262699
           (lambda ()
             (force gxc#::walk-expression-bind-methods!)
             (force gxc#::module-proof-definitions-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-proof-bindings::t
                '%#define-syntax
                gxc#apply-define-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-proof-bindings::t
                '%#define-values
                gxc#collect-proof-define-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-proof-bindings::t
                '%#set!
                gxc#collect-proof-setq%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-proof-bindings::t
                '%#let-values
                gxc#collect-proof-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-proof-bindings::t
                '%#letrec-values
                gxc#collect-proof-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-proof-bindings::t
                '%#letrec*-values
                gxc#collect-proof-let-values%))
             (let ()
               (##fast-call __seal-class! gxc#::collect-proof-bindings::t)))))
      (##fast-call make-atomic-promise __tmp262699)))
  (define gxc#__apply-collect-proof-bindings__%
    (lambda (_%@@keywords261598%_ _%$%visit261595261599%_ _%stx261600%_)
      (let* ((_%visit261602%_
              (if (eq? _%$%visit261595261599%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit261595261599%_))
             (_%visit261612%_ _%visit261602%_))
        (force gxc#::collect-proof-bindings-bind-methods!)
        (let* ((_%self261638%_
                (let* ((_%visit261624%_ _%visit261612%_)
                       (_%visit261631%_
                        (let ((_%val261628%_ _%visit261624%_)) _%val261628%_)))
                  (gxc#__make-::collect-proof-bindings__%
                   '#f
                   _%visit261631%_)))
               (__tmp262700
                (lambda () (gxc#compile-e__1 _%self261638%_ _%stx261600%_))))
          (##fast-call
           call-with-parameters__1
           __tmp262700
           gxc#current-compile-method
           _%self261638%_)))))
  (define gxc#__apply-collect-proof-bindings__@
    (letrec ((_g262702_
              (lambda (_g262703_
                       #!optional
                       (_g262705_ '#!missing-argument)
                       #!rest
                       _g262704_)
                (if (##vector? _g262703_)
                    (let _g262706_ ((_g262708_ _g262705_) (_g262709_ #f))
                      (cond ((##not (##pair? _g262708_))
                             (##apply gxc#__apply-collect-proof-bindings__%
                                      #f
                                      absent-value
                                      _g262705_))
                            ((##keyword? (##car _g262708_))
                             (let _g262707_ ((_g262708_ _g262708_)
                                             (_g262701_ absent-value))
                               (if (##pair? _g262708_)
                                   (let ((_g262710_ (##car _g262708_))
                                         (_g262711_ (##cdr _g262708_)))
                                     (cond ((##not (##pair? _g262711_))
                                            (##apply keyword-dispatch
                                                     _g262703_
                                                     _g262702_
                                                     _g262705_))
                                           ((and (##eq? _g262710_ 'visit:)
                                                 (##eq? _g262701_
                                                        absent-value))
                                            (_g262707_
                                             (##cdr _g262711_)
                                             (##car _g262711_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g262703_
                                                     _g262702_
                                                     _g262705_))))
                                   (if _g262709_
                                       (begin
                                         (##set-cdr! _g262709_ '())
                                         (##apply gxc#__apply-collect-proof-bindings__%
                                                  #f
                                                  _g262701_
                                                  _g262705_))
                                       (gxc#__apply-collect-proof-bindings__%
                                        #f
                                        _g262701_)))))
                            ((or (##eq? (##car _g262708_) '#!key)
                                 (##eq? (##car _g262708_) '#!rest))
                             (##apply keyword-dispatch
                                      _g262703_
                                      _g262702_
                                      _g262705_))
                            (else (_g262706_ (##cdr _g262708_) _g262708_))))
                    (##apply gxc#__apply-collect-proof-bindings__%
                             _g262703_
                             (symbolic-table-ref
                              _g262703_
                              'visit:
                              absent-value)
                             (if (##eq? _g262705_ '#!missing-argument)
                                 _g262704_
                                 (##cons _g262705_ _g262704_)))))))
      _g262702_))
  (define gxc#__apply-collect-proof-bindings
    (lambda _%$%args261596261653%_
      (gxc#__apply-collect-proof-bindings__@
       '#(visit:)
       _%$%args261596261653%_)))
  (define gxc#apply-collect-proof-bindings__%
    (lambda (_%@@keywords261551%_ _%$%visit261548261552%_ _%stx261553%_)
      (let* ((_%visit261556%_
              (if (eq? _%$%visit261548261552%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit261548261552%_))
             (_%visit261569%_
              (let ((_%val261566%_ _%visit261556%_))
                (if (procedure? _%val261566%_)
                    _%val261566%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/method
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val261566%_))
                      '#!void)))))
        (gxc#__apply-collect-proof-bindings__%
         '#f
         _%visit261569%_
         _%stx261553%_))))
  (define gxc#apply-collect-proof-bindings__@
    (letrec ((_g262713_
              (lambda (_g262714_
                       #!optional
                       (_g262716_ '#!missing-argument)
                       #!rest
                       _g262715_)
                (if (##vector? _g262714_)
                    (let _g262717_ ((_g262719_ _g262716_) (_g262720_ #f))
                      (cond ((##not (##pair? _g262719_))
                             (##apply gxc#apply-collect-proof-bindings__%
                                      #f
                                      absent-value
                                      _g262716_))
                            ((##keyword? (##car _g262719_))
                             (let _g262718_ ((_g262719_ _g262719_)
                                             (_g262712_ absent-value))
                               (if (##pair? _g262719_)
                                   (let ((_g262721_ (##car _g262719_))
                                         (_g262722_ (##cdr _g262719_)))
                                     (cond ((##not (##pair? _g262722_))
                                            (##apply keyword-dispatch
                                                     _g262714_
                                                     _g262713_
                                                     _g262716_))
                                           ((and (##eq? _g262721_ 'visit:)
                                                 (##eq? _g262712_
                                                        absent-value))
                                            (_g262718_
                                             (##cdr _g262722_)
                                             (##car _g262722_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g262714_
                                                     _g262713_
                                                     _g262716_))))
                                   (if _g262720_
                                       (begin
                                         (##set-cdr! _g262720_ '())
                                         (##apply gxc#apply-collect-proof-bindings__%
                                                  #f
                                                  _g262712_
                                                  _g262716_))
                                       (gxc#apply-collect-proof-bindings__%
                                        #f
                                        _g262712_)))))
                            ((or (##eq? (##car _g262719_) '#!key)
                                 (##eq? (##car _g262719_) '#!rest))
                             (##apply keyword-dispatch
                                      _g262714_
                                      _g262713_
                                      _g262716_))
                            (else (_g262717_ (##cdr _g262719_) _g262719_))))
                    (##apply gxc#apply-collect-proof-bindings__%
                             _g262714_
                             (symbolic-table-ref
                              _g262714_
                              'visit:
                              absent-value)
                             (if (##eq? _g262716_ '#!missing-argument)
                                 _g262715_
                                 (##cons _g262716_ _g262715_)))))))
      _g262713_))
  (define gxc#apply-collect-proof-bindings
    (lambda _%$%args261549261591%_
      (gxc#apply-collect-proof-bindings__@ '#(visit:) _%$%args261549261591%_)))
  (define gxc#collect-proof-define-values%
    (lambda (_%self261529%_ _%stx261530%_)
      (let* ((_%self261532%_ _%self261529%_)
             (_%stx261535%_ _%stx261530%_)
             (_%self261539%_ _%self261532%_))
        (gxc#__visit-proof-define-values% _%self261539%_ _%stx261535%_))
      (gxc#apply-define-values% _%self261529%_ _%stx261530%_)))
  (define gxc#collect-proof-setq%
    (lambda (_%self261511%_ _%stx261512%_)
      (let* ((_%self261514%_ _%self261511%_)
             (_%stx261517%_ _%stx261512%_)
             (_%self261521%_ _%self261514%_))
        (gxc#__visit-proof-setq% _%self261521%_ _%stx261517%_))
      (gxc#apply-body-setq% _%self261511%_ _%stx261512%_)))
  (define gxc#__collect-proof-let-values%
    (lambda (_%self261346%_ _%stx261347%_)
      (let* ((_%self261356%_ _%self261346%_)
             (_%$%g261368261403%_
              (lambda (_%$%g261369261400%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g261369261400%_))))
             (_%$%g261367261508%_
              (lambda (_%$%g261369261406%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g261369261406%_))
                    (let ((_%$%e261373261408%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g261369261406%_))))
                      (let ((_%$%hd261374261411%_ (##car _%$%e261373261408%_))
                            (_%$%tl261375261413%_ (##cdr _%$%e261373261408%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl261375261413%_))
                            (let ((_%$%e261376261416%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl261375261413%_))))
                              (let ((_%$%hd261377261419%_
                                     (##car _%$%e261376261416%_))
                                    (_%$%tl261378261421%_
                                     (##cdr _%$%e261376261416%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd261377261419%_))
                                    (let ((_g262723_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice
                                              _%$%hd261377261419%_
                                              '0))))
                                      (begin
                                        #!void
                                        (let ((_%$%target261379261424%_
                                               (##values-ref _g262723_ 0))
                                              (_%$%tl261381261426%_
                                               (##values-ref _g262723_ 1)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl261381261426%_))
                                              (letrec ((_%$%loop261382261429%_
                                                        (lambda (_%$%hd261380261432%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%rhs261386261434%_
                         _%$%hd261387261435%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%hd261380261432%_))
                      (let ((_%$%e261383261437%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd261380261432%_))))
                        (let ((_%$%lp-hd261384261440%_
                               (##car _%$%e261383261437%_))
                              (_%$%lp-tl261385261442%_
                               (##cdr _%$%e261383261437%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%lp-hd261384261440%_))
                              (let ((_%$%e261390261445%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%lp-hd261384261440%_))))
                                (let ((_%$%hd261391261448%_
                                       (##car _%$%e261390261445%_))
                                      (_%$%tl261392261450%_
                                       (##cdr _%$%e261390261445%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl261392261450%_))
                                      (let ((_%$%e261393261453%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl261392261450%_))))
                                        (let ((_%$%hd261394261456%_
                                               (##car _%$%e261393261453%_))
                                              (_%$%tl261395261458%_
                                               (##cdr _%$%e261393261453%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl261395261458%_))
                                              (let ((__tmp262725
                                                     (cons _%$%hd261394261456%_
                                                           _%$%rhs261386261434%_))
                                                    (__tmp262724
                                                     (cons _%$%hd261391261448%_
                                                           _%$%hd261387261435%_)))
                                                (declare (not safe))
                                                (_%$%loop261382261429%_
                                                 _%$%lp-tl261385261442%_
                                                 __tmp262725
                                                 __tmp262724))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g261368261403%_
                                                 _%$%g261369261406%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g261368261403%_
                                         _%$%g261369261406%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g261368261403%_ _%$%g261369261406%_)))))
                      (let ((_%$%rhs261388261461%_
                             (reverse _%$%rhs261386261434%_))
                            (_%$%hd261389261462%_
                             (reverse _%$%hd261387261435%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl261378261421%_))
                            (let ((_%$%e261396261464%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl261378261421%_))))
                              (let ((_%$%hd261397261467%_
                                     (##car _%$%e261396261464%_))
                                    (_%$%tl261398261469%_
                                     (##cdr _%$%e261396261464%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl261398261469%_))
                                    (let ()
                                      (for-each
                                       (let ()
                                         (##fast-call
                                          unchecked-slot-ref
                                          _%self261356%_
                                          'visit))
                                       (let ((__tmp262726
                                              (lambda (_%$%g261493261496%_
                                                       _%$%g261494261498%_)
                                                (cons _%$%g261493261496%_
                                                      _%$%g261494261498%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp262726
                                          '()
                                          _%$%hd261389261462%_))
                                       (let ((__tmp262727
                                              (lambda (_%$%g261500261503%_
                                                       _%$%g261501261505%_)
                                                (cons _%$%g261500261503%_
                                                      _%$%g261501261505%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp262727
                                          '()
                                          _%$%rhs261388261461%_)))
                                      (gxc#apply-body-let-values%
                                       _%self261356%_
                                       _%stx261347%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g261368261403%_
                                       _%$%g261369261406%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g261368261403%_ _%$%g261369261406%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop261382261429%_
                                                   _%$%target261379261424%_
                                                   '()
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g261368261403%_
                                                 _%$%g261369261406%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g261368261403%_
                                       _%$%g261369261406%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g261368261403%_ _%$%g261369261406%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g261368261403%_ _%$%g261369261406%_))))))
        (declare (not safe))
        (_%$%g261367261508%_ _%stx261347%_))))
  (define gxc#collect-proof-let-values%
    (lambda (_%self261324%_ _%stx261325%_)
      (let ((_%self261334%_ _%self261324%_))
        (gxc#__collect-proof-let-values% _%self261334%_ _%stx261325%_))))
  (define gxc#::basic-xform-expression::t
    (let ((__tmp262728 (list)))
      (##fast-call
       make-class-type
       'gxc#::basic-xform-expression::t
       '::basic-xform-expression
       __tmp262728
       '()
       '()
       '#f)))
  (define gxc#::basic-xform-expression?
    (let ()
      (##fast-call __make-class-predicate gxc#::basic-xform-expression::t)))
  (define gxc#make-::basic-xform-expression
    (lambda _%$args261321%_
      (##apply make-instance gxc#::basic-xform-expression::t _%$args261321%_)))
  (define gxc#::basic-xform-expression-bind-methods!
    (let ((__tmp262729
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#begin-annotation
                gxc#xform-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#lambda
                gxc#xform-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#case-lambda
                gxc#xform-case-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#let-values
                gxc#xform-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#letrec-values
                gxc#xform-letrec-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#letrec*-values
                gxc#xform-letrec-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#quote
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#quote-syntax
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#call
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#call-unchecked
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#if
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#ref
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#set!
                gxc#xform-setq%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-instance?
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-direct-instance?
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-ref
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-set!
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-direct-ref
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-direct-set!
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-unchecked-ref
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-unchecked-set!
                gxc#xform-operands))
             (let ()
               (##fast-call __seal-class! gxc#::basic-xform-expression::t)))))
      (##fast-call make-atomic-promise __tmp262729)))
  (define gxc#::basic-xform::t
    (let ((__tmp262730
           (list gxc#::basic-xform-expression::t gxc#::identity::t)))
      (##fast-call
       make-class-type
       'gxc#::basic-xform::t
       '::basic-xform
       __tmp262730
       '()
       '()
       '#f)))
  (define gxc#::basic-xform?
    (let () (##fast-call __make-class-predicate gxc#::basic-xform::t)))
  (define gxc#make-::basic-xform
    (lambda _%$args261317%_
      (##apply make-instance gxc#::basic-xform::t _%$args261317%_)))
  (define gxc#::basic-xform-bind-methods!
    (let ((__tmp262731
           (lambda ()
             (force gxc#::basic-xform-expression-bind-methods!)
             (force gxc#::identity-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform::t
                '%#begin
                gxc#xform-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform::t
                '%#begin-syntax
                gxc#xform-begin-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform::t
                '%#module
                gxc#xform-module%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform::t
                '%#define-values
                gxc#xform-define-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform::t
                '%#define-syntax
                gxc#xform-define-syntax%))
             (let () (##fast-call __seal-class! gxc#::basic-xform::t)))))
      (##fast-call make-atomic-promise __tmp262731)))
  (define gxc#apply-begin%
    (lambda (_%self261273%_ _%stx261274%_)
      (let* ((_%$%g261276261286%_
              (lambda (_%$%g261277261283%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g261277261283%_))))
             (_%$%g261275261313%_
              (lambda (_%$%g261277261289%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g261277261289%_))
                    (let ((_%$%e261279261291%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g261277261289%_))))
                      (let ((_%$%hd261280261294%_ (##car _%$%e261279261291%_))
                            (_%$%tl261281261296%_ (##cdr _%$%e261279261291%_)))
                        (for-each
                         (lambda (_%$%g261308261310%_)
                           (gxc#compile-e__1
                            _%self261273%_
                            _%$%g261308261310%_))
                         (let ()
                           (##fast-call gx#stx-e _%$%tl261281261296%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g261276261286%_ _%$%g261277261289%_))))))
        (declare (not safe))
        (_%$%g261275261313%_ _%stx261274%_))))
  (define gxc#apply-last-begin%
    (lambda (_%self261234%_ _%stx261235%_)
      (let* ((_%$%g261237261247%_
              (lambda (_%$%g261238261244%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g261238261244%_))))
             (_%$%g261236261270%_
              (lambda (_%$%g261238261250%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g261238261250%_))
                    (let ((_%$%e261240261252%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g261238261250%_))))
                      (let ((_%$%hd261241261255%_ (##car _%$%e261240261252%_))
                            (_%$%tl261242261257%_ (##cdr _%$%e261240261252%_)))
                        (gxc#compile-e__1
                         _%self261234%_
                         (last _%$%tl261242261257%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g261237261247%_ _%$%g261238261250%_))))))
        (declare (not safe))
        (_%$%g261236261270%_ _%stx261235%_))))
  (define gxc#apply-begin-syntax%
    (lambda (_%self261230%_ _%stx261231%_)
      (let ((__tmp262733
             (lambda () (gxc#apply-begin% _%self261230%_ _%stx261231%_)))
            (__tmp262732
             (fx+ (let () (declare (not safe)) (gx#current-expander-phi)) '1)))
        (##fast-call
         call-with-parameters__1
         __tmp262733
         gx#current-expander-phi
         __tmp262732))))
  (define gxc#apply-module%
    (lambda (_%self261169%_ _%stx261170%_)
      (let* ((_%$%g261172261186%_
              (lambda (_%$%g261173261183%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g261173261183%_))))
             (_%$%g261171261227%_
              (lambda (_%$%g261173261189%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g261173261189%_))
                    (let ((_%$%e261176261191%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g261173261189%_))))
                      (let ((_%$%hd261177261194%_ (##car _%$%e261176261191%_))
                            (_%$%tl261178261196%_ (##cdr _%$%e261176261191%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl261178261196%_))
                            (let ((_%$%e261179261199%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl261178261196%_))))
                              (let ((_%$%hd261180261202%_
                                     (##car _%$%e261179261199%_))
                                    (_%$%tl261181261204%_
                                     (##cdr _%$%e261179261199%_)))
                                (let* ((_%ctx261221%_
                                        (let ()
                                          (##fast-call
                                           gxc#compile-syntax-local-e__0
                                           _%$%hd261180261202%_)))
                                       (_%ctx-stx261223%_
                                        (##structure-ref
                                         _%ctx261221%_
                                         '11
                                         gx#module-context::t
                                         '#f))
                                       (__tmp262734
                                        (lambda ()
                                          (gxc#compile-e__1
                                           _%self261169%_
                                           _%ctx-stx261223%_))))
                                  (##fast-call
                                   call-with-parameters__1
                                   __tmp262734
                                   gx#current-expander-context
                                   _%ctx261221%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g261172261186%_ _%$%g261173261189%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g261172261186%_ _%$%g261173261189%_))))))
        (declare (not safe))
        (_%$%g261171261227%_ _%stx261170%_))))
  (define gxc#apply-begin-annotation%
    (lambda (_%self261101%_ _%stx261102%_)
      (let* ((_%$%g261104261121%_
              (lambda (_%$%g261105261118%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g261105261118%_))))
             (_%$%g261103261166%_
              (lambda (_%$%g261105261124%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g261105261124%_))
                    (let ((_%$%e261108261126%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g261105261124%_))))
                      (let ((_%$%hd261109261129%_ (##car _%$%e261108261126%_))
                            (_%$%tl261110261131%_ (##cdr _%$%e261108261126%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl261110261131%_))
                            (let ((_%$%e261111261134%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl261110261131%_))))
                              (let ((_%$%hd261112261137%_
                                     (##car _%$%e261111261134%_))
                                    (_%$%tl261113261139%_
                                     (##cdr _%$%e261111261134%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl261113261139%_))
                                    (let ((_%$%e261114261142%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl261113261139%_))))
                                      (let ((_%$%hd261115261145%_
                                             (##car _%$%e261114261142%_))
                                            (_%$%tl261116261147%_
                                             (##cdr _%$%e261114261142%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl261116261147%_))
                                            (gxc#compile-e__1
                                             _%self261101%_
                                             _%$%hd261115261145%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g261104261121%_
                                               _%$%g261105261124%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g261104261121%_
                                       _%$%g261105261124%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g261104261121%_ _%$%g261105261124%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g261104261121%_ _%$%g261105261124%_))))))
        (declare (not safe))
        (_%$%g261103261166%_ _%stx261102%_))))
  (define gxc#apply-define-values%
    (lambda (_%self261033%_ _%stx261034%_)
      (let* ((_%$%g261036261053%_
              (lambda (_%$%g261037261050%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g261037261050%_))))
             (_%$%g261035261098%_
              (lambda (_%$%g261037261056%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g261037261056%_))
                    (let ((_%$%e261040261058%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g261037261056%_))))
                      (let ((_%$%hd261041261061%_ (##car _%$%e261040261058%_))
                            (_%$%tl261042261063%_ (##cdr _%$%e261040261058%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl261042261063%_))
                            (let ((_%$%e261043261066%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl261042261063%_))))
                              (let ((_%$%hd261044261069%_
                                     (##car _%$%e261043261066%_))
                                    (_%$%tl261045261071%_
                                     (##cdr _%$%e261043261066%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl261045261071%_))
                                    (let ((_%$%e261046261074%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl261045261071%_))))
                                      (let ((_%$%hd261047261077%_
                                             (##car _%$%e261046261074%_))
                                            (_%$%tl261048261079%_
                                             (##cdr _%$%e261046261074%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl261048261079%_))
                                            (gxc#compile-e__1
                                             _%self261033%_
                                             _%$%hd261047261077%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g261036261053%_
                                               _%$%g261037261056%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g261036261053%_
                                       _%$%g261037261056%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g261036261053%_ _%$%g261037261056%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g261036261053%_ _%$%g261037261056%_))))))
        (declare (not safe))
        (_%$%g261035261098%_ _%stx261034%_))))
  (define gxc#apply-define-syntax%
    (lambda (_%self260964%_ _%stx260965%_)
      (let* ((_%$%g260967260984%_
              (lambda (_%$%g260968260981%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g260968260981%_))))
             (_%$%g260966261030%_
              (lambda (_%$%g260968260987%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g260968260987%_))
                    (let ((_%$%e260971260989%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g260968260987%_))))
                      (let ((_%$%hd260972260992%_ (##car _%$%e260971260989%_))
                            (_%$%tl260973260994%_ (##cdr _%$%e260971260989%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl260973260994%_))
                            (let ((_%$%e260974260997%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl260973260994%_))))
                              (let ((_%$%hd260975261000%_
                                     (##car _%$%e260974260997%_))
                                    (_%$%tl260976261002%_
                                     (##cdr _%$%e260974260997%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl260976261002%_))
                                    (let ((_%$%e260977261005%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl260976261002%_))))
                                      (let ((_%$%hd260978261008%_
                                             (##car _%$%e260977261005%_))
                                            (_%$%tl260979261010%_
                                             (##cdr _%$%e260977261005%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl260979261010%_))
                                            (let ((__tmp262736
                                                   (lambda ()
                                                     (gxc#compile-e__1
                                                      _%self260964%_
                                                      _%$%hd260978261008%_)))
                                                  (__tmp262735
                                                   (fx+ (let ()
                                                          (declare (not safe))
                                                          (gx#current-expander-phi))
                                                        '1)))
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp262736
                                               gx#current-expander-phi
                                               __tmp262735))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g260967260984%_
                                               _%$%g260968260987%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g260967260984%_
                                       _%$%g260968260987%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g260967260984%_ _%$%g260968260987%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g260967260984%_ _%$%g260968260987%_))))))
        (declare (not safe))
        (_%$%g260966261030%_ _%stx260965%_))))
  (define gxc#apply-body-lambda%
    (lambda (_%self260896%_ _%stx260897%_)
      (let* ((_%$%g260899260916%_
              (lambda (_%$%g260900260913%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g260900260913%_))))
             (_%$%g260898260961%_
              (lambda (_%$%g260900260919%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g260900260919%_))
                    (let ((_%$%e260903260921%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g260900260919%_))))
                      (let ((_%$%hd260904260924%_ (##car _%$%e260903260921%_))
                            (_%$%tl260905260926%_ (##cdr _%$%e260903260921%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl260905260926%_))
                            (let ((_%$%e260906260929%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl260905260926%_))))
                              (let ((_%$%hd260907260932%_
                                     (##car _%$%e260906260929%_))
                                    (_%$%tl260908260934%_
                                     (##cdr _%$%e260906260929%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl260908260934%_))
                                    (let ((_%$%e260909260937%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl260908260934%_))))
                                      (let ((_%$%hd260910260940%_
                                             (##car _%$%e260909260937%_))
                                            (_%$%tl260911260942%_
                                             (##cdr _%$%e260909260937%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl260911260942%_))
                                            (gxc#compile-e__1
                                             _%self260896%_
                                             _%$%hd260910260940%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g260899260916%_
                                               _%$%g260900260919%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g260899260916%_
                                       _%$%g260900260919%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g260899260916%_ _%$%g260900260919%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g260899260916%_ _%$%g260900260919%_))))))
        (declare (not safe))
        (_%$%g260898260961%_ _%stx260897%_))))
  (define gxc#apply-body-case-lambda%
    (lambda (_%self260782%_ _%stx260783%_)
      (let* ((_%$%g260785260813%_
              (lambda (_%$%g260786260810%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g260786260810%_))))
             (_%$%g260784260893%_
              (lambda (_%$%g260786260816%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g260786260816%_))
                    (let ((_%$%e260789260818%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g260786260816%_))))
                      (let ((_%$%hd260790260821%_ (##car _%$%e260789260818%_))
                            (_%$%tl260791260823%_ (##cdr _%$%e260789260818%_)))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl260791260823%_))
                            (let ((_g262737_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice
                                      _%$%tl260791260823%_
                                      '0))))
                              (begin
                                #!void
                                (let ((_%$%target260792260826%_
                                       (##values-ref _g262737_ 0))
                                      (_%$%tl260794260828%_
                                       (##values-ref _g262737_ 1)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl260794260828%_))
                                      (letrec ((_%$%loop260795260831%_
                                                (lambda (_%$%hd260793260834%_
                                                         _%$%body260799260836%_
                                                         _%$%hd260800260837%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd260793260834%_))
                                                      (let ((_%$%e260796260839%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd260793260834%_))))
                                                        (let ((_%$%lp-hd260797260842%_
                                                               (##car _%$%e260796260839%_))
                                                              (_%$%lp-tl260798260844%_
                                                               (##cdr _%$%e260796260839%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%lp-hd260797260842%_))
                      (let ((_%$%e260803260847%_
                             (let ()
                               (##fast-call
                                gx#stx-e
                                _%$%lp-hd260797260842%_))))
                        (let ((_%$%hd260804260850%_
                               (##car _%$%e260803260847%_))
                              (_%$%tl260805260852%_
                               (##cdr _%$%e260803260847%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl260805260852%_))
                              (let ((_%$%e260806260855%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl260805260852%_))))
                                (let ((_%$%hd260807260858%_
                                       (##car _%$%e260806260855%_))
                                      (_%$%tl260808260860%_
                                       (##cdr _%$%e260806260855%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl260808260860%_))
                                      (let ((__tmp262739
                                             (cons _%$%hd260807260858%_
                                                   _%$%body260799260836%_))
                                            (__tmp262738
                                             (cons _%$%hd260804260850%_
                                                   _%$%hd260800260837%_)))
                                        (declare (not safe))
                                        (_%$%loop260795260831%_
                                         _%$%lp-tl260798260844%_
                                         __tmp262739
                                         __tmp262738))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g260785260813%_
                                         _%$%g260786260816%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g260785260813%_ _%$%g260786260816%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g260785260813%_ _%$%g260786260816%_)))))
              (let ((_%$%body260801260863%_ (reverse _%$%body260799260836%_))
                    (_%$%hd260802260864%_ (reverse _%$%hd260800260837%_)))
                (for-each
                 (lambda (_%$%g260881260883%_)
                   (gxc#compile-e__1 _%self260782%_ _%$%g260881260883%_))
                 (let ((__tmp262740
                        (lambda (_%$%g260885260888%_ _%$%g260886260890%_)
                          (cons _%$%g260885260888%_ _%$%g260886260890%_))))
                   (##fast-call
                    foldr__0
                    __tmp262740
                    '()
                    _%$%body260801260863%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop260795260831%_
                                           _%$%target260792260826%_
                                           '()
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g260785260813%_
                                         _%$%g260786260816%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g260785260813%_ _%$%g260786260816%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g260785260813%_ _%$%g260786260816%_))))))
        (declare (not safe))
        (_%$%g260784260893%_ _%stx260783%_))))
  (define gxc#apply-body-let-values%
    (lambda (_%self260639%_ _%stx260640%_)
      (let* ((_%$%g260642260677%_
              (lambda (_%$%g260643260674%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g260643260674%_))))
             (_%$%g260641260779%_
              (lambda (_%$%g260643260680%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g260643260680%_))
                    (let ((_%$%e260647260682%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g260643260680%_))))
                      (let ((_%$%hd260648260685%_ (##car _%$%e260647260682%_))
                            (_%$%tl260649260687%_ (##cdr _%$%e260647260682%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl260649260687%_))
                            (let ((_%$%e260650260690%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl260649260687%_))))
                              (let ((_%$%hd260651260693%_
                                     (##car _%$%e260650260690%_))
                                    (_%$%tl260652260695%_
                                     (##cdr _%$%e260650260690%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd260651260693%_))
                                    (let ((_g262741_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice
                                              _%$%hd260651260693%_
                                              '0))))
                                      (begin
                                        #!void
                                        (let ((_%$%target260653260698%_
                                               (##values-ref _g262741_ 0))
                                              (_%$%tl260655260700%_
                                               (##values-ref _g262741_ 1)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl260655260700%_))
                                              (letrec ((_%$%loop260656260703%_
                                                        (lambda (_%$%hd260654260706%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%expr260660260708%_
                         _%$%hd260661260709%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%hd260654260706%_))
                      (let ((_%$%e260657260711%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd260654260706%_))))
                        (let ((_%$%lp-hd260658260714%_
                               (##car _%$%e260657260711%_))
                              (_%$%lp-tl260659260716%_
                               (##cdr _%$%e260657260711%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%lp-hd260658260714%_))
                              (let ((_%$%e260664260719%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%lp-hd260658260714%_))))
                                (let ((_%$%hd260665260722%_
                                       (##car _%$%e260664260719%_))
                                      (_%$%tl260666260724%_
                                       (##cdr _%$%e260664260719%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl260666260724%_))
                                      (let ((_%$%e260667260727%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl260666260724%_))))
                                        (let ((_%$%hd260668260730%_
                                               (##car _%$%e260667260727%_))
                                              (_%$%tl260669260732%_
                                               (##cdr _%$%e260667260727%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl260669260732%_))
                                              (let ((__tmp262743
                                                     (cons _%$%hd260668260730%_
                                                           _%$%expr260660260708%_))
                                                    (__tmp262742
                                                     (cons _%$%hd260665260722%_
                                                           _%$%hd260661260709%_)))
                                                (declare (not safe))
                                                (_%$%loop260656260703%_
                                                 _%$%lp-tl260659260716%_
                                                 __tmp262743
                                                 __tmp262742))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g260642260677%_
                                                 _%$%g260643260680%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g260642260677%_
                                         _%$%g260643260680%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g260642260677%_ _%$%g260643260680%_)))))
                      (let ((_%$%expr260662260735%_
                             (reverse _%$%expr260660260708%_))
                            (_%$%hd260663260736%_
                             (reverse _%$%hd260661260709%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl260652260695%_))
                            (let ((_%$%e260670260738%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl260652260695%_))))
                              (let ((_%$%hd260671260741%_
                                     (##car _%$%e260670260738%_))
                                    (_%$%tl260672260743%_
                                     (##cdr _%$%e260670260738%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl260672260743%_))
                                    (for-each
                                     (lambda (_%$%g260767260769%_)
                                       (gxc#compile-e__1
                                        _%self260639%_
                                        _%$%g260767260769%_))
                                     (let ((__tmp262745
                                            (lambda (_%$%g260771260774%_
                                                     _%$%g260772260776%_)
                                              (cons _%$%g260771260774%_
                                                    _%$%g260772260776%_)))
                                           (__tmp262744
                                            (cons _%$%hd260671260741%_ '())))
                                       (##fast-call
                                        foldr__0
                                        __tmp262745
                                        __tmp262744
                                        _%$%expr260662260735%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g260642260677%_
                                       _%$%g260643260680%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g260642260677%_ _%$%g260643260680%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop260656260703%_
                                                   _%$%target260653260698%_
                                                   '()
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g260642260677%_
                                                 _%$%g260643260680%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g260642260677%_
                                       _%$%g260643260680%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g260642260677%_ _%$%g260643260680%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g260642260677%_ _%$%g260643260680%_))))))
        (declare (not safe))
        (_%$%g260641260779%_ _%stx260640%_))))
  (define gxc#apply-body-last-let-values%
    (lambda (_%self260584%_ _%stx260585%_)
      (let* ((_%$%g260587260601%_
              (lambda (_%$%g260588260598%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g260588260598%_))))
             (_%$%g260586260636%_
              (lambda (_%$%g260588260604%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g260588260604%_))
                    (let ((_%$%e260591260606%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g260588260604%_))))
                      (let ((_%$%hd260592260609%_ (##car _%$%e260591260606%_))
                            (_%$%tl260593260611%_ (##cdr _%$%e260591260606%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl260593260611%_))
                            (let ((_%$%e260594260614%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl260593260611%_))))
                              (let ((_%$%hd260595260617%_
                                     (##car _%$%e260594260614%_))
                                    (_%$%tl260596260619%_
                                     (##cdr _%$%e260594260614%_)))
                                (gxc#compile-e__1
                                 _%self260584%_
                                 (last _%$%tl260596260619%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g260587260601%_ _%$%g260588260604%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g260587260601%_ _%$%g260588260604%_))))))
        (declare (not safe))
        (_%$%g260586260636%_ _%stx260585%_))))
  (define gxc#apply-body-setq%
    (lambda (_%self260516%_ _%stx260517%_)
      (let* ((_%$%g260519260536%_
              (lambda (_%$%g260520260533%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g260520260533%_))))
             (_%$%g260518260581%_
              (lambda (_%$%g260520260539%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g260520260539%_))
                    (let ((_%$%e260523260541%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g260520260539%_))))
                      (let ((_%$%hd260524260544%_ (##car _%$%e260523260541%_))
                            (_%$%tl260525260546%_ (##cdr _%$%e260523260541%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl260525260546%_))
                            (let ((_%$%e260526260549%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl260525260546%_))))
                              (let ((_%$%hd260527260552%_
                                     (##car _%$%e260526260549%_))
                                    (_%$%tl260528260554%_
                                     (##cdr _%$%e260526260549%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl260528260554%_))
                                    (let ((_%$%e260529260557%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl260528260554%_))))
                                      (let ((_%$%hd260530260560%_
                                             (##car _%$%e260529260557%_))
                                            (_%$%tl260531260562%_
                                             (##cdr _%$%e260529260557%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl260531260562%_))
                                            (gxc#compile-e__1
                                             _%self260516%_
                                             _%$%hd260530260560%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g260519260536%_
                                               _%$%g260520260539%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g260519260536%_
                                       _%$%g260520260539%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g260519260536%_ _%$%g260520260539%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g260519260536%_ _%$%g260520260539%_))))))
        (declare (not safe))
        (_%$%g260518260581%_ _%stx260517%_))))
  (define gxc#apply-operands
    (lambda (_%self260431%_ _%stx260432%_)
      (let* ((_%$%g260434260453%_
              (lambda (_%$%g260435260450%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g260435260450%_))))
             (_%$%g260433260513%_
              (lambda (_%$%g260435260456%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g260435260456%_))
                    (let ((_%$%e260437260458%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g260435260456%_))))
                      (let ((_%$%hd260438260461%_ (##car _%$%e260437260458%_))
                            (_%$%tl260439260463%_ (##cdr _%$%e260437260458%_)))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl260439260463%_))
                            (let ((_g262746_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice
                                      _%$%tl260439260463%_
                                      '0))))
                              (begin
                                #!void
                                (let ((_%$%target260440260466%_
                                       (##values-ref _g262746_ 0))
                                      (_%$%tl260442260468%_
                                       (##values-ref _g262746_ 1)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl260442260468%_))
                                      (letrec ((_%$%loop260443260471%_
                                                (lambda (_%$%hd260441260474%_
                                                         _%$%rands260447260476%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd260441260474%_))
                                                      (let ((_%$%e260444260478%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd260441260474%_))))
                                                        (let ((_%$%lp-hd260445260481%_
                                                               (##car _%$%e260444260478%_))
                                                              (_%$%lp-tl260446260483%_
                                                               (##cdr _%$%e260444260478%_)))
                                                          (let ((__tmp262747
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd260445260481%_
                               _%$%rands260447260476%_)))
                    (declare (not safe))
                    (_%$%loop260443260471%_
                     _%$%lp-tl260446260483%_
                     __tmp262747))))
              (let ((_%$%rands260448260486%_
                     (reverse _%$%rands260447260476%_)))
                (for-each
                 (lambda (_%$%g260501260503%_)
                   (gxc#compile-e__1 _%self260431%_ _%$%g260501260503%_))
                 (let ((__tmp262748
                        (lambda (_%$%g260505260508%_ _%$%g260506260510%_)
                          (cons _%$%g260505260508%_ _%$%g260506260510%_))))
                   (##fast-call
                    foldr__0
                    __tmp262748
                    '()
                    _%$%rands260448260486%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop260443260471%_
                                           _%$%target260440260466%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g260434260453%_
                                         _%$%g260435260456%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g260434260453%_ _%$%g260435260456%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g260434260453%_ _%$%g260435260456%_))))))
        (declare (not safe))
        (_%$%g260433260513%_ _%stx260432%_))))
  (define gxc#xform-wrap-source
    (lambda (_%stx260428%_ _%src-stx260429%_)
      (let ((__tmp262749
             (let () (##fast-call gx#stx-source _%src-stx260429%_))))
        (##fast-call gx#stx-wrap-source _%stx260428%_ __tmp262749))))
  (define gxc#xform-wrap-apply
    (lambda (_%stx260424%_ _%src-stx260425%_ _%ctx260426%_)
      (gxc#compile-e__1
       _%ctx260426%_
       (gxc#xform-wrap-source _%stx260424%_ _%src-stx260425%_))))
  (define gxc#xform-begin%
    (lambda (_%self260379%_ _%stx260380%_)
      (let* ((_%$%g260382260392%_
              (lambda (_%$%g260383260389%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g260383260389%_))))
             (_%$%g260381260421%_
              (lambda (_%$%g260383260395%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g260383260395%_))
                    (let ((_%$%e260385260397%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g260383260395%_))))
                      (let ((_%$%hd260386260400%_ (##car _%$%e260385260397%_))
                            (_%$%tl260387260402%_ (##cdr _%$%e260385260397%_)))
                        (let ((_%forms260419%_
                               (map (lambda (_%$%g260414260416%_)
                                      (gxc#compile-e__1
                                       _%self260379%_
                                       _%$%g260414260416%_))
                                    _%$%tl260387260402%_)))
                          (gxc#xform-wrap-source
                           (cons '%#begin _%forms260419%_)
                           _%stx260380%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g260382260392%_ _%$%g260383260395%_))))))
        (declare (not safe))
        (_%$%g260381260421%_ _%stx260380%_))))
  (define gxc#xform-begin-syntax%
    (lambda (_%self260333%_ _%stx260334%_)
      (let* ((_%$%g260336260346%_
              (lambda (_%$%g260337260343%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g260337260343%_))))
             (_%$%g260335260376%_
              (lambda (_%$%g260337260349%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g260337260349%_))
                    (let ((_%$%e260339260351%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g260337260349%_))))
                      (let ((_%$%hd260340260354%_ (##car _%$%e260339260351%_))
                            (_%$%tl260341260356%_ (##cdr _%$%e260339260351%_)))
                        (let ((__tmp262751
                               (lambda ()
                                 (let ((_%forms260374%_
                                        (map (lambda (_%$%g260369260371%_)
                                               (gxc#compile-e__1
                                                _%self260333%_
                                                _%$%g260369260371%_))
                                             _%$%tl260341260356%_)))
                                   (gxc#xform-wrap-source
                                    (cons '%#begin-syntax _%forms260374%_)
                                    _%stx260334%_))))
                              (__tmp262750
                               (fx+ (let ()
                                      (declare (not safe))
                                      (gx#current-expander-phi))
                                    '1)))
                          (##fast-call
                           call-with-parameters__1
                           __tmp262751
                           gx#current-expander-phi
                           __tmp262750))))
                    (let ()
                      (declare (not safe))
                      (_%$%g260336260346%_ _%$%g260337260349%_))))))
        (declare (not safe))
        (_%$%g260335260376%_ _%stx260334%_))))
  (define gxc#xform-module%
    (lambda (_%self260270%_ _%stx260271%_)
      (let* ((_%$%g260273260287%_
              (lambda (_%$%g260274260284%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g260274260284%_))))
             (_%$%g260272260330%_
              (lambda (_%$%g260274260290%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g260274260290%_))
                    (let ((_%$%e260277260292%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g260274260290%_))))
                      (let ((_%$%hd260278260295%_ (##car _%$%e260277260292%_))
                            (_%$%tl260279260297%_ (##cdr _%$%e260277260292%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl260279260297%_))
                            (let ((_%$%e260280260300%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl260279260297%_))))
                              (let ((_%$%hd260281260303%_
                                     (##car _%$%e260280260300%_))
                                    (_%$%tl260282260305%_
                                     (##cdr _%$%e260280260300%_)))
                                (let* ((_%ctx260322%_
                                        (let ()
                                          (##fast-call
                                           gxc#compile-syntax-local-e__0
                                           _%$%hd260281260303%_)))
                                       (_%code260324%_
                                        (##structure-ref
                                         _%ctx260322%_
                                         '11
                                         gx#module-context::t
                                         '#f))
                                       (_%code260327%_
                                        (let ((__tmp262752
                                               (lambda ()
                                                 (gxc#compile-e__1
                                                  _%self260270%_
                                                  _%code260324%_))))
                                          (##fast-call
                                           call-with-parameters__1
                                           __tmp262752
                                           gx#current-expander-context
                                           _%ctx260322%_))))
                                  (##structure-set!
                                   _%ctx260322%_
                                   _%code260327%_
                                   '11
                                   gx#module-context::t
                                   '#f)
                                  (gxc#xform-wrap-source
                                   (cons '%#module
                                         (cons _%$%hd260281260303%_
                                               (cons _%code260327%_ '())))
                                   _%stx260271%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g260273260287%_ _%$%g260274260290%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g260273260287%_ _%$%g260274260290%_))))))
        (declare (not safe))
        (_%$%g260272260330%_ _%stx260271%_))))
  (define gxc#xform-define-values%
    (lambda (_%self260200%_ _%stx260201%_)
      (let* ((_%$%g260203260220%_
              (lambda (_%$%g260204260217%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g260204260217%_))))
             (_%$%g260202260267%_
              (lambda (_%$%g260204260223%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g260204260223%_))
                    (let ((_%$%e260207260225%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g260204260223%_))))
                      (let ((_%$%hd260208260228%_ (##car _%$%e260207260225%_))
                            (_%$%tl260209260230%_ (##cdr _%$%e260207260225%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl260209260230%_))
                            (let ((_%$%e260210260233%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl260209260230%_))))
                              (let ((_%$%hd260211260236%_
                                     (##car _%$%e260210260233%_))
                                    (_%$%tl260212260238%_
                                     (##cdr _%$%e260210260233%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl260212260238%_))
                                    (let ((_%$%e260213260241%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl260212260238%_))))
                                      (let ((_%$%hd260214260244%_
                                             (##car _%$%e260213260241%_))
                                            (_%$%tl260215260246%_
                                             (##cdr _%$%e260213260241%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl260215260246%_))
                                            (let ((_%expr260265%_
                                                   (gxc#compile-e__1
                                                    _%self260200%_
                                                    _%$%hd260214260244%_)))
                                              (gxc#xform-wrap-source
                                               (cons '%#define-values
                                                     (cons _%$%hd260211260236%_
                                                           (cons _%expr260265%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%stx260201%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g260203260220%_
                                               _%$%g260204260223%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g260203260220%_
                                       _%$%g260204260223%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g260203260220%_ _%$%g260204260223%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g260203260220%_ _%$%g260204260223%_))))))
        (declare (not safe))
        (_%$%g260202260267%_ _%stx260201%_))))
  (define gxc#xform-define-syntax%
    (lambda (_%self260129%_ _%stx260130%_)
      (let* ((_%$%g260132260149%_
              (lambda (_%$%g260133260146%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g260133260146%_))))
             (_%$%g260131260197%_
              (lambda (_%$%g260133260152%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g260133260152%_))
                    (let ((_%$%e260136260154%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g260133260152%_))))
                      (let ((_%$%hd260137260157%_ (##car _%$%e260136260154%_))
                            (_%$%tl260138260159%_ (##cdr _%$%e260136260154%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl260138260159%_))
                            (let ((_%$%e260139260162%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl260138260159%_))))
                              (let ((_%$%hd260140260165%_
                                     (##car _%$%e260139260162%_))
                                    (_%$%tl260141260167%_
                                     (##cdr _%$%e260139260162%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl260141260167%_))
                                    (let ((_%$%e260142260170%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl260141260167%_))))
                                      (let ((_%$%hd260143260173%_
                                             (##car _%$%e260142260170%_))
                                            (_%$%tl260144260175%_
                                             (##cdr _%$%e260142260170%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl260144260175%_))
                                            (let ((__tmp262754
                                                   (lambda ()
                                                     (let ((_%expr260195%_
                                                            (gxc#compile-e__1
                                                             _%self260129%_
                                                             _%$%hd260143260173%_)))
                                                       (gxc#xform-wrap-source
                                                        (cons '%#define-syntax
                                                              (cons _%$%hd260140260165%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%expr260195%_ '())))
                _%stx260130%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (__tmp262753
                                                   (fx+ (let ()
                                                          (declare (not safe))
                                                          (gx#current-expander-phi))
                                                        '1)))
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp262754
                                               gx#current-expander-phi
                                               __tmp262753))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g260132260149%_
                                               _%$%g260133260152%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g260132260149%_
                                       _%$%g260133260152%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g260132260149%_ _%$%g260133260152%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g260132260149%_ _%$%g260133260152%_))))))
        (declare (not safe))
        (_%$%g260131260197%_ _%stx260130%_))))
  (define gxc#xform-begin-annotation%
    (lambda (_%self260059%_ _%stx260060%_)
      (let* ((_%$%g260062260079%_
              (lambda (_%$%g260063260076%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g260063260076%_))))
             (_%$%g260061260126%_
              (lambda (_%$%g260063260082%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g260063260082%_))
                    (let ((_%$%e260066260084%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g260063260082%_))))
                      (let ((_%$%hd260067260087%_ (##car _%$%e260066260084%_))
                            (_%$%tl260068260089%_ (##cdr _%$%e260066260084%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl260068260089%_))
                            (let ((_%$%e260069260092%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl260068260089%_))))
                              (let ((_%$%hd260070260095%_
                                     (##car _%$%e260069260092%_))
                                    (_%$%tl260071260097%_
                                     (##cdr _%$%e260069260092%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl260071260097%_))
                                    (let ((_%$%e260072260100%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl260071260097%_))))
                                      (let ((_%$%hd260073260103%_
                                             (##car _%$%e260072260100%_))
                                            (_%$%tl260074260105%_
                                             (##cdr _%$%e260072260100%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl260074260105%_))
                                            (let ((_%expr260124%_
                                                   (gxc#compile-e__1
                                                    _%self260059%_
                                                    _%$%hd260073260103%_)))
                                              (gxc#xform-wrap-source
                                               (cons '%#begin-annotation
                                                     (cons _%$%hd260070260095%_
                                                           (cons _%expr260124%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%stx260060%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g260062260079%_
                                               _%$%g260063260082%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g260062260079%_
                                       _%$%g260063260082%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g260062260079%_ _%$%g260063260082%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g260062260079%_ _%$%g260063260082%_))))))
        (declare (not safe))
        (_%$%g260061260126%_ _%stx260060%_))))
  (define gxc#xform-lambda%
    (lambda (_%self259997%_ _%stx259998%_)
      (let* ((_%$%g260000260014%_
              (lambda (_%$%g260001260011%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g260001260011%_))))
             (_%$%g259999260056%_
              (lambda (_%$%g260001260017%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g260001260017%_))
                    (let ((_%$%e260004260019%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g260001260017%_))))
                      (let ((_%$%hd260005260022%_ (##car _%$%e260004260019%_))
                            (_%$%tl260006260024%_ (##cdr _%$%e260004260019%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl260006260024%_))
                            (let ((_%$%e260007260027%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl260006260024%_))))
                              (let ((_%$%hd260008260030%_
                                     (##car _%$%e260007260027%_))
                                    (_%$%tl260009260032%_
                                     (##cdr _%$%e260007260027%_)))
                                (let ((__tmp262756
                                       (lambda ()
                                         (let ((_%body260054%_
                                                (map (lambda (_%$%g260049260051%_)
                                                       (gxc#compile-e__1
                                                        _%self259997%_
                                                        _%$%g260049260051%_))
                                                     _%$%tl260009260032%_)))
                                           (gxc#xform-wrap-source
                                            (cons '%#lambda
                                                  (cons _%$%hd260008260030%_
                                                        _%body260054%_))
                                            _%stx259998%_))))
                                      (__tmp262755
                                       (gxc#xform-let-locals
                                        _%$%hd260008260030%_)))
                                  (##fast-call
                                   call-with-parameters__1
                                   __tmp262756
                                   gxc#current-compile-local-env
                                   __tmp262755))))
                            (let ()
                              (declare (not safe))
                              (_%$%g260000260014%_ _%$%g260001260017%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g260000260014%_ _%$%g260001260017%_))))))
        (declare (not safe))
        (_%$%g259999260056%_ _%stx259998%_))))
  (define gxc#xform-case-lambda%
    (lambda (_%self259905%_ _%stx259906%_)
      (letrec ((_%clause-e259908%_
                (lambda (_%clause259949%_)
                  (let* ((_%$%g259951259962%_
                          (lambda (_%$%g259952259959%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g259952259959%_))))
                         (_%$%g259950259994%_
                          (lambda (_%$%g259952259965%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g259952259965%_))
                                (let ((_%$%e259955259967%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g259952259965%_))))
                                  (let ((_%$%hd259956259970%_
                                         (##car _%$%e259955259967%_))
                                        (_%$%tl259957259972%_
                                         (##cdr _%$%e259955259967%_)))
                                    (let ((__tmp262758
                                           (lambda ()
                                             (let ((_%body259992%_
                                                    (map (lambda (_%$%g259987259989%_)
                                                           (gxc#compile-e__1
                                                            _%self259905%_
                                                            _%$%g259987259989%_))
                                                         _%$%tl259957259972%_)))
                                               (cons _%$%hd259956259970%_
                                                     _%body259992%_))))
                                          (__tmp262757
                                           (gxc#xform-let-locals
                                            _%$%hd259956259970%_)))
                                      (##fast-call
                                       call-with-parameters__1
                                       __tmp262758
                                       gxc#current-compile-local-env
                                       __tmp262757))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g259951259962%_
                                   _%$%g259952259965%_))))))
                    (declare (not safe))
                    (_%$%g259950259994%_ _%clause259949%_)))))
        (let* ((_%$%g259910259920%_
                (lambda (_%$%g259911259917%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g259911259917%_))))
               (_%$%g259909259946%_
                (lambda (_%$%g259911259923%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%g259911259923%_))
                      (let ((_%$%e259913259925%_
                             (let ()
                               (##fast-call gx#stx-e _%$%g259911259923%_))))
                        (let ((_%$%hd259914259928%_
                               (##car _%$%e259913259925%_))
                              (_%$%tl259915259930%_
                               (##cdr _%$%e259913259925%_)))
                          (let ((_%clauses259944%_
                                 (map _%clause-e259908%_
                                      _%$%tl259915259930%_)))
                            (gxc#xform-wrap-source
                             (cons '%#case-lambda _%clauses259944%_)
                             _%stx259906%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g259910259920%_ _%$%g259911259923%_))))))
          (declare (not safe))
          (_%$%g259909259946%_ _%stx259906%_)))))
  (define gxc#xform-let-values%__%
    (lambda (_%self259652%_ _%stx259653%_ _%inner259654%_)
      (let* ((_%$%g259656259689%_
              (lambda (_%$%g259657259686%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g259657259686%_))))
             (_%$%g259655259890%_
              (lambda (_%$%g259657259692%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g259657259692%_))
                    (let ((_%$%e259662259694%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g259657259692%_))))
                      (let ((_%$%hd259663259697%_ (##car _%$%e259662259694%_))
                            (_%$%tl259664259699%_ (##cdr _%$%e259662259694%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl259664259699%_))
                            (let ((_%$%e259665259702%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl259664259699%_))))
                              (let ((_%$%hd259666259705%_
                                     (##car _%$%e259665259702%_))
                                    (_%$%tl259667259707%_
                                     (##cdr _%$%e259665259702%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd259666259705%_))
                                    (let ((_g262759_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice
                                              _%$%hd259666259705%_
                                              '0))))
                                      (begin
                                        #!void
                                        (let ((_%$%target259668259710%_
                                               (##values-ref _g262759_ 0))
                                              (_%$%tl259670259712%_
                                               (##values-ref _g262759_ 1)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl259670259712%_))
                                              (letrec ((_%$%loop259671259715%_
                                                        (lambda (_%$%hd259669259718%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%expr259675259720%_
                         _%$%hd259676259721%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%hd259669259718%_))
                      (let ((_%$%e259672259723%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd259669259718%_))))
                        (let ((_%$%lp-hd259673259726%_
                               (##car _%$%e259672259723%_))
                              (_%$%lp-tl259674259728%_
                               (##cdr _%$%e259672259723%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%lp-hd259673259726%_))
                              (let ((_%$%e259679259731%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%lp-hd259673259726%_))))
                                (let ((_%$%hd259680259734%_
                                       (##car _%$%e259679259731%_))
                                      (_%$%tl259681259736%_
                                       (##cdr _%$%e259679259731%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl259681259736%_))
                                      (let ((_%$%e259682259739%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl259681259736%_))))
                                        (let ((_%$%hd259683259742%_
                                               (##car _%$%e259682259739%_))
                                              (_%$%tl259684259744%_
                                               (##cdr _%$%e259682259739%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl259684259744%_))
                                              (let ((__tmp262761
                                                     (cons _%$%hd259683259742%_
                                                           _%$%expr259675259720%_))
                                                    (__tmp262760
                                                     (cons _%$%hd259680259734%_
                                                           _%$%hd259676259721%_)))
                                                (declare (not safe))
                                                (_%$%loop259671259715%_
                                                 _%$%lp-tl259674259728%_
                                                 __tmp262761
                                                 __tmp262760))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g259656259689%_
                                                 _%$%g259657259692%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g259656259689%_
                                         _%$%g259657259692%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g259656259689%_ _%$%g259657259692%_)))))
                      (let ((_%$%expr259677259747%_
                             (reverse _%$%expr259675259720%_))
                            (_%$%hd259678259748%_
                             (reverse _%$%hd259676259721%_)))
                        (let* ((_%$%g259772259788%_
                                (lambda (_%$%g259773259785%_)
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g259773259785%_))))
                               (_%$%g259771259876%_
                                (lambda (_%$%g259773259791%_)
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair/null?
                                         _%$%g259773259791%_))
                                      (let ((_g262762_
                                             (let ()
                                               (##fast-call
                                                gx#syntax-split-splice
                                                _%$%g259773259791%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target259775259793%_
                                                 (##values-ref _g262762_ 0))
                                                (_%$%tl259777259795%_
                                                 (##values-ref _g262762_ 1)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl259777259795%_))
                                                (letrec ((_%$%loop259778259798%_
                                                          (lambda (_%$%hd259776259801%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%expr259782259803%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd259776259801%_))
                        (let ((_%$%e259779259805%_
                               (let ()
                                 (##fast-call
                                  gx#syntax-e
                                  _%$%hd259776259801%_))))
                          (let ((_%$%lp-hd259780259808%_
                                 (##car _%$%e259779259805%_))
                                (_%$%lp-tl259781259810%_
                                 (##cdr _%$%e259779259805%_)))
                            (let ((__tmp262763
                                   (cons _%$%lp-hd259780259808%_
                                         _%$%expr259782259803%_)))
                              (declare (not safe))
                              (_%$%loop259778259798%_
                               _%$%lp-tl259781259810%_
                               __tmp262763))))
                        (let ((_%$%expr259783259813%_
                               (reverse _%$%expr259782259803%_)))
                          (let ((__tmp262766
                                 (lambda ()
                                   (let* ((_%$%g259829259836%_
                                           (lambda (_%$%g259830259833%_)
                                             (let ()
                                               (declare (not safe))
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g259830259833%_))))
                                          (_%$%g259828259862%_
                                           (lambda (_%$%g259830259839%_)
                                             (gxc#xform-wrap-source
                                              (cons _%$%hd259663259697%_
                                                    (cons (begin
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#syntax-check-splice-targets
                                                               _%$%expr259783259813%_
                                                               _%$%hd259678259748%_))
                                                            (let ((__tmp262767
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g259851259855%_
                                    _%$%g259852259857%_
                                    _%$%g259853259859%_)
                             (cons (cons _%$%g259852259857%_
                                         (cons _%$%g259851259855%_ '()))
                                   _%$%g259853259859%_))))
                      (##fast-call
                       foldr__1
                       __tmp262767
                       '()
                       _%$%expr259783259813%_
                       _%$%hd259678259748%_)))
                  _%$%g259830259839%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              _%stx259653%_)))
                                          (__tmp262768
                                           (map (lambda (_%$%g259864259866%_)
                                                  (gxc#compile-e__1
                                                   _%inner259654%_
                                                   _%$%g259864259866%_))
                                                _%$%tl259667259707%_)))
                                     (declare (not safe))
                                     (_%$%g259828259862%_ __tmp262768))))
                                (__tmp262764
                                 (gxc#xform-let-locals
                                  (let ((__tmp262765
                                         (lambda (_%$%g259868259871%_
                                                  _%$%g259869259873%_)
                                           (cons _%$%g259868259871%_
                                                 _%$%g259869259873%_))))
                                    (##fast-call
                                     foldr__0
                                     __tmp262765
                                     '()
                                     _%$%hd259678259748%_)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp262766
                             gxc#current-compile-local-env
                             __tmp262764)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop259778259798%_
                                                     _%$%target259775259793%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g259772259788%_
                                                   _%$%g259773259791%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g259772259788%_
                                         _%$%g259773259791%_)))))
                               (__tmp262769
                                (map (lambda (_%$%g259878259880%_)
                                       (gxc#compile-e__1
                                        _%self259652%_
                                        _%$%g259878259880%_))
                                     (let ((__tmp262770
                                            (lambda (_%$%g259882259885%_
                                                     _%$%g259883259887%_)
                                              (cons _%$%g259882259885%_
                                                    _%$%g259883259887%_))))
                                       (##fast-call
                                        foldr__0
                                        __tmp262770
                                        '()
                                        _%$%expr259677259747%_)))))
                          (declare (not safe))
                          (_%$%g259771259876%_ __tmp262769)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop259671259715%_
                                                   _%$%target259668259710%_
                                                   '()
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g259656259689%_
                                                 _%$%g259657259692%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g259656259689%_
                                       _%$%g259657259692%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g259656259689%_ _%$%g259657259692%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g259656259689%_ _%$%g259657259692%_))))))
        (declare (not safe))
        (_%$%g259655259890%_ _%stx259653%_))))
  (define gxc#xform-let-values%__0
    (lambda (_%self259896%_ _%stx259897%_)
      (let ((_%inner259899%_ _%self259896%_))
        (gxc#xform-let-values%__%
         _%self259896%_
         _%stx259897%_
         _%inner259899%_))))
  (define gxc#xform-let-values%
    (lambda (_g262771_ _g262772_ #!optional (_g262773_ '#!missing-argument))
      (cond ((##eq? _g262773_ '#!missing-argument)
             (gxc#xform-let-values%__0 _g262771_ _g262772_))
            (else (gxc#xform-let-values%__% _g262771_ _g262772_ _g262773_)))))
  (define gxc#xform-letrec-values%
    (lambda (_%self259411%_ _%stx259412%_)
      (let* ((_%$%g259414259447%_
              (lambda (_%$%g259415259444%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g259415259444%_))))
             (_%$%g259413259648%_
              (lambda (_%$%g259415259450%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g259415259450%_))
                    (let ((_%$%e259420259452%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g259415259450%_))))
                      (let ((_%$%hd259421259455%_ (##car _%$%e259420259452%_))
                            (_%$%tl259422259457%_ (##cdr _%$%e259420259452%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl259422259457%_))
                            (let ((_%$%e259423259460%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl259422259457%_))))
                              (let ((_%$%hd259424259463%_
                                     (##car _%$%e259423259460%_))
                                    (_%$%tl259425259465%_
                                     (##cdr _%$%e259423259460%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd259424259463%_))
                                    (let ((_g262774_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice
                                              _%$%hd259424259463%_
                                              '0))))
                                      (begin
                                        #!void
                                        (let ((_%$%target259426259468%_
                                               (##values-ref _g262774_ 0))
                                              (_%$%tl259428259470%_
                                               (##values-ref _g262774_ 1)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl259428259470%_))
                                              (letrec ((_%$%loop259429259473%_
                                                        (lambda (_%$%hd259427259476%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%expr259433259478%_
                         _%$%hd259434259479%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%hd259427259476%_))
                      (let ((_%$%e259430259481%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd259427259476%_))))
                        (let ((_%$%lp-hd259431259484%_
                               (##car _%$%e259430259481%_))
                              (_%$%lp-tl259432259486%_
                               (##cdr _%$%e259430259481%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%lp-hd259431259484%_))
                              (let ((_%$%e259437259489%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%lp-hd259431259484%_))))
                                (let ((_%$%hd259438259492%_
                                       (##car _%$%e259437259489%_))
                                      (_%$%tl259439259494%_
                                       (##cdr _%$%e259437259489%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl259439259494%_))
                                      (let ((_%$%e259440259497%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl259439259494%_))))
                                        (let ((_%$%hd259441259500%_
                                               (##car _%$%e259440259497%_))
                                              (_%$%tl259442259502%_
                                               (##cdr _%$%e259440259497%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl259442259502%_))
                                              (let ((__tmp262776
                                                     (cons _%$%hd259441259500%_
                                                           _%$%expr259433259478%_))
                                                    (__tmp262775
                                                     (cons _%$%hd259438259492%_
                                                           _%$%hd259434259479%_)))
                                                (declare (not safe))
                                                (_%$%loop259429259473%_
                                                 _%$%lp-tl259432259486%_
                                                 __tmp262776
                                                 __tmp262775))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g259414259447%_
                                                 _%$%g259415259450%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g259414259447%_
                                         _%$%g259415259450%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g259414259447%_ _%$%g259415259450%_)))))
                      (let ((_%$%expr259435259505%_
                             (reverse _%$%expr259433259478%_))
                            (_%$%hd259436259506%_
                             (reverse _%$%hd259434259479%_)))
                        (let ((__tmp262779
                               (lambda ()
                                 (let* ((_%$%g259531259547%_
                                         (lambda (_%$%g259532259544%_)
                                           (let ()
                                             (declare (not safe))
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g259532259544%_))))
                                        (_%$%g259530259627%_
                                         (lambda (_%$%g259532259550%_)
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair/null?
                                                  _%$%g259532259550%_))
                                               (let ((_g262780_
                                                      (let ()
                                                        (##fast-call
                                                         gx#syntax-split-splice
                                                         _%$%g259532259550%_
                                                         '0))))
                                                 (begin
                                                   #!void
                                                   (let ((_%$%target259534259552%_
                                                          (##values-ref
                                                           _g262780_
                                                           0))
                                                         (_%$%tl259536259554%_
                                                          (##values-ref
                                                           _g262780_
                                                           1)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl259536259554%_))
                                                         (letrec ((_%$%loop259537259557%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%hd259535259560%_
                                    _%$%expr259541259562%_)
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%hd259535259560%_))
                                 (let ((_%$%e259538259564%_
                                        (let ()
                                          (##fast-call
                                           gx#syntax-e
                                           _%$%hd259535259560%_))))
                                   (let ((_%$%lp-hd259539259567%_
                                          (##car _%$%e259538259564%_))
                                         (_%$%lp-tl259540259569%_
                                          (##cdr _%$%e259538259564%_)))
                                     (let ((__tmp262781
                                            (cons _%$%lp-hd259539259567%_
                                                  _%$%expr259541259562%_)))
                                       (declare (not safe))
                                       (_%$%loop259537259557%_
                                        _%$%lp-tl259540259569%_
                                        __tmp262781))))
                                 (let* ((_%$%expr259542259572%_
                                         (reverse _%$%expr259541259562%_))
                                        (_%$%g259588259595%_
                                         (lambda (_%$%g259589259592%_)
                                           (let ()
                                             (declare (not safe))
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g259589259592%_))))
                                        (_%$%g259587259620%_
                                         (lambda (_%$%g259589259598%_)
                                           (gxc#xform-wrap-source
                                            (cons _%$%hd259421259455%_
                                                  (cons (begin
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#syntax-check-splice-targets
                                                             _%$%expr259542259572%_
                                                             _%$%hd259436259506%_))
                                                          (let ((__tmp262782
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda (_%$%g259609259613%_
                                  _%$%g259610259615%_
                                  _%$%g259611259617%_)
                           (cons (cons _%$%g259610259615%_
                                       (cons _%$%g259609259613%_ '()))
                                 _%$%g259611259617%_))))
                    (##fast-call
                     foldr__1
                     __tmp262782
                     '()
                     _%$%expr259542259572%_
                     _%$%hd259436259506%_)))
                _%$%g259589259598%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            _%stx259412%_)))
                                        (__tmp262783
                                         (map (lambda (_%$%g259622259624%_)
                                                (gxc#compile-e__1
                                                 _%self259411%_
                                                 _%$%g259622259624%_))
                                              _%$%tl259425259465%_)))
                                   (declare (not safe))
                                   (_%$%g259587259620%_ __tmp262783))))))
                   (let ()
                     (declare (not safe))
                     (_%$%loop259537259557%_ _%$%target259534259552%_ '())))
                 (let ()
                   (declare (not safe))
                   (_%$%g259531259547%_ _%$%g259532259550%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g259531259547%_
                                                  _%$%g259532259550%_)))))
                                        (__tmp262784
                                         (map (lambda (_%$%g259629259631%_)
                                                (gxc#compile-e__1
                                                 _%self259411%_
                                                 _%$%g259629259631%_))
                                              (let ((__tmp262785
                                                     (lambda (_%$%g259633259636%_
                                                              _%$%g259634259638%_)
                                                       (cons _%$%g259633259636%_
                                                             _%$%g259634259638%_))))
                                                (##fast-call
                                                 foldr__0
                                                 __tmp262785
                                                 '()
                                                 _%$%expr259435259505%_)))))
                                   (declare (not safe))
                                   (_%$%g259530259627%_ __tmp262784))))
                              (__tmp262777
                               (gxc#xform-let-locals
                                (let ((__tmp262778
                                       (lambda (_%$%g259640259643%_
                                                _%$%g259641259645%_)
                                         (cons _%$%g259640259643%_
                                               _%$%g259641259645%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp262778
                                   '()
                                   _%$%hd259436259506%_)))))
                          (##fast-call
                           call-with-parameters__1
                           __tmp262779
                           gxc#current-compile-local-env
                           __tmp262777)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop259429259473%_
                                                   _%$%target259426259468%_
                                                   '()
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g259414259447%_
                                                 _%$%g259415259450%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g259414259447%_
                                       _%$%g259415259450%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g259414259447%_ _%$%g259415259450%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g259414259447%_ _%$%g259415259450%_))))))
        (declare (not safe))
        (_%$%g259413259648%_ _%stx259412%_))))
  (define gxc#xform-let-locals
    (lambda (_%bindings259278%_)
      (letrec ((_%flatten259280%_
                (lambda (_%maybe-lst259338%_)
                  (if (let () (##fast-call gx#identifier? _%maybe-lst259338%_))
                      (cons _%maybe-lst259338%_ '())
                      (let _%loop259340%_ ((_%rest259342%_ _%maybe-lst259338%_)
                                           (_%result259343%_ '()))
                        (let* ((_%__stx262556262557%_ _%rest259342%_)
                               (_%$%g259347259359%_
                                (lambda ()
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%__stx262556262557%_)))))
                          (let ((_%__kont262558262559%_
                                 (lambda (_%$%g259349259397%_
                                          _%$%g259350259398%_)
                                   (let ((__tmp262786
                                          (let ((__tmp262787
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%flatten259280%_
                                                    _%$%g259350259398%_))))
                                            (##fast-call
                                             foldl__0
                                             cons
                                             _%result259343%_
                                             __tmp262787))))
                                     (declare (not safe))
                                     (_%loop259340%_
                                      _%$%g259349259397%_
                                      __tmp262786))))
                                (_%__kont262560262561%_
                                 (lambda (_%$%g259354259371%_)
                                   (cons _%$%g259354259371%_
                                         _%result259343%_)))
                                (_%__kont262562262563%_
                                 (lambda () _%result259343%_)))
                            (let ((_%$%g259345259384%_
                                   (lambda ()
                                     (let ((_%$%g259354259371%_
                                            _%__stx262556262557%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%$%g259354259371%_))
                                           (_%__kont262560262561%_
                                            _%$%g259354259371%_)
                                           (_%__kont262562262563%_))))))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%__stx262556262557%_))
                                  (let ((_%$%e259351259389%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%__stx262556262557%_))))
                                    (let ((_%$%tl259353259394%_
                                           (##cdr _%$%e259351259389%_))
                                          (_%$%hd259352259392%_
                                           (##car _%$%e259351259389%_)))
                                      (_%__kont262558262559%_
                                       _%$%tl259353259394%_
                                       _%$%hd259352259392%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g259345259384%_)))))))))))
        (let _%loop259282%_ ((_%rest259284%_
                              (let ()
                                (declare (not safe))
                                (_%flatten259280%_ _%bindings259278%_)))
                             (_%locals259285%_
                              (let ()
                                (declare (not safe))
                                (gxc#current-compile-local-env))))
          (let* ((_%$%rest259286259297%_ _%rest259284%_)
                 (_%$%E259290259301%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (error '"No clause matching"
                             _%$%rest259286259297%_
                             '([(? identifier? id) . rest])
                             '((? identifier? id))
                             '(_)))
                    '#!void)))
            (let ((_%$%K259293259326%_
                   (lambda (_%rest259323%_ _%id259324%_)
                     (let ((__tmp262788
                            (cons (let ()
                                    (##fast-call
                                     gxc#identifier-symbol
                                     _%id259324%_))
                                  _%locals259285%_)))
                       (declare (not safe))
                       (_%loop259282%_ _%rest259323%_ __tmp262788))))
                  (_%$%K259292259315%_
                   (lambda (_%id259313%_)
                     (cons (let ()
                             (##fast-call gxc#identifier-symbol _%id259313%_))
                           _%locals259285%_)))
                  (_%$%K259291259306%_ (lambda () _%locals259285%_)))
              (let ((_%$%try-match259288259320%_
                     (lambda ()
                       (if (let ()
                             (##fast-call
                              gx#identifier?
                              _%$%rest259286259297%_))
                           (let ((_%id259318%_ _%$%rest259286259297%_))
                             (declare (not safe))
                             (_%$%K259292259315%_ _%id259318%_))
                           (let ()
                             (declare (not safe))
                             (_%$%K259291259306%_))))))
                (if (pair? _%$%rest259286259297%_)
                    (let ((_%$%tl259295259331%_ (##cdr _%$%rest259286259297%_))
                          (_%$%hd259294259329%_
                           (##car _%$%rest259286259297%_)))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%hd259294259329%_))
                          (let ((_%id259334%_ _%$%hd259294259329%_)
                                (_%rest259336%_ _%$%tl259295259331%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K259293259326%_
                               _%rest259336%_
                               _%id259334%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%try-match259288259320%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%try-match259288259320%_))))))))))
  (define gxc#xform-operands
    (lambda (_%self259230%_ _%stx259231%_)
      (let* ((_%$%g259233259244%_
              (lambda (_%$%g259234259241%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g259234259241%_))))
             (_%$%g259232259275%_
              (lambda (_%$%g259234259247%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g259234259247%_))
                    (let ((_%$%e259237259249%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g259234259247%_))))
                      (let ((_%$%hd259238259252%_ (##car _%$%e259237259249%_))
                            (_%$%tl259239259254%_ (##cdr _%$%e259237259249%_)))
                        (let ((_%rands259273%_
                               (map (lambda (_%$%g259268259270%_)
                                      (gxc#compile-e__1
                                       _%self259230%_
                                       _%$%g259268259270%_))
                                    _%$%tl259239259254%_)))
                          (gxc#xform-wrap-source
                           (cons _%$%hd259238259252%_ _%rands259273%_)
                           _%stx259231%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g259233259244%_ _%$%g259234259247%_))))))
        (declare (not safe))
        (_%$%g259232259275%_ _%stx259231%_))))
  (define gxc#xform-call% gxc#xform-operands)
  (define gxc#xform-setq%
    (lambda (_%self259160%_ _%stx259161%_)
      (let* ((_%$%g259163259180%_
              (lambda (_%$%g259164259177%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g259164259177%_))))
             (_%$%g259162259227%_
              (lambda (_%$%g259164259183%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g259164259183%_))
                    (let ((_%$%e259167259185%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g259164259183%_))))
                      (let ((_%$%hd259168259188%_ (##car _%$%e259167259185%_))
                            (_%$%tl259169259190%_ (##cdr _%$%e259167259185%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl259169259190%_))
                            (let ((_%$%e259170259193%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl259169259190%_))))
                              (let ((_%$%hd259171259196%_
                                     (##car _%$%e259170259193%_))
                                    (_%$%tl259172259198%_
                                     (##cdr _%$%e259170259193%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl259172259198%_))
                                    (let ((_%$%e259173259201%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl259172259198%_))))
                                      (let ((_%$%hd259174259204%_
                                             (##car _%$%e259173259201%_))
                                            (_%$%tl259175259206%_
                                             (##cdr _%$%e259173259201%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl259175259206%_))
                                            (let ((_%expr259225%_
                                                   (gxc#compile-e__1
                                                    _%self259160%_
                                                    _%$%hd259174259204%_)))
                                              (gxc#xform-wrap-source
                                               (cons '%#set!
                                                     (cons _%$%hd259171259196%_
                                                           (cons _%expr259225%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%stx259161%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g259163259180%_
                                               _%$%g259164259183%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g259163259180%_
                                       _%$%g259164259183%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g259163259180%_ _%$%g259164259183%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g259163259180%_ _%$%g259164259183%_))))))
        (declare (not safe))
        (_%$%g259162259227%_ _%stx259161%_)))))
