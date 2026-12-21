(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/core/macro-object#macro-object::t
    (make-class-type
     'gerbil/core#macro-object::t
     'macro-object
     (list)
     '(macro)
     '()
     '#f))
  (define gerbil/core/macro-object#macro-object?
    (make-class-predicate gerbil/core/macro-object#macro-object::t))
  (define gerbil/core/macro-object#make-macro-object
    (lambda _%$args31478%_
      (apply make-instance
             gerbil/core/macro-object#macro-object::t
             _%$args31478%_)))
  (define gerbil/core/macro-object#macro-object-macro
    (make-class-slot-accessor gerbil/core/macro-object#macro-object::t 'macro))
  (define gerbil/core/macro-object#macro-object-macro-set!
    (make-class-slot-mutator gerbil/core/macro-object#macro-object::t 'macro))
  (define gerbil/core/macro-object#&macro-object-macro
    (make-class-slot-unchecked-accessor
     gerbil/core/macro-object#macro-object::t
     'macro))
  (define gerbil/core/macro-object#&macro-object-macro-set!
    (make-class-slot-unchecked-mutator
     gerbil/core/macro-object#macro-object::t
     'macro))
  (define gerbil/core/macro-object#macro-object::apply-macro-expander
    (lambda (_%self31475%_ _%stx31476%_)
      (gx#core-apply-expander
       (let ((__obj31485 _%self31475%_))
         (if (##structure-direct-instance-of?
              __obj31485
              'gerbil/core#macro-object::t)
             (##unchecked-structure-ref __obj31485 '1 '#f '#f)
             (class-slot-ref
              gerbil/core/macro-object#macro-object::t
              __obj31485
              'macro)))
       _%stx31476%_)))
  (define gerbil/core/macro-object#macro-object::apply-macro-expander::specialize
    (lambda (__klass31480 __method-table31481)
      (if (subclass? __klass31480 gerbil/core/macro-object#macro-object::t)
          (let ((__macro31482
                 (let ((__slot31483 (class-slot-offset __klass31480 'macro)))
                   (if __slot31483
                       __slot31483
                       (error '"Unknown slot" 'macro)))))
            (lambda (_%self31475%_ _%stx31476%_)
              (gx#core-apply-expander
               (##unchecked-structure-ref _%self31475%_ __macro31482 '#f '#f)
               _%stx31476%_)))
          gerbil/core/macro-object#macro-object::apply-macro-expander)))
  (bind-specializer!
   gerbil/core/macro-object#macro-object::apply-macro-expander
   gerbil/core/macro-object#macro-object::apply-macro-expander::specialize)
  (bind-method!
   gerbil/core/macro-object#macro-object::t
   'apply-macro-expander
   gerbil/core/macro-object#macro-object::apply-macro-expander
   '#f))
