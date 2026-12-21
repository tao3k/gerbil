(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/core/mop~MOP-2#_g30776_
    (##structure
     gx#syntax-quote::t
     'declaration-type-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/core/mop~MOP-2#runtime-type-info::t
      (make-class-type
       'gerbil/core#runtime-type-info::t
       'runtime-type-info
       (list)
       '(id name type-descriptor type-identifier)
       '((print: name))
       '#f))
    (define gerbil/core/mop~MOP-2#runtime-type-info?
      (make-class-predicate gerbil/core/mop~MOP-2#runtime-type-info::t))
    (define gerbil/core/mop~MOP-2#make-runtime-type-info
      (lambda _%$args25821%_
        (apply make-instance
               gerbil/core/mop~MOP-2#runtime-type-info::t
               _%$args25821%_)))
    (define gerbil/core/mop~MOP-2#!runtime-type-id
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'id))
    (define gerbil/core/mop~MOP-2#!runtime-type-name
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'name))
    (define gerbil/core/mop~MOP-2#!runtime-type-descriptor
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#!runtime-type-identifier
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-identifier))
    (define gerbil/core/mop~MOP-2#!runtime-type-id-set!
      (make-class-slot-mutator gerbil/core/mop~MOP-2#runtime-type-info::t 'id))
    (define gerbil/core/mop~MOP-2#!runtime-type-name-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'name))
    (define gerbil/core/mop~MOP-2#!runtime-type-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#!runtime-type-identifier-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-identifier))
    (define gerbil/core/mop~MOP-2#&!runtime-type-id
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'id))
    (define gerbil/core/mop~MOP-2#&!runtime-type-name
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'name))
    (define gerbil/core/mop~MOP-2#&!runtime-type-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#&!runtime-type-identifier
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-identifier))
    (define gerbil/core/mop~MOP-2#&!runtime-type-id-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'id))
    (define gerbil/core/mop~MOP-2#&!runtime-type-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'name))
    (define gerbil/core/mop~MOP-2#&!runtime-type-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#&!runtime-type-identifier-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-identifier))
    (define gerbil/core/mop~MOP-2#meta-object::t
      (make-class-type
       'gerbil/core#meta-object::t
       'meta-object
       (list)
       '(methods)
       '()
       '#f))
    (define gerbil/core/mop~MOP-2#meta-object?
      (make-class-predicate gerbil/core/mop~MOP-2#meta-object::t))
    (define gerbil/core/mop~MOP-2#make-meta-object
      (lambda _%$args25818%_
        (apply make-instance
               gerbil/core/mop~MOP-2#meta-object::t
               _%$args25818%_)))
    (define gerbil/core/mop~MOP-2#meta-object-methods
      (make-class-slot-accessor gerbil/core/mop~MOP-2#meta-object::t 'methods))
    (define gerbil/core/mop~MOP-2#meta-object-methods-set!
      (make-class-slot-mutator gerbil/core/mop~MOP-2#meta-object::t 'methods))
    (define gerbil/core/mop~MOP-2#&meta-object-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#meta-object::t
       'methods))
    (define gerbil/core/mop~MOP-2#&meta-object-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#meta-object::t
       'methods))
    (define gerbil/core/mop~MOP-2#class-type-info::t
      (make-class-type
       'gerbil/core#class-type-info::t
       'class-type-info
       (list gerbil/core/mop~MOP-2#runtime-type-info::t
             gerbil/core/mop~MOP-2#meta-object::t)
       '(super slots
               precedence-list
               ordered-slots
               struct?
               final?
               system?
               metaclass
               constructor-method
               constructor
               predicate
               accessors
               mutators
               unchecked-accessors
               unchecked-mutators
               slot-types
               slot-defaults
               slot-contracts
               slot-offsets)
       '((print: name))
       '#f))
    (define gerbil/core/mop~MOP-2#class-type-info?
      (make-class-predicate gerbil/core/mop~MOP-2#class-type-info::t))
    (define gerbil/core/mop~MOP-2#make-class-type-info
      (lambda _%$args25815%_
        (apply make-instance
               gerbil/core/mop~MOP-2#class-type-info::t
               _%$args25815%_)))
    (define gerbil/core/mop~MOP-2#!class-type-super
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'super))
    (define gerbil/core/mop~MOP-2#!class-type-slots
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slots))
    (define gerbil/core/mop~MOP-2#!class-type-precedence-list
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'precedence-list))
    (define gerbil/core/mop~MOP-2#!class-type-ordered-slots
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'ordered-slots))
    (define gerbil/core/mop~MOP-2#!class-type-struct?
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'struct?))
    (define gerbil/core/mop~MOP-2#!class-type-final?
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'final?))
    (define gerbil/core/mop~MOP-2#!class-type-system?
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'system?))
    (define gerbil/core/mop~MOP-2#!class-type-metaclass
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'metaclass))
    (define gerbil/core/mop~MOP-2#!class-type-constructor-method
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor-method))
    (define gerbil/core/mop~MOP-2#!class-type-constructor
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor))
    (define gerbil/core/mop~MOP-2#!class-type-predicate
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'predicate))
    (define gerbil/core/mop~MOP-2#!class-type-accessors
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'accessors))
    (define gerbil/core/mop~MOP-2#!class-type-mutators
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'mutators))
    (define gerbil/core/mop~MOP-2#!class-type-unchecked-accessors
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-accessors))
    (define gerbil/core/mop~MOP-2#!class-type-unchecked-mutators
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-mutators))
    (define gerbil/core/mop~MOP-2#!class-type-slot-types
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-types))
    (define gerbil/core/mop~MOP-2#!class-type-slot-defaults
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-defaults))
    (define gerbil/core/mop~MOP-2#!class-type-slot-contracts
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-contracts))
    (define gerbil/core/mop~MOP-2#!class-type-slot-offsets
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-offsets))
    (define gerbil/core/mop~MOP-2#!class-type-id
      (make-class-slot-accessor gerbil/core/mop~MOP-2#class-type-info::t 'id))
    (define gerbil/core/mop~MOP-2#!class-type-name
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'name))
    (define gerbil/core/mop~MOP-2#!class-type-descriptor
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#!class-type-methods
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'methods))
    (define gerbil/core/mop~MOP-2#!class-type-super-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'super))
    (define gerbil/core/mop~MOP-2#!class-type-slots-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slots))
    (define gerbil/core/mop~MOP-2#!class-type-precedence-list-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'precedence-list))
    (define gerbil/core/mop~MOP-2#!class-type-ordered-slots-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'ordered-slots))
    (define gerbil/core/mop~MOP-2#!class-type-struct?-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'struct?))
    (define gerbil/core/mop~MOP-2#!class-type-final?-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'final?))
    (define gerbil/core/mop~MOP-2#!class-type-system?-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'system?))
    (define gerbil/core/mop~MOP-2#!class-type-metaclass-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'metaclass))
    (define gerbil/core/mop~MOP-2#!class-type-constructor-method-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor-method))
    (define gerbil/core/mop~MOP-2#!class-type-constructor-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor))
    (define gerbil/core/mop~MOP-2#!class-type-predicate-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'predicate))
    (define gerbil/core/mop~MOP-2#!class-type-accessors-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'accessors))
    (define gerbil/core/mop~MOP-2#!class-type-mutators-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'mutators))
    (define gerbil/core/mop~MOP-2#!class-type-unchecked-accessors-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-accessors))
    (define gerbil/core/mop~MOP-2#!class-type-unchecked-mutators-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-mutators))
    (define gerbil/core/mop~MOP-2#!class-type-slot-types-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-types))
    (define gerbil/core/mop~MOP-2#!class-type-slot-defaults-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-defaults))
    (define gerbil/core/mop~MOP-2#!class-type-slot-contracts-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-contracts))
    (define gerbil/core/mop~MOP-2#!class-type-slot-offsets-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-offsets))
    (define gerbil/core/mop~MOP-2#!class-type-id-set!
      (make-class-slot-mutator gerbil/core/mop~MOP-2#class-type-info::t 'id))
    (define gerbil/core/mop~MOP-2#!class-type-name-set!
      (make-class-slot-mutator gerbil/core/mop~MOP-2#class-type-info::t 'name))
    (define gerbil/core/mop~MOP-2#!class-type-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#!class-type-methods-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'methods))
    (define gerbil/core/mop~MOP-2#&!class-type-super
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'super))
    (define gerbil/core/mop~MOP-2#&!class-type-slots
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slots))
    (define gerbil/core/mop~MOP-2#&!class-type-precedence-list
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'precedence-list))
    (define gerbil/core/mop~MOP-2#&!class-type-ordered-slots
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'ordered-slots))
    (define gerbil/core/mop~MOP-2#&!class-type-struct?
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'struct?))
    (define gerbil/core/mop~MOP-2#&!class-type-final?
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'final?))
    (define gerbil/core/mop~MOP-2#&!class-type-system?
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'system?))
    (define gerbil/core/mop~MOP-2#&!class-type-metaclass
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'metaclass))
    (define gerbil/core/mop~MOP-2#&!class-type-constructor-method
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor-method))
    (define gerbil/core/mop~MOP-2#&!class-type-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor))
    (define gerbil/core/mop~MOP-2#&!class-type-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'predicate))
    (define gerbil/core/mop~MOP-2#&!class-type-accessors
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'accessors))
    (define gerbil/core/mop~MOP-2#&!class-type-mutators
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'mutators))
    (define gerbil/core/mop~MOP-2#&!class-type-unchecked-accessors
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-accessors))
    (define gerbil/core/mop~MOP-2#&!class-type-unchecked-mutators
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-mutators))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-types
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-types))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-defaults
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-defaults))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-contracts
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-contracts))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-offsets
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-offsets))
    (define gerbil/core/mop~MOP-2#&!class-type-id
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'id))
    (define gerbil/core/mop~MOP-2#&!class-type-name
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'name))
    (define gerbil/core/mop~MOP-2#&!class-type-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#&!class-type-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'methods))
    (define gerbil/core/mop~MOP-2#&!class-type-super-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'super))
    (define gerbil/core/mop~MOP-2#&!class-type-slots-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slots))
    (define gerbil/core/mop~MOP-2#&!class-type-precedence-list-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'precedence-list))
    (define gerbil/core/mop~MOP-2#&!class-type-ordered-slots-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'ordered-slots))
    (define gerbil/core/mop~MOP-2#&!class-type-struct?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'struct?))
    (define gerbil/core/mop~MOP-2#&!class-type-final?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'final?))
    (define gerbil/core/mop~MOP-2#&!class-type-system?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'system?))
    (define gerbil/core/mop~MOP-2#&!class-type-metaclass-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'metaclass))
    (define gerbil/core/mop~MOP-2#&!class-type-constructor-method-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor-method))
    (define gerbil/core/mop~MOP-2#&!class-type-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor))
    (define gerbil/core/mop~MOP-2#&!class-type-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'predicate))
    (define gerbil/core/mop~MOP-2#&!class-type-accessors-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'accessors))
    (define gerbil/core/mop~MOP-2#&!class-type-mutators-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'mutators))
    (define gerbil/core/mop~MOP-2#&!class-type-unchecked-accessors-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-accessors))
    (define gerbil/core/mop~MOP-2#&!class-type-unchecked-mutators-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-mutators))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-types-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-types))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-defaults-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-defaults))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-contracts-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-contracts))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-offsets-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-offsets))
    (define gerbil/core/mop~MOP-2#&!class-type-id-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'id))
    (define gerbil/core/mop~MOP-2#&!class-type-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'name))
    (define gerbil/core/mop~MOP-2#&!class-type-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#&!class-type-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'methods))
    (define gerbil/core/mop~MOP-2#class-type-info::apply-macro-expander
      (lambda (_%self25728%_ _%stx25729%_)
        (let* ((_%$%g2573125750%_
                (lambda (_%$%g2573225747%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g2573225747%_)))
               (_%$%g2573025812%_
                (lambda (_%$%g2573225753%_)
                  (if (gx#stx-pair? _%$%g2573225753%_)
                      (let ((_%$%e2573425755%_
                             (gx#syntax-e _%$%g2573225753%_)))
                        (let ((_%$%hd2573525758%_ (##car _%$%e2573425755%_))
                              (_%$%tl2573625760%_ (##cdr _%$%e2573425755%_)))
                          (if (gx#stx-pair/null? _%$%tl2573625760%_)
                              (let ((_g30768_
                                     (gx#syntax-split-splice
                                      _%$%tl2573625760%_
                                      '0)))
                                (begin
                                  (let ((_g30769_
                                         (if (##values? _g30768_)
                                             (##values-length _g30768_)
                                             1)))
                                    (if (not (##fx= _g30769_ 2))
                                        (error "Context expects 2 values"
                                               _g30769_)))
                                  (let ((_%$%target2573725763%_
                                         (##values-ref _g30768_ 0))
                                        (_%$%tl2573925765%_
                                         (##values-ref _g30768_ 1)))
                                    (if (gx#stx-null? _%$%tl2573925765%_)
                                        (letrec ((_%$%loop2574025768%_
                                                  (lambda (_%$%hd2573825771%_
                                                           _%$%arg2574425773%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd2573825771%_)
                                                        (let ((_%$%e2574125775%_
                                                               (gx#syntax-e
                                                                _%$%hd2573825771%_)))
                                                          (let ((_%$%lp-hd2574225778%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e2574125775%_))
                        (_%$%lp-tl2574325780%_ (##cdr _%$%e2574125775%_)))
                    (let ((__tmp30770
                           (cons _%$%lp-hd2574225778%_ _%$%arg2574425773%_)))
                      (declare (not safe))
                      (_%$%loop2574025768%_
                       _%$%lp-tl2574325780%_
                       __tmp30770))))
                (let* ((_%$%arg2574525783%_ (reverse _%$%arg2574425773%_))
                       (_%$e25799%_
                        (let ((__obj30662 _%self25728%_))
                          (if (##structure-direct-instance-of?
                               __obj30662
                               'gerbil/core#class-type-info::t)
                              (##unchecked-structure-ref
                               __obj30662
                               '15
                               '#f
                               '#f)
                              (class-slot-ref
                               gerbil/core/mop~MOP-2#class-type-info::t
                               __obj30662
                               'constructor)))))
                  (if _%$e25799%_
                      (cons _%$e25799%_
                            (foldr (lambda (_%$%g2580325806%_
                                            _%$%g2580425808%_)
                                     (cons _%$%g2580325806%_
                                           _%$%g2580425808%_))
                                   '()
                                   _%$%arg2574525783%_))
                      (gx#raise-syntax-error
                       '#f
                       '"no constructor defined for class"
                       _%stx25729%_
                       _%self25728%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop2574025768%_
                                             _%$%target2573725763%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2573125750%_
                                           _%$%g2573225753%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2573125750%_ _%$%g2573225753%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g2573125750%_ _%$%g2573225753%_))))))
          (declare (not safe))
          (_%$%g2573025812%_ _%stx25729%_))))
    (define gerbil/core/mop~MOP-2#class-type-info::apply-macro-expander::specialize
      (lambda (__klass30356 __method-table30357)
        (if (subclass? __klass30356 gerbil/core/mop~MOP-2#class-type-info::t)
            (let ((__constructor30358
                   (let ((__slot30359
                          (class-slot-offset __klass30356 'constructor)))
                     (if __slot30359
                         __slot30359
                         (error '"Unknown slot" 'constructor)))))
              (lambda (_%self25728%_ _%stx25729%_)
                (let* ((_%$%g2573125750%_
                        (lambda (_%$%g2573225747%_)
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%$%g2573225747%_)))
                       (_%$%g2573025812%_
                        (lambda (_%$%g2573225753%_)
                          (if (gx#stx-pair? _%$%g2573225753%_)
                              (let ((_%$%e2573425755%_
                                     (gx#syntax-e _%$%g2573225753%_)))
                                (let ((_%$%hd2573525758%_
                                       (##car _%$%e2573425755%_))
                                      (_%$%tl2573625760%_
                                       (##cdr _%$%e2573425755%_)))
                                  (if (gx#stx-pair/null? _%$%tl2573625760%_)
                                      (let ((_g30771_
                                             (gx#syntax-split-splice
                                              _%$%tl2573625760%_
                                              '0)))
                                        (begin
                                          (let ((_g30772_
                                                 (if (##values? _g30771_)
                                                     (##values-length _g30771_)
                                                     1)))
                                            (if (not (##fx= _g30772_ 2))
                                                (error "Context expects 2 values"
                                                       _g30772_)))
                                          (let ((_%$%target2573725763%_
                                                 (##values-ref _g30771_ 0))
                                                (_%$%tl2573925765%_
                                                 (##values-ref _g30771_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl2573925765%_)
                                                (letrec ((_%$%loop2574025768%_
                                                          (lambda (_%$%hd2573825771%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%arg2574425773%_)
                    (if (gx#stx-pair? _%$%hd2573825771%_)
                        (let ((_%$%e2574125775%_
                               (gx#syntax-e _%$%hd2573825771%_)))
                          (let ((_%$%lp-hd2574225778%_
                                 (##car _%$%e2574125775%_))
                                (_%$%lp-tl2574325780%_
                                 (##cdr _%$%e2574125775%_)))
                            (let ((__tmp30773
                                   (cons _%$%lp-hd2574225778%_
                                         _%$%arg2574425773%_)))
                              (declare (not safe))
                              (_%$%loop2574025768%_
                               _%$%lp-tl2574325780%_
                               __tmp30773))))
                        (let* ((_%$%arg2574525783%_
                                (reverse _%$%arg2574425773%_))
                               (_%$e25799%_
                                (##unchecked-structure-ref
                                 _%self25728%_
                                 __constructor30358
                                 '#f
                                 '#f)))
                          (if _%$e25799%_
                              (cons _%$e25799%_
                                    (foldr (lambda (_%$%g2580325806%_
                                                    _%$%g2580425808%_)
                                             (cons _%$%g2580325806%_
                                                   _%$%g2580425808%_))
                                           '()
                                           _%$%arg2574525783%_))
                              (gx#raise-syntax-error
                               '#f
                               '"no constructor defined for class"
                               _%stx25729%_
                               _%self25728%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop2574025768%_
                                                     _%$%target2573725763%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2573125750%_
                                                   _%$%g2573225753%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2573125750%_
                                         _%$%g2573225753%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2573125750%_ _%$%g2573225753%_))))))
                  (declare (not safe))
                  (_%$%g2573025812%_ _%stx25729%_))))
            gerbil/core/mop~MOP-2#class-type-info::apply-macro-expander)))
    (bind-specializer!
     gerbil/core/mop~MOP-2#class-type-info::apply-macro-expander
     gerbil/core/mop~MOP-2#class-type-info::apply-macro-expander::specialize)
    (bind-method!
     gerbil/core/mop~MOP-2#class-type-info::t
     'apply-macro-expander
     gerbil/core/mop~MOP-2#class-type-info::apply-macro-expander)
    (define gerbil/core/mop~MOP-2#declaration-type-value__%
      (lambda (_%id25714%_ _%lookup25715%_)
        (call-with-parameters
         (lambda () (_%lookup25715%_ _%id25714%_))
         gx#current-expander-phi
         (fx1- (gx#current-expander-phi)))))
    (define gerbil/core/mop~MOP-2#declaration-type-value__0
      (lambda (_%id25721%_)
        (let ((_%lookup25723%_ gx#syntax-local-value))
          (gerbil/core/mop~MOP-2#declaration-type-value__%
           _%id25721%_
           _%lookup25723%_))))
    (define gerbil/core/mop~MOP-2#declaration-type-value
      (lambda (_g30774_ #!optional (_g30775_ '#!missing-argument))
        (cond ((##eq? _g30775_ '#!missing-argument)
               (gerbil/core/mop~MOP-2#declaration-type-value__0 _g30774_))
              (else
               (gerbil/core/mop~MOP-2#declaration-type-value__%
                _g30774_
                _g30775_)))))
    (bind-method!
     gerbil/core/mop~MOP-2#runtime-type-info::t
     ':repr
     (lambda (_%self25711%_)
       (cons '%#call
             (cons (cons '%#ref (cons gerbil/core/mop~MOP-2#_g30776_ '()))
                   (cons (cons '%#quote-syntax
                               (cons (let ((__obj30663 _%self25711%_))
                                       (if (##structure-direct-instance-of?
                                            __obj30663
                                            'gerbil/core#runtime-type-info::t)
                                           (##unchecked-structure-ref
                                            __obj30663
                                            '4
                                            '#f
                                            '#f)
                                           (class-slot-ref
                                            gerbil/core/mop~MOP-2#runtime-type-info::t
                                            __obj30663
                                            'type-identifier)))
                                     '()))
                         '())))))
    (bind-method!
     gerbil/core/mop~MOP-2#class-type-info::t
     ':type
     (lambda (_%self25709%_)
       (cons 'class
             (cons (let ((__obj30664 _%self25709%_))
                     (if (##structure-direct-instance-of?
                          __obj30664
                          'gerbil/core#class-type-info::t)
                         (##unchecked-structure-ref __obj30664 '2 '#f '#f)
                         (class-slot-ref
                          gerbil/core/mop~MOP-2#class-type-info::t
                          __obj30664
                          'id)))
                   (cons (let ((__obj30665 _%self25709%_))
                           (if (##structure-direct-instance-of?
                                __obj30665
                                'gerbil/core#class-type-info::t)
                               (##unchecked-structure-ref
                                __obj30665
                                '4
                                '#f
                                '#f)
                               (class-slot-ref
                                gerbil/core/mop~MOP-2#class-type-info::t
                                __obj30665
                                'type-descriptor)))
                         (cons (let ((__obj30666 _%self25709%_))
                                 (if (##structure-direct-instance-of?
                                      __obj30666
                                      'gerbil/core#class-type-info::t)
                                     (##unchecked-structure-ref
                                      __obj30666
                                      '6
                                      '#f
                                      '#f)
                                     (class-slot-ref
                                      gerbil/core/mop~MOP-2#class-type-info::t
                                      __obj30666
                                      'super)))
                               (cons (let ((__obj30667 _%self25709%_))
                                       (if (##structure-direct-instance-of?
                                            __obj30667
                                            'gerbil/core#class-type-info::t)
                                           (##unchecked-structure-ref
                                            __obj30667
                                            '7
                                            '#f
                                            '#f)
                                           (class-slot-ref
                                            gerbil/core/mop~MOP-2#class-type-info::t
                                            __obj30667
                                            'slots)))
                                     (cons (let ((__obj30668 _%self25709%_))
                                             (if (##structure-direct-instance-of?
                                                  __obj30668
                                                  'gerbil/core#class-type-info::t)
                                                 (##unchecked-structure-ref
                                                  __obj30668
                                                  '14
                                                  '#f
                                                  '#f)
                                                 (class-slot-ref
                                                  gerbil/core/mop~MOP-2#class-type-info::t
                                                  __obj30668
                                                  'constructor-method)))
                                           (cons (let ((__obj30669
                                                        _%self25709%_))
                                                   (if (##structure-direct-instance-of?
                                                        __obj30669
                                                        'gerbil/core#class-type-info::t)
                                                       (##unchecked-structure-ref
                                                        __obj30669
                                                        '10
                                                        '#f
                                                        '#f)
                                                       (class-slot-ref
                                                        gerbil/core/mop~MOP-2#class-type-info::t
                                                        __obj30669
                                                        'struct?)))
                                                 (cons (let ((__obj30670
                                                              _%self25709%_))
                                                         (if (##structure-direct-instance-of?
                                                              __obj30670
                                                              'gerbil/core#class-type-info::t)
                                                             (##unchecked-structure-ref
                                                              __obj30670
                                                              '11
                                                              '#f
                                                              '#f)
                                                             (class-slot-ref
                                                              gerbil/core/mop~MOP-2#class-type-info::t
                                                              __obj30670
                                                              'final?)))
                                                       (cons (let ((__obj30671
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%self25709%_))
                       (if (##structure-direct-instance-of?
                            __obj30671
                            'gerbil/core#class-type-info::t)
                           (##unchecked-structure-ref __obj30671 '12 '#f '#f)
                           (class-slot-ref
                            gerbil/core/mop~MOP-2#class-type-info::t
                            __obj30671
                            'system?)))
                     (cons (let ((__obj30672 _%self25709%_))
                             (if (##structure-direct-instance-of?
                                  __obj30672
                                  'gerbil/core#class-type-info::t)
                                 (##unchecked-structure-ref
                                  __obj30672
                                  '13
                                  '#f
                                  '#f)
                                 (class-slot-ref
                                  gerbil/core/mop~MOP-2#class-type-info::t
                                  __obj30672
                                  'metaclass)))
                           '()))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
    (define gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__%
      (lambda (_%stx25691%_ _%is?25692%_)
        (if (gx#identifier? _%stx25691%_)
            (let ((_%$%e2569325695%_
                   (gx#syntax-local-value _%stx25691%_ false)))
              (if _%$%e2569325695%_
                  (let ((_%e25697%_ _%$%e2569325695%_))
                    (if (let ()
                          (declare (not safe))
                          (class-instance?
                           gerbil/core/mop~MOP-2#runtime-type-info::t
                           _%e25697%_))
                        (_%is?25692%_ _%e25697%_)
                        '#f))
                  '#f))
            '#f)))
    (define gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__0
      (lambda (_%stx25702%_)
        (let ((_%is?25704%_ true))
          (gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__%
           _%stx25702%_
           _%is?25704%_))))
    (define gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?
      (lambda (_g30777_ #!optional (_g30778_ '#!missing-argument))
        (cond ((##eq? _g30778_ '#!missing-argument)
               (gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__0
                _g30777_))
              (else
               (gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__%
                _g30777_
                _g30778_)))))
    (define gerbil/core/mop~MOP-2#syntax-local-class-type-info?__%
      (lambda (_%stx25672%_ _%is?25673%_)
        (if (gx#identifier? _%stx25672%_)
            (let ((_%$%e2567425676%_
                   (gx#syntax-local-value _%stx25672%_ false)))
              (if _%$%e2567425676%_
                  (let ((_%e25678%_ _%$%e2567425676%_))
                    (if (let ()
                          (declare (not safe))
                          (class-instance?
                           gerbil/core/mop~MOP-2#class-type-info::t
                           _%e25678%_))
                        (_%is?25673%_ _%e25678%_)
                        '#f))
                  '#f))
            '#f)))
    (define gerbil/core/mop~MOP-2#syntax-local-class-type-info?__0
      (lambda (_%stx25683%_)
        (let ((_%is?25685%_ true))
          (gerbil/core/mop~MOP-2#syntax-local-class-type-info?__%
           _%stx25683%_
           _%is?25685%_))))
    (define gerbil/core/mop~MOP-2#syntax-local-class-type-info?
      (lambda (_g30779_ #!optional (_g30780_ '#!missing-argument))
        (cond ((##eq? _g30780_ '#!missing-argument)
               (gerbil/core/mop~MOP-2#syntax-local-class-type-info?__0
                _g30779_))
              (else
               (gerbil/core/mop~MOP-2#syntax-local-class-type-info?__%
                _g30779_
                _g30780_)))))))
