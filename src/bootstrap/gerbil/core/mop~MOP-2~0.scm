(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/core/mop~MOP-2#_g30778_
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
      (lambda _%$args25823%_
        (apply make-instance
               gerbil/core/mop~MOP-2#runtime-type-info::t
               _%$args25823%_)))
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
      (lambda _%$args25820%_
        (apply make-instance
               gerbil/core/mop~MOP-2#meta-object::t
               _%$args25820%_)))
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
      (lambda _%$args25817%_
        (apply make-instance
               gerbil/core/mop~MOP-2#class-type-info::t
               _%$args25817%_)))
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
      (lambda (_%self25730%_ _%stx25731%_)
        (let* ((_%$%g2573325752%_
                (lambda (_%$%g2573425749%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g2573425749%_)))
               (_%$%g2573225814%_
                (lambda (_%$%g2573425755%_)
                  (if (gx#stx-pair? _%$%g2573425755%_)
                      (let ((_%$%e2573625757%_
                             (gx#syntax-e _%$%g2573425755%_)))
                        (let ((_%$%hd2573725760%_ (##car _%$%e2573625757%_))
                              (_%$%tl2573825762%_ (##cdr _%$%e2573625757%_)))
                          (if (gx#stx-pair/null? _%$%tl2573825762%_)
                              (let ((_g30770_
                                     (gx#syntax-split-splice
                                      _%$%tl2573825762%_
                                      '0)))
                                (begin
                                  (let ((_g30771_
                                         (if (##values? _g30770_)
                                             (##values-length _g30770_)
                                             1)))
                                    (if (not (##fx= _g30771_ 2))
                                        (error "Context expects 2 values"
                                               _g30771_)))
                                  (let ((_%$%target2573925765%_
                                         (##values-ref _g30770_ 0))
                                        (_%$%tl2574125767%_
                                         (##values-ref _g30770_ 1)))
                                    (if (gx#stx-null? _%$%tl2574125767%_)
                                        (letrec ((_%$%loop2574225770%_
                                                  (lambda (_%$%hd2574025773%_
                                                           _%$%arg2574625775%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd2574025773%_)
                                                        (let ((_%$%e2574325777%_
                                                               (gx#syntax-e
                                                                _%$%hd2574025773%_)))
                                                          (let ((_%$%lp-hd2574425780%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e2574325777%_))
                        (_%$%lp-tl2574525782%_ (##cdr _%$%e2574325777%_)))
                    (let ((__tmp30772
                           (cons _%$%lp-hd2574425780%_ _%$%arg2574625775%_)))
                      (declare (not safe))
                      (_%$%loop2574225770%_
                       _%$%lp-tl2574525782%_
                       __tmp30772))))
                (let* ((_%$%arg2574725785%_ (reverse _%$%arg2574625775%_))
                       (_%$e25801%_
                        (let ((__obj30664 _%self25730%_))
                          (if (##structure-direct-instance-of?
                               __obj30664
                               'gerbil/core#class-type-info::t)
                              (##unchecked-structure-ref
                               __obj30664
                               '15
                               '#f
                               '#f)
                              (class-slot-ref
                               gerbil/core/mop~MOP-2#class-type-info::t
                               __obj30664
                               'constructor)))))
                  (if _%$e25801%_
                      (cons _%$e25801%_
                            (foldr (lambda (_%$%g2580525808%_
                                            _%$%g2580625810%_)
                                     (cons _%$%g2580525808%_
                                           _%$%g2580625810%_))
                                   '()
                                   _%$%arg2574725785%_))
                      (gx#raise-syntax-error
                       '#f
                       '"no constructor defined for class"
                       _%stx25731%_
                       _%self25730%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop2574225770%_
                                             _%$%target2573925765%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2573325752%_
                                           _%$%g2573425755%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2573325752%_ _%$%g2573425755%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g2573325752%_ _%$%g2573425755%_))))))
          (declare (not safe))
          (_%$%g2573225814%_ _%stx25731%_))))
    (define gerbil/core/mop~MOP-2#class-type-info::apply-macro-expander::specialize
      (lambda (__klass30358 __method-table30359)
        (if (subclass? __klass30358 gerbil/core/mop~MOP-2#class-type-info::t)
            (let ((__constructor30360
                   (let ((__slot30361
                          (class-slot-offset __klass30358 'constructor)))
                     (if __slot30361
                         __slot30361
                         (error '"Unknown slot" 'constructor)))))
              (lambda (_%self25730%_ _%stx25731%_)
                (let* ((_%$%g2573325752%_
                        (lambda (_%$%g2573425749%_)
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%$%g2573425749%_)))
                       (_%$%g2573225814%_
                        (lambda (_%$%g2573425755%_)
                          (if (gx#stx-pair? _%$%g2573425755%_)
                              (let ((_%$%e2573625757%_
                                     (gx#syntax-e _%$%g2573425755%_)))
                                (let ((_%$%hd2573725760%_
                                       (##car _%$%e2573625757%_))
                                      (_%$%tl2573825762%_
                                       (##cdr _%$%e2573625757%_)))
                                  (if (gx#stx-pair/null? _%$%tl2573825762%_)
                                      (let ((_g30773_
                                             (gx#syntax-split-splice
                                              _%$%tl2573825762%_
                                              '0)))
                                        (begin
                                          (let ((_g30774_
                                                 (if (##values? _g30773_)
                                                     (##values-length _g30773_)
                                                     1)))
                                            (if (not (##fx= _g30774_ 2))
                                                (error "Context expects 2 values"
                                                       _g30774_)))
                                          (let ((_%$%target2573925765%_
                                                 (##values-ref _g30773_ 0))
                                                (_%$%tl2574125767%_
                                                 (##values-ref _g30773_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl2574125767%_)
                                                (letrec ((_%$%loop2574225770%_
                                                          (lambda (_%$%hd2574025773%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%arg2574625775%_)
                    (if (gx#stx-pair? _%$%hd2574025773%_)
                        (let ((_%$%e2574325777%_
                               (gx#syntax-e _%$%hd2574025773%_)))
                          (let ((_%$%lp-hd2574425780%_
                                 (##car _%$%e2574325777%_))
                                (_%$%lp-tl2574525782%_
                                 (##cdr _%$%e2574325777%_)))
                            (let ((__tmp30775
                                   (cons _%$%lp-hd2574425780%_
                                         _%$%arg2574625775%_)))
                              (declare (not safe))
                              (_%$%loop2574225770%_
                               _%$%lp-tl2574525782%_
                               __tmp30775))))
                        (let* ((_%$%arg2574725785%_
                                (reverse _%$%arg2574625775%_))
                               (_%$e25801%_
                                (##unchecked-structure-ref
                                 _%self25730%_
                                 __constructor30360
                                 '#f
                                 '#f)))
                          (if _%$e25801%_
                              (cons _%$e25801%_
                                    (foldr (lambda (_%$%g2580525808%_
                                                    _%$%g2580625810%_)
                                             (cons _%$%g2580525808%_
                                                   _%$%g2580625810%_))
                                           '()
                                           _%$%arg2574725785%_))
                              (gx#raise-syntax-error
                               '#f
                               '"no constructor defined for class"
                               _%stx25731%_
                               _%self25730%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop2574225770%_
                                                     _%$%target2573925765%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2573325752%_
                                                   _%$%g2573425755%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2573325752%_
                                         _%$%g2573425755%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2573325752%_ _%$%g2573425755%_))))))
                  (declare (not safe))
                  (_%$%g2573225814%_ _%stx25731%_))))
            gerbil/core/mop~MOP-2#class-type-info::apply-macro-expander)))
    (bind-specializer!
     gerbil/core/mop~MOP-2#class-type-info::apply-macro-expander
     gerbil/core/mop~MOP-2#class-type-info::apply-macro-expander::specialize)
    (bind-method!
     gerbil/core/mop~MOP-2#class-type-info::t
     'apply-macro-expander
     gerbil/core/mop~MOP-2#class-type-info::apply-macro-expander)
    (define gerbil/core/mop~MOP-2#declaration-type-value__%
      (lambda (_%id25716%_ _%lookup25717%_)
        (call-with-parameters
         (lambda () (_%lookup25717%_ _%id25716%_))
         gx#current-expander-phi
         (fx1- (gx#current-expander-phi)))))
    (define gerbil/core/mop~MOP-2#declaration-type-value__0
      (lambda (_%id25723%_)
        (let ((_%lookup25725%_ gx#syntax-local-value))
          (gerbil/core/mop~MOP-2#declaration-type-value__%
           _%id25723%_
           _%lookup25725%_))))
    (define gerbil/core/mop~MOP-2#declaration-type-value
      (lambda (_g30776_ #!optional (_g30777_ '#!missing-argument))
        (cond ((##eq? _g30777_ '#!missing-argument)
               (gerbil/core/mop~MOP-2#declaration-type-value__0 _g30776_))
              (else
               (gerbil/core/mop~MOP-2#declaration-type-value__%
                _g30776_
                _g30777_)))))
    (bind-method!
     gerbil/core/mop~MOP-2#runtime-type-info::t
     ':repr
     (lambda (_%self25713%_)
       (cons '%#call
             (cons (cons '%#ref (cons gerbil/core/mop~MOP-2#_g30778_ '()))
                   (cons (cons '%#quote-syntax
                               (cons (let ((__obj30665 _%self25713%_))
                                       (if (##structure-direct-instance-of?
                                            __obj30665
                                            'gerbil/core#runtime-type-info::t)
                                           (##unchecked-structure-ref
                                            __obj30665
                                            '4
                                            '#f
                                            '#f)
                                           (class-slot-ref
                                            gerbil/core/mop~MOP-2#runtime-type-info::t
                                            __obj30665
                                            'type-identifier)))
                                     '()))
                         '())))))
    (bind-method!
     gerbil/core/mop~MOP-2#class-type-info::t
     ':type
     (lambda (_%self25711%_)
       (cons 'class
             (cons (let ((__obj30666 _%self25711%_))
                     (if (##structure-direct-instance-of?
                          __obj30666
                          'gerbil/core#class-type-info::t)
                         (##unchecked-structure-ref __obj30666 '2 '#f '#f)
                         (class-slot-ref
                          gerbil/core/mop~MOP-2#class-type-info::t
                          __obj30666
                          'id)))
                   (cons (let ((__obj30667 _%self25711%_))
                           (if (##structure-direct-instance-of?
                                __obj30667
                                'gerbil/core#class-type-info::t)
                               (##unchecked-structure-ref
                                __obj30667
                                '4
                                '#f
                                '#f)
                               (class-slot-ref
                                gerbil/core/mop~MOP-2#class-type-info::t
                                __obj30667
                                'type-descriptor)))
                         (cons (let ((__obj30668 _%self25711%_))
                                 (if (##structure-direct-instance-of?
                                      __obj30668
                                      'gerbil/core#class-type-info::t)
                                     (##unchecked-structure-ref
                                      __obj30668
                                      '6
                                      '#f
                                      '#f)
                                     (class-slot-ref
                                      gerbil/core/mop~MOP-2#class-type-info::t
                                      __obj30668
                                      'super)))
                               (cons (let ((__obj30669 _%self25711%_))
                                       (if (##structure-direct-instance-of?
                                            __obj30669
                                            'gerbil/core#class-type-info::t)
                                           (##unchecked-structure-ref
                                            __obj30669
                                            '7
                                            '#f
                                            '#f)
                                           (class-slot-ref
                                            gerbil/core/mop~MOP-2#class-type-info::t
                                            __obj30669
                                            'slots)))
                                     (cons (let ((__obj30670 _%self25711%_))
                                             (if (##structure-direct-instance-of?
                                                  __obj30670
                                                  'gerbil/core#class-type-info::t)
                                                 (##unchecked-structure-ref
                                                  __obj30670
                                                  '14
                                                  '#f
                                                  '#f)
                                                 (class-slot-ref
                                                  gerbil/core/mop~MOP-2#class-type-info::t
                                                  __obj30670
                                                  'constructor-method)))
                                           (cons (let ((__obj30671
                                                        _%self25711%_))
                                                   (if (##structure-direct-instance-of?
                                                        __obj30671
                                                        'gerbil/core#class-type-info::t)
                                                       (##unchecked-structure-ref
                                                        __obj30671
                                                        '10
                                                        '#f
                                                        '#f)
                                                       (class-slot-ref
                                                        gerbil/core/mop~MOP-2#class-type-info::t
                                                        __obj30671
                                                        'struct?)))
                                                 (cons (let ((__obj30672
                                                              _%self25711%_))
                                                         (if (##structure-direct-instance-of?
                                                              __obj30672
                                                              'gerbil/core#class-type-info::t)
                                                             (##unchecked-structure-ref
                                                              __obj30672
                                                              '11
                                                              '#f
                                                              '#f)
                                                             (class-slot-ref
                                                              gerbil/core/mop~MOP-2#class-type-info::t
                                                              __obj30672
                                                              'final?)))
                                                       (cons (let ((__obj30673
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%self25711%_))
                       (if (##structure-direct-instance-of?
                            __obj30673
                            'gerbil/core#class-type-info::t)
                           (##unchecked-structure-ref __obj30673 '12 '#f '#f)
                           (class-slot-ref
                            gerbil/core/mop~MOP-2#class-type-info::t
                            __obj30673
                            'system?)))
                     (cons (let ((__obj30674 _%self25711%_))
                             (if (##structure-direct-instance-of?
                                  __obj30674
                                  'gerbil/core#class-type-info::t)
                                 (##unchecked-structure-ref
                                  __obj30674
                                  '13
                                  '#f
                                  '#f)
                                 (class-slot-ref
                                  gerbil/core/mop~MOP-2#class-type-info::t
                                  __obj30674
                                  'metaclass)))
                           '()))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
    (define gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__%
      (lambda (_%stx25693%_ _%is?25694%_)
        (if (gx#identifier? _%stx25693%_)
            (let ((_%$%e2569525697%_
                   (gx#syntax-local-value _%stx25693%_ false)))
              (if _%$%e2569525697%_
                  (let ((_%e25699%_ _%$%e2569525697%_))
                    (if (let ()
                          (declare (not safe))
                          (class-instance?
                           gerbil/core/mop~MOP-2#runtime-type-info::t
                           _%e25699%_))
                        (_%is?25694%_ _%e25699%_)
                        '#f))
                  '#f))
            '#f)))
    (define gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__0
      (lambda (_%stx25704%_)
        (let ((_%is?25706%_ true))
          (gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__%
           _%stx25704%_
           _%is?25706%_))))
    (define gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?
      (lambda (_g30779_ #!optional (_g30780_ '#!missing-argument))
        (cond ((##eq? _g30780_ '#!missing-argument)
               (gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__0
                _g30779_))
              (else
               (gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__%
                _g30779_
                _g30780_)))))
    (define gerbil/core/mop~MOP-2#syntax-local-class-type-info?__%
      (lambda (_%stx25674%_ _%is?25675%_)
        (if (gx#identifier? _%stx25674%_)
            (let ((_%$%e2567625678%_
                   (gx#syntax-local-value _%stx25674%_ false)))
              (if _%$%e2567625678%_
                  (let ((_%e25680%_ _%$%e2567625678%_))
                    (if (let ()
                          (declare (not safe))
                          (class-instance?
                           gerbil/core/mop~MOP-2#class-type-info::t
                           _%e25680%_))
                        (_%is?25675%_ _%e25680%_)
                        '#f))
                  '#f))
            '#f)))
    (define gerbil/core/mop~MOP-2#syntax-local-class-type-info?__0
      (lambda (_%stx25685%_)
        (let ((_%is?25687%_ true))
          (gerbil/core/mop~MOP-2#syntax-local-class-type-info?__%
           _%stx25685%_
           _%is?25687%_))))
    (define gerbil/core/mop~MOP-2#syntax-local-class-type-info?
      (lambda (_g30781_ #!optional (_g30782_ '#!missing-argument))
        (cond ((##eq? _g30782_ '#!missing-argument)
               (gerbil/core/mop~MOP-2#syntax-local-class-type-info?__0
                _g30781_))
              (else
               (gerbil/core/mop~MOP-2#syntax-local-class-type-info?__%
                _g30781_
                _g30782_)))))))
