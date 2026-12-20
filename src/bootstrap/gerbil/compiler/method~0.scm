(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#current-compile-method (make-parameter '#f))
  (define gxc#compile-e__0
    (lambda (_%stx261556%_)
      (if gxc#__DEBUG-COMPILE
          (let ((__tmp261807
                 (let () (##fast-call gx#syntax->datum _%stx261556%_))))
            (declare (not safe))
            (displayln '"@compile " __tmp261807))
          '#!void)
      (let* ((_%self261558%_
              (let () (declare (not safe)) (gxc#current-compile-method)))
             (_%$e261560%_
              (let ((__tmp261808 (gxc#stx-car-e _%stx261556%_)))
                (##fast-call method-ref _%self261558%_ __tmp261808))))
        (if _%$e261560%_
            (let ((_%method261563%_ _%$e261560%_))
              (declare (not safe))
              (let ((_%$e261566%_ (##fast-call gx#stx-source _%stx261556%_)))
                (if _%$e261566%_
                    (let ((_%source261569%_ _%$e261566%_))
                      (##fast-call
                       call-with-parameters__1
                       (lambda ()
                         (_%method261563%_ _%self261558%_ _%stx261556%_))
                       gxc#current-compile-context
                       (cons (list '@ _%source261569%_)
                             (let ((_%$e261573%_
                                    (gxc#current-compile-context)))
                               (if _%$e261573%_ _%$e261573%_ '())))))
                    (_%method261563%_ _%self261558%_ _%stx261556%_))))
            (let ((__tmp261810 (gxc#stx-car-e _%stx261556%_))
                  (__tmp261809
                   (let () (##fast-call gx#syntax->datum _%stx261556%_))))
              (declare (not safe))
              (error '"missing method"
                     _%self261558%_
                     __tmp261810
                     __tmp261809))))))
  (define gxc#compile-e__1
    (lambda (_%self261578%_ _%stx261579%_)
      (if gxc#__DEBUG-COMPILE
          (let ((__tmp261811
                 (let () (##fast-call gx#syntax->datum _%stx261579%_))))
            (declare (not safe))
            (displayln '"@compile " __tmp261811))
          '#!void)
      (let ((_%$e261581%_
             (let ((__tmp261812 (gxc#stx-car-e _%stx261579%_)))
               (##fast-call method-ref _%self261578%_ __tmp261812))))
        (if _%$e261581%_
            (let ((_%method261584%_ _%$e261581%_))
              (declare (not safe))
              (let ((_%$e261587%_ (##fast-call gx#stx-source _%stx261579%_)))
                (if _%$e261587%_
                    (let ((_%source261590%_ _%$e261587%_))
                      (##fast-call
                       call-with-parameters__1
                       (lambda ()
                         (_%method261584%_ _%self261578%_ _%stx261579%_))
                       gxc#current-compile-context
                       (cons (list '@ _%source261590%_)
                             (let ((_%$e261594%_
                                    (gxc#current-compile-context)))
                               (if _%$e261594%_ _%$e261594%_ '())))))
                    (_%method261584%_ _%self261578%_ _%stx261579%_))))
            (let ((__tmp261814 (gxc#stx-car-e _%stx261579%_))
                  (__tmp261813
                   (let () (##fast-call gx#syntax->datum _%stx261579%_))))
              (declare (not safe))
              (error '"missing method"
                     _%self261578%_
                     __tmp261814
                     __tmp261813))))))
  (define gxc#compile-e
    (lambda (_g261815_ #!optional (_g261816_ '#!missing-argument))
      (cond ((##eq? _g261816_ '#!missing-argument)
             (gxc#compile-e__0 _g261815_))
            (else (gxc#compile-e__1 _g261815_ _g261816_)))))
  (define gxc#stx-car-e
    (lambda (_%stx261554%_)
      (let ((__tmp261817
             (##car (let () (##fast-call gx#stx-e _%stx261554%_)))))
        (##fast-call gx#stx-e __tmp261817))))
  (define gxc#void-method (lambda (_%self261551%_ _%stx261552%_) '#!void))
  (define gxc#false-method (lambda (_%self261548%_ _%stx261549%_) '#f))
  (define gxc#true-method (lambda (_%self261545%_ _%stx261546%_) '#t))
  (define gxc#identity-method
    (lambda (_%self261542%_ _%stx261543%_) _%stx261543%_))
  (define gxc#::void-expression::t
    (let ((__tmp261818 (list)))
      (##fast-call
       make-class-type
       'gxc#::void-expression::t
       '::void-expression
       __tmp261818
       '()
       '()
       '#f)))
  (define gxc#::void-expression?
    (let () (##fast-call __make-class-predicate gxc#::void-expression::t)))
  (define gxc#make-::void-expression
    (lambda _%$args261539%_
      (##apply make-instance gxc#::void-expression::t _%$args261539%_)))
  (define gxc#::void-expression-bind-methods!
    (let ((__tmp261819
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
      (##fast-call make-atomic-promise __tmp261819)))
  (define gxc#::void-special-form::t
    (let ((__tmp261820 (list)))
      (##fast-call
       make-class-type
       'gxc#::void-special-form::t
       '::void-special-form
       __tmp261820
       '()
       '()
       '#f)))
  (define gxc#::void-special-form?
    (let () (##fast-call __make-class-predicate gxc#::void-special-form::t)))
  (define gxc#make-::void-special-form
    (lambda _%$args261535%_
      (##apply make-instance gxc#::void-special-form::t _%$args261535%_)))
  (define gxc#::void-special-form-bind-methods!
    (let ((__tmp261821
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
      (##fast-call make-atomic-promise __tmp261821)))
  (define gxc#::void::t
    (let ((__tmp261822
           (list gxc#::void-special-form::t gxc#::void-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::void::t
       '::void
       __tmp261822
       '()
       '()
       '#f)))
  (define gxc#::void?
    (let () (##fast-call __make-class-predicate gxc#::void::t)))
  (define gxc#make-::void
    (lambda _%$args261531%_
      (##apply make-instance gxc#::void::t _%$args261531%_)))
  (define gxc#::void-bind-methods!
    (let ((__tmp261823
           (lambda ()
             (force gxc#::void-special-form-bind-methods!)
             (force gxc#::void-expression-bind-methods!)
             (let () (##fast-call __seal-class! gxc#::void::t)))))
      (##fast-call make-atomic-promise __tmp261823)))
  (define gxc#::walk-expression::t
    (let ((__tmp261824 (list gxc#::void-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::walk-expression::t
       '::walk-expression
       __tmp261824
       '()
       '()
       '#f)))
  (define gxc#::walk-expression?
    (let () (##fast-call __make-class-predicate gxc#::walk-expression::t)))
  (define gxc#make-::walk-expression
    (lambda _%$args261527%_
      (##apply make-instance gxc#::walk-expression::t _%$args261527%_)))
  (define gxc#::walk-expression-bind-methods!
    (let ((__tmp261825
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
      (##fast-call make-atomic-promise __tmp261825)))
  (define gxc#::false-expression::t
    (let ((__tmp261826 (list)))
      (##fast-call
       make-class-type
       'gxc#::false-expression::t
       '::false-expression
       __tmp261826
       '()
       '()
       '#f)))
  (define gxc#::false-expression?
    (let () (##fast-call __make-class-predicate gxc#::false-expression::t)))
  (define gxc#make-::false-expression
    (lambda _%$args261523%_
      (##apply make-instance gxc#::false-expression::t _%$args261523%_)))
  (define gxc#::false-expression-bind-methods!
    (let ((__tmp261827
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
      (##fast-call make-atomic-promise __tmp261827)))
  (define gxc#::false-special-form::t
    (let ((__tmp261828 (list)))
      (##fast-call
       make-class-type
       'gxc#::false-special-form::t
       '::false-special-form
       __tmp261828
       '()
       '()
       '#f)))
  (define gxc#::false-special-form?
    (let () (##fast-call __make-class-predicate gxc#::false-special-form::t)))
  (define gxc#make-::false-special-form
    (lambda _%$args261519%_
      (##apply make-instance gxc#::false-special-form::t _%$args261519%_)))
  (define gxc#::false-special-form-bind-methods!
    (let ((__tmp261829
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
      (##fast-call make-atomic-promise __tmp261829)))
  (define gxc#::false::t
    (let ((__tmp261830
           (list gxc#::false-special-form::t gxc#::false-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::false::t
       '::false
       __tmp261830
       '()
       '()
       '#f)))
  (define gxc#::false?
    (let () (##fast-call __make-class-predicate gxc#::false::t)))
  (define gxc#make-::false
    (lambda _%$args261515%_
      (##apply make-instance gxc#::false::t _%$args261515%_)))
  (define gxc#::false-bind-methods!
    (let ((__tmp261831
           (lambda ()
             (force gxc#::false-special-form-bind-methods!)
             (force gxc#::false-expression-bind-methods!)
             (let () (##fast-call __seal-class! gxc#::false::t)))))
      (##fast-call make-atomic-promise __tmp261831)))
  (define gxc#::identity-expression::t
    (let ((__tmp261832 (list)))
      (##fast-call
       make-class-type
       'gxc#::identity-expression::t
       '::identity-expression
       __tmp261832
       '()
       '()
       '#f)))
  (define gxc#::identity-expression?
    (let () (##fast-call __make-class-predicate gxc#::identity-expression::t)))
  (define gxc#make-::identity-expression
    (lambda _%$args261511%_
      (##apply make-instance gxc#::identity-expression::t _%$args261511%_)))
  (define gxc#::identity-expression-bind-methods!
    (let ((__tmp261833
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
      (##fast-call make-atomic-promise __tmp261833)))
  (define gxc#::identity-special-form::t
    (let ((__tmp261834 (list)))
      (##fast-call
       make-class-type
       'gxc#::identity-special-form::t
       '::identity-special-form
       __tmp261834
       '()
       '()
       '#f)))
  (define gxc#::identity-special-form?
    (let ()
      (##fast-call __make-class-predicate gxc#::identity-special-form::t)))
  (define gxc#make-::identity-special-form
    (lambda _%$args261507%_
      (##apply make-instance gxc#::identity-special-form::t _%$args261507%_)))
  (define gxc#::identity-special-form-bind-methods!
    (let ((__tmp261835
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
      (##fast-call make-atomic-promise __tmp261835)))
  (define gxc#::identity::t
    (let ((__tmp261836
           (list gxc#::identity-special-form::t gxc#::identity-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::identity::t
       '::identity
       __tmp261836
       '()
       '()
       '#f)))
  (define gxc#::identity?
    (let () (##fast-call __make-class-predicate gxc#::identity::t)))
  (define gxc#make-::identity
    (lambda _%$args261503%_
      (##apply make-instance gxc#::identity::t _%$args261503%_)))
  (define gxc#::identity-bind-methods!
    (let ((__tmp261837
           (lambda ()
             (force gxc#::identity-special-form-bind-methods!)
             (force gxc#::identity-expression-bind-methods!)
             (let () (##fast-call __seal-class! gxc#::identity::t)))))
      (##fast-call make-atomic-promise __tmp261837)))
  (define gxc#::module-proof-definitions::t
    (let ((__tmp261838 (list gxc#::void::t)))
      (##fast-call
       make-class-type
       'gxc#::module-proof-definitions::t
       '::module-proof-definitions
       __tmp261838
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
    (lambda (_%@@keywords261463%_ _%$%visit261460261464%_)
      (let* ((_%visit261467%_
              (if (eq? _%$%visit261460261464%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit261460261464%_))
             (_%visit261477%_ _%visit261467%_))
        (##structure gxc#::module-proof-definitions::t _%visit261477%_))))
  (define gxc#__make-::module-proof-definitions__@
    (letrec ((_g261840_
              (lambda (_g261841_
                       #!optional
                       (_g261843_ '#!missing-argument)
                       #!rest
                       _g261842_)
                (if (##vector? _g261841_)
                    (let _g261844_ ((_g261846_ _g261843_) (_g261847_ #f))
                      (cond ((##not (##pair? _g261846_))
                             (##apply gxc#__make-::module-proof-definitions__%
                                      #f
                                      absent-value
                                      _g261843_))
                            ((##keyword? (##car _g261846_))
                             (let _g261845_ ((_g261846_ _g261846_)
                                             (_g261839_ absent-value))
                               (if (##pair? _g261846_)
                                   (let ((_g261848_ (##car _g261846_))
                                         (_g261849_ (##cdr _g261846_)))
                                     (cond ((##not (##pair? _g261849_))
                                            (##apply keyword-dispatch
                                                     _g261841_
                                                     _g261840_
                                                     _g261843_))
                                           ((and (##eq? _g261848_ 'visit:)
                                                 (##eq? _g261839_
                                                        absent-value))
                                            (_g261845_
                                             (##cdr _g261849_)
                                             (##car _g261849_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g261841_
                                                     _g261840_
                                                     _g261843_))))
                                   (if _g261847_
                                       (begin
                                         (##set-cdr! _g261847_ '())
                                         (##apply gxc#__make-::module-proof-definitions__%
                                                  #f
                                                  _g261839_
                                                  _g261843_))
                                       (gxc#__make-::module-proof-definitions__%
                                        #f
                                        _g261839_)))))
                            ((or (##eq? (##car _g261846_) '#!key)
                                 (##eq? (##car _g261846_) '#!rest))
                             (##apply keyword-dispatch
                                      _g261841_
                                      _g261840_
                                      _g261843_))
                            (else (_g261844_ (##cdr _g261846_) _g261846_))))
                    (##apply gxc#__make-::module-proof-definitions__%
                             _g261841_
                             (symbolic-table-ref
                              _g261841_
                              'visit:
                              absent-value)
                             (if (##eq? _g261843_ '#!missing-argument)
                                 _g261842_
                                 (##cons _g261843_ _g261842_)))))))
      _g261840_))
  (define gxc#__make-::module-proof-definitions
    (lambda _%$%args261461261499%_
      (gxc#__make-::module-proof-definitions__@
       '#(visit:)
       _%$%args261461261499%_)))
  (define gxc#make-::module-proof-definitions__%
    (lambda (_%@@keywords261417%_ _%$%visit261414261418%_)
      (let* ((_%visit261421%_
              (if (eq? _%$%visit261414261418%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit261414261418%_))
             (_%visit261434%_
              (let ((_%val261431%_ _%visit261421%_))
                (if (procedure? _%val261431%_)
                    _%val261431%_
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
                         _%val261431%_))
                      '#!void)))))
        (gxc#__make-::module-proof-definitions__% '#f _%visit261434%_))))
  (define gxc#make-::module-proof-definitions__@
    (letrec ((_g261851_
              (lambda (_g261852_
                       #!optional
                       (_g261854_ '#!missing-argument)
                       #!rest
                       _g261853_)
                (if (##vector? _g261852_)
                    (let _g261855_ ((_g261857_ _g261854_) (_g261858_ #f))
                      (cond ((##not (##pair? _g261857_))
                             (##apply gxc#make-::module-proof-definitions__%
                                      #f
                                      absent-value
                                      _g261854_))
                            ((##keyword? (##car _g261857_))
                             (let _g261856_ ((_g261857_ _g261857_)
                                             (_g261850_ absent-value))
                               (if (##pair? _g261857_)
                                   (let ((_g261859_ (##car _g261857_))
                                         (_g261860_ (##cdr _g261857_)))
                                     (cond ((##not (##pair? _g261860_))
                                            (##apply keyword-dispatch
                                                     _g261852_
                                                     _g261851_
                                                     _g261854_))
                                           ((and (##eq? _g261859_ 'visit:)
                                                 (##eq? _g261850_
                                                        absent-value))
                                            (_g261856_
                                             (##cdr _g261860_)
                                             (##car _g261860_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g261852_
                                                     _g261851_
                                                     _g261854_))))
                                   (if _g261858_
                                       (begin
                                         (##set-cdr! _g261858_ '())
                                         (##apply gxc#make-::module-proof-definitions__%
                                                  #f
                                                  _g261850_
                                                  _g261854_))
                                       (gxc#make-::module-proof-definitions__%
                                        #f
                                        _g261850_)))))
                            ((or (##eq? (##car _g261857_) '#!key)
                                 (##eq? (##car _g261857_) '#!rest))
                             (##apply keyword-dispatch
                                      _g261852_
                                      _g261851_
                                      _g261854_))
                            (else (_g261855_ (##cdr _g261857_) _g261857_))))
                    (##apply gxc#make-::module-proof-definitions__%
                             _g261852_
                             (symbolic-table-ref
                              _g261852_
                              'visit:
                              absent-value)
                             (if (##eq? _g261854_ '#!missing-argument)
                                 _g261853_
                                 (##cons _g261854_ _g261853_)))))))
      _g261851_))
  (define gxc#make-::module-proof-definitions
    (lambda _%$%args261415261456%_
      (gxc#make-::module-proof-definitions__@
       '#(visit:)
       _%$%args261415261456%_)))
  (define gxc#__::module-proof-definitions-visit-set!
    (lambda (_%$obj261388%_ _%visit261389%_)
      (let* ((_%$obj261398%_ _%$obj261388%_) (_%visit261403%_ _%visit261389%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj261398%_
         'visit
         _%visit261403%_))))
  (define gxc#::module-proof-definitions-visit-set!
    (lambda (_%$obj261355%_ _%visit261357%_)
      (let* ((_%$obj261370%_
              (let ((_%val261367%_ _%$obj261355%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::module-proof-definitions::t
                       _%val261367%_))
                    _%val261367%_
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
                         _%val261367%_))
                      '#!void))))
             (_%visit261378%_
              (let ((_%val261375%_ _%visit261357%_))
                (if (procedure? _%val261375%_)
                    _%val261375%_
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
                         _%val261375%_))
                      '#!void)))))
        (gxc#__::module-proof-definitions-visit-set!
         _%$obj261370%_
         _%visit261378%_))))
  (define gxc#::module-proof-definitions-bind-methods!
    (let ((__tmp261861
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
      (##fast-call make-atomic-promise __tmp261861)))
  (define gxc#__apply-module-proof-definitions__%
    (lambda (_%@@keywords261296%_ _%$%visit261293261297%_ _%stx261298%_)
      (let* ((_%visit261300%_
              (if (eq? _%$%visit261293261297%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit261293261297%_))
             (_%visit261310%_ _%visit261300%_))
        (force gxc#::module-proof-definitions-bind-methods!)
        (let* ((_%self261336%_
                (let* ((_%visit261322%_ _%visit261310%_)
                       (_%visit261329%_
                        (let ((_%val261326%_ _%visit261322%_)) _%val261326%_)))
                  (gxc#__make-::module-proof-definitions__%
                   '#f
                   _%visit261329%_)))
               (__tmp261862
                (lambda () (gxc#compile-e__1 _%self261336%_ _%stx261298%_))))
          (##fast-call
           call-with-parameters__1
           __tmp261862
           gxc#current-compile-method
           _%self261336%_)))))
  (define gxc#__apply-module-proof-definitions__@
    (letrec ((_g261864_
              (lambda (_g261865_
                       #!optional
                       (_g261867_ '#!missing-argument)
                       #!rest
                       _g261866_)
                (if (##vector? _g261865_)
                    (let _g261868_ ((_g261870_ _g261867_) (_g261871_ #f))
                      (cond ((##not (##pair? _g261870_))
                             (##apply gxc#__apply-module-proof-definitions__%
                                      #f
                                      absent-value
                                      _g261867_))
                            ((##keyword? (##car _g261870_))
                             (let _g261869_ ((_g261870_ _g261870_)
                                             (_g261863_ absent-value))
                               (if (##pair? _g261870_)
                                   (let ((_g261872_ (##car _g261870_))
                                         (_g261873_ (##cdr _g261870_)))
                                     (cond ((##not (##pair? _g261873_))
                                            (##apply keyword-dispatch
                                                     _g261865_
                                                     _g261864_
                                                     _g261867_))
                                           ((and (##eq? _g261872_ 'visit:)
                                                 (##eq? _g261863_
                                                        absent-value))
                                            (_g261869_
                                             (##cdr _g261873_)
                                             (##car _g261873_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g261865_
                                                     _g261864_
                                                     _g261867_))))
                                   (if _g261871_
                                       (begin
                                         (##set-cdr! _g261871_ '())
                                         (##apply gxc#__apply-module-proof-definitions__%
                                                  #f
                                                  _g261863_
                                                  _g261867_))
                                       (gxc#__apply-module-proof-definitions__%
                                        #f
                                        _g261863_)))))
                            ((or (##eq? (##car _g261870_) '#!key)
                                 (##eq? (##car _g261870_) '#!rest))
                             (##apply keyword-dispatch
                                      _g261865_
                                      _g261864_
                                      _g261867_))
                            (else (_g261868_ (##cdr _g261870_) _g261870_))))
                    (##apply gxc#__apply-module-proof-definitions__%
                             _g261865_
                             (symbolic-table-ref
                              _g261865_
                              'visit:
                              absent-value)
                             (if (##eq? _g261867_ '#!missing-argument)
                                 _g261866_
                                 (##cons _g261867_ _g261866_)))))))
      _g261864_))
  (define gxc#__apply-module-proof-definitions
    (lambda _%$%args261294261351%_
      (gxc#__apply-module-proof-definitions__@
       '#(visit:)
       _%$%args261294261351%_)))
  (define gxc#apply-module-proof-definitions__%
    (lambda (_%@@keywords261249%_ _%$%visit261246261250%_ _%stx261251%_)
      (let* ((_%visit261254%_
              (if (eq? _%$%visit261246261250%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit261246261250%_))
             (_%visit261267%_
              (let ((_%val261264%_ _%visit261254%_))
                (if (procedure? _%val261264%_)
                    _%val261264%_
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
                         _%val261264%_))
                      '#!void)))))
        (gxc#__apply-module-proof-definitions__%
         '#f
         _%visit261267%_
         _%stx261251%_))))
  (define gxc#apply-module-proof-definitions__@
    (letrec ((_g261875_
              (lambda (_g261876_
                       #!optional
                       (_g261878_ '#!missing-argument)
                       #!rest
                       _g261877_)
                (if (##vector? _g261876_)
                    (let _g261879_ ((_g261881_ _g261878_) (_g261882_ #f))
                      (cond ((##not (##pair? _g261881_))
                             (##apply gxc#apply-module-proof-definitions__%
                                      #f
                                      absent-value
                                      _g261878_))
                            ((##keyword? (##car _g261881_))
                             (let _g261880_ ((_g261881_ _g261881_)
                                             (_g261874_ absent-value))
                               (if (##pair? _g261881_)
                                   (let ((_g261883_ (##car _g261881_))
                                         (_g261884_ (##cdr _g261881_)))
                                     (cond ((##not (##pair? _g261884_))
                                            (##apply keyword-dispatch
                                                     _g261876_
                                                     _g261875_
                                                     _g261878_))
                                           ((and (##eq? _g261883_ 'visit:)
                                                 (##eq? _g261874_
                                                        absent-value))
                                            (_g261880_
                                             (##cdr _g261884_)
                                             (##car _g261884_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g261876_
                                                     _g261875_
                                                     _g261878_))))
                                   (if _g261882_
                                       (begin
                                         (##set-cdr! _g261882_ '())
                                         (##apply gxc#apply-module-proof-definitions__%
                                                  #f
                                                  _g261874_
                                                  _g261878_))
                                       (gxc#apply-module-proof-definitions__%
                                        #f
                                        _g261874_)))))
                            ((or (##eq? (##car _g261881_) '#!key)
                                 (##eq? (##car _g261881_) '#!rest))
                             (##apply keyword-dispatch
                                      _g261876_
                                      _g261875_
                                      _g261878_))
                            (else (_g261879_ (##cdr _g261881_) _g261881_))))
                    (##apply gxc#apply-module-proof-definitions__%
                             _g261876_
                             (symbolic-table-ref
                              _g261876_
                              'visit:
                              absent-value)
                             (if (##eq? _g261878_ '#!missing-argument)
                                 _g261877_
                                 (##cons _g261878_ _g261877_)))))))
      _g261875_))
  (define gxc#apply-module-proof-definitions
    (lambda _%$%args261247261289%_
      (gxc#apply-module-proof-definitions__@
       '#(visit:)
       _%$%args261247261289%_)))
  (define gxc#__visit-proof-define-values%
    (lambda (_%self261156%_ _%stx261157%_)
      (let* ((_%self261166%_ _%self261156%_)
             (_%$%g261178261195%_
              (lambda (_%$%g261179261192%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g261179261192%_))))
             (_%$%g261177261242%_
              (lambda (_%$%g261179261198%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g261179261198%_))
                    (let ((_%$%e261182261200%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g261179261198%_))))
                      (let ((_%$%hd261183261203%_ (##car _%$%e261182261200%_))
                            (_%$%tl261184261205%_ (##cdr _%$%e261182261200%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl261184261205%_))
                            (let ((_%$%e261185261208%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl261184261205%_))))
                              (let ((_%$%hd261186261211%_
                                     (##car _%$%e261185261208%_))
                                    (_%$%tl261187261213%_
                                     (##cdr _%$%e261185261208%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl261187261213%_))
                                    (let ((_%$%e261188261216%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl261187261213%_))))
                                      (let ((_%$%hd261189261219%_
                                             (##car _%$%e261188261216%_))
                                            (_%$%tl261190261221%_
                                             (##cdr _%$%e261188261216%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl261190261221%_))
                                            (let ((__tmp261885
                                                   (let ()
                                                     (##fast-call
                                                      unchecked-slot-ref
                                                      _%self261166%_
                                                      'visit))))
                                              (declare (not safe))
                                              (__tmp261885
                                               _%$%hd261186261211%_
                                               _%$%hd261189261219%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g261178261195%_
                                               _%$%g261179261198%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g261178261195%_
                                       _%$%g261179261198%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g261178261195%_ _%$%g261179261198%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g261178261195%_ _%$%g261179261198%_))))))
        (declare (not safe))
        (_%$%g261177261242%_ _%stx261157%_))))
  (define gxc#visit-proof-define-values%
    (lambda (_%self261134%_ _%stx261135%_)
      (let ((_%self261144%_ _%self261134%_))
        (gxc#__visit-proof-define-values% _%self261144%_ _%stx261135%_))))
  (define gxc#__visit-proof-setq%
    (lambda (_%self261045%_ _%stx261046%_)
      (let* ((_%self261055%_ _%self261045%_)
             (_%$%g261067261084%_
              (lambda (_%$%g261068261081%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g261068261081%_))))
             (_%$%g261066261131%_
              (lambda (_%$%g261068261087%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g261068261087%_))
                    (let ((_%$%e261071261089%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g261068261087%_))))
                      (let ((_%$%hd261072261092%_ (##car _%$%e261071261089%_))
                            (_%$%tl261073261094%_ (##cdr _%$%e261071261089%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl261073261094%_))
                            (let ((_%$%e261074261097%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl261073261094%_))))
                              (let ((_%$%hd261075261100%_
                                     (##car _%$%e261074261097%_))
                                    (_%$%tl261076261102%_
                                     (##cdr _%$%e261074261097%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl261076261102%_))
                                    (let ((_%$%e261077261105%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl261076261102%_))))
                                      (let ((_%$%hd261078261108%_
                                             (##car _%$%e261077261105%_))
                                            (_%$%tl261079261110%_
                                             (##cdr _%$%e261077261105%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl261079261110%_))
                                            (let ((__tmp261887
                                                   (let ()
                                                     (##fast-call
                                                      unchecked-slot-ref
                                                      _%self261055%_
                                                      'visit)))
                                                  (__tmp261886
                                                   (cons _%$%hd261075261100%_
                                                         '())))
                                              (declare (not safe))
                                              (__tmp261887
                                               __tmp261886
                                               _%$%hd261078261108%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g261067261084%_
                                               _%$%g261068261087%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g261067261084%_
                                       _%$%g261068261087%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g261067261084%_ _%$%g261068261087%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g261067261084%_ _%$%g261068261087%_))))))
        (declare (not safe))
        (_%$%g261066261131%_ _%stx261046%_))))
  (define gxc#visit-proof-setq%
    (lambda (_%self261023%_ _%stx261024%_)
      (let ((_%self261033%_ _%self261023%_))
        (gxc#__visit-proof-setq% _%self261033%_ _%stx261024%_))))
  (define gxc#visit-proof-bindings
    (lambda (_%visit261017%_ _%hd261018%_ _%rhs261019%_)
      (let ((__tmp261888
             (lambda (_%id261021%_)
               (if (let () (##fast-call gx#identifier? _%id261021%_))
                   (_%visit261017%_
                    (let () (##fast-call gxc#identifier-symbol _%id261021%_))
                    _%rhs261019%_)
                   '#!void))))
        (##fast-call gx#stx-for-each1 __tmp261888 _%hd261018%_))))
  (define gxc#::collect-proof-bindings::t
    (let ((__tmp261889
           (list gxc#::walk-expression::t gxc#::module-proof-definitions::t)))
      (##fast-call
       make-class-type
       'gxc#::collect-proof-bindings::t
       '::collect-proof-bindings
       __tmp261889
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
    (lambda (_%@@keywords260978%_ _%$%visit260975260979%_)
      (let* ((_%visit260982%_
              (if (eq? _%$%visit260975260979%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit260975260979%_))
             (_%visit260992%_ _%visit260982%_))
        (##structure gxc#::collect-proof-bindings::t _%visit260992%_))))
  (define gxc#__make-::collect-proof-bindings__@
    (letrec ((_g261891_
              (lambda (_g261892_
                       #!optional
                       (_g261894_ '#!missing-argument)
                       #!rest
                       _g261893_)
                (if (##vector? _g261892_)
                    (let _g261895_ ((_g261897_ _g261894_) (_g261898_ #f))
                      (cond ((##not (##pair? _g261897_))
                             (##apply gxc#__make-::collect-proof-bindings__%
                                      #f
                                      absent-value
                                      _g261894_))
                            ((##keyword? (##car _g261897_))
                             (let _g261896_ ((_g261897_ _g261897_)
                                             (_g261890_ absent-value))
                               (if (##pair? _g261897_)
                                   (let ((_g261899_ (##car _g261897_))
                                         (_g261900_ (##cdr _g261897_)))
                                     (cond ((##not (##pair? _g261900_))
                                            (##apply keyword-dispatch
                                                     _g261892_
                                                     _g261891_
                                                     _g261894_))
                                           ((and (##eq? _g261899_ 'visit:)
                                                 (##eq? _g261890_
                                                        absent-value))
                                            (_g261896_
                                             (##cdr _g261900_)
                                             (##car _g261900_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g261892_
                                                     _g261891_
                                                     _g261894_))))
                                   (if _g261898_
                                       (begin
                                         (##set-cdr! _g261898_ '())
                                         (##apply gxc#__make-::collect-proof-bindings__%
                                                  #f
                                                  _g261890_
                                                  _g261894_))
                                       (gxc#__make-::collect-proof-bindings__%
                                        #f
                                        _g261890_)))))
                            ((or (##eq? (##car _g261897_) '#!key)
                                 (##eq? (##car _g261897_) '#!rest))
                             (##apply keyword-dispatch
                                      _g261892_
                                      _g261891_
                                      _g261894_))
                            (else (_g261895_ (##cdr _g261897_) _g261897_))))
                    (##apply gxc#__make-::collect-proof-bindings__%
                             _g261892_
                             (symbolic-table-ref
                              _g261892_
                              'visit:
                              absent-value)
                             (if (##eq? _g261894_ '#!missing-argument)
                                 _g261893_
                                 (##cons _g261894_ _g261893_)))))))
      _g261891_))
  (define gxc#__make-::collect-proof-bindings
    (lambda _%$%args260976261014%_
      (gxc#__make-::collect-proof-bindings__@
       '#(visit:)
       _%$%args260976261014%_)))
  (define gxc#make-::collect-proof-bindings__%
    (lambda (_%@@keywords260932%_ _%$%visit260929260933%_)
      (let* ((_%visit260936%_
              (if (eq? _%$%visit260929260933%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit260929260933%_))
             (_%visit260949%_
              (let ((_%val260946%_ _%visit260936%_))
                (if (procedure? _%val260946%_)
                    _%val260946%_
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
                         _%val260946%_))
                      '#!void)))))
        (gxc#__make-::collect-proof-bindings__% '#f _%visit260949%_))))
  (define gxc#make-::collect-proof-bindings__@
    (letrec ((_g261902_
              (lambda (_g261903_
                       #!optional
                       (_g261905_ '#!missing-argument)
                       #!rest
                       _g261904_)
                (if (##vector? _g261903_)
                    (let _g261906_ ((_g261908_ _g261905_) (_g261909_ #f))
                      (cond ((##not (##pair? _g261908_))
                             (##apply gxc#make-::collect-proof-bindings__%
                                      #f
                                      absent-value
                                      _g261905_))
                            ((##keyword? (##car _g261908_))
                             (let _g261907_ ((_g261908_ _g261908_)
                                             (_g261901_ absent-value))
                               (if (##pair? _g261908_)
                                   (let ((_g261910_ (##car _g261908_))
                                         (_g261911_ (##cdr _g261908_)))
                                     (cond ((##not (##pair? _g261911_))
                                            (##apply keyword-dispatch
                                                     _g261903_
                                                     _g261902_
                                                     _g261905_))
                                           ((and (##eq? _g261910_ 'visit:)
                                                 (##eq? _g261901_
                                                        absent-value))
                                            (_g261907_
                                             (##cdr _g261911_)
                                             (##car _g261911_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g261903_
                                                     _g261902_
                                                     _g261905_))))
                                   (if _g261909_
                                       (begin
                                         (##set-cdr! _g261909_ '())
                                         (##apply gxc#make-::collect-proof-bindings__%
                                                  #f
                                                  _g261901_
                                                  _g261905_))
                                       (gxc#make-::collect-proof-bindings__%
                                        #f
                                        _g261901_)))))
                            ((or (##eq? (##car _g261908_) '#!key)
                                 (##eq? (##car _g261908_) '#!rest))
                             (##apply keyword-dispatch
                                      _g261903_
                                      _g261902_
                                      _g261905_))
                            (else (_g261906_ (##cdr _g261908_) _g261908_))))
                    (##apply gxc#make-::collect-proof-bindings__%
                             _g261903_
                             (symbolic-table-ref
                              _g261903_
                              'visit:
                              absent-value)
                             (if (##eq? _g261905_ '#!missing-argument)
                                 _g261904_
                                 (##cons _g261905_ _g261904_)))))))
      _g261902_))
  (define gxc#make-::collect-proof-bindings
    (lambda _%$%args260930260971%_
      (gxc#make-::collect-proof-bindings__@
       '#(visit:)
       _%$%args260930260971%_)))
  (define gxc#__::collect-proof-bindings-visit-set!
    (lambda (_%$obj260903%_ _%visit260904%_)
      (let* ((_%$obj260913%_ _%$obj260903%_) (_%visit260918%_ _%visit260904%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj260913%_
         'visit
         _%visit260918%_))))
  (define gxc#::collect-proof-bindings-visit-set!
    (lambda (_%$obj260870%_ _%visit260872%_)
      (let* ((_%$obj260885%_
              (let ((_%val260882%_ _%$obj260870%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::collect-proof-bindings::t
                       _%val260882%_))
                    _%val260882%_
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
                         _%val260882%_))
                      '#!void))))
             (_%visit260893%_
              (let ((_%val260890%_ _%visit260872%_))
                (if (procedure? _%val260890%_)
                    _%val260890%_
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
                         _%val260890%_))
                      '#!void)))))
        (gxc#__::collect-proof-bindings-visit-set!
         _%$obj260885%_
         _%visit260893%_))))
  (define gxc#::collect-proof-bindings-bind-methods!
    (let ((__tmp261912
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
      (##fast-call make-atomic-promise __tmp261912)))
  (define gxc#__apply-collect-proof-bindings__%
    (lambda (_%@@keywords260811%_ _%$%visit260808260812%_ _%stx260813%_)
      (let* ((_%visit260815%_
              (if (eq? _%$%visit260808260812%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit260808260812%_))
             (_%visit260825%_ _%visit260815%_))
        (force gxc#::collect-proof-bindings-bind-methods!)
        (let* ((_%self260851%_
                (let* ((_%visit260837%_ _%visit260825%_)
                       (_%visit260844%_
                        (let ((_%val260841%_ _%visit260837%_)) _%val260841%_)))
                  (gxc#__make-::collect-proof-bindings__%
                   '#f
                   _%visit260844%_)))
               (__tmp261913
                (lambda () (gxc#compile-e__1 _%self260851%_ _%stx260813%_))))
          (##fast-call
           call-with-parameters__1
           __tmp261913
           gxc#current-compile-method
           _%self260851%_)))))
  (define gxc#__apply-collect-proof-bindings__@
    (letrec ((_g261915_
              (lambda (_g261916_
                       #!optional
                       (_g261918_ '#!missing-argument)
                       #!rest
                       _g261917_)
                (if (##vector? _g261916_)
                    (let _g261919_ ((_g261921_ _g261918_) (_g261922_ #f))
                      (cond ((##not (##pair? _g261921_))
                             (##apply gxc#__apply-collect-proof-bindings__%
                                      #f
                                      absent-value
                                      _g261918_))
                            ((##keyword? (##car _g261921_))
                             (let _g261920_ ((_g261921_ _g261921_)
                                             (_g261914_ absent-value))
                               (if (##pair? _g261921_)
                                   (let ((_g261923_ (##car _g261921_))
                                         (_g261924_ (##cdr _g261921_)))
                                     (cond ((##not (##pair? _g261924_))
                                            (##apply keyword-dispatch
                                                     _g261916_
                                                     _g261915_
                                                     _g261918_))
                                           ((and (##eq? _g261923_ 'visit:)
                                                 (##eq? _g261914_
                                                        absent-value))
                                            (_g261920_
                                             (##cdr _g261924_)
                                             (##car _g261924_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g261916_
                                                     _g261915_
                                                     _g261918_))))
                                   (if _g261922_
                                       (begin
                                         (##set-cdr! _g261922_ '())
                                         (##apply gxc#__apply-collect-proof-bindings__%
                                                  #f
                                                  _g261914_
                                                  _g261918_))
                                       (gxc#__apply-collect-proof-bindings__%
                                        #f
                                        _g261914_)))))
                            ((or (##eq? (##car _g261921_) '#!key)
                                 (##eq? (##car _g261921_) '#!rest))
                             (##apply keyword-dispatch
                                      _g261916_
                                      _g261915_
                                      _g261918_))
                            (else (_g261919_ (##cdr _g261921_) _g261921_))))
                    (##apply gxc#__apply-collect-proof-bindings__%
                             _g261916_
                             (symbolic-table-ref
                              _g261916_
                              'visit:
                              absent-value)
                             (if (##eq? _g261918_ '#!missing-argument)
                                 _g261917_
                                 (##cons _g261918_ _g261917_)))))))
      _g261915_))
  (define gxc#__apply-collect-proof-bindings
    (lambda _%$%args260809260866%_
      (gxc#__apply-collect-proof-bindings__@
       '#(visit:)
       _%$%args260809260866%_)))
  (define gxc#apply-collect-proof-bindings__%
    (lambda (_%@@keywords260764%_ _%$%visit260761260765%_ _%stx260766%_)
      (let* ((_%visit260769%_
              (if (eq? _%$%visit260761260765%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit260761260765%_))
             (_%visit260782%_
              (let ((_%val260779%_ _%visit260769%_))
                (if (procedure? _%val260779%_)
                    _%val260779%_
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
                         _%val260779%_))
                      '#!void)))))
        (gxc#__apply-collect-proof-bindings__%
         '#f
         _%visit260782%_
         _%stx260766%_))))
  (define gxc#apply-collect-proof-bindings__@
    (letrec ((_g261926_
              (lambda (_g261927_
                       #!optional
                       (_g261929_ '#!missing-argument)
                       #!rest
                       _g261928_)
                (if (##vector? _g261927_)
                    (let _g261930_ ((_g261932_ _g261929_) (_g261933_ #f))
                      (cond ((##not (##pair? _g261932_))
                             (##apply gxc#apply-collect-proof-bindings__%
                                      #f
                                      absent-value
                                      _g261929_))
                            ((##keyword? (##car _g261932_))
                             (let _g261931_ ((_g261932_ _g261932_)
                                             (_g261925_ absent-value))
                               (if (##pair? _g261932_)
                                   (let ((_g261934_ (##car _g261932_))
                                         (_g261935_ (##cdr _g261932_)))
                                     (cond ((##not (##pair? _g261935_))
                                            (##apply keyword-dispatch
                                                     _g261927_
                                                     _g261926_
                                                     _g261929_))
                                           ((and (##eq? _g261934_ 'visit:)
                                                 (##eq? _g261925_
                                                        absent-value))
                                            (_g261931_
                                             (##cdr _g261935_)
                                             (##car _g261935_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g261927_
                                                     _g261926_
                                                     _g261929_))))
                                   (if _g261933_
                                       (begin
                                         (##set-cdr! _g261933_ '())
                                         (##apply gxc#apply-collect-proof-bindings__%
                                                  #f
                                                  _g261925_
                                                  _g261929_))
                                       (gxc#apply-collect-proof-bindings__%
                                        #f
                                        _g261925_)))))
                            ((or (##eq? (##car _g261932_) '#!key)
                                 (##eq? (##car _g261932_) '#!rest))
                             (##apply keyword-dispatch
                                      _g261927_
                                      _g261926_
                                      _g261929_))
                            (else (_g261930_ (##cdr _g261932_) _g261932_))))
                    (##apply gxc#apply-collect-proof-bindings__%
                             _g261927_
                             (symbolic-table-ref
                              _g261927_
                              'visit:
                              absent-value)
                             (if (##eq? _g261929_ '#!missing-argument)
                                 _g261928_
                                 (##cons _g261929_ _g261928_)))))))
      _g261926_))
  (define gxc#apply-collect-proof-bindings
    (lambda _%$%args260762260804%_
      (gxc#apply-collect-proof-bindings__@ '#(visit:) _%$%args260762260804%_)))
  (define gxc#collect-proof-define-values%
    (lambda (_%self260742%_ _%stx260743%_)
      (let* ((_%self260745%_ _%self260742%_)
             (_%stx260748%_ _%stx260743%_)
             (_%self260752%_ _%self260745%_))
        (gxc#__visit-proof-define-values% _%self260752%_ _%stx260748%_))
      (gxc#apply-define-values% _%self260742%_ _%stx260743%_)))
  (define gxc#collect-proof-setq%
    (lambda (_%self260724%_ _%stx260725%_)
      (let* ((_%self260727%_ _%self260724%_)
             (_%stx260730%_ _%stx260725%_)
             (_%self260734%_ _%self260727%_))
        (gxc#__visit-proof-setq% _%self260734%_ _%stx260730%_))
      (gxc#apply-body-setq% _%self260724%_ _%stx260725%_)))
  (define gxc#__collect-proof-let-values%
    (lambda (_%self260559%_ _%stx260560%_)
      (let* ((_%self260569%_ _%self260559%_)
             (_%$%g260581260616%_
              (lambda (_%$%g260582260613%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g260582260613%_))))
             (_%$%g260580260721%_
              (lambda (_%$%g260582260619%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g260582260619%_))
                    (let ((_%$%e260586260621%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g260582260619%_))))
                      (let ((_%$%hd260587260624%_ (##car _%$%e260586260621%_))
                            (_%$%tl260588260626%_ (##cdr _%$%e260586260621%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl260588260626%_))
                            (let ((_%$%e260589260629%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl260588260626%_))))
                              (let ((_%$%hd260590260632%_
                                     (##car _%$%e260589260629%_))
                                    (_%$%tl260591260634%_
                                     (##cdr _%$%e260589260629%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd260590260632%_))
                                    (let ((_g261936_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice
                                              _%$%hd260590260632%_
                                              '0))))
                                      (begin
                                        #!void
                                        (let ((_%$%target260592260637%_
                                               (##values-ref _g261936_ 0))
                                              (_%$%tl260594260639%_
                                               (##values-ref _g261936_ 1)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl260594260639%_))
                                              (letrec ((_%$%loop260595260642%_
                                                        (lambda (_%$%hd260593260645%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%rhs260599260647%_
                         _%$%hd260600260648%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%hd260593260645%_))
                      (let ((_%$%e260596260650%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd260593260645%_))))
                        (let ((_%$%lp-hd260597260653%_
                               (##car _%$%e260596260650%_))
                              (_%$%lp-tl260598260655%_
                               (##cdr _%$%e260596260650%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%lp-hd260597260653%_))
                              (let ((_%$%e260603260658%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%lp-hd260597260653%_))))
                                (let ((_%$%hd260604260661%_
                                       (##car _%$%e260603260658%_))
                                      (_%$%tl260605260663%_
                                       (##cdr _%$%e260603260658%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl260605260663%_))
                                      (let ((_%$%e260606260666%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl260605260663%_))))
                                        (let ((_%$%hd260607260669%_
                                               (##car _%$%e260606260666%_))
                                              (_%$%tl260608260671%_
                                               (##cdr _%$%e260606260666%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl260608260671%_))
                                              (let ((__tmp261938
                                                     (cons _%$%hd260607260669%_
                                                           _%$%rhs260599260647%_))
                                                    (__tmp261937
                                                     (cons _%$%hd260604260661%_
                                                           _%$%hd260600260648%_)))
                                                (declare (not safe))
                                                (_%$%loop260595260642%_
                                                 _%$%lp-tl260598260655%_
                                                 __tmp261938
                                                 __tmp261937))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g260581260616%_
                                                 _%$%g260582260619%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g260581260616%_
                                         _%$%g260582260619%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g260581260616%_ _%$%g260582260619%_)))))
                      (let ((_%$%rhs260601260674%_
                             (reverse _%$%rhs260599260647%_))
                            (_%$%hd260602260675%_
                             (reverse _%$%hd260600260648%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl260591260634%_))
                            (let ((_%$%e260609260677%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl260591260634%_))))
                              (let ((_%$%hd260610260680%_
                                     (##car _%$%e260609260677%_))
                                    (_%$%tl260611260682%_
                                     (##cdr _%$%e260609260677%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl260611260682%_))
                                    (let ()
                                      (for-each
                                       (let ()
                                         (##fast-call
                                          unchecked-slot-ref
                                          _%self260569%_
                                          'visit))
                                       (let ((__tmp261939
                                              (lambda (_%$%g260706260709%_
                                                       _%$%g260707260711%_)
                                                (cons _%$%g260706260709%_
                                                      _%$%g260707260711%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp261939
                                          '()
                                          _%$%hd260602260675%_))
                                       (let ((__tmp261940
                                              (lambda (_%$%g260713260716%_
                                                       _%$%g260714260718%_)
                                                (cons _%$%g260713260716%_
                                                      _%$%g260714260718%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp261940
                                          '()
                                          _%$%rhs260601260674%_)))
                                      (gxc#apply-body-let-values%
                                       _%self260569%_
                                       _%stx260560%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g260581260616%_
                                       _%$%g260582260619%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g260581260616%_ _%$%g260582260619%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop260595260642%_
                                                   _%$%target260592260637%_
                                                   '()
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g260581260616%_
                                                 _%$%g260582260619%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g260581260616%_
                                       _%$%g260582260619%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g260581260616%_ _%$%g260582260619%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g260581260616%_ _%$%g260582260619%_))))))
        (declare (not safe))
        (_%$%g260580260721%_ _%stx260560%_))))
  (define gxc#collect-proof-let-values%
    (lambda (_%self260537%_ _%stx260538%_)
      (let ((_%self260547%_ _%self260537%_))
        (gxc#__collect-proof-let-values% _%self260547%_ _%stx260538%_))))
  (define gxc#::basic-xform-expression::t
    (let ((__tmp261941 (list)))
      (##fast-call
       make-class-type
       'gxc#::basic-xform-expression::t
       '::basic-xform-expression
       __tmp261941
       '()
       '()
       '#f)))
  (define gxc#::basic-xform-expression?
    (let ()
      (##fast-call __make-class-predicate gxc#::basic-xform-expression::t)))
  (define gxc#make-::basic-xform-expression
    (lambda _%$args260534%_
      (##apply make-instance gxc#::basic-xform-expression::t _%$args260534%_)))
  (define gxc#::basic-xform-expression-bind-methods!
    (let ((__tmp261942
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
      (##fast-call make-atomic-promise __tmp261942)))
  (define gxc#::basic-xform::t
    (let ((__tmp261943
           (list gxc#::basic-xform-expression::t gxc#::identity::t)))
      (##fast-call
       make-class-type
       'gxc#::basic-xform::t
       '::basic-xform
       __tmp261943
       '()
       '()
       '#f)))
  (define gxc#::basic-xform?
    (let () (##fast-call __make-class-predicate gxc#::basic-xform::t)))
  (define gxc#make-::basic-xform
    (lambda _%$args260530%_
      (##apply make-instance gxc#::basic-xform::t _%$args260530%_)))
  (define gxc#::basic-xform-bind-methods!
    (let ((__tmp261944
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
      (##fast-call make-atomic-promise __tmp261944)))
  (define gxc#apply-begin%
    (lambda (_%self260486%_ _%stx260487%_)
      (let* ((_%$%g260489260499%_
              (lambda (_%$%g260490260496%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g260490260496%_))))
             (_%$%g260488260526%_
              (lambda (_%$%g260490260502%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g260490260502%_))
                    (let ((_%$%e260492260504%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g260490260502%_))))
                      (let ((_%$%hd260493260507%_ (##car _%$%e260492260504%_))
                            (_%$%tl260494260509%_ (##cdr _%$%e260492260504%_)))
                        (for-each
                         (lambda (_%$%g260521260523%_)
                           (gxc#compile-e__1
                            _%self260486%_
                            _%$%g260521260523%_))
                         (let ()
                           (##fast-call gx#stx-e _%$%tl260494260509%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g260489260499%_ _%$%g260490260502%_))))))
        (declare (not safe))
        (_%$%g260488260526%_ _%stx260487%_))))
  (define gxc#apply-last-begin%
    (lambda (_%self260447%_ _%stx260448%_)
      (let* ((_%$%g260450260460%_
              (lambda (_%$%g260451260457%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g260451260457%_))))
             (_%$%g260449260483%_
              (lambda (_%$%g260451260463%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g260451260463%_))
                    (let ((_%$%e260453260465%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g260451260463%_))))
                      (let ((_%$%hd260454260468%_ (##car _%$%e260453260465%_))
                            (_%$%tl260455260470%_ (##cdr _%$%e260453260465%_)))
                        (gxc#compile-e__1
                         _%self260447%_
                         (last _%$%tl260455260470%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g260450260460%_ _%$%g260451260463%_))))))
        (declare (not safe))
        (_%$%g260449260483%_ _%stx260448%_))))
  (define gxc#apply-begin-syntax%
    (lambda (_%self260443%_ _%stx260444%_)
      (let ((__tmp261946
             (lambda () (gxc#apply-begin% _%self260443%_ _%stx260444%_)))
            (__tmp261945
             (fx+ (let () (declare (not safe)) (gx#current-expander-phi)) '1)))
        (##fast-call
         call-with-parameters__1
         __tmp261946
         gx#current-expander-phi
         __tmp261945))))
  (define gxc#apply-module%
    (lambda (_%self260382%_ _%stx260383%_)
      (let* ((_%$%g260385260399%_
              (lambda (_%$%g260386260396%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g260386260396%_))))
             (_%$%g260384260440%_
              (lambda (_%$%g260386260402%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g260386260402%_))
                    (let ((_%$%e260389260404%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g260386260402%_))))
                      (let ((_%$%hd260390260407%_ (##car _%$%e260389260404%_))
                            (_%$%tl260391260409%_ (##cdr _%$%e260389260404%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl260391260409%_))
                            (let ((_%$%e260392260412%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl260391260409%_))))
                              (let ((_%$%hd260393260415%_
                                     (##car _%$%e260392260412%_))
                                    (_%$%tl260394260417%_
                                     (##cdr _%$%e260392260412%_)))
                                (let* ((_%ctx260434%_
                                        (let ()
                                          (##fast-call
                                           gxc#compile-syntax-local-e__0
                                           _%$%hd260393260415%_)))
                                       (_%ctx-stx260436%_
                                        (##structure-ref
                                         _%ctx260434%_
                                         '11
                                         gx#module-context::t
                                         '#f))
                                       (__tmp261947
                                        (lambda ()
                                          (gxc#compile-e__1
                                           _%self260382%_
                                           _%ctx-stx260436%_))))
                                  (##fast-call
                                   call-with-parameters__1
                                   __tmp261947
                                   gx#current-expander-context
                                   _%ctx260434%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g260385260399%_ _%$%g260386260402%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g260385260399%_ _%$%g260386260402%_))))))
        (declare (not safe))
        (_%$%g260384260440%_ _%stx260383%_))))
  (define gxc#apply-begin-annotation%
    (lambda (_%self260314%_ _%stx260315%_)
      (let* ((_%$%g260317260334%_
              (lambda (_%$%g260318260331%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g260318260331%_))))
             (_%$%g260316260379%_
              (lambda (_%$%g260318260337%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g260318260337%_))
                    (let ((_%$%e260321260339%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g260318260337%_))))
                      (let ((_%$%hd260322260342%_ (##car _%$%e260321260339%_))
                            (_%$%tl260323260344%_ (##cdr _%$%e260321260339%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl260323260344%_))
                            (let ((_%$%e260324260347%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl260323260344%_))))
                              (let ((_%$%hd260325260350%_
                                     (##car _%$%e260324260347%_))
                                    (_%$%tl260326260352%_
                                     (##cdr _%$%e260324260347%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl260326260352%_))
                                    (let ((_%$%e260327260355%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl260326260352%_))))
                                      (let ((_%$%hd260328260358%_
                                             (##car _%$%e260327260355%_))
                                            (_%$%tl260329260360%_
                                             (##cdr _%$%e260327260355%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl260329260360%_))
                                            (gxc#compile-e__1
                                             _%self260314%_
                                             _%$%hd260328260358%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g260317260334%_
                                               _%$%g260318260337%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g260317260334%_
                                       _%$%g260318260337%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g260317260334%_ _%$%g260318260337%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g260317260334%_ _%$%g260318260337%_))))))
        (declare (not safe))
        (_%$%g260316260379%_ _%stx260315%_))))
  (define gxc#apply-define-values%
    (lambda (_%self260246%_ _%stx260247%_)
      (let* ((_%$%g260249260266%_
              (lambda (_%$%g260250260263%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g260250260263%_))))
             (_%$%g260248260311%_
              (lambda (_%$%g260250260269%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g260250260269%_))
                    (let ((_%$%e260253260271%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g260250260269%_))))
                      (let ((_%$%hd260254260274%_ (##car _%$%e260253260271%_))
                            (_%$%tl260255260276%_ (##cdr _%$%e260253260271%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl260255260276%_))
                            (let ((_%$%e260256260279%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl260255260276%_))))
                              (let ((_%$%hd260257260282%_
                                     (##car _%$%e260256260279%_))
                                    (_%$%tl260258260284%_
                                     (##cdr _%$%e260256260279%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl260258260284%_))
                                    (let ((_%$%e260259260287%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl260258260284%_))))
                                      (let ((_%$%hd260260260290%_
                                             (##car _%$%e260259260287%_))
                                            (_%$%tl260261260292%_
                                             (##cdr _%$%e260259260287%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl260261260292%_))
                                            (gxc#compile-e__1
                                             _%self260246%_
                                             _%$%hd260260260290%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g260249260266%_
                                               _%$%g260250260269%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g260249260266%_
                                       _%$%g260250260269%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g260249260266%_ _%$%g260250260269%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g260249260266%_ _%$%g260250260269%_))))))
        (declare (not safe))
        (_%$%g260248260311%_ _%stx260247%_))))
  (define gxc#apply-define-syntax%
    (lambda (_%self260177%_ _%stx260178%_)
      (let* ((_%$%g260180260197%_
              (lambda (_%$%g260181260194%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g260181260194%_))))
             (_%$%g260179260243%_
              (lambda (_%$%g260181260200%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g260181260200%_))
                    (let ((_%$%e260184260202%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g260181260200%_))))
                      (let ((_%$%hd260185260205%_ (##car _%$%e260184260202%_))
                            (_%$%tl260186260207%_ (##cdr _%$%e260184260202%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl260186260207%_))
                            (let ((_%$%e260187260210%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl260186260207%_))))
                              (let ((_%$%hd260188260213%_
                                     (##car _%$%e260187260210%_))
                                    (_%$%tl260189260215%_
                                     (##cdr _%$%e260187260210%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl260189260215%_))
                                    (let ((_%$%e260190260218%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl260189260215%_))))
                                      (let ((_%$%hd260191260221%_
                                             (##car _%$%e260190260218%_))
                                            (_%$%tl260192260223%_
                                             (##cdr _%$%e260190260218%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl260192260223%_))
                                            (let ((__tmp261949
                                                   (lambda ()
                                                     (gxc#compile-e__1
                                                      _%self260177%_
                                                      _%$%hd260191260221%_)))
                                                  (__tmp261948
                                                   (fx+ (let ()
                                                          (declare (not safe))
                                                          (gx#current-expander-phi))
                                                        '1)))
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp261949
                                               gx#current-expander-phi
                                               __tmp261948))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g260180260197%_
                                               _%$%g260181260200%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g260180260197%_
                                       _%$%g260181260200%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g260180260197%_ _%$%g260181260200%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g260180260197%_ _%$%g260181260200%_))))))
        (declare (not safe))
        (_%$%g260179260243%_ _%stx260178%_))))
  (define gxc#apply-body-lambda%
    (lambda (_%self260109%_ _%stx260110%_)
      (let* ((_%$%g260112260129%_
              (lambda (_%$%g260113260126%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g260113260126%_))))
             (_%$%g260111260174%_
              (lambda (_%$%g260113260132%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g260113260132%_))
                    (let ((_%$%e260116260134%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g260113260132%_))))
                      (let ((_%$%hd260117260137%_ (##car _%$%e260116260134%_))
                            (_%$%tl260118260139%_ (##cdr _%$%e260116260134%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl260118260139%_))
                            (let ((_%$%e260119260142%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl260118260139%_))))
                              (let ((_%$%hd260120260145%_
                                     (##car _%$%e260119260142%_))
                                    (_%$%tl260121260147%_
                                     (##cdr _%$%e260119260142%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl260121260147%_))
                                    (let ((_%$%e260122260150%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl260121260147%_))))
                                      (let ((_%$%hd260123260153%_
                                             (##car _%$%e260122260150%_))
                                            (_%$%tl260124260155%_
                                             (##cdr _%$%e260122260150%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl260124260155%_))
                                            (gxc#compile-e__1
                                             _%self260109%_
                                             _%$%hd260123260153%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g260112260129%_
                                               _%$%g260113260132%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g260112260129%_
                                       _%$%g260113260132%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g260112260129%_ _%$%g260113260132%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g260112260129%_ _%$%g260113260132%_))))))
        (declare (not safe))
        (_%$%g260111260174%_ _%stx260110%_))))
  (define gxc#apply-body-case-lambda%
    (lambda (_%self259995%_ _%stx259996%_)
      (let* ((_%$%g259998260026%_
              (lambda (_%$%g259999260023%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g259999260023%_))))
             (_%$%g259997260106%_
              (lambda (_%$%g259999260029%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g259999260029%_))
                    (let ((_%$%e260002260031%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g259999260029%_))))
                      (let ((_%$%hd260003260034%_ (##car _%$%e260002260031%_))
                            (_%$%tl260004260036%_ (##cdr _%$%e260002260031%_)))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl260004260036%_))
                            (let ((_g261950_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice
                                      _%$%tl260004260036%_
                                      '0))))
                              (begin
                                #!void
                                (let ((_%$%target260005260039%_
                                       (##values-ref _g261950_ 0))
                                      (_%$%tl260007260041%_
                                       (##values-ref _g261950_ 1)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl260007260041%_))
                                      (letrec ((_%$%loop260008260044%_
                                                (lambda (_%$%hd260006260047%_
                                                         _%$%body260012260049%_
                                                         _%$%hd260013260050%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd260006260047%_))
                                                      (let ((_%$%e260009260052%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd260006260047%_))))
                                                        (let ((_%$%lp-hd260010260055%_
                                                               (##car _%$%e260009260052%_))
                                                              (_%$%lp-tl260011260057%_
                                                               (##cdr _%$%e260009260052%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%lp-hd260010260055%_))
                      (let ((_%$%e260016260060%_
                             (let ()
                               (##fast-call
                                gx#stx-e
                                _%$%lp-hd260010260055%_))))
                        (let ((_%$%hd260017260063%_
                               (##car _%$%e260016260060%_))
                              (_%$%tl260018260065%_
                               (##cdr _%$%e260016260060%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl260018260065%_))
                              (let ((_%$%e260019260068%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl260018260065%_))))
                                (let ((_%$%hd260020260071%_
                                       (##car _%$%e260019260068%_))
                                      (_%$%tl260021260073%_
                                       (##cdr _%$%e260019260068%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl260021260073%_))
                                      (let ((__tmp261952
                                             (cons _%$%hd260020260071%_
                                                   _%$%body260012260049%_))
                                            (__tmp261951
                                             (cons _%$%hd260017260063%_
                                                   _%$%hd260013260050%_)))
                                        (declare (not safe))
                                        (_%$%loop260008260044%_
                                         _%$%lp-tl260011260057%_
                                         __tmp261952
                                         __tmp261951))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g259998260026%_
                                         _%$%g259999260029%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g259998260026%_ _%$%g259999260029%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g259998260026%_ _%$%g259999260029%_)))))
              (let ((_%$%body260014260076%_ (reverse _%$%body260012260049%_))
                    (_%$%hd260015260077%_ (reverse _%$%hd260013260050%_)))
                (for-each
                 (lambda (_%$%g260094260096%_)
                   (gxc#compile-e__1 _%self259995%_ _%$%g260094260096%_))
                 (let ((__tmp261953
                        (lambda (_%$%g260098260101%_ _%$%g260099260103%_)
                          (cons _%$%g260098260101%_ _%$%g260099260103%_))))
                   (##fast-call
                    foldr__0
                    __tmp261953
                    '()
                    _%$%body260014260076%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop260008260044%_
                                           _%$%target260005260039%_
                                           '()
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g259998260026%_
                                         _%$%g259999260029%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g259998260026%_ _%$%g259999260029%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g259998260026%_ _%$%g259999260029%_))))))
        (declare (not safe))
        (_%$%g259997260106%_ _%stx259996%_))))
  (define gxc#apply-body-let-values%
    (lambda (_%self259852%_ _%stx259853%_)
      (let* ((_%$%g259855259890%_
              (lambda (_%$%g259856259887%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g259856259887%_))))
             (_%$%g259854259992%_
              (lambda (_%$%g259856259893%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g259856259893%_))
                    (let ((_%$%e259860259895%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g259856259893%_))))
                      (let ((_%$%hd259861259898%_ (##car _%$%e259860259895%_))
                            (_%$%tl259862259900%_ (##cdr _%$%e259860259895%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl259862259900%_))
                            (let ((_%$%e259863259903%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl259862259900%_))))
                              (let ((_%$%hd259864259906%_
                                     (##car _%$%e259863259903%_))
                                    (_%$%tl259865259908%_
                                     (##cdr _%$%e259863259903%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd259864259906%_))
                                    (let ((_g261954_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice
                                              _%$%hd259864259906%_
                                              '0))))
                                      (begin
                                        #!void
                                        (let ((_%$%target259866259911%_
                                               (##values-ref _g261954_ 0))
                                              (_%$%tl259868259913%_
                                               (##values-ref _g261954_ 1)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl259868259913%_))
                                              (letrec ((_%$%loop259869259916%_
                                                        (lambda (_%$%hd259867259919%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%expr259873259921%_
                         _%$%hd259874259922%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%hd259867259919%_))
                      (let ((_%$%e259870259924%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd259867259919%_))))
                        (let ((_%$%lp-hd259871259927%_
                               (##car _%$%e259870259924%_))
                              (_%$%lp-tl259872259929%_
                               (##cdr _%$%e259870259924%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%lp-hd259871259927%_))
                              (let ((_%$%e259877259932%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%lp-hd259871259927%_))))
                                (let ((_%$%hd259878259935%_
                                       (##car _%$%e259877259932%_))
                                      (_%$%tl259879259937%_
                                       (##cdr _%$%e259877259932%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl259879259937%_))
                                      (let ((_%$%e259880259940%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl259879259937%_))))
                                        (let ((_%$%hd259881259943%_
                                               (##car _%$%e259880259940%_))
                                              (_%$%tl259882259945%_
                                               (##cdr _%$%e259880259940%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl259882259945%_))
                                              (let ((__tmp261956
                                                     (cons _%$%hd259881259943%_
                                                           _%$%expr259873259921%_))
                                                    (__tmp261955
                                                     (cons _%$%hd259878259935%_
                                                           _%$%hd259874259922%_)))
                                                (declare (not safe))
                                                (_%$%loop259869259916%_
                                                 _%$%lp-tl259872259929%_
                                                 __tmp261956
                                                 __tmp261955))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g259855259890%_
                                                 _%$%g259856259893%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g259855259890%_
                                         _%$%g259856259893%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g259855259890%_ _%$%g259856259893%_)))))
                      (let ((_%$%expr259875259948%_
                             (reverse _%$%expr259873259921%_))
                            (_%$%hd259876259949%_
                             (reverse _%$%hd259874259922%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl259865259908%_))
                            (let ((_%$%e259883259951%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl259865259908%_))))
                              (let ((_%$%hd259884259954%_
                                     (##car _%$%e259883259951%_))
                                    (_%$%tl259885259956%_
                                     (##cdr _%$%e259883259951%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl259885259956%_))
                                    (for-each
                                     (lambda (_%$%g259980259982%_)
                                       (gxc#compile-e__1
                                        _%self259852%_
                                        _%$%g259980259982%_))
                                     (let ((__tmp261958
                                            (lambda (_%$%g259984259987%_
                                                     _%$%g259985259989%_)
                                              (cons _%$%g259984259987%_
                                                    _%$%g259985259989%_)))
                                           (__tmp261957
                                            (cons _%$%hd259884259954%_ '())))
                                       (##fast-call
                                        foldr__0
                                        __tmp261958
                                        __tmp261957
                                        _%$%expr259875259948%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g259855259890%_
                                       _%$%g259856259893%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g259855259890%_ _%$%g259856259893%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop259869259916%_
                                                   _%$%target259866259911%_
                                                   '()
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g259855259890%_
                                                 _%$%g259856259893%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g259855259890%_
                                       _%$%g259856259893%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g259855259890%_ _%$%g259856259893%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g259855259890%_ _%$%g259856259893%_))))))
        (declare (not safe))
        (_%$%g259854259992%_ _%stx259853%_))))
  (define gxc#apply-body-last-let-values%
    (lambda (_%self259797%_ _%stx259798%_)
      (let* ((_%$%g259800259814%_
              (lambda (_%$%g259801259811%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g259801259811%_))))
             (_%$%g259799259849%_
              (lambda (_%$%g259801259817%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g259801259817%_))
                    (let ((_%$%e259804259819%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g259801259817%_))))
                      (let ((_%$%hd259805259822%_ (##car _%$%e259804259819%_))
                            (_%$%tl259806259824%_ (##cdr _%$%e259804259819%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl259806259824%_))
                            (let ((_%$%e259807259827%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl259806259824%_))))
                              (let ((_%$%hd259808259830%_
                                     (##car _%$%e259807259827%_))
                                    (_%$%tl259809259832%_
                                     (##cdr _%$%e259807259827%_)))
                                (gxc#compile-e__1
                                 _%self259797%_
                                 (last _%$%tl259809259832%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g259800259814%_ _%$%g259801259817%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g259800259814%_ _%$%g259801259817%_))))))
        (declare (not safe))
        (_%$%g259799259849%_ _%stx259798%_))))
  (define gxc#apply-body-setq%
    (lambda (_%self259729%_ _%stx259730%_)
      (let* ((_%$%g259732259749%_
              (lambda (_%$%g259733259746%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g259733259746%_))))
             (_%$%g259731259794%_
              (lambda (_%$%g259733259752%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g259733259752%_))
                    (let ((_%$%e259736259754%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g259733259752%_))))
                      (let ((_%$%hd259737259757%_ (##car _%$%e259736259754%_))
                            (_%$%tl259738259759%_ (##cdr _%$%e259736259754%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl259738259759%_))
                            (let ((_%$%e259739259762%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl259738259759%_))))
                              (let ((_%$%hd259740259765%_
                                     (##car _%$%e259739259762%_))
                                    (_%$%tl259741259767%_
                                     (##cdr _%$%e259739259762%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl259741259767%_))
                                    (let ((_%$%e259742259770%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl259741259767%_))))
                                      (let ((_%$%hd259743259773%_
                                             (##car _%$%e259742259770%_))
                                            (_%$%tl259744259775%_
                                             (##cdr _%$%e259742259770%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl259744259775%_))
                                            (gxc#compile-e__1
                                             _%self259729%_
                                             _%$%hd259743259773%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g259732259749%_
                                               _%$%g259733259752%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g259732259749%_
                                       _%$%g259733259752%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g259732259749%_ _%$%g259733259752%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g259732259749%_ _%$%g259733259752%_))))))
        (declare (not safe))
        (_%$%g259731259794%_ _%stx259730%_))))
  (define gxc#apply-operands
    (lambda (_%self259644%_ _%stx259645%_)
      (let* ((_%$%g259647259666%_
              (lambda (_%$%g259648259663%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g259648259663%_))))
             (_%$%g259646259726%_
              (lambda (_%$%g259648259669%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g259648259669%_))
                    (let ((_%$%e259650259671%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g259648259669%_))))
                      (let ((_%$%hd259651259674%_ (##car _%$%e259650259671%_))
                            (_%$%tl259652259676%_ (##cdr _%$%e259650259671%_)))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl259652259676%_))
                            (let ((_g261959_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice
                                      _%$%tl259652259676%_
                                      '0))))
                              (begin
                                #!void
                                (let ((_%$%target259653259679%_
                                       (##values-ref _g261959_ 0))
                                      (_%$%tl259655259681%_
                                       (##values-ref _g261959_ 1)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl259655259681%_))
                                      (letrec ((_%$%loop259656259684%_
                                                (lambda (_%$%hd259654259687%_
                                                         _%$%rands259660259689%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd259654259687%_))
                                                      (let ((_%$%e259657259691%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd259654259687%_))))
                                                        (let ((_%$%lp-hd259658259694%_
                                                               (##car _%$%e259657259691%_))
                                                              (_%$%lp-tl259659259696%_
                                                               (##cdr _%$%e259657259691%_)))
                                                          (let ((__tmp261960
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd259658259694%_
                               _%$%rands259660259689%_)))
                    (declare (not safe))
                    (_%$%loop259656259684%_
                     _%$%lp-tl259659259696%_
                     __tmp261960))))
              (let ((_%$%rands259661259699%_
                     (reverse _%$%rands259660259689%_)))
                (for-each
                 (lambda (_%$%g259714259716%_)
                   (gxc#compile-e__1 _%self259644%_ _%$%g259714259716%_))
                 (let ((__tmp261961
                        (lambda (_%$%g259718259721%_ _%$%g259719259723%_)
                          (cons _%$%g259718259721%_ _%$%g259719259723%_))))
                   (##fast-call
                    foldr__0
                    __tmp261961
                    '()
                    _%$%rands259661259699%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop259656259684%_
                                           _%$%target259653259679%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g259647259666%_
                                         _%$%g259648259669%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g259647259666%_ _%$%g259648259669%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g259647259666%_ _%$%g259648259669%_))))))
        (declare (not safe))
        (_%$%g259646259726%_ _%stx259645%_))))
  (define gxc#xform-wrap-source
    (lambda (_%stx259641%_ _%src-stx259642%_)
      (let ((__tmp261962
             (let () (##fast-call gx#stx-source _%src-stx259642%_))))
        (##fast-call gx#stx-wrap-source _%stx259641%_ __tmp261962))))
  (define gxc#xform-wrap-apply
    (lambda (_%stx259637%_ _%src-stx259638%_ _%ctx259639%_)
      (gxc#compile-e__1
       _%ctx259639%_
       (gxc#xform-wrap-source _%stx259637%_ _%src-stx259638%_))))
  (define gxc#xform-begin%
    (lambda (_%self259592%_ _%stx259593%_)
      (let* ((_%$%g259595259605%_
              (lambda (_%$%g259596259602%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g259596259602%_))))
             (_%$%g259594259634%_
              (lambda (_%$%g259596259608%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g259596259608%_))
                    (let ((_%$%e259598259610%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g259596259608%_))))
                      (let ((_%$%hd259599259613%_ (##car _%$%e259598259610%_))
                            (_%$%tl259600259615%_ (##cdr _%$%e259598259610%_)))
                        (let ((_%forms259632%_
                               (map (lambda (_%$%g259627259629%_)
                                      (gxc#compile-e__1
                                       _%self259592%_
                                       _%$%g259627259629%_))
                                    _%$%tl259600259615%_)))
                          (gxc#xform-wrap-source
                           (cons '%#begin _%forms259632%_)
                           _%stx259593%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g259595259605%_ _%$%g259596259608%_))))))
        (declare (not safe))
        (_%$%g259594259634%_ _%stx259593%_))))
  (define gxc#xform-begin-syntax%
    (lambda (_%self259546%_ _%stx259547%_)
      (let* ((_%$%g259549259559%_
              (lambda (_%$%g259550259556%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g259550259556%_))))
             (_%$%g259548259589%_
              (lambda (_%$%g259550259562%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g259550259562%_))
                    (let ((_%$%e259552259564%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g259550259562%_))))
                      (let ((_%$%hd259553259567%_ (##car _%$%e259552259564%_))
                            (_%$%tl259554259569%_ (##cdr _%$%e259552259564%_)))
                        (let ((__tmp261964
                               (lambda ()
                                 (let ((_%forms259587%_
                                        (map (lambda (_%$%g259582259584%_)
                                               (gxc#compile-e__1
                                                _%self259546%_
                                                _%$%g259582259584%_))
                                             _%$%tl259554259569%_)))
                                   (gxc#xform-wrap-source
                                    (cons '%#begin-syntax _%forms259587%_)
                                    _%stx259547%_))))
                              (__tmp261963
                               (fx+ (let ()
                                      (declare (not safe))
                                      (gx#current-expander-phi))
                                    '1)))
                          (##fast-call
                           call-with-parameters__1
                           __tmp261964
                           gx#current-expander-phi
                           __tmp261963))))
                    (let ()
                      (declare (not safe))
                      (_%$%g259549259559%_ _%$%g259550259562%_))))))
        (declare (not safe))
        (_%$%g259548259589%_ _%stx259547%_))))
  (define gxc#xform-module%
    (lambda (_%self259483%_ _%stx259484%_)
      (let* ((_%$%g259486259500%_
              (lambda (_%$%g259487259497%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g259487259497%_))))
             (_%$%g259485259543%_
              (lambda (_%$%g259487259503%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g259487259503%_))
                    (let ((_%$%e259490259505%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g259487259503%_))))
                      (let ((_%$%hd259491259508%_ (##car _%$%e259490259505%_))
                            (_%$%tl259492259510%_ (##cdr _%$%e259490259505%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl259492259510%_))
                            (let ((_%$%e259493259513%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl259492259510%_))))
                              (let ((_%$%hd259494259516%_
                                     (##car _%$%e259493259513%_))
                                    (_%$%tl259495259518%_
                                     (##cdr _%$%e259493259513%_)))
                                (let* ((_%ctx259535%_
                                        (let ()
                                          (##fast-call
                                           gxc#compile-syntax-local-e__0
                                           _%$%hd259494259516%_)))
                                       (_%code259537%_
                                        (##structure-ref
                                         _%ctx259535%_
                                         '11
                                         gx#module-context::t
                                         '#f))
                                       (_%code259540%_
                                        (let ((__tmp261965
                                               (lambda ()
                                                 (gxc#compile-e__1
                                                  _%self259483%_
                                                  _%code259537%_))))
                                          (##fast-call
                                           call-with-parameters__1
                                           __tmp261965
                                           gx#current-expander-context
                                           _%ctx259535%_))))
                                  (##structure-set!
                                   _%ctx259535%_
                                   _%code259540%_
                                   '11
                                   gx#module-context::t
                                   '#f)
                                  (gxc#xform-wrap-source
                                   (cons '%#module
                                         (cons _%$%hd259494259516%_
                                               (cons _%code259540%_ '())))
                                   _%stx259484%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g259486259500%_ _%$%g259487259503%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g259486259500%_ _%$%g259487259503%_))))))
        (declare (not safe))
        (_%$%g259485259543%_ _%stx259484%_))))
  (define gxc#xform-define-values%
    (lambda (_%self259413%_ _%stx259414%_)
      (let* ((_%$%g259416259433%_
              (lambda (_%$%g259417259430%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g259417259430%_))))
             (_%$%g259415259480%_
              (lambda (_%$%g259417259436%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g259417259436%_))
                    (let ((_%$%e259420259438%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g259417259436%_))))
                      (let ((_%$%hd259421259441%_ (##car _%$%e259420259438%_))
                            (_%$%tl259422259443%_ (##cdr _%$%e259420259438%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl259422259443%_))
                            (let ((_%$%e259423259446%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl259422259443%_))))
                              (let ((_%$%hd259424259449%_
                                     (##car _%$%e259423259446%_))
                                    (_%$%tl259425259451%_
                                     (##cdr _%$%e259423259446%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl259425259451%_))
                                    (let ((_%$%e259426259454%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl259425259451%_))))
                                      (let ((_%$%hd259427259457%_
                                             (##car _%$%e259426259454%_))
                                            (_%$%tl259428259459%_
                                             (##cdr _%$%e259426259454%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl259428259459%_))
                                            (let ((_%expr259478%_
                                                   (gxc#compile-e__1
                                                    _%self259413%_
                                                    _%$%hd259427259457%_)))
                                              (gxc#xform-wrap-source
                                               (cons '%#define-values
                                                     (cons _%$%hd259424259449%_
                                                           (cons _%expr259478%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%stx259414%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g259416259433%_
                                               _%$%g259417259436%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g259416259433%_
                                       _%$%g259417259436%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g259416259433%_ _%$%g259417259436%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g259416259433%_ _%$%g259417259436%_))))))
        (declare (not safe))
        (_%$%g259415259480%_ _%stx259414%_))))
  (define gxc#xform-define-syntax%
    (lambda (_%self259342%_ _%stx259343%_)
      (let* ((_%$%g259345259362%_
              (lambda (_%$%g259346259359%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g259346259359%_))))
             (_%$%g259344259410%_
              (lambda (_%$%g259346259365%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g259346259365%_))
                    (let ((_%$%e259349259367%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g259346259365%_))))
                      (let ((_%$%hd259350259370%_ (##car _%$%e259349259367%_))
                            (_%$%tl259351259372%_ (##cdr _%$%e259349259367%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl259351259372%_))
                            (let ((_%$%e259352259375%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl259351259372%_))))
                              (let ((_%$%hd259353259378%_
                                     (##car _%$%e259352259375%_))
                                    (_%$%tl259354259380%_
                                     (##cdr _%$%e259352259375%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl259354259380%_))
                                    (let ((_%$%e259355259383%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl259354259380%_))))
                                      (let ((_%$%hd259356259386%_
                                             (##car _%$%e259355259383%_))
                                            (_%$%tl259357259388%_
                                             (##cdr _%$%e259355259383%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl259357259388%_))
                                            (let ((__tmp261967
                                                   (lambda ()
                                                     (let ((_%expr259408%_
                                                            (gxc#compile-e__1
                                                             _%self259342%_
                                                             _%$%hd259356259386%_)))
                                                       (gxc#xform-wrap-source
                                                        (cons '%#define-syntax
                                                              (cons _%$%hd259353259378%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%expr259408%_ '())))
                _%stx259343%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (__tmp261966
                                                   (fx+ (let ()
                                                          (declare (not safe))
                                                          (gx#current-expander-phi))
                                                        '1)))
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp261967
                                               gx#current-expander-phi
                                               __tmp261966))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g259345259362%_
                                               _%$%g259346259365%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g259345259362%_
                                       _%$%g259346259365%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g259345259362%_ _%$%g259346259365%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g259345259362%_ _%$%g259346259365%_))))))
        (declare (not safe))
        (_%$%g259344259410%_ _%stx259343%_))))
  (define gxc#xform-begin-annotation%
    (lambda (_%self259272%_ _%stx259273%_)
      (let* ((_%$%g259275259292%_
              (lambda (_%$%g259276259289%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g259276259289%_))))
             (_%$%g259274259339%_
              (lambda (_%$%g259276259295%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g259276259295%_))
                    (let ((_%$%e259279259297%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g259276259295%_))))
                      (let ((_%$%hd259280259300%_ (##car _%$%e259279259297%_))
                            (_%$%tl259281259302%_ (##cdr _%$%e259279259297%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl259281259302%_))
                            (let ((_%$%e259282259305%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl259281259302%_))))
                              (let ((_%$%hd259283259308%_
                                     (##car _%$%e259282259305%_))
                                    (_%$%tl259284259310%_
                                     (##cdr _%$%e259282259305%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl259284259310%_))
                                    (let ((_%$%e259285259313%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl259284259310%_))))
                                      (let ((_%$%hd259286259316%_
                                             (##car _%$%e259285259313%_))
                                            (_%$%tl259287259318%_
                                             (##cdr _%$%e259285259313%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl259287259318%_))
                                            (let ((_%expr259337%_
                                                   (gxc#compile-e__1
                                                    _%self259272%_
                                                    _%$%hd259286259316%_)))
                                              (gxc#xform-wrap-source
                                               (cons '%#begin-annotation
                                                     (cons _%$%hd259283259308%_
                                                           (cons _%expr259337%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%stx259273%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g259275259292%_
                                               _%$%g259276259295%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g259275259292%_
                                       _%$%g259276259295%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g259275259292%_ _%$%g259276259295%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g259275259292%_ _%$%g259276259295%_))))))
        (declare (not safe))
        (_%$%g259274259339%_ _%stx259273%_))))
  (define gxc#xform-lambda%
    (lambda (_%self259210%_ _%stx259211%_)
      (let* ((_%$%g259213259227%_
              (lambda (_%$%g259214259224%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g259214259224%_))))
             (_%$%g259212259269%_
              (lambda (_%$%g259214259230%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g259214259230%_))
                    (let ((_%$%e259217259232%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g259214259230%_))))
                      (let ((_%$%hd259218259235%_ (##car _%$%e259217259232%_))
                            (_%$%tl259219259237%_ (##cdr _%$%e259217259232%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl259219259237%_))
                            (let ((_%$%e259220259240%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl259219259237%_))))
                              (let ((_%$%hd259221259243%_
                                     (##car _%$%e259220259240%_))
                                    (_%$%tl259222259245%_
                                     (##cdr _%$%e259220259240%_)))
                                (let ((__tmp261969
                                       (lambda ()
                                         (let ((_%body259267%_
                                                (map (lambda (_%$%g259262259264%_)
                                                       (gxc#compile-e__1
                                                        _%self259210%_
                                                        _%$%g259262259264%_))
                                                     _%$%tl259222259245%_)))
                                           (gxc#xform-wrap-source
                                            (cons '%#lambda
                                                  (cons _%$%hd259221259243%_
                                                        _%body259267%_))
                                            _%stx259211%_))))
                                      (__tmp261968
                                       (gxc#xform-let-locals
                                        _%$%hd259221259243%_)))
                                  (##fast-call
                                   call-with-parameters__1
                                   __tmp261969
                                   gxc#current-compile-local-env
                                   __tmp261968))))
                            (let ()
                              (declare (not safe))
                              (_%$%g259213259227%_ _%$%g259214259230%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g259213259227%_ _%$%g259214259230%_))))))
        (declare (not safe))
        (_%$%g259212259269%_ _%stx259211%_))))
  (define gxc#xform-case-lambda%
    (lambda (_%self259118%_ _%stx259119%_)
      (letrec ((_%clause-e259121%_
                (lambda (_%clause259162%_)
                  (let* ((_%$%g259164259175%_
                          (lambda (_%$%g259165259172%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g259165259172%_))))
                         (_%$%g259163259207%_
                          (lambda (_%$%g259165259178%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g259165259178%_))
                                (let ((_%$%e259168259180%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g259165259178%_))))
                                  (let ((_%$%hd259169259183%_
                                         (##car _%$%e259168259180%_))
                                        (_%$%tl259170259185%_
                                         (##cdr _%$%e259168259180%_)))
                                    (let ((__tmp261971
                                           (lambda ()
                                             (let ((_%body259205%_
                                                    (map (lambda (_%$%g259200259202%_)
                                                           (gxc#compile-e__1
                                                            _%self259118%_
                                                            _%$%g259200259202%_))
                                                         _%$%tl259170259185%_)))
                                               (cons _%$%hd259169259183%_
                                                     _%body259205%_))))
                                          (__tmp261970
                                           (gxc#xform-let-locals
                                            _%$%hd259169259183%_)))
                                      (##fast-call
                                       call-with-parameters__1
                                       __tmp261971
                                       gxc#current-compile-local-env
                                       __tmp261970))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g259164259175%_
                                   _%$%g259165259178%_))))))
                    (declare (not safe))
                    (_%$%g259163259207%_ _%clause259162%_)))))
        (let* ((_%$%g259123259133%_
                (lambda (_%$%g259124259130%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g259124259130%_))))
               (_%$%g259122259159%_
                (lambda (_%$%g259124259136%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%g259124259136%_))
                      (let ((_%$%e259126259138%_
                             (let ()
                               (##fast-call gx#stx-e _%$%g259124259136%_))))
                        (let ((_%$%hd259127259141%_
                               (##car _%$%e259126259138%_))
                              (_%$%tl259128259143%_
                               (##cdr _%$%e259126259138%_)))
                          (let ((_%clauses259157%_
                                 (map _%clause-e259121%_
                                      _%$%tl259128259143%_)))
                            (gxc#xform-wrap-source
                             (cons '%#case-lambda _%clauses259157%_)
                             _%stx259119%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g259123259133%_ _%$%g259124259136%_))))))
          (declare (not safe))
          (_%$%g259122259159%_ _%stx259119%_)))))
  (define gxc#xform-let-values%__%
    (lambda (_%self258865%_ _%stx258866%_ _%inner258867%_)
      (let* ((_%$%g258869258902%_
              (lambda (_%$%g258870258899%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g258870258899%_))))
             (_%$%g258868259103%_
              (lambda (_%$%g258870258905%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g258870258905%_))
                    (let ((_%$%e258875258907%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g258870258905%_))))
                      (let ((_%$%hd258876258910%_ (##car _%$%e258875258907%_))
                            (_%$%tl258877258912%_ (##cdr _%$%e258875258907%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl258877258912%_))
                            (let ((_%$%e258878258915%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl258877258912%_))))
                              (let ((_%$%hd258879258918%_
                                     (##car _%$%e258878258915%_))
                                    (_%$%tl258880258920%_
                                     (##cdr _%$%e258878258915%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd258879258918%_))
                                    (let ((_g261972_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice
                                              _%$%hd258879258918%_
                                              '0))))
                                      (begin
                                        #!void
                                        (let ((_%$%target258881258923%_
                                               (##values-ref _g261972_ 0))
                                              (_%$%tl258883258925%_
                                               (##values-ref _g261972_ 1)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl258883258925%_))
                                              (letrec ((_%$%loop258884258928%_
                                                        (lambda (_%$%hd258882258931%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%expr258888258933%_
                         _%$%hd258889258934%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%hd258882258931%_))
                      (let ((_%$%e258885258936%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd258882258931%_))))
                        (let ((_%$%lp-hd258886258939%_
                               (##car _%$%e258885258936%_))
                              (_%$%lp-tl258887258941%_
                               (##cdr _%$%e258885258936%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%lp-hd258886258939%_))
                              (let ((_%$%e258892258944%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%lp-hd258886258939%_))))
                                (let ((_%$%hd258893258947%_
                                       (##car _%$%e258892258944%_))
                                      (_%$%tl258894258949%_
                                       (##cdr _%$%e258892258944%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl258894258949%_))
                                      (let ((_%$%e258895258952%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl258894258949%_))))
                                        (let ((_%$%hd258896258955%_
                                               (##car _%$%e258895258952%_))
                                              (_%$%tl258897258957%_
                                               (##cdr _%$%e258895258952%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl258897258957%_))
                                              (let ((__tmp261974
                                                     (cons _%$%hd258896258955%_
                                                           _%$%expr258888258933%_))
                                                    (__tmp261973
                                                     (cons _%$%hd258893258947%_
                                                           _%$%hd258889258934%_)))
                                                (declare (not safe))
                                                (_%$%loop258884258928%_
                                                 _%$%lp-tl258887258941%_
                                                 __tmp261974
                                                 __tmp261973))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g258869258902%_
                                                 _%$%g258870258905%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g258869258902%_
                                         _%$%g258870258905%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g258869258902%_ _%$%g258870258905%_)))))
                      (let ((_%$%expr258890258960%_
                             (reverse _%$%expr258888258933%_))
                            (_%$%hd258891258961%_
                             (reverse _%$%hd258889258934%_)))
                        (let* ((_%$%g258985259001%_
                                (lambda (_%$%g258986258998%_)
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g258986258998%_))))
                               (_%$%g258984259089%_
                                (lambda (_%$%g258986259004%_)
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair/null?
                                         _%$%g258986259004%_))
                                      (let ((_g261975_
                                             (let ()
                                               (##fast-call
                                                gx#syntax-split-splice
                                                _%$%g258986259004%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target258988259006%_
                                                 (##values-ref _g261975_ 0))
                                                (_%$%tl258990259008%_
                                                 (##values-ref _g261975_ 1)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl258990259008%_))
                                                (letrec ((_%$%loop258991259011%_
                                                          (lambda (_%$%hd258989259014%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%expr258995259016%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd258989259014%_))
                        (let ((_%$%e258992259018%_
                               (let ()
                                 (##fast-call
                                  gx#syntax-e
                                  _%$%hd258989259014%_))))
                          (let ((_%$%lp-hd258993259021%_
                                 (##car _%$%e258992259018%_))
                                (_%$%lp-tl258994259023%_
                                 (##cdr _%$%e258992259018%_)))
                            (let ((__tmp261976
                                   (cons _%$%lp-hd258993259021%_
                                         _%$%expr258995259016%_)))
                              (declare (not safe))
                              (_%$%loop258991259011%_
                               _%$%lp-tl258994259023%_
                               __tmp261976))))
                        (let ((_%$%expr258996259026%_
                               (reverse _%$%expr258995259016%_)))
                          (let ((__tmp261979
                                 (lambda ()
                                   (let* ((_%$%g259042259049%_
                                           (lambda (_%$%g259043259046%_)
                                             (let ()
                                               (declare (not safe))
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g259043259046%_))))
                                          (_%$%g259041259075%_
                                           (lambda (_%$%g259043259052%_)
                                             (gxc#xform-wrap-source
                                              (cons _%$%hd258876258910%_
                                                    (cons (begin
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#syntax-check-splice-targets
                                                               _%$%expr258996259026%_
                                                               _%$%hd258891258961%_))
                                                            (let ((__tmp261980
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g259064259068%_
                                    _%$%g259065259070%_
                                    _%$%g259066259072%_)
                             (cons (cons _%$%g259065259070%_
                                         (cons _%$%g259064259068%_ '()))
                                   _%$%g259066259072%_))))
                      (##fast-call
                       foldr__1
                       __tmp261980
                       '()
                       _%$%expr258996259026%_
                       _%$%hd258891258961%_)))
                  _%$%g259043259052%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              _%stx258866%_)))
                                          (__tmp261981
                                           (map (lambda (_%$%g259077259079%_)
                                                  (gxc#compile-e__1
                                                   _%inner258867%_
                                                   _%$%g259077259079%_))
                                                _%$%tl258880258920%_)))
                                     (declare (not safe))
                                     (_%$%g259041259075%_ __tmp261981))))
                                (__tmp261977
                                 (gxc#xform-let-locals
                                  (let ((__tmp261978
                                         (lambda (_%$%g259081259084%_
                                                  _%$%g259082259086%_)
                                           (cons _%$%g259081259084%_
                                                 _%$%g259082259086%_))))
                                    (##fast-call
                                     foldr__0
                                     __tmp261978
                                     '()
                                     _%$%hd258891258961%_)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp261979
                             gxc#current-compile-local-env
                             __tmp261977)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop258991259011%_
                                                     _%$%target258988259006%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g258985259001%_
                                                   _%$%g258986259004%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g258985259001%_
                                         _%$%g258986259004%_)))))
                               (__tmp261982
                                (map (lambda (_%$%g259091259093%_)
                                       (gxc#compile-e__1
                                        _%self258865%_
                                        _%$%g259091259093%_))
                                     (let ((__tmp261983
                                            (lambda (_%$%g259095259098%_
                                                     _%$%g259096259100%_)
                                              (cons _%$%g259095259098%_
                                                    _%$%g259096259100%_))))
                                       (##fast-call
                                        foldr__0
                                        __tmp261983
                                        '()
                                        _%$%expr258890258960%_)))))
                          (declare (not safe))
                          (_%$%g258984259089%_ __tmp261982)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop258884258928%_
                                                   _%$%target258881258923%_
                                                   '()
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g258869258902%_
                                                 _%$%g258870258905%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g258869258902%_
                                       _%$%g258870258905%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g258869258902%_ _%$%g258870258905%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g258869258902%_ _%$%g258870258905%_))))))
        (declare (not safe))
        (_%$%g258868259103%_ _%stx258866%_))))
  (define gxc#xform-let-values%__0
    (lambda (_%self259109%_ _%stx259110%_)
      (let ((_%inner259112%_ _%self259109%_))
        (gxc#xform-let-values%__%
         _%self259109%_
         _%stx259110%_
         _%inner259112%_))))
  (define gxc#xform-let-values%
    (lambda (_g261984_ _g261985_ #!optional (_g261986_ '#!missing-argument))
      (cond ((##eq? _g261986_ '#!missing-argument)
             (gxc#xform-let-values%__0 _g261984_ _g261985_))
            (else (gxc#xform-let-values%__% _g261984_ _g261985_ _g261986_)))))
  (define gxc#xform-letrec-values%
    (lambda (_%self258624%_ _%stx258625%_)
      (let* ((_%$%g258627258660%_
              (lambda (_%$%g258628258657%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g258628258657%_))))
             (_%$%g258626258861%_
              (lambda (_%$%g258628258663%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g258628258663%_))
                    (let ((_%$%e258633258665%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g258628258663%_))))
                      (let ((_%$%hd258634258668%_ (##car _%$%e258633258665%_))
                            (_%$%tl258635258670%_ (##cdr _%$%e258633258665%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl258635258670%_))
                            (let ((_%$%e258636258673%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl258635258670%_))))
                              (let ((_%$%hd258637258676%_
                                     (##car _%$%e258636258673%_))
                                    (_%$%tl258638258678%_
                                     (##cdr _%$%e258636258673%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd258637258676%_))
                                    (let ((_g261987_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice
                                              _%$%hd258637258676%_
                                              '0))))
                                      (begin
                                        #!void
                                        (let ((_%$%target258639258681%_
                                               (##values-ref _g261987_ 0))
                                              (_%$%tl258641258683%_
                                               (##values-ref _g261987_ 1)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl258641258683%_))
                                              (letrec ((_%$%loop258642258686%_
                                                        (lambda (_%$%hd258640258689%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%expr258646258691%_
                         _%$%hd258647258692%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%hd258640258689%_))
                      (let ((_%$%e258643258694%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd258640258689%_))))
                        (let ((_%$%lp-hd258644258697%_
                               (##car _%$%e258643258694%_))
                              (_%$%lp-tl258645258699%_
                               (##cdr _%$%e258643258694%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%lp-hd258644258697%_))
                              (let ((_%$%e258650258702%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%lp-hd258644258697%_))))
                                (let ((_%$%hd258651258705%_
                                       (##car _%$%e258650258702%_))
                                      (_%$%tl258652258707%_
                                       (##cdr _%$%e258650258702%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl258652258707%_))
                                      (let ((_%$%e258653258710%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl258652258707%_))))
                                        (let ((_%$%hd258654258713%_
                                               (##car _%$%e258653258710%_))
                                              (_%$%tl258655258715%_
                                               (##cdr _%$%e258653258710%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl258655258715%_))
                                              (let ((__tmp261989
                                                     (cons _%$%hd258654258713%_
                                                           _%$%expr258646258691%_))
                                                    (__tmp261988
                                                     (cons _%$%hd258651258705%_
                                                           _%$%hd258647258692%_)))
                                                (declare (not safe))
                                                (_%$%loop258642258686%_
                                                 _%$%lp-tl258645258699%_
                                                 __tmp261989
                                                 __tmp261988))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g258627258660%_
                                                 _%$%g258628258663%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g258627258660%_
                                         _%$%g258628258663%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g258627258660%_ _%$%g258628258663%_)))))
                      (let ((_%$%expr258648258718%_
                             (reverse _%$%expr258646258691%_))
                            (_%$%hd258649258719%_
                             (reverse _%$%hd258647258692%_)))
                        (let ((__tmp261992
                               (lambda ()
                                 (let* ((_%$%g258744258760%_
                                         (lambda (_%$%g258745258757%_)
                                           (let ()
                                             (declare (not safe))
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g258745258757%_))))
                                        (_%$%g258743258840%_
                                         (lambda (_%$%g258745258763%_)
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair/null?
                                                  _%$%g258745258763%_))
                                               (let ((_g261993_
                                                      (let ()
                                                        (##fast-call
                                                         gx#syntax-split-splice
                                                         _%$%g258745258763%_
                                                         '0))))
                                                 (begin
                                                   #!void
                                                   (let ((_%$%target258747258765%_
                                                          (##values-ref
                                                           _g261993_
                                                           0))
                                                         (_%$%tl258749258767%_
                                                          (##values-ref
                                                           _g261993_
                                                           1)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl258749258767%_))
                                                         (letrec ((_%$%loop258750258770%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%hd258748258773%_
                                    _%$%expr258754258775%_)
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%hd258748258773%_))
                                 (let ((_%$%e258751258777%_
                                        (let ()
                                          (##fast-call
                                           gx#syntax-e
                                           _%$%hd258748258773%_))))
                                   (let ((_%$%lp-hd258752258780%_
                                          (##car _%$%e258751258777%_))
                                         (_%$%lp-tl258753258782%_
                                          (##cdr _%$%e258751258777%_)))
                                     (let ((__tmp261994
                                            (cons _%$%lp-hd258752258780%_
                                                  _%$%expr258754258775%_)))
                                       (declare (not safe))
                                       (_%$%loop258750258770%_
                                        _%$%lp-tl258753258782%_
                                        __tmp261994))))
                                 (let* ((_%$%expr258755258785%_
                                         (reverse _%$%expr258754258775%_))
                                        (_%$%g258801258808%_
                                         (lambda (_%$%g258802258805%_)
                                           (let ()
                                             (declare (not safe))
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g258802258805%_))))
                                        (_%$%g258800258833%_
                                         (lambda (_%$%g258802258811%_)
                                           (gxc#xform-wrap-source
                                            (cons _%$%hd258634258668%_
                                                  (cons (begin
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#syntax-check-splice-targets
                                                             _%$%expr258755258785%_
                                                             _%$%hd258649258719%_))
                                                          (let ((__tmp261995
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda (_%$%g258822258826%_
                                  _%$%g258823258828%_
                                  _%$%g258824258830%_)
                           (cons (cons _%$%g258823258828%_
                                       (cons _%$%g258822258826%_ '()))
                                 _%$%g258824258830%_))))
                    (##fast-call
                     foldr__1
                     __tmp261995
                     '()
                     _%$%expr258755258785%_
                     _%$%hd258649258719%_)))
                _%$%g258802258811%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            _%stx258625%_)))
                                        (__tmp261996
                                         (map (lambda (_%$%g258835258837%_)
                                                (gxc#compile-e__1
                                                 _%self258624%_
                                                 _%$%g258835258837%_))
                                              _%$%tl258638258678%_)))
                                   (declare (not safe))
                                   (_%$%g258800258833%_ __tmp261996))))))
                   (let ()
                     (declare (not safe))
                     (_%$%loop258750258770%_ _%$%target258747258765%_ '())))
                 (let ()
                   (declare (not safe))
                   (_%$%g258744258760%_ _%$%g258745258763%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g258744258760%_
                                                  _%$%g258745258763%_)))))
                                        (__tmp261997
                                         (map (lambda (_%$%g258842258844%_)
                                                (gxc#compile-e__1
                                                 _%self258624%_
                                                 _%$%g258842258844%_))
                                              (let ((__tmp261998
                                                     (lambda (_%$%g258846258849%_
                                                              _%$%g258847258851%_)
                                                       (cons _%$%g258846258849%_
                                                             _%$%g258847258851%_))))
                                                (##fast-call
                                                 foldr__0
                                                 __tmp261998
                                                 '()
                                                 _%$%expr258648258718%_)))))
                                   (declare (not safe))
                                   (_%$%g258743258840%_ __tmp261997))))
                              (__tmp261990
                               (gxc#xform-let-locals
                                (let ((__tmp261991
                                       (lambda (_%$%g258853258856%_
                                                _%$%g258854258858%_)
                                         (cons _%$%g258853258856%_
                                               _%$%g258854258858%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp261991
                                   '()
                                   _%$%hd258649258719%_)))))
                          (##fast-call
                           call-with-parameters__1
                           __tmp261992
                           gxc#current-compile-local-env
                           __tmp261990)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop258642258686%_
                                                   _%$%target258639258681%_
                                                   '()
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g258627258660%_
                                                 _%$%g258628258663%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g258627258660%_
                                       _%$%g258628258663%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g258627258660%_ _%$%g258628258663%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g258627258660%_ _%$%g258628258663%_))))))
        (declare (not safe))
        (_%$%g258626258861%_ _%stx258625%_))))
  (define gxc#xform-let-locals
    (lambda (_%bindings258491%_)
      (letrec ((_%flatten258493%_
                (lambda (_%maybe-lst258551%_)
                  (if (let () (##fast-call gx#identifier? _%maybe-lst258551%_))
                      (cons _%maybe-lst258551%_ '())
                      (let _%loop258553%_ ((_%rest258555%_ _%maybe-lst258551%_)
                                           (_%result258556%_ '()))
                        (let* ((_%__stx261769261770%_ _%rest258555%_)
                               (_%$%g258560258572%_
                                (lambda ()
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%__stx261769261770%_)))))
                          (let ((_%__kont261771261772%_
                                 (lambda (_%$%g258562258610%_
                                          _%$%g258563258611%_)
                                   (let ((__tmp261999
                                          (let ((__tmp262000
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%flatten258493%_
                                                    _%$%g258563258611%_))))
                                            (##fast-call
                                             foldl__0
                                             cons
                                             _%result258556%_
                                             __tmp262000))))
                                     (declare (not safe))
                                     (_%loop258553%_
                                      _%$%g258562258610%_
                                      __tmp261999))))
                                (_%__kont261773261774%_
                                 (lambda (_%$%g258567258584%_)
                                   (cons _%$%g258567258584%_
                                         _%result258556%_)))
                                (_%__kont261775261776%_
                                 (lambda () _%result258556%_)))
                            (let ((_%$%g258558258597%_
                                   (lambda ()
                                     (let ((_%$%g258567258584%_
                                            _%__stx261769261770%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%$%g258567258584%_))
                                           (_%__kont261773261774%_
                                            _%$%g258567258584%_)
                                           (_%__kont261775261776%_))))))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%__stx261769261770%_))
                                  (let ((_%$%e258564258602%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%__stx261769261770%_))))
                                    (let ((_%$%tl258566258607%_
                                           (##cdr _%$%e258564258602%_))
                                          (_%$%hd258565258605%_
                                           (##car _%$%e258564258602%_)))
                                      (_%__kont261771261772%_
                                       _%$%tl258566258607%_
                                       _%$%hd258565258605%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g258558258597%_)))))))))))
        (let _%loop258495%_ ((_%rest258497%_
                              (let ()
                                (declare (not safe))
                                (_%flatten258493%_ _%bindings258491%_)))
                             (_%locals258498%_
                              (let ()
                                (declare (not safe))
                                (gxc#current-compile-local-env))))
          (let* ((_%$%rest258499258510%_ _%rest258497%_)
                 (_%$%E258503258514%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (error '"No clause matching"
                             _%$%rest258499258510%_
                             '([(? identifier? id) . rest])
                             '((? identifier? id))
                             '(_)))
                    '#!void)))
            (let ((_%$%K258506258539%_
                   (lambda (_%rest258536%_ _%id258537%_)
                     (let ((__tmp262001
                            (cons (let ()
                                    (##fast-call
                                     gxc#identifier-symbol
                                     _%id258537%_))
                                  _%locals258498%_)))
                       (declare (not safe))
                       (_%loop258495%_ _%rest258536%_ __tmp262001))))
                  (_%$%K258505258528%_
                   (lambda (_%id258526%_)
                     (cons (let ()
                             (##fast-call gxc#identifier-symbol _%id258526%_))
                           _%locals258498%_)))
                  (_%$%K258504258519%_ (lambda () _%locals258498%_)))
              (let ((_%$%try-match258501258533%_
                     (lambda ()
                       (if (let ()
                             (##fast-call
                              gx#identifier?
                              _%$%rest258499258510%_))
                           (let ((_%id258531%_ _%$%rest258499258510%_))
                             (declare (not safe))
                             (_%$%K258505258528%_ _%id258531%_))
                           (let ()
                             (declare (not safe))
                             (_%$%K258504258519%_))))))
                (if (pair? _%$%rest258499258510%_)
                    (let ((_%$%tl258508258544%_ (##cdr _%$%rest258499258510%_))
                          (_%$%hd258507258542%_
                           (##car _%$%rest258499258510%_)))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%hd258507258542%_))
                          (let ((_%id258547%_ _%$%hd258507258542%_)
                                (_%rest258549%_ _%$%tl258508258544%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K258506258539%_
                               _%rest258549%_
                               _%id258547%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%try-match258501258533%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%try-match258501258533%_))))))))))
  (define gxc#xform-operands
    (lambda (_%self258443%_ _%stx258444%_)
      (let* ((_%$%g258446258457%_
              (lambda (_%$%g258447258454%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g258447258454%_))))
             (_%$%g258445258488%_
              (lambda (_%$%g258447258460%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g258447258460%_))
                    (let ((_%$%e258450258462%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g258447258460%_))))
                      (let ((_%$%hd258451258465%_ (##car _%$%e258450258462%_))
                            (_%$%tl258452258467%_ (##cdr _%$%e258450258462%_)))
                        (let ((_%rands258486%_
                               (map (lambda (_%$%g258481258483%_)
                                      (gxc#compile-e__1
                                       _%self258443%_
                                       _%$%g258481258483%_))
                                    _%$%tl258452258467%_)))
                          (gxc#xform-wrap-source
                           (cons _%$%hd258451258465%_ _%rands258486%_)
                           _%stx258444%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g258446258457%_ _%$%g258447258460%_))))))
        (declare (not safe))
        (_%$%g258445258488%_ _%stx258444%_))))
  (define gxc#xform-call% gxc#xform-operands)
  (define gxc#xform-setq%
    (lambda (_%self258373%_ _%stx258374%_)
      (let* ((_%$%g258376258393%_
              (lambda (_%$%g258377258390%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g258377258390%_))))
             (_%$%g258375258440%_
              (lambda (_%$%g258377258396%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g258377258396%_))
                    (let ((_%$%e258380258398%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g258377258396%_))))
                      (let ((_%$%hd258381258401%_ (##car _%$%e258380258398%_))
                            (_%$%tl258382258403%_ (##cdr _%$%e258380258398%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl258382258403%_))
                            (let ((_%$%e258383258406%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl258382258403%_))))
                              (let ((_%$%hd258384258409%_
                                     (##car _%$%e258383258406%_))
                                    (_%$%tl258385258411%_
                                     (##cdr _%$%e258383258406%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl258385258411%_))
                                    (let ((_%$%e258386258414%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl258385258411%_))))
                                      (let ((_%$%hd258387258417%_
                                             (##car _%$%e258386258414%_))
                                            (_%$%tl258388258419%_
                                             (##cdr _%$%e258386258414%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl258388258419%_))
                                            (let ((_%expr258438%_
                                                   (gxc#compile-e__1
                                                    _%self258373%_
                                                    _%$%hd258387258417%_)))
                                              (gxc#xform-wrap-source
                                               (cons '%#set!
                                                     (cons _%$%hd258384258409%_
                                                           (cons _%expr258438%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%stx258374%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g258376258393%_
                                               _%$%g258377258396%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g258376258393%_
                                       _%$%g258377258396%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g258376258393%_ _%$%g258377258396%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g258376258393%_ _%$%g258377258396%_))))))
        (declare (not safe))
        (_%$%g258375258440%_ _%stx258374%_)))))
