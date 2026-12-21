(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/core/contract~TypeInfo#_g157871_
    (##structure
     gx#syntax-quote::t
     'restore-quantified-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157876_
    (##structure
     gx#syntax-quote::t
     'values-of
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157877_
    (##structure
     gx#syntax-quote::t
     'list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157880_
    (##structure
     gx#syntax-quote::t
     'make-type-application-info
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157881_
    (##structure
     gx#syntax-quote::t
     'declaration-type-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157882_
    (##structure
     gx#syntax-quote::t
     'list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157889_
    (##structure
     gx#syntax-quote::t
     'union-of
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157890_
    (##structure
     gx#syntax-quote::t
     'list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157898_
    (##structure
     gx#syntax-quote::t
     'datum->syntax
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157899_
    (##structure
     gx#syntax-quote::t
     'local-signature-syntax
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157900_
    (##structure
     gx#syntax-quote::t
     'list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157901_
    (##structure
     gx#syntax-quote::t
     'cons
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157915_
    (##structure
     gx#syntax-quote::t
     'restore-signature
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157920_
    (##structure
     gx#syntax-quote::t
     'make-slot-operation
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157921_
    (##structure
     gx#syntax-quote::t
     'interface-instance::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157925_
    (##structure
     gx#syntax-quote::t
     'cast
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/core/contract~TypeInfo#interface-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#interface-info::t
       'interface-info
       (list gerbil/core/mop~MOP-2#runtime-type-info::t)
       '(namespace
         interface-mixin
         interface-methods
         interface-precedence-list
         interface-descriptor
         instance-constructor
         instance-try-constructor
         instance-predicate
         instance-satisfies-predicate
         implementation-methods
         unchecked-implementation-methods
         implementation-macros
         unchecked-implementation-macros
         prototype-call-macros)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#interface-info?
      (make-class-predicate gerbil/core/contract~TypeInfo#interface-info::t))
    (define gerbil/core/contract~TypeInfo#make-interface-info
      (lambda _%$args62209%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#interface-info::t
               _%$args62209%_)))
    (define gerbil/core/contract~TypeInfo#interface-info-namespace
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-mixin
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-precedence-list
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-descriptor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-try-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-satisfies-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#interface-info-implementation-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#interface-info-unchecked-implementation-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#interface-info-implementation-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#interface-info-unchecked-implementation-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#interface-info-prototype-call-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#interface-info-id
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#interface-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#interface-info-type-descriptor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#interface-info-type-identifier
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#interface-info-namespace-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-mixin-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-precedence-list-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-try-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-satisfies-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#interface-info-implementation-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#interface-info-unchecked-implementation-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#interface-info-implementation-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#interface-info-unchecked-implementation-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#interface-info-prototype-call-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#interface-info-id-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#interface-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#interface-info-type-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#interface-info-type-identifier-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#&interface-info-namespace
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-mixin
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-precedence-list
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-try-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-satisfies-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#&interface-info-implementation-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#&interface-info-unchecked-implementation-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#&interface-info-implementation-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#&interface-info-unchecked-implementation-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#&interface-info-prototype-call-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#&interface-info-id
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&interface-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&interface-info-type-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#&interface-info-type-identifier
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#&interface-info-namespace-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-mixin-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-precedence-list-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-try-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-satisfies-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#&interface-info-implementation-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#&interface-info-unchecked-implementation-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#&interface-info-implementation-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#&interface-info-unchecked-implementation-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#&interface-info-prototype-call-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#&interface-info-id-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&interface-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&interface-info-type-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#&interface-info-type-identifier-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#template-interface-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#template-interface-info::t
       'template-interface-info
       (list gerbil/core/contract~TypeInfo#interface-info::t)
       '(method-signatures)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#template-interface-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#template-interface-info::t))
    (define gerbil/core/contract~TypeInfo#make-template-interface-info
      (lambda _%$args62206%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#template-interface-info::t
               _%$args62206%_)))
    (define gerbil/core/contract~TypeInfo#template-interface-info-method-signatures
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'method-signatures))
    (define gerbil/core/contract~TypeInfo#template-interface-info-namespace
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-mixin
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-precedence-list
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-descriptor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-try-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-satisfies-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#template-interface-info-implementation-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#template-interface-info-unchecked-implementation-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#template-interface-info-implementation-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#template-interface-info-unchecked-implementation-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#template-interface-info-prototype-call-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#template-interface-info-id
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#template-interface-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#template-interface-info-type-descriptor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-type-identifier
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#template-interface-info-method-signatures-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'method-signatures))
    (define gerbil/core/contract~TypeInfo#template-interface-info-namespace-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-mixin-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-precedence-list-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-try-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-satisfies-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#template-interface-info-implementation-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#template-interface-info-unchecked-implementation-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#template-interface-info-implementation-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#template-interface-info-unchecked-implementation-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#template-interface-info-prototype-call-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#template-interface-info-id-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#template-interface-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#template-interface-info-type-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-type-identifier-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-method-signatures
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'method-signatures))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-namespace
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-mixin
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-precedence-list
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-try-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-satisfies-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-implementation-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-unchecked-implementation-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-implementation-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-unchecked-implementation-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-prototype-call-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-id
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-type-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-type-identifier
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-method-signatures-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'method-signatures))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-namespace-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-mixin-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-precedence-list-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-try-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-satisfies-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-implementation-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-unchecked-implementation-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-implementation-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-unchecked-implementation-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-prototype-call-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-id-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-type-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-type-identifier-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instantiated-interface-info
       (list gerbil/core/contract~TypeInfo#interface-info::t)
       '()
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t))
    (define gerbil/core/contract~TypeInfo#make-instantiated-interface-info
      (lambda _%$args62203%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#instantiated-interface-info::t
               _%$args62203%_)))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-namespace
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-mixin
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-precedence-list
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-descriptor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-try-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-satisfies-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-implementation-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-unchecked-implementation-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-implementation-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-unchecked-implementation-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-prototype-call-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-id
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-type-descriptor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-type-identifier
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-namespace-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-mixin-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-precedence-list-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-try-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-satisfies-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-implementation-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-unchecked-implementation-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-implementation-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-unchecked-implementation-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-prototype-call-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-id-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-type-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-type-identifier-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-namespace
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-mixin
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-precedence-list
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-try-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-satisfies-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-implementation-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-unchecked-implementation-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-implementation-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-unchecked-implementation-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-prototype-call-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-id
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-type-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-type-identifier
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-namespace-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-mixin-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-precedence-list-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-try-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-satisfies-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-implementation-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-unchecked-implementation-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-implementation-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-unchecked-implementation-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-prototype-call-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-id-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-type-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-type-identifier-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#procedure-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#procedure-type-info::t
       'procedure-type-info
       (list)
       '()
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#procedure-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#procedure-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-procedure-type-info
      (lambda _%$args62200%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#procedure-type-info::t
               _%$args62200%_)))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'procedure-formal-info
       (list)
       '(name kind keyword contract)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#procedure-formal-info::t))
    (define gerbil/core/contract~TypeInfo#make-procedure-formal-info
      (lambda _%$args62197%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#procedure-formal-info::t
               _%$args62197%_)))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-kind
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-keyword
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-contract
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-kind-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-keyword-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-contract-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-kind
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-keyword
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-contract
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-kind-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-keyword-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-contract-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'predicate-formal-info
       (list gerbil/core/contract~TypeInfo#procedure-formal-info::t)
       '(helper)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#predicate-formal-info::t))
    (define gerbil/core/contract~TypeInfo#make-predicate-formal-info
      (lambda _%$args62194%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#predicate-formal-info::t
               _%$args62194%_)))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-helper
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'helper))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-kind
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-keyword
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-contract
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-helper-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'helper))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-kind-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-keyword-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-contract-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-helper
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'helper))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-kind
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-keyword
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-contract
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-helper-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'helper))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-kind-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-keyword-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-contract-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#procedure-formal-helper
      (lambda (_%formal62192%_)
        (if (##structure-instance-of?
             _%formal62192%_
             'gerbil/core/contract~TypeInfo#predicate-formal-info::t)
            (##unchecked-structure-ref _%formal62192%_ '5 '#f '#f)
            '#f)))
    (define gerbil/core/contract~TypeInfo#procedure-arm-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'procedure-arm-info
       (list)
       '(formals result)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#procedure-arm-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#procedure-arm-info::t))
    (define gerbil/core/contract~TypeInfo#make-procedure-arm-info
      (lambda _%$args62189%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#procedure-arm-info::t
               _%$args62189%_)))
    (define gerbil/core/contract~TypeInfo#procedure-arm-info-formals
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'formals))
    (define gerbil/core/contract~TypeInfo#procedure-arm-info-result
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'result))
    (define gerbil/core/contract~TypeInfo#procedure-arm-info-formals-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'formals))
    (define gerbil/core/contract~TypeInfo#procedure-arm-info-result-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'result))
    (define gerbil/core/contract~TypeInfo#&procedure-arm-info-formals
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'formals))
    (define gerbil/core/contract~TypeInfo#&procedure-arm-info-result
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'result))
    (define gerbil/core/contract~TypeInfo#&procedure-arm-info-formals-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'formals))
    (define gerbil/core/contract~TypeInfo#&procedure-arm-info-result-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'result))
    (define gerbil/core/contract~TypeInfo#lambda-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#lambda-type-info::t
       'lambda-type-info
       (list gerbil/core/contract~TypeInfo#procedure-type-info::t)
       '(arms)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#lambda-type-info?
      (make-class-predicate gerbil/core/contract~TypeInfo#lambda-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-lambda-type-info
      (lambda _%$args62186%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#lambda-type-info::t
               _%$args62186%_)))
    (define gerbil/core/contract~TypeInfo#lambda-type-info-arms
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#lambda-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#lambda-type-info-arms-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#lambda-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&lambda-type-info-arms
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#lambda-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&lambda-type-info-arms-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#lambda-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#fn-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#fn-type-info::t
       'fn-type-info
       (list gerbil/core/contract~TypeInfo#lambda-type-info::t)
       '()
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#fn-type-info?
      (make-class-predicate gerbil/core/contract~TypeInfo#fn-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-fn-type-info
      (lambda _%$args62183%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#fn-type-info::t
               _%$args62183%_)))
    (define gerbil/core/contract~TypeInfo#fn-type-info-arms
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#fn-type-info-arms-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&fn-type-info-arms
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&fn-type-info-arms-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#type-parameter-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#type-parameter-info::t
       'type-parameter-info
       (list)
       '()
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#type-parameter-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#type-parameter-info::t))
    (define gerbil/core/contract~TypeInfo#make-type-parameter-info
      (lambda _%$args62180%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#type-parameter-info::t
               _%$args62180%_)))
    (define gerbil/core/contract~TypeInfo#variadic-parameter-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#variadic-parameter-info::t
       'variadic-parameter-info
       (list gerbil/core/contract~TypeInfo#type-parameter-info::t)
       '(dots)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#variadic-parameter-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#variadic-parameter-info::t))
    (define gerbil/core/contract~TypeInfo#make-variadic-parameter-info
      (lambda _%$args62177%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#variadic-parameter-info::t
               _%$args62177%_)))
    (define gerbil/core/contract~TypeInfo#variadic-parameter-info-dots
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#variadic-parameter-info::t
       'dots))
    (define gerbil/core/contract~TypeInfo#variadic-parameter-info-dots-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#variadic-parameter-info::t
       'dots))
    (define gerbil/core/contract~TypeInfo#&variadic-parameter-info-dots
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#variadic-parameter-info::t
       'dots))
    (define gerbil/core/contract~TypeInfo#&variadic-parameter-info-dots-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#variadic-parameter-info::t
       'dots))
    (define gerbil/core/contract~TypeInfo#quantified-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#quantified-type-info::t
       'quantified-type-info
       (list gerbil/core/contract~TypeInfo#procedure-type-info::t)
       '(bindings signature)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#quantified-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#quantified-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-quantified-type-info
      (lambda _%$args62174%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#quantified-type-info::t
               _%$args62174%_)))
    (define gerbil/core/contract~TypeInfo#quantified-type-info-bindings
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#quantified-type-info-signature
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'signature))
    (define gerbil/core/contract~TypeInfo#quantified-type-info-bindings-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#quantified-type-info-signature-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'signature))
    (define gerbil/core/contract~TypeInfo#&quantified-type-info-bindings
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#&quantified-type-info-signature
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'signature))
    (define gerbil/core/contract~TypeInfo#&quantified-type-info-bindings-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#&quantified-type-info-signature-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'signature))
    (define gerbil/core/contract~TypeInfo#scoped-signature::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#scoped-signature::t
       'scoped-signature
       (list)
       '(bindings signature)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#scoped-signature?
      (make-class-predicate gerbil/core/contract~TypeInfo#scoped-signature::t))
    (define gerbil/core/contract~TypeInfo#make-scoped-signature
      (lambda _%$args62171%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#scoped-signature::t
               _%$args62171%_)))
    (define gerbil/core/contract~TypeInfo#scoped-signature-bindings
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#scoped-signature-signature
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'signature))
    (define gerbil/core/contract~TypeInfo#scoped-signature-bindings-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#scoped-signature-signature-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'signature))
    (define gerbil/core/contract~TypeInfo#&scoped-signature-bindings
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#&scoped-signature-signature
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'signature))
    (define gerbil/core/contract~TypeInfo#&scoped-signature-bindings-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#&scoped-signature-signature-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'signature))
    (define gerbil/core/contract~TypeInfo#current-type-bindings
      (make-parameter '()))
    (define gerbil/core/contract~TypeInfo#type-parameter-bindings
      (lambda (_%names62157%_)
        (let* ((_%dots62159%_
                (if (pair? _%names62157%_)
                    (if (gx#ellipsis? (##last _%names62157%_))
                        (##last _%names62157%_)
                        '#f)
                    '#f))
               (_%ids62161%_
                (if _%dots62159%_
                    (drop-right _%names62157%_ '1)
                    _%names62157%_)))
          (if (or (and _%dots62159%_ (null? _%ids62161%_))
                  (ormap gx#ellipsis? _%ids62161%_))
              (gx#raise-syntax-error
               '#f
               '"Expected one trailing variadic type parameter"
               _%names62157%_)
              '#!void)
          (let ((_%pack62167%_ (if _%dots62159%_ (last _%ids62161%_) '#f)))
            (map (lambda (_%id62169%_)
                   (cons _%id62169%_
                         (if (eq? _%id62169%_ _%pack62167%_)
                             (let ((__obj157622
                                    (##structure
                                     gerbil/core/contract~TypeInfo#variadic-parameter-info::t
                                     '#f)))
                               (##unchecked-structure-set!
                                __obj157622
                                _%dots62159%_
                                '1
                                '#f
                                '#f)
                               __obj157622)
                             (let ((__obj157621
                                    (##structure
                                     gerbil/core/contract~TypeInfo#type-parameter-info::t)))
                               __obj157621))))
                 _%ids62161%_)))))
    (define gerbil/core/contract~TypeInfo#variadic-binding
      (lambda (_%bindings62153%_)
        (find (lambda (_%p62155%_)
                (let ((__tmp157867 (cdr _%p62155%_)))
                  (declare (not safe))
                  (class-instance?
                   gerbil/core/contract~TypeInfo#variadic-parameter-info::t
                   __tmp157867)))
              _%bindings62153%_)))
    (define gerbil/core/contract~TypeInfo#parameter-syntax
      (lambda (_%bindings62143%_)
        (let* ((_%names62145%_ (map car _%bindings62143%_))
               (_%$e62147%_
                (gerbil/core/contract~TypeInfo#variadic-binding
                 _%bindings62143%_)))
          (if _%$e62147%_
              (append _%names62145%_
                      (cons (let ((__obj157623 (cdr _%$e62147%_)))
                              (if (##structure-direct-instance-of?
                                   __obj157623
                                   'gerbil/core/contract~TypeInfo#variadic-parameter-info::t)
                                  (##unchecked-structure-ref
                                   __obj157623
                                   '1
                                   '#f
                                   '#f)
                                  (class-slot-ref
                                   gerbil/core/contract~TypeInfo#variadic-parameter-info::t
                                   __obj157623
                                   'dots)))
                            '()))
              _%names62145%_))))
    (define gerbil/core/contract~TypeInfo#repeated-formal?
      (lambda (_%f62141%_)
        (eq? (##structure-ref
              _%f62141%_
              '2
              gerbil/core/contract~TypeInfo#procedure-formal-info::t
              '#f)
             'repeat)))
    (define gerbil/core/contract~TypeInfo#repeated-arm?
      (lambda (_%arm62139%_)
        (ormap gerbil/core/contract~TypeInfo#repeated-formal?
               (##structure-ref
                _%arm62139%_
                '1
                gerbil/core/contract~TypeInfo#procedure-arm-info::t
                '#f))))
    (define gerbil/core/contract~TypeInfo#check-variadic-arm!
      (lambda (_%stx62022%_ _%arm62023%_ _%pack62024%_)
        (letrec ((_%contains?62026%_
                  (lambda (_%e62134%_)
                    (if (gx#stx-pair? _%e62134%_)
                        (let ((_%$e62136%_
                               (let ((__tmp157868 (gx#stx-car _%e62134%_)))
                                 (declare (not safe))
                                 (_%contains?62026%_ __tmp157868))))
                          (if _%$e62136%_
                              _%$e62136%_
                              (let ((__tmp157869 (gx#stx-cdr _%e62134%_)))
                                (declare (not safe))
                                (_%contains?62026%_ __tmp157869))))
                        (if (gx#identifier? _%e62134%_)
                            (gx#bound-identifier=?
                             (gx#core-quote-syntax _%e62134%_)
                             _%pack62024%_)
                            '#f))))
                 (_%check62027%_
                  (lambda (_%e62036%_)
                    (let* ((_%__stx145585145586%_ _%e62036%_)
                           (_%$%g6204062060%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx145585145586%_))))
                      (let ((_%__kont145587145588%_
                             (lambda (_%$%g6204262116%_
                                      _%$%g6204362117%_
                                      _%$%g6204462118%_)
                               (if (let ()
                                     (declare (not safe))
                                     (_%contains?62026%_ _%$%g6204462118%_))
                                   '#!void
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Repeated type must contain the variadic parameter"
                                    _%stx62022%_
                                    _%$%g6204462118%_))
                               (let ()
                                 (declare (not safe))
                                 (_%check62027%_ _%$%g6204262116%_))))
                            (_%__kont145589145590%_
                             (lambda (_%$%g6205162080%_ _%$%g6205262081%_)
                               (let ()
                                 (declare (not safe))
                                 (_%check62027%_ _%$%g6205262081%_))
                               (let ()
                                 (declare (not safe))
                                 (_%check62027%_ _%$%g6205162080%_))))
                            (_%__kont145591145592%_
                             (lambda ()
                               (if (let ()
                                     (declare (not safe))
                                     (_%contains?62026%_ _%e62036%_))
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Variadic type parameter requires an ellipsis"
                                    _%stx62022%_
                                    _%e62036%_)
                                   '#!void))))
                        (let ((_%__match145604145605%_
                               (lambda (_%$%e6204562100%_
                                        _%$%hd6204662103%_
                                        _%$%tl6204762105%_
                                        _%$%e6204862108%_
                                        _%$%hd6204962111%_
                                        _%$%tl6205062113%_)
                                 (let ((_%$%g6204262116%_ _%$%tl6205062113%_)
                                       (_%$%g6204362117%_ _%$%hd6204962111%_)
                                       (_%$%g6204462118%_ _%$%hd6204662103%_))
                                   (if (gx#ellipsis? _%$%g6204362117%_)
                                       (_%__kont145587145588%_
                                        _%$%g6204262116%_
                                        _%$%g6204362117%_
                                        _%$%g6204462118%_)
                                       (_%__kont145589145590%_
                                        _%$%tl6204762105%_
                                        _%$%hd6204662103%_))))))
                          (if (gx#stx-pair? _%__stx145585145586%_)
                              (let ((_%$%e6204562100%_
                                     (gx#syntax-e _%__stx145585145586%_)))
                                (let ((_%$%tl6204762105%_
                                       (##cdr _%$%e6204562100%_))
                                      (_%$%hd6204662103%_
                                       (##car _%$%e6204562100%_)))
                                  (if (gx#stx-pair? _%$%tl6204762105%_)
                                      (let ((_%$%e6204862108%_
                                             (gx#syntax-e _%$%tl6204762105%_)))
                                        (let ((_%$%tl6205062113%_
                                               (##cdr _%$%e6204862108%_))
                                              (_%$%hd6204962111%_
                                               (##car _%$%e6204862108%_)))
                                          (_%__match145604145605%_
                                           _%$%e6204562100%_
                                           _%$%hd6204662103%_
                                           _%$%tl6204762105%_
                                           _%$%e6204862108%_
                                           _%$%hd6204962111%_
                                           _%$%tl6205062113%_)))
                                      (_%__kont145589145590%_
                                       _%$%tl6204762105%_
                                       _%$%hd6204662103%_))))
                              (_%__kont145591145592%_))))))))
          (for-each
           (lambda (_%formal62029%_)
             (let* ((_%contract62031%_
                     (##structure-ref
                      _%formal62029%_
                      '4
                      gerbil/core/contract~TypeInfo#procedure-formal-info::t
                      '#f))
                    (_%$e62033%_
                     (##structure-ref
                      _%formal62029%_
                      '2
                      gerbil/core/contract~TypeInfo#procedure-formal-info::t
                      '#f)))
               (if (eq? 'repeat _%$e62033%_)
                   (if (let ()
                         (declare (not safe))
                         (_%contains?62026%_ _%contract62031%_))
                       '#!void
                       (gx#raise-syntax-error
                        '#f
                        '"Repeated type must contain the variadic parameter"
                        _%stx62022%_
                        _%contract62031%_))
                   (if (eq? 'required _%$e62033%_)
                       (begin
                         (if (##structure-ref
                              _%formal62029%_
                              '3
                              gerbil/core/contract~TypeInfo#procedure-formal-info::t
                              '#f)
                             (gx#raise-syntax-error
                              '#f
                              '"Unexpected keyword in a variadic signature"
                              _%stx62022%_)
                             '#!void)
                         (let ()
                           (declare (not safe))
                           (_%check62027%_ _%contract62031%_)))
                       (gx#raise-syntax-error
                        '#f
                        '"Expected positional arguments in a variadic signature"
                        _%stx62022%_)))))
           (##structure-ref
            _%arm62023%_
            '1
            gerbil/core/contract~TypeInfo#procedure-arm-info::t
            '#f))
          (let ((__tmp157870
                 (##structure-ref
                  _%arm62023%_
                  '2
                  gerbil/core/contract~TypeInfo#procedure-arm-info::t
                  '#f)))
            (declare (not safe))
            (_%check62027%_ __tmp157870)))))
    (define gerbil/core/contract~TypeInfo#restore-quantified-type
      (lambda (_%names62019%_ _%signature62020%_)
        (let ((__obj157624
               (##structure
                gerbil/core/contract~TypeInfo#quantified-type-info::t
                '#f
                '#f)))
          (##unchecked-structure-set!
           __obj157624
           (gerbil/core/contract~TypeInfo#type-parameter-bindings
            (gx#syntax->list _%names62019%_))
           '1
           '#f
           '#f)
          (##unchecked-structure-set!
           __obj157624
           _%signature62020%_
           '2
           '#f
           '#f)
          __obj157624)))
    (define gerbil/core/contract~TypeInfo#quantified-type-info:::type
      (lambda (_%self62015%_)
        (let ((_%bindings62017%_
               (let ((__obj157625 _%self62015%_))
                 (if (##structure-direct-instance-of?
                      __obj157625
                      'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                     (##unchecked-structure-ref __obj157625 '1 '#f '#f)
                     (class-slot-ref
                      gerbil/core/contract~TypeInfo#quantified-type-info::t
                      __obj157625
                      'bindings)))))
          (cons 'forall
                (cons (map cdr _%bindings62017%_)
                      (cons (##structure
                             gerbil/core/contract~TypeInfo#scoped-signature::t
                             _%bindings62017%_
                             (let ((__obj157626 _%self62015%_))
                               (if (##structure-direct-instance-of?
                                    __obj157626
                                    'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                                   (##unchecked-structure-ref
                                    __obj157626
                                    '2
                                    '#f
                                    '#f)
                                   (class-slot-ref
                                    gerbil/core/contract~TypeInfo#quantified-type-info::t
                                    __obj157626
                                    'signature))))
                            '()))))))
    (define gerbil/core/contract~TypeInfo#quantified-type-info:::type::specialize
      (lambda (__klass145324 __method-table145325)
        (if (subclass?
             __klass145324
             gerbil/core/contract~TypeInfo#quantified-type-info::t)
            (let ((__signature145326
                   (let ((__slot145328
                          (class-slot-offset __klass145324 'signature)))
                     (if __slot145328
                         __slot145328
                         (error '"Unknown slot" 'signature))))
                  (__bindings145327
                   (let ((__slot145329
                          (class-slot-offset __klass145324 'bindings)))
                     (if __slot145329
                         __slot145329
                         (error '"Unknown slot" 'bindings)))))
              (lambda (_%self62015%_)
                (let ((_%bindings62017%_
                       (##unchecked-structure-ref
                        _%self62015%_
                        __bindings145327
                        '#f
                        '#f)))
                  (cons 'forall
                        (cons (map cdr _%bindings62017%_)
                              (cons (##structure
                                     gerbil/core/contract~TypeInfo#scoped-signature::t
                                     _%bindings62017%_
                                     (##unchecked-structure-ref
                                      _%self62015%_
                                      __signature145326
                                      '#f
                                      '#f))
                                    '()))))))
            gerbil/core/contract~TypeInfo#quantified-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#quantified-type-info:::type
     gerbil/core/contract~TypeInfo#quantified-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#quantified-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#quantified-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#scoped-signature:::cast-signature
      (lambda (_%self61889%_ _%project61890%_)
        (call-with-parameters
         (lambda ()
           (call-method
            (##structure-ref
             _%self61889%_
             '2
             gerbil/core/contract~TypeInfo#scoped-signature::t
             '#f)
            ':cast-signature
            _%project61890%_))
         gerbil/core/contract~TypeInfo#current-type-bindings
         (append (##structure-ref
                  _%self61889%_
                  '1
                  gerbil/core/contract~TypeInfo#scoped-signature::t
                  '#f)
                 (let ()
                   (declare (not safe))
                   (gerbil/core/contract~TypeInfo#current-type-bindings))))))
    (define gerbil/core/contract~TypeInfo#scoped-signature:::cast-signature::specialize
      (lambda (__klass145330 __method-table145331)
        (if (subclass?
             __klass145330
             gerbil/core/contract~TypeInfo#scoped-signature::t)
            (let ((__signature145332
                   (let ((__slot145334
                          (class-slot-offset __klass145330 'signature)))
                     (if __slot145334
                         __slot145334
                         (error '"Unknown slot" 'signature))))
                  (__bindings145333
                   (let ((__slot145335
                          (class-slot-offset __klass145330 'bindings)))
                     (if __slot145335
                         __slot145335
                         (error '"Unknown slot" 'bindings)))))
              (lambda (_%self61889%_ _%project61890%_)
                (call-with-parameters
                 (lambda ()
                   (call-method
                    (##unchecked-structure-ref
                     _%self61889%_
                     __signature145332
                     '#f
                     '#f)
                    ':cast-signature
                    _%project61890%_))
                 gerbil/core/contract~TypeInfo#current-type-bindings
                 (append (##unchecked-structure-ref
                          _%self61889%_
                          __bindings145333
                          '#f
                          '#f)
                         (let ()
                           (declare (not safe))
                           (gerbil/core/contract~TypeInfo#current-type-bindings))))))
            gerbil/core/contract~TypeInfo#scoped-signature:::cast-signature)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#scoped-signature:::cast-signature
     gerbil/core/contract~TypeInfo#scoped-signature:::cast-signature::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#scoped-signature::t
     ':cast-signature
     gerbil/core/contract~TypeInfo#scoped-signature:::cast-signature
     '#f)
    (define gerbil/core/contract~TypeInfo#quantified-type-info:::repr__%
      (lambda (_%self61754%_ _%compact?61755%_)
        (cons '%#call
              (cons (cons '%#ref
                          (cons gerbil/core/contract~TypeInfo#_g157871_ '()))
                    (cons (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                           (gerbil/core/contract~TypeInfo#parameter-syntax
                            (let ((__obj157627 _%self61754%_))
                              (if (##structure-direct-instance-of?
                                   __obj157627
                                   'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                                  (##unchecked-structure-ref
                                   __obj157627
                                   '1
                                   '#f
                                   '#f)
                                  (class-slot-ref
                                   gerbil/core/contract~TypeInfo#quantified-type-info::t
                                   __obj157627
                                   'bindings))))
                           '#f)
                          (cons (call-method
                                 (let ((__obj157628 _%self61754%_))
                                   (if (##structure-direct-instance-of?
                                        __obj157628
                                        'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                                       (##unchecked-structure-ref
                                        __obj157628
                                        '2
                                        '#f
                                        '#f)
                                       (class-slot-ref
                                        gerbil/core/contract~TypeInfo#quantified-type-info::t
                                        __obj157628
                                        'signature)))
                                 ':repr
                                 _%compact?61755%_)
                                '()))))))
    (define gerbil/core/contract~TypeInfo#quantified-type-info:::repr__0
      (lambda (_%self61760%_)
        (let ((_%compact?61762%_ '#t))
          (gerbil/core/contract~TypeInfo#quantified-type-info:::repr__%
           _%self61760%_
           _%compact?61762%_))))
    (define gerbil/core/contract~TypeInfo#quantified-type-info:::repr
      (lambda (_g157872_ #!optional (_g157873_ '#!missing-argument))
        (cond ((##eq? _g157873_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#quantified-type-info:::repr__0
                _g157872_))
              (else
               (gerbil/core/contract~TypeInfo#quantified-type-info:::repr__%
                _g157872_
                _g157873_)))))
    (define gerbil/core/contract~TypeInfo#quantified-type-info:::repr::specialize
      (lambda (__klass145336 __method-table145337)
        (if (subclass?
             __klass145336
             gerbil/core/contract~TypeInfo#quantified-type-info::t)
            (let ((__signature145338
                   (let ((__slot145340
                          (class-slot-offset __klass145336 'signature)))
                     (if __slot145340
                         __slot145340
                         (error '"Unknown slot" 'signature))))
                  (__bindings145339
                   (let ((__slot145341
                          (class-slot-offset __klass145336 'bindings)))
                     (if __slot145341
                         __slot145341
                         (error '"Unknown slot" 'bindings)))))
              (let ((_%$%opt-lambda6175261757%_
                     (lambda (_%self61754%_ _%compact?61755%_)
                       (cons '%#call
                             (cons (cons '%#ref
                                         (cons gerbil/core/contract~TypeInfo#_g157871_
                                               '()))
                                   (cons (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                                          (gerbil/core/contract~TypeInfo#parameter-syntax
                                           (##unchecked-structure-ref
                                            _%self61754%_
                                            __bindings145339
                                            '#f
                                            '#f))
                                          '#f)
                                         (cons (call-method
                                                (##unchecked-structure-ref
                                                 _%self61754%_
                                                 __signature145338
                                                 '#f
                                                 '#f)
                                                ':repr
                                                _%compact?61755%_)
                                               '())))))))
                (lambda (_g157874_ #!optional (_g157875_ '#!missing-argument))
                  (cond ((##eq? _g157875_ '#!missing-argument)
                         ((lambda (_%self61760%_)
                            (let ((_%compact?61762%_ '#t))
                              (declare (not safe))
                              (_%$%opt-lambda6175261757%_
                               _%self61760%_
                               _%compact?61762%_)))
                          _g157874_))
                        (else
                         ((lambda (_%self61764%_ _%compact?61765%_)
                            (let ()
                              (declare (not safe))
                              (_%$%opt-lambda6175261757%_
                               _%self61764%_
                               _%compact?61765%_)))
                          _g157874_
                          _g157875_))))))
            gerbil/core/contract~TypeInfo#quantified-type-info:::repr)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#quantified-type-info:::repr
     gerbil/core/contract~TypeInfo#quantified-type-info:::repr::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#quantified-type-info::t
     ':repr
     gerbil/core/contract~TypeInfo#quantified-type-info:::repr
     '#f)
    (define gerbil/core/contract~TypeInfo#interface-method-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'interface-method-type-info
       (list gerbil/core/contract~TypeInfo#lambda-type-info::t)
       '(meta method checked? extension?)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#interface-method-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-interface-method-type-info
      (lambda _%$args61628%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#interface-method-type-info::t
               _%$args61628%_)))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-meta
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-method
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'method))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-checked?
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-extension?
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'extension?))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-arms
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-meta-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-method-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'method))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-checked?-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-extension?-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'extension?))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-arms-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-meta
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-method
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'method))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-checked?
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-extension?
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'extension?))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-arms
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-meta-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-method-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'method))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-checked?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-extension?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'extension?))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-arms-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#type-macro::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#type-macro::t
       'type-macro
       (list)
       '(transformer)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#type-macro?
      (make-class-predicate gerbil/core/contract~TypeInfo#type-macro::t))
    (define gerbil/core/contract~TypeInfo#make-type-macro
      (lambda _%$args61625%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#type-macro::t
               _%$args61625%_)))
    (define gerbil/core/contract~TypeInfo#type-macro-transformer
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-macro::t
       'transformer))
    (define gerbil/core/contract~TypeInfo#type-macro-transformer-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-macro::t
       'transformer))
    (define gerbil/core/contract~TypeInfo#&type-macro-transformer
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-macro::t
       'transformer))
    (define gerbil/core/contract~TypeInfo#&type-macro-transformer-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-macro::t
       'transformer))
    (define gerbil/core/contract~TypeInfo#type-macro::apply-type-expander
      (lambda (_%self61622%_ _%stx61623%_)
        ((let ((__obj157631 _%self61622%_))
           (if (##structure-direct-instance-of?
                __obj157631
                'gerbil/core/contract~TypeInfo#type-macro::t)
               (##unchecked-structure-ref __obj157631 '1 '#f '#f)
               (class-slot-ref
                gerbil/core/contract~TypeInfo#type-macro::t
                __obj157631
                'transformer)))
         _%stx61623%_)))
    (define gerbil/core/contract~TypeInfo#type-macro::apply-type-expander::specialize
      (lambda (__klass145342 __method-table145343)
        (if (subclass?
             __klass145342
             gerbil/core/contract~TypeInfo#type-macro::t)
            (let ((__transformer145344
                   (let ((__slot145345
                          (class-slot-offset __klass145342 'transformer)))
                     (if __slot145345
                         __slot145345
                         (error '"Unknown slot" 'transformer)))))
              (lambda (_%self61622%_ _%stx61623%_)
                ((##unchecked-structure-ref
                  _%self61622%_
                  __transformer145344
                  '#f
                  '#f)
                 _%stx61623%_)))
            gerbil/core/contract~TypeInfo#type-macro::apply-type-expander)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#type-macro::apply-type-expander
     gerbil/core/contract~TypeInfo#type-macro::apply-type-expander::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-macro::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#type-macro::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#expand-type-value
      (lambda (_%self61497%_ _%stx61498%_)
        (if (gx#stx-pair? _%stx61498%_)
            (gx#raise-syntax-error
             '#f
             '"This type takes no arguments; use its name"
             _%stx61498%_)
            '#!void)
        _%self61497%_))
    (define gerbil/core/contract~TypeInfo#runtime-type-info::apply-type-expander
      gerbil/core/contract~TypeInfo#expand-type-value)
    (bind-method!
     gerbil/core/mop~MOP-2#runtime-type-info::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#runtime-type-info::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#procedure-type-info::apply-type-expander
      gerbil/core/contract~TypeInfo#expand-type-value)
    (bind-method!
     gerbil/core/contract~TypeInfo#procedure-type-info::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#procedure-type-info::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#type-parameter-info::apply-type-expander
      gerbil/core/contract~TypeInfo#expand-type-value)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-parameter-info::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#type-parameter-info::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#type-parameter-info:::type
      (lambda (_%_61129%_) '(rigid)))
    (bind-method!
     gerbil/core/contract~TypeInfo#type-parameter-info::t
     ':type
     gerbil/core/contract~TypeInfo#type-parameter-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#type-parameter-info:::runtime-type
      (lambda (_%_61005%_) (gx#datum->syntax '#f ':t)))
    (bind-method!
     gerbil/core/contract~TypeInfo#type-parameter-info::t
     ':runtime-type
     gerbil/core/contract~TypeInfo#type-parameter-info:::runtime-type
     '#f)
    (define gerbil/core/contract~TypeInfo#union-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#union-type-info::t
       'union-type-info
       (list)
       '(members)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#union-type-info?
      (make-class-predicate gerbil/core/contract~TypeInfo#union-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-union-type-info
      (lambda _%$args60880%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#union-type-info::t
               _%$args60880%_)))
    (define gerbil/core/contract~TypeInfo#union-type-info-members
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#union-type-info::t
       'members))
    (define gerbil/core/contract~TypeInfo#union-type-info-members-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#union-type-info::t
       'members))
    (define gerbil/core/contract~TypeInfo#&union-type-info-members
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#union-type-info::t
       'members))
    (define gerbil/core/contract~TypeInfo#&union-type-info-members-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#union-type-info::t
       'members))
    (define gerbil/core/contract~TypeInfo#union-type-info::apply-type-expander
      gerbil/core/contract~TypeInfo#expand-type-value)
    (bind-method!
     gerbil/core/contract~TypeInfo#union-type-info::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#union-type-info::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#values-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#values-type-info::t
       'values-type-info
       (list)
       '(components)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#values-type-info?
      (make-class-predicate gerbil/core/contract~TypeInfo#values-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-values-type-info
      (lambda _%$args60755%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#values-type-info::t
               _%$args60755%_)))
    (define gerbil/core/contract~TypeInfo#values-type-info-components
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#values-type-info::t
       'components))
    (define gerbil/core/contract~TypeInfo#values-type-info-components-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#values-type-info::t
       'components))
    (define gerbil/core/contract~TypeInfo#&values-type-info-components
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#values-type-info::t
       'components))
    (define gerbil/core/contract~TypeInfo#&values-type-info-components-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#values-type-info::t
       'components))
    (define gerbil/core/contract~TypeInfo#values-type-info::apply-type-expander
      gerbil/core/contract~TypeInfo#expand-type-value)
    (bind-method!
     gerbil/core/contract~TypeInfo#values-type-info::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#values-type-info::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#values-of
      (lambda (_%components60631%_)
        (if (and (pair? _%components60631%_)
                 (null? (##cdr _%components60631%_)))
            (##car _%components60631%_)
            (let ((__obj157634
                   (##structure
                    gerbil/core/contract~TypeInfo#values-type-info::t
                    '#f)))
              (##unchecked-structure-set!
               __obj157634
               _%components60631%_
               '1
               '#f
               '#f)
              __obj157634))))
    (define gerbil/core/contract~TypeInfo#values-type-info:::type
      (lambda (_%self60629%_)
        (cons 'values
              (let ((__obj157635 _%self60629%_))
                (if (##structure-direct-instance-of?
                     __obj157635
                     'gerbil/core/contract~TypeInfo#values-type-info::t)
                    (##unchecked-structure-ref __obj157635 '1 '#f '#f)
                    (class-slot-ref
                     gerbil/core/contract~TypeInfo#values-type-info::t
                     __obj157635
                     'components))))))
    (define gerbil/core/contract~TypeInfo#values-type-info:::type::specialize
      (lambda (__klass145346 __method-table145347)
        (if (subclass?
             __klass145346
             gerbil/core/contract~TypeInfo#values-type-info::t)
            (let ((__components145348
                   (let ((__slot145349
                          (class-slot-offset __klass145346 'components)))
                     (if __slot145349
                         __slot145349
                         (error '"Unknown slot" 'components)))))
              (lambda (_%self60629%_)
                (cons 'values
                      (##unchecked-structure-ref
                       _%self60629%_
                       __components145348
                       '#f
                       '#f))))
            gerbil/core/contract~TypeInfo#values-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#values-type-info:::type
     gerbil/core/contract~TypeInfo#values-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#values-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#values-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#values-type-info:::repr
      (lambda (_%self60503%_)
        (cons '%#call
              (cons (cons '%#ref
                          (cons gerbil/core/contract~TypeInfo#_g157876_ '()))
                    (cons (cons '%#call
                                (cons (cons '%#ref
                                            (cons gerbil/core/contract~TypeInfo#_g157877_
                                                  '()))
                                      (map (lambda (_%type60505%_)
                                             (call-method
                                              _%type60505%_
                                              ':repr))
                                           (let ((__obj157636 _%self60503%_))
                                             (if (##structure-direct-instance-of?
                                                  __obj157636
                                                  'gerbil/core/contract~TypeInfo#values-type-info::t)
                                                 (##unchecked-structure-ref
                                                  __obj157636
                                                  '1
                                                  '#f
                                                  '#f)
                                                 (class-slot-ref
                                                  gerbil/core/contract~TypeInfo#values-type-info::t
                                                  __obj157636
                                                  'components))))))
                          '())))))
    (define gerbil/core/contract~TypeInfo#values-type-info:::repr::specialize
      (lambda (__klass145350 __method-table145351)
        (if (subclass?
             __klass145350
             gerbil/core/contract~TypeInfo#values-type-info::t)
            (let ((__components145352
                   (let ((__slot145353
                          (class-slot-offset __klass145350 'components)))
                     (if __slot145353
                         __slot145353
                         (error '"Unknown slot" 'components)))))
              (lambda (_%self60503%_)
                (cons '%#call
                      (cons (cons '%#ref
                                  (cons gerbil/core/contract~TypeInfo#_g157876_
                                        '()))
                            (cons (cons '%#call
                                        (cons (cons '%#ref
                                                    (cons gerbil/core/contract~TypeInfo#_g157877_
                                                          '()))
                                              (map (lambda (_%type60505%_)
                                                     (call-method
                                                      _%type60505%_
                                                      ':repr))
                                                   (##unchecked-structure-ref
                                                    _%self60503%_
                                                    __components145352
                                                    '#f
                                                    '#f))))
                                  '())))))
            gerbil/core/contract~TypeInfo#values-type-info:::repr)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#values-type-info:::repr
     gerbil/core/contract~TypeInfo#values-type-info:::repr::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#values-type-info::t
     ':repr
     gerbil/core/contract~TypeInfo#values-type-info:::repr
     '#f)
    (define gerbil/core/contract~TypeInfo#values-type-info:::type-initializer
      (lambda (_%self60379%_) (call-method _%self60379%_ ':repr)))
    (define gerbil/core/contract~TypeInfo#values-type-info:::type-initializer::specialize
      (lambda (__klass145354 __method-table145355)
        (let ((__:repr145356
               (make-promise
                (lambda ()
                  (let ((__method145357
                         (symbolic-table-ref __method-table145355 ':repr '#f)))
                    (if __method145357
                        __method145357
                        (error '"Missing method" ':repr)))))))
          (lambda (_%self60379%_) ((force __:repr145356) _%self60379%_)))))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#values-type-info:::type-initializer
     gerbil/core/contract~TypeInfo#values-type-info:::type-initializer::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#values-type-info::t
     ':type-initializer
     gerbil/core/contract~TypeInfo#values-type-info:::type-initializer
     '#f)
    (define gerbil/core/contract~TypeInfo#values-type-info:::runtime-type
      (lambda (_%_60255%_) (gx#datum->syntax '#f ':values)))
    (bind-method!
     gerbil/core/contract~TypeInfo#values-type-info::t
     ':runtime-type
     gerbil/core/contract~TypeInfo#values-type-info:::runtime-type
     '#f)
    (define gerbil/core/contract~TypeInfo#type-operation::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#type-operation::t
       'type-operation
       (list)
       '(operator arity receiver value component)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#type-operation?
      (make-class-predicate gerbil/core/contract~TypeInfo#type-operation::t))
    (define gerbil/core/contract~TypeInfo#make-type-operation
      (lambda _%$args60130%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#type-operation::t
               _%$args60130%_)))
    (define gerbil/core/contract~TypeInfo#type-operation-operator
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'operator))
    (define gerbil/core/contract~TypeInfo#type-operation-arity
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'arity))
    (define gerbil/core/contract~TypeInfo#type-operation-receiver
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'receiver))
    (define gerbil/core/contract~TypeInfo#type-operation-value
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'value))
    (define gerbil/core/contract~TypeInfo#type-operation-component
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'component))
    (define gerbil/core/contract~TypeInfo#type-operation-operator-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'operator))
    (define gerbil/core/contract~TypeInfo#type-operation-arity-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'arity))
    (define gerbil/core/contract~TypeInfo#type-operation-receiver-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'receiver))
    (define gerbil/core/contract~TypeInfo#type-operation-value-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'value))
    (define gerbil/core/contract~TypeInfo#type-operation-component-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'component))
    (define gerbil/core/contract~TypeInfo#&type-operation-operator
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'operator))
    (define gerbil/core/contract~TypeInfo#&type-operation-arity
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&type-operation-receiver
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'receiver))
    (define gerbil/core/contract~TypeInfo#&type-operation-value
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'value))
    (define gerbil/core/contract~TypeInfo#&type-operation-component
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'component))
    (define gerbil/core/contract~TypeInfo#&type-operation-operator-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'operator))
    (define gerbil/core/contract~TypeInfo#&type-operation-arity-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&type-operation-receiver-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'receiver))
    (define gerbil/core/contract~TypeInfo#&type-operation-value-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'value))
    (define gerbil/core/contract~TypeInfo#&type-operation-component-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'component))
    (define gerbil/core/contract~TypeInfo#type-constructor-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#type-constructor-info::t
       'type-constructor-info
       (list)
       '(name arity runtime predicate reduction operations)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#type-constructor-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#type-constructor-info::t))
    (define gerbil/core/contract~TypeInfo#make-type-constructor-info
      (lambda _%$args60127%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#type-constructor-info::t
               _%$args60127%_)))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-arity
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-runtime
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-reduction
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-operations
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-arity-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-runtime-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-reduction-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-operations-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-arity
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-runtime
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-reduction
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-operations
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-arity-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-runtime-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-reduction-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-operations-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#template-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#template-info::t
       'template-info
       (list gerbil/core/contract~TypeInfo#type-constructor-info::t)
       '(builder backing parameters)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#template-info?
      (make-class-predicate gerbil/core/contract~TypeInfo#template-info::t))
    (define gerbil/core/contract~TypeInfo#make-template-info
      (lambda _%$args60124%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#template-info::t
               _%$args60124%_)))
    (define gerbil/core/contract~TypeInfo#template-info-builder
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'builder))
    (define gerbil/core/contract~TypeInfo#template-info-backing
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'backing))
    (define gerbil/core/contract~TypeInfo#template-info-parameters
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'parameters))
    (define gerbil/core/contract~TypeInfo#template-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#template-info-arity
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#template-info-runtime
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#template-info-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#template-info-reduction
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#template-info-operations
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#template-info-builder-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'builder))
    (define gerbil/core/contract~TypeInfo#template-info-backing-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'backing))
    (define gerbil/core/contract~TypeInfo#template-info-parameters-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'parameters))
    (define gerbil/core/contract~TypeInfo#template-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#template-info-arity-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#template-info-runtime-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#template-info-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#template-info-reduction-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#template-info-operations-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#&template-info-builder
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'builder))
    (define gerbil/core/contract~TypeInfo#&template-info-backing
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'backing))
    (define gerbil/core/contract~TypeInfo#&template-info-parameters
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'parameters))
    (define gerbil/core/contract~TypeInfo#&template-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&template-info-arity
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&template-info-runtime
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&template-info-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#&template-info-reduction
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#&template-info-operations
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#&template-info-builder-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'builder))
    (define gerbil/core/contract~TypeInfo#&template-info-backing-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'backing))
    (define gerbil/core/contract~TypeInfo#&template-info-parameters-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'parameters))
    (define gerbil/core/contract~TypeInfo#&template-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&template-info-arity-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&template-info-runtime-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&template-info-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#&template-info-reduction-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#&template-info-operations-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#template-check-selector
      (lambda (_%family60121%_ _%index60122%_)
        (make-symbol
         _%family60121%_
         '"::check-argument-"
         (number->string _%index60122%_))))
    (define gerbil/core/contract~TypeInfo#slot-set-selector
      (lambda (_%slot60119%_) (make-symbol 'slot-set! '"::" _%slot60119%_)))
    (define gerbil/core/contract~TypeInfo#construction-result::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#construction-result::t
       'construction-result
       (list)
       '(type constructor assertion)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#construction-result?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#construction-result::t))
    (define gerbil/core/contract~TypeInfo#make-construction-result
      (lambda _%$args60116%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#construction-result::t
               _%$args60116%_)))
    (define gerbil/core/contract~TypeInfo#construction-result-type
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#construction-result::t
       'type))
    (define gerbil/core/contract~TypeInfo#construction-result-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#construction-result::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#construction-result-assertion
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#construction-result::t
       'assertion))
    (define gerbil/core/contract~TypeInfo#construction-result-type-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#construction-result::t
       'type))
    (define gerbil/core/contract~TypeInfo#construction-result-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#construction-result::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#construction-result-assertion-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#construction-result::t
       'assertion))
    (define gerbil/core/contract~TypeInfo#&construction-result-type
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#construction-result::t
       'type))
    (define gerbil/core/contract~TypeInfo#&construction-result-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#construction-result::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#&construction-result-assertion
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#construction-result::t
       'assertion))
    (define gerbil/core/contract~TypeInfo#&construction-result-type-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#construction-result::t
       'type))
    (define gerbil/core/contract~TypeInfo#&construction-result-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#construction-result::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#&construction-result-assertion-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#construction-result::t
       'assertion))
    (define gerbil/core/contract~TypeInfo#construction-result::apply-type-expander
      (lambda (_%self60113%_ _%stx60114%_)
        (gerbil/core/contract~TypeInfo#expand-type-value
         _%self60113%_
         _%stx60114%_)
        (##structure-ref
         _%self60113%_
         '1
         gerbil/core/contract~TypeInfo#construction-result::t
         '#f)))
    (define gerbil/core/contract~TypeInfo#construction-result::apply-type-expander::specialize
      (lambda (__klass145358 __method-table145359)
        (if (subclass?
             __klass145358
             gerbil/core/contract~TypeInfo#construction-result::t)
            (let ((__type145360
                   (let ((__slot145361
                          (class-slot-offset __klass145358 'type)))
                     (if __slot145361
                         __slot145361
                         (error '"Unknown slot" 'type)))))
              (lambda (_%self60113%_ _%stx60114%_)
                (gerbil/core/contract~TypeInfo#expand-type-value
                 _%self60113%_
                 _%stx60114%_)
                (##unchecked-structure-ref
                 _%self60113%_
                 __type145360
                 '#f
                 '#f)))
            gerbil/core/contract~TypeInfo#construction-result::apply-type-expander)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#construction-result::apply-type-expander
     gerbil/core/contract~TypeInfo#construction-result::apply-type-expander::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#construction-result::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#construction-result::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#construction-result::apply-macro-expander
      (lambda (_%self59882%_ _%stx59883%_)
        (let* ((_%$%g5988559895%_
                (lambda (_%$%g5988659892%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g5988659892%_)))
               (_%$%g5988459988%_
                (lambda (_%$%g5988659898%_)
                  (if (gx#stx-pair? _%$%g5988659898%_)
                      (let ((_%$%e5988859900%_
                             (gx#syntax-e _%$%g5988659898%_)))
                        (let ((_%$%hd5988959903%_ (##car _%$%e5988859900%_))
                              (_%$%tl5989059905%_ (##cdr _%$%e5988859900%_)))
                          (let* ((_%$%g5991959937%_
                                  (lambda (_%$%g5992059934%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g5992059934%_)))
                                 (_%$%g5991859985%_
                                  (lambda (_%$%g5992059940%_)
                                    (if (gx#stx-pair? _%$%g5992059940%_)
                                        (let ((_%$%e5992459942%_
                                               (gx#syntax-e
                                                _%$%g5992059940%_)))
                                          (let ((_%$%hd5992559945%_
                                                 (##car _%$%e5992459942%_))
                                                (_%$%tl5992659947%_
                                                 (##cdr _%$%e5992459942%_)))
                                            (if (gx#stx-pair?
                                                 _%$%tl5992659947%_)
                                                (let ((_%$%e5992759950%_
                                                       (gx#syntax-e
                                                        _%$%tl5992659947%_)))
                                                  (let ((_%$%hd5992859953%_
                                                         (##car _%$%e5992759950%_))
                                                        (_%$%tl5992959955%_
                                                         (##cdr _%$%e5992759950%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl5992959955%_)
                                                        (let ((_%$%e5993059958%_
                                                               (gx#syntax-e
                                                                _%$%tl5992959955%_)))
                                                          (let ((_%$%hd5993159961%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e5993059958%_))
                        (_%$%tl5993259963%_ (##cdr _%$%e5993059958%_)))
                    (if (gx#stx-null? _%$%tl5993259963%_)
                        (cons _%$%hd5992859953%_
                              (cons (cons _%$%hd5992559945%_
                                          _%$%tl5989059905%_)
                                    (cons _%$%hd5993159961%_ '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g5991959937%_ _%$%g5992059940%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g5991959937%_ _%$%g5992059940%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g5991959937%_
                                                   _%$%g5992059940%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g5991959937%_
                                           _%$%g5992059940%_)))))
                                 (__tmp157878
                                  (list (##structure-ref
                                         _%self59882%_
                                         '2
                                         gerbil/core/contract~TypeInfo#construction-result::t
                                         '#f)
                                        (##structure-ref
                                         _%self59882%_
                                         '3
                                         gerbil/core/contract~TypeInfo#construction-result::t
                                         '#f)
                                        (##structure-ref
                                         _%self59882%_
                                         '1
                                         gerbil/core/contract~TypeInfo#construction-result::t
                                         '#f))))
                            (declare (not safe))
                            (_%$%g5991859985%_ __tmp157878))))
                      (let ()
                        (declare (not safe))
                        (_%$%g5988559895%_ _%$%g5988659898%_))))))
          (declare (not safe))
          (_%$%g5988459988%_ _%stx59883%_))))
    (define gerbil/core/contract~TypeInfo#construction-result::apply-macro-expander::specialize
      (lambda (__klass145362 __method-table145363)
        (if (subclass?
             __klass145362
             gerbil/core/contract~TypeInfo#construction-result::t)
            (let ((__constructor145364
                   (let ((__slot145367
                          (class-slot-offset __klass145362 'constructor)))
                     (if __slot145367
                         __slot145367
                         (error '"Unknown slot" 'constructor))))
                  (__type145365
                   (let ((__slot145368
                          (class-slot-offset __klass145362 'type)))
                     (if __slot145368
                         __slot145368
                         (error '"Unknown slot" 'type))))
                  (__assertion145366
                   (let ((__slot145369
                          (class-slot-offset __klass145362 'assertion)))
                     (if __slot145369
                         __slot145369
                         (error '"Unknown slot" 'assertion)))))
              (lambda (_%self59882%_ _%stx59883%_)
                (let* ((_%$%g5988559895%_
                        (lambda (_%$%g5988659892%_)
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%$%g5988659892%_)))
                       (_%$%g5988459988%_
                        (lambda (_%$%g5988659898%_)
                          (if (gx#stx-pair? _%$%g5988659898%_)
                              (let ((_%$%e5988859900%_
                                     (gx#syntax-e _%$%g5988659898%_)))
                                (let ((_%$%hd5988959903%_
                                       (##car _%$%e5988859900%_))
                                      (_%$%tl5989059905%_
                                       (##cdr _%$%e5988859900%_)))
                                  (let* ((_%$%g5991959937%_
                                          (lambda (_%$%g5992059934%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g5992059934%_)))
                                         (_%$%g5991859985%_
                                          (lambda (_%$%g5992059940%_)
                                            (if (gx#stx-pair?
                                                 _%$%g5992059940%_)
                                                (let ((_%$%e5992459942%_
                                                       (gx#syntax-e
                                                        _%$%g5992059940%_)))
                                                  (let ((_%$%hd5992559945%_
                                                         (##car _%$%e5992459942%_))
                                                        (_%$%tl5992659947%_
                                                         (##cdr _%$%e5992459942%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl5992659947%_)
                                                        (let ((_%$%e5992759950%_
                                                               (gx#syntax-e
                                                                _%$%tl5992659947%_)))
                                                          (let ((_%$%hd5992859953%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e5992759950%_))
                        (_%$%tl5992959955%_ (##cdr _%$%e5992759950%_)))
                    (if (gx#stx-pair? _%$%tl5992959955%_)
                        (let ((_%$%e5993059958%_
                               (gx#syntax-e _%$%tl5992959955%_)))
                          (let ((_%$%hd5993159961%_ (##car _%$%e5993059958%_))
                                (_%$%tl5993259963%_ (##cdr _%$%e5993059958%_)))
                            (if (gx#stx-null? _%$%tl5993259963%_)
                                (cons _%$%hd5992859953%_
                                      (cons (cons _%$%hd5992559945%_
                                                  _%$%tl5989059905%_)
                                            (cons _%$%hd5993159961%_ '())))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g5991959937%_ _%$%g5992059940%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g5991959937%_ _%$%g5992059940%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g5991959937%_ _%$%g5992059940%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g5991959937%_
                                                   _%$%g5992059940%_)))))
                                         (__tmp157879
                                          (list (##unchecked-structure-ref
                                                 _%self59882%_
                                                 __constructor145364
                                                 '#f
                                                 '#f)
                                                (##unchecked-structure-ref
                                                 _%self59882%_
                                                 __assertion145366
                                                 '#f
                                                 '#f)
                                                (##unchecked-structure-ref
                                                 _%self59882%_
                                                 __type145365
                                                 '#f
                                                 '#f))))
                                    (declare (not safe))
                                    (_%$%g5991859985%_ __tmp157879))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5988559895%_ _%$%g5988659898%_))))))
                  (declare (not safe))
                  (_%$%g5988459988%_ _%stx59883%_))))
            gerbil/core/contract~TypeInfo#construction-result::apply-macro-expander)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#construction-result::apply-macro-expander
     gerbil/core/contract~TypeInfo#construction-result::apply-macro-expander::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#construction-result::t
     'apply-macro-expander
     gerbil/core/contract~TypeInfo#construction-result::apply-macro-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'default-type-constructor-info
       (list gerbil/core/contract~TypeInfo#type-constructor-info::t)
       '(defaults)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t))
    (define gerbil/core/contract~TypeInfo#make-default-type-constructor-info
      (lambda _%$args59757%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#default-type-constructor-info::t
               _%$args59757%_)))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-defaults
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'defaults))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-arity
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-runtime
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-reduction
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-operations
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-defaults-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'defaults))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-arity-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-runtime-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-reduction-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-operations-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-defaults
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'defaults))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-arity
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-runtime
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-reduction
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-operations
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-defaults-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'defaults))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-arity-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-runtime-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-reduction-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-operations-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#type-application-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#type-application-info::t
       'type-application-info
       (list)
       '(id constructor runtime arguments)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#type-application-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#type-application-info::t))
    (define gerbil/core/contract~TypeInfo#make-type-application-info
      (lambda _%$args59754%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#type-application-info::t
               _%$args59754%_)))
    (define gerbil/core/contract~TypeInfo#type-application-info-id
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#type-application-info-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#type-application-info-runtime
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#type-application-info-arguments
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'arguments))
    (define gerbil/core/contract~TypeInfo#type-application-info-id-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#type-application-info-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#type-application-info-runtime-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#type-application-info-arguments-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'arguments))
    (define gerbil/core/contract~TypeInfo#&type-application-info-id
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&type-application-info-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#&type-application-info-runtime
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&type-application-info-arguments
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'arguments))
    (define gerbil/core/contract~TypeInfo#&type-application-info-id-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&type-application-info-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#&type-application-info-runtime-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&type-application-info-arguments-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'arguments))
    (define gerbil/core/contract~TypeInfo#applied-template?
      (lambda (_%type59752%_)
        (if (##structure-instance-of?
             _%type59752%_
             'gerbil/core/contract~TypeInfo#type-application-info::t)
            (##structure-instance-of?
             (##unchecked-structure-ref _%type59752%_ '2 '#f '#f)
             'gerbil/core/contract~TypeInfo#template-info::t)
            '#f)))
    (define gerbil/core/contract~TypeInfo#apply-type-constructor
      (lambda (_%id59747%_ _%constructor59748%_ _%runtime59749%_ _%args59750%_)
        (if (and (##structure-ref
                  _%constructor59748%_
                  '5
                  gerbil/core/contract~TypeInfo#type-constructor-info::t
                  '#f)
                 (##structure-instance-of?
                  (car _%args59750%_)
                  'gerbil/core/contract~TypeInfo#type-application-info::t)
                 (eq? _%id59747%_
                      (##structure-ref
                       (car _%args59750%_)
                       '1
                       gerbil/core/contract~TypeInfo#type-application-info::t
                       '#f)))
            (car _%args59750%_)
            (##structure
             gerbil/core/contract~TypeInfo#type-application-info::t
             _%id59747%_
             _%constructor59748%_
             _%runtime59749%_
             _%args59750%_))))
    (define gerbil/core/contract~TypeInfo#type-application-info::apply-type-expander
      gerbil/core/contract~TypeInfo#expand-type-value)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#type-application-info::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#type-application-info:::type
      (lambda (_%self59620%_)
        (let ((_%id59622%_
               (##structure-ref
                _%self59620%_
                '1
                gerbil/core/contract~TypeInfo#type-application-info::t
                '#f))
              (_%law59623%_
               (##structure-ref
                (##structure-ref
                 _%self59620%_
                 '2
                 gerbil/core/contract~TypeInfo#type-application-info::t
                 '#f)
                '5
                gerbil/core/contract~TypeInfo#type-constructor-info::t
                '#f)))
          (cons 'application
                (cons (if _%law59623%_
                          (cons 'flatten
                                (cons _%law59623%_ (cons _%id59622%_ '())))
                          _%id59622%_)
                      (cons (##structure-ref
                             _%self59620%_
                             '3
                             gerbil/core/contract~TypeInfo#type-application-info::t
                             '#f)
                            (##structure-ref
                             _%self59620%_
                             '4
                             gerbil/core/contract~TypeInfo#type-application-info::t
                             '#f)))))))
    (define gerbil/core/contract~TypeInfo#type-application-info:::type::specialize
      (lambda (__klass145370 __method-table145371)
        (if (subclass?
             __klass145370
             gerbil/core/contract~TypeInfo#type-application-info::t)
            (let ((__runtime145372
                   (let ((__slot145376
                          (class-slot-offset __klass145370 'runtime)))
                     (if __slot145376
                         __slot145376
                         (error '"Unknown slot" 'runtime))))
                  (__constructor145373
                   (let ((__slot145377
                          (class-slot-offset __klass145370 'constructor)))
                     (if __slot145377
                         __slot145377
                         (error '"Unknown slot" 'constructor))))
                  (__arguments145374
                   (let ((__slot145378
                          (class-slot-offset __klass145370 'arguments)))
                     (if __slot145378
                         __slot145378
                         (error '"Unknown slot" 'arguments))))
                  (__id145375
                   (let ((__slot145379 (class-slot-offset __klass145370 'id)))
                     (if __slot145379
                         __slot145379
                         (error '"Unknown slot" 'id)))))
              (lambda (_%self59620%_)
                (let ((_%id59622%_
                       (##unchecked-structure-ref
                        _%self59620%_
                        __id145375
                        '#f
                        '#f))
                      (_%law59623%_
                       (##structure-ref
                        (##unchecked-structure-ref
                         _%self59620%_
                         __constructor145373
                         '#f
                         '#f)
                        '5
                        gerbil/core/contract~TypeInfo#type-constructor-info::t
                        '#f)))
                  (cons 'application
                        (cons (if _%law59623%_
                                  (cons 'flatten
                                        (cons _%law59623%_
                                              (cons _%id59622%_ '())))
                                  _%id59622%_)
                              (cons (##unchecked-structure-ref
                                     _%self59620%_
                                     __runtime145372
                                     '#f
                                     '#f)
                                    (##unchecked-structure-ref
                                     _%self59620%_
                                     __arguments145374
                                     '#f
                                     '#f)))))))
            gerbil/core/contract~TypeInfo#type-application-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#type-application-info:::type
     gerbil/core/contract~TypeInfo#type-application-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     ':type
     gerbil/core/contract~TypeInfo#type-application-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#type-application-info:::type-operation-rules
      (lambda (_%self59490%_)
        (let ((_%family59492%_
               (##structure-ref
                _%self59490%_
                '1
                gerbil/core/contract~TypeInfo#type-application-info::t
                '#f)))
          (map (lambda (_%op59494%_)
                 (let ((_%value59496%_
                        (##structure-ref
                         _%op59494%_
                         '4
                         gerbil/core/contract~TypeInfo#type-operation::t
                         '#f)))
                   (cons (##structure-ref
                          _%op59494%_
                          '1
                          gerbil/core/contract~TypeInfo#type-operation::t
                          '#f)
                         (cons (if _%value59496%_ 'call-argument 'call-result)
                               (cons (##structure-ref
                                      _%op59494%_
                                      '2
                                      gerbil/core/contract~TypeInfo#type-operation::t
                                      '#f)
                                     (cons 'component
                                           (cons _%family59492%_
                                                 (cons (##structure-ref
                                                        _%op59494%_
                                                        '3
                                                        gerbil/core/contract~TypeInfo#type-operation::t
                                                        '#f)
                                                       (cons (##structure-ref
                                                              _%op59494%_
                                                              '5
                                                              gerbil/core/contract~TypeInfo#type-operation::t
                                                              '#f)
                                                             (if _%value59496%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%value59496%_ '())
                         '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
               (##structure-ref
                (##structure-ref
                 _%self59490%_
                 '2
                 gerbil/core/contract~TypeInfo#type-application-info::t
                 '#f)
                '6
                gerbil/core/contract~TypeInfo#type-constructor-info::t
                '#f)))))
    (define gerbil/core/contract~TypeInfo#type-application-info:::type-operation-rules::specialize
      (lambda (__klass145380 __method-table145381)
        (if (subclass?
             __klass145380
             gerbil/core/contract~TypeInfo#type-application-info::t)
            (let ((__constructor145382
                   (let ((__slot145384
                          (class-slot-offset __klass145380 'constructor)))
                     (if __slot145384
                         __slot145384
                         (error '"Unknown slot" 'constructor))))
                  (__id145383
                   (let ((__slot145385 (class-slot-offset __klass145380 'id)))
                     (if __slot145385
                         __slot145385
                         (error '"Unknown slot" 'id)))))
              (lambda (_%self59490%_)
                (let ((_%family59492%_
                       (##unchecked-structure-ref
                        _%self59490%_
                        __id145383
                        '#f
                        '#f)))
                  (map (lambda (_%op59494%_)
                         (let ((_%value59496%_
                                (##structure-ref
                                 _%op59494%_
                                 '4
                                 gerbil/core/contract~TypeInfo#type-operation::t
                                 '#f)))
                           (cons (##structure-ref
                                  _%op59494%_
                                  '1
                                  gerbil/core/contract~TypeInfo#type-operation::t
                                  '#f)
                                 (cons (if _%value59496%_
                                           'call-argument
                                           'call-result)
                                       (cons (##structure-ref
                                              _%op59494%_
                                              '2
                                              gerbil/core/contract~TypeInfo#type-operation::t
                                              '#f)
                                             (cons 'component
                                                   (cons _%family59492%_
                                                         (cons (##structure-ref
                                                                _%op59494%_
                                                                '3
                                                                gerbil/core/contract~TypeInfo#type-operation::t
                                                                '#f)
                                                               (cons (##structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%op59494%_
                              '5
                              gerbil/core/contract~TypeInfo#type-operation::t
                              '#f)
                             (if _%value59496%_
                                 (cons _%value59496%_ '())
                                 '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                       (##structure-ref
                        (##unchecked-structure-ref
                         _%self59490%_
                         __constructor145382
                         '#f
                         '#f)
                        '6
                        gerbil/core/contract~TypeInfo#type-constructor-info::t
                        '#f)))))
            gerbil/core/contract~TypeInfo#type-application-info:::type-operation-rules)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#type-application-info:::type-operation-rules
     gerbil/core/contract~TypeInfo#type-application-info:::type-operation-rules::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     ':type-operation-rules
     gerbil/core/contract~TypeInfo#type-application-info:::type-operation-rules
     '#f)
    (define gerbil/core/contract~TypeInfo#type-application-info:::runtime-type
      (lambda (_%self59366%_)
        (call-method
         (##structure-ref
          _%self59366%_
          '3
          gerbil/core/contract~TypeInfo#type-application-info::t
          '#f)
         ':runtime-type)))
    (define gerbil/core/contract~TypeInfo#type-application-info:::runtime-type::specialize
      (lambda (__klass145386 __method-table145387)
        (if (subclass?
             __klass145386
             gerbil/core/contract~TypeInfo#type-application-info::t)
            (let ((__runtime145388
                   (let ((__slot145389
                          (class-slot-offset __klass145386 'runtime)))
                     (if __slot145389
                         __slot145389
                         (error '"Unknown slot" 'runtime)))))
              (lambda (_%self59366%_)
                (call-method
                 (##unchecked-structure-ref
                  _%self59366%_
                  __runtime145388
                  '#f
                  '#f)
                 ':runtime-type)))
            gerbil/core/contract~TypeInfo#type-application-info:::runtime-type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#type-application-info:::runtime-type
     gerbil/core/contract~TypeInfo#type-application-info:::runtime-type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     ':runtime-type
     gerbil/core/contract~TypeInfo#type-application-info:::runtime-type
     '#f)
    (define gerbil/core/contract~TypeInfo#type-application-info:::repr
      (lambda (_%self59238%_)
        (let ((_%name59240%_
               (##structure-ref
                (##structure-ref
                 _%self59238%_
                 '2
                 gerbil/core/contract~TypeInfo#type-application-info::t
                 '#f)
                '1
                gerbil/core/contract~TypeInfo#type-constructor-info::t
                '#f)))
          (cons '%#call
                (cons (cons '%#ref
                            (cons gerbil/core/contract~TypeInfo#_g157880_ '()))
                      (cons (cons '%#quote
                                  (cons (##structure-ref
                                         _%self59238%_
                                         '1
                                         gerbil/core/contract~TypeInfo#type-application-info::t
                                         '#f)
                                        '()))
                            (cons (cons '%#call
                                        (cons (cons '%#ref
                                                    (cons gerbil/core/contract~TypeInfo#_g157881_
                                                          '()))
                                              (cons (cons '%#quote-syntax
                                                          (cons _%name59240%_
                                                                '()))
                                                    '())))
                                  (cons (call-method
                                         (##structure-ref
                                          _%self59238%_
                                          '3
                                          gerbil/core/contract~TypeInfo#type-application-info::t
                                          '#f)
                                         ':repr)
                                        (cons (cons '%#call
                                                    (cons (cons '%#ref
                                                                (cons gerbil/core/contract~TypeInfo#_g157882_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '()))
                  (map (lambda (_%type59242%_)
                         (call-method _%type59242%_ ':repr))
                       (##structure-ref
                        _%self59238%_
                        '4
                        gerbil/core/contract~TypeInfo#type-application-info::t
                        '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))))))))
    (define gerbil/core/contract~TypeInfo#type-application-info:::repr::specialize
      (lambda (__klass145390 __method-table145391)
        (if (subclass?
             __klass145390
             gerbil/core/contract~TypeInfo#type-application-info::t)
            (let ((__runtime145392
                   (let ((__slot145396
                          (class-slot-offset __klass145390 'runtime)))
                     (if __slot145396
                         __slot145396
                         (error '"Unknown slot" 'runtime))))
                  (__constructor145393
                   (let ((__slot145397
                          (class-slot-offset __klass145390 'constructor)))
                     (if __slot145397
                         __slot145397
                         (error '"Unknown slot" 'constructor))))
                  (__arguments145394
                   (let ((__slot145398
                          (class-slot-offset __klass145390 'arguments)))
                     (if __slot145398
                         __slot145398
                         (error '"Unknown slot" 'arguments))))
                  (__id145395
                   (let ((__slot145399 (class-slot-offset __klass145390 'id)))
                     (if __slot145399
                         __slot145399
                         (error '"Unknown slot" 'id)))))
              (lambda (_%self59238%_)
                (let ((_%name59240%_
                       (##structure-ref
                        (##unchecked-structure-ref
                         _%self59238%_
                         __constructor145393
                         '#f
                         '#f)
                        '1
                        gerbil/core/contract~TypeInfo#type-constructor-info::t
                        '#f)))
                  (cons '%#call
                        (cons (cons '%#ref
                                    (cons gerbil/core/contract~TypeInfo#_g157880_
                                          '()))
                              (cons (cons '%#quote
                                          (cons (##unchecked-structure-ref
                                                 _%self59238%_
                                                 __id145395
                                                 '#f
                                                 '#f)
                                                '()))
                                    (cons (cons '%#call
                                                (cons (cons '%#ref
                                                            (cons gerbil/core/contract~TypeInfo#_g157881_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons (cons '%#quote-syntax (cons _%name59240%_ '())) '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (call-method
                                                 (##unchecked-structure-ref
                                                  _%self59238%_
                                                  __runtime145392
                                                  '#f
                                                  '#f)
                                                 ':repr)
                                                (cons (cons '%#call
                                                            (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons gerbil/core/contract~TypeInfo#_g157882_
                                      '()))
                          (map (lambda (_%type59242%_)
                                 (call-method _%type59242%_ ':repr))
                               (##unchecked-structure-ref
                                _%self59238%_
                                __arguments145394
                                '#f
                                '#f))))
              '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
            gerbil/core/contract~TypeInfo#type-application-info:::repr)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#type-application-info:::repr
     gerbil/core/contract~TypeInfo#type-application-info:::repr::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     ':repr
     gerbil/core/contract~TypeInfo#type-application-info:::repr
     '#f)
    (define gerbil/core/contract~TypeInfo#type-application-info:::type-initializer
      (lambda (_%self59114%_) (call-method _%self59114%_ ':repr)))
    (define gerbil/core/contract~TypeInfo#type-application-info:::type-initializer::specialize
      (lambda (__klass145400 __method-table145401)
        (let ((__:repr145402
               (make-promise
                (lambda ()
                  (let ((__method145403
                         (symbolic-table-ref __method-table145401 ':repr '#f)))
                    (if __method145403
                        __method145403
                        (error '"Missing method" ':repr)))))))
          (lambda (_%self59114%_) ((force __:repr145402) _%self59114%_)))))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#type-application-info:::type-initializer
     gerbil/core/contract~TypeInfo#type-application-info:::type-initializer::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     ':type-initializer
     gerbil/core/contract~TypeInfo#type-application-info:::type-initializer
     '#f)
    (define gerbil/core/contract~TypeInfo#runtime-type-info:::same-type?
      (lambda (_%self58989%_ _%other58990%_)
        (gerbil/core/contract~TypeInfo#same-type?
         _%self58989%_
         _%other58990%_)))
    (bind-method!
     gerbil/core/mop~MOP-2#runtime-type-info::t
     ':same-type?
     gerbil/core/contract~TypeInfo#runtime-type-info:::same-type?
     '#f)
    (define gerbil/core/contract~TypeInfo#type-application-info:::same-type?
      (lambda (_%self58864%_ _%other58865%_)
        (gerbil/core/contract~TypeInfo#same-type?
         _%self58864%_
         _%other58865%_)))
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     ':same-type?
     gerbil/core/contract~TypeInfo#type-application-info:::same-type?
     '#f)
    (define gerbil/core/contract~TypeInfo#same-type?
      (lambda (_%left58708%_ _%right58709%_)
        (letrec ((_%same-syntax?58711%_
                  (lambda (_%a58736%_ _%b58737%_)
                    (if (gx#identifier? _%a58736%_)
                        (if (gx#identifier? _%b58737%_)
                            (gx#free-identifier=? _%a58736%_ _%b58737%_)
                            '#f)
                        (if (gx#stx-pair? _%a58736%_)
                            (if (gx#stx-pair? _%b58737%_)
                                (if (let ((__tmp157884 (gx#stx-car _%a58736%_))
                                          (__tmp157883
                                           (gx#stx-car _%b58737%_)))
                                      (declare (not safe))
                                      (_%same-syntax?58711%_
                                       __tmp157884
                                       __tmp157883))
                                    (let ((__tmp157886 (gx#stx-cdr _%a58736%_))
                                          (__tmp157885
                                           (gx#stx-cdr _%b58737%_)))
                                      (declare (not safe))
                                      (_%same-syntax?58711%_
                                       __tmp157886
                                       __tmp157885))
                                    '#f)
                                '#f)
                            (equal? (gx#stx-e _%a58736%_)
                                    (gx#stx-e _%b58737%_)))))))
          (let ((_%$e58713%_ (eq? _%left58708%_ _%right58709%_)))
            (if _%$e58713%_
                _%$e58713%_
                (let ((_%$e58716%_
                       (if (##structure-instance-of?
                            _%left58708%_
                            'gerbil/core/contract~TypeInfo#type-application-info::t)
                           (if (##structure-instance-of?
                                _%right58709%_
                                'gerbil/core/contract~TypeInfo#type-application-info::t)
                               (if (eq? (##unchecked-structure-ref
                                         _%left58708%_
                                         '1
                                         '#f
                                         '#f)
                                        (##unchecked-structure-ref
                                         _%right58709%_
                                         '1
                                         '#f
                                         '#f))
                                   (andmap gerbil/core/contract~TypeInfo#same-type?
                                           (##unchecked-structure-ref
                                            _%left58708%_
                                            '4
                                            '#f
                                            '#f)
                                           (##unchecked-structure-ref
                                            _%right58709%_
                                            '4
                                            '#f
                                            '#f))
                                   '#f)
                               '#f)
                           '#f)))
                  (if _%$e58716%_
                      _%$e58716%_
                      (let ((_%$e58719%_
                             (if (let ()
                                   (declare (not safe))
                                   (class-instance?
                                    gerbil/core/mop~MOP-2#runtime-type-info::t
                                    _%left58708%_))
                                 (if (let ()
                                       (declare (not safe))
                                       (class-instance?
                                        gerbil/core/mop~MOP-2#runtime-type-info::t
                                        _%right58709%_))
                                     (eq? (let ((__obj157643 _%left58708%_))
                                            (if (##structure-direct-instance-of?
                                                 __obj157643
                                                 'gerbil/core#runtime-type-info::t)
                                                (##unchecked-structure-ref
                                                 __obj157643
                                                 '1
                                                 '#f
                                                 '#f)
                                                (unchecked-slot-ref
                                                 __obj157643
                                                 'id)))
                                          (let ((__obj157644 _%right58709%_))
                                            (if (##structure-direct-instance-of?
                                                 __obj157644
                                                 'gerbil/core#runtime-type-info::t)
                                                (##unchecked-structure-ref
                                                 __obj157644
                                                 '1
                                                 '#f
                                                 '#f)
                                                (unchecked-slot-ref
                                                 __obj157644
                                                 'id))))
                                     '#f)
                                 '#f)))
                        (if _%$e58719%_
                            _%$e58719%_
                            (let ((_%$e58722%_
                                   (if (let ()
                                         (declare (not safe))
                                         (class-instance?
                                          gerbil/core/contract~TypeInfo#fn-type-info::t
                                          _%left58708%_))
                                       (if (let ()
                                             (declare (not safe))
                                             (class-instance?
                                              gerbil/core/contract~TypeInfo#fn-type-info::t
                                              _%right58709%_))
                                           (let ((__tmp157888
                                                  (gerbil/core/contract~TypeInfo#signature-arms-syntax__%
                                                   _%left58708%_
                                                   '#f))
                                                 (__tmp157887
                                                  (gerbil/core/contract~TypeInfo#signature-arms-syntax__%
                                                   _%right58709%_
                                                   '#f)))
                                             (declare (not safe))
                                             (_%same-syntax?58711%_
                                              __tmp157888
                                              __tmp157887))
                                           '#f)
                                       '#f)))
                              (if _%$e58722%_
                                  _%$e58722%_
                                  (let ((_%$e58728%_
                                         (if (let ()
                                               (declare (not safe))
                                               (class-instance?
                                                gerbil/core/contract~TypeInfo#values-type-info::t
                                                _%left58708%_))
                                             (if (let ()
                                                   (declare (not safe))
                                                   (class-instance?
                                                    gerbil/core/contract~TypeInfo#values-type-info::t
                                                    _%right58709%_))
                                                 (let ((_%a58725%_
                                                        (let ((__obj157645
                                                               _%left58708%_))
                                                          (if (##structure-direct-instance-of?
                                                               __obj157645
                                                               'gerbil/core/contract~TypeInfo#values-type-info::t)
                                                              (##unchecked-structure-ref
                                                               __obj157645
                                                               '1
                                                               '#f
                                                               '#f)
                                                              (unchecked-slot-ref
                                                               __obj157645
                                                               'components))))
                                                       (_%b58726%_
                                                        (let ((__obj157646
                                                               _%right58709%_))
                                                          (if (##structure-direct-instance-of?
                                                               __obj157646
                                                               'gerbil/core/contract~TypeInfo#values-type-info::t)
                                                              (##unchecked-structure-ref
                                                               __obj157646
                                                               '1
                                                               '#f
                                                               '#f)
                                                              (unchecked-slot-ref
                                                               __obj157646
                                                               'components)))))
                                                   (if (##fx= (length _%a58725%_)
                                                              (length _%b58726%_))
                                                       (andmap gerbil/core/contract~TypeInfo#same-type?
                                                               _%a58725%_
                                                               _%b58726%_)
                                                       '#f))
                                                 '#f)
                                             '#f)))
                                    (if _%$e58728%_
                                        _%$e58728%_
                                        (if (let ()
                                              (declare (not safe))
                                              (class-instance?
                                               gerbil/core/contract~TypeInfo#union-type-info::t
                                               _%left58708%_))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (class-instance?
                                                   gerbil/core/contract~TypeInfo#union-type-info::t
                                                   _%right58709%_))
                                                (let ((_%a58731%_
                                                       (let ((__obj157647
                                                              _%left58708%_))
                                                         (if (##structure-direct-instance-of?
                                                              __obj157647
                                                              'gerbil/core/contract~TypeInfo#union-type-info::t)
                                                             (##unchecked-structure-ref
                                                              __obj157647
                                                              '1
                                                              '#f
                                                              '#f)
                                                             (unchecked-slot-ref
                                                              __obj157647
                                                              'members))))
                                                      (_%b58732%_
                                                       (let ((__obj157648
                                                              _%right58709%_))
                                                         (if (##structure-direct-instance-of?
                                                              __obj157648
                                                              'gerbil/core/contract~TypeInfo#union-type-info::t)
                                                             (##unchecked-structure-ref
                                                              __obj157648
                                                              '1
                                                              '#f
                                                              '#f)
                                                             (unchecked-slot-ref
                                                              __obj157648
                                                              'members)))))
                                                  (if (##fx= (length _%a58731%_)
                                                             (length _%b58732%_))
                                                      (andmap (lambda (_%t58734%_)
                                                                (member _%t58734%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%b58732%_
                                gerbil/core/contract~TypeInfo#same-type?))
                      _%a58731%_)
              '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#f)
                                            '#f))))))))))))))
    (define gerbil/core/contract~TypeInfo#union-of
      (lambda (_%types58693%_)
        (##call-with-current-continuation
         (lambda (_%return58695%_)
           (letrec ((_%add58697%_
                     (lambda (_%type58701%_ _%members58702%_)
                       (if (let ()
                             (declare (not safe))
                             (class-instance?
                              gerbil/core/contract~TypeInfo#union-type-info::t
                              _%type58701%_))
                           (foldl _%add58697%_
                                  _%members58702%_
                                  (let ((__obj157650 _%type58701%_))
                                    (if (##structure-direct-instance-of?
                                         __obj157650
                                         'gerbil/core/contract~TypeInfo#union-type-info::t)
                                        (##unchecked-structure-ref
                                         __obj157650
                                         '1
                                         '#f
                                         '#f)
                                        (unchecked-slot-ref
                                         __obj157650
                                         'members))))
                           (if (and (let ()
                                      (declare (not safe))
                                      (class-instance?
                                       gerbil/core/mop~MOP-2#class-type-info::t
                                       _%type58701%_))
                                    (eq? (let ((__obj157649 _%type58701%_))
                                           (if (##structure-direct-instance-of?
                                                __obj157649
                                                'gerbil/core#class-type-info::t)
                                               (##unchecked-structure-ref
                                                __obj157649
                                                '2
                                                '#f
                                                '#f)
                                               (unchecked-slot-ref
                                                __obj157649
                                                'id)))
                                         't))
                               (_%return58695%_ _%type58701%_)
                               (if (member _%type58701%_
                                           _%members58702%_
                                           gerbil/core/contract~TypeInfo#same-type?)
                                   _%members58702%_
                                   (cons _%type58701%_ _%members58702%_)))))))
             (let ((_%members58699%_ (foldl _%add58697%_ '() _%types58693%_)))
               (if (and (pair? _%members58699%_)
                        (null? (##cdr _%members58699%_)))
                   (##car _%members58699%_)
                   (let ((__obj157651
                          (##structure
                           gerbil/core/contract~TypeInfo#union-type-info::t
                           '#f)))
                     (##unchecked-structure-set!
                      __obj157651
                      (reverse! _%members58699%_)
                      '1
                      '#f
                      '#f)
                     __obj157651))))))))
    (define gerbil/core/contract~TypeInfo#nullable-base-type
      (lambda (_%type58682%_)
        (if (let ()
              (declare (not safe))
              (class-instance?
               gerbil/core/contract~TypeInfo#union-type-info::t
               _%type58682%_))
            (let* ((_%members58684%_
                    (let ((__obj157652 _%type58682%_))
                      (if (##structure-direct-instance-of?
                           __obj157652
                           'gerbil/core/contract~TypeInfo#union-type-info::t)
                          (##unchecked-structure-ref __obj157652 '1 '#f '#f)
                          (unchecked-slot-ref __obj157652 'members))))
                   (_%$%false-type5868558689%_
                    (find (lambda (_%member58687%_)
                            (if (let ()
                                  (declare (not safe))
                                  (class-instance?
                                   gerbil/core/mop~MOP-2#class-type-info::t
                                   _%member58687%_))
                                (eq? (let ((__obj157653 _%member58687%_))
                                       (if (##structure-direct-instance-of?
                                            __obj157653
                                            'gerbil/core#class-type-info::t)
                                           (##unchecked-structure-ref
                                            __obj157653
                                            '2
                                            '#f
                                            '#f)
                                           (unchecked-slot-ref
                                            __obj157653
                                            'id)))
                                     'false)
                                '#f))
                          _%members58684%_)))
              (if _%$%false-type5868558689%_
                  (let ((_%false-type58691%_ _%$%false-type5868558689%_))
                    (gerbil/core/contract~TypeInfo#union-of
                     (remq _%false-type58691%_ _%members58684%_)))
                  '#f))
            '#f)))
    (define gerbil/core/contract~TypeInfo#union-type-info:::type
      (lambda (_%self58674%_)
        (let ((_%$e58676%_
               (gerbil/core/contract~TypeInfo#nullable-base-type
                _%self58674%_)))
          (if _%$e58676%_
              (cons 'nullable (cons _%$e58676%_ '()))
              (cons 'union
                    (let ((__obj157654 _%self58674%_))
                      (if (##structure-direct-instance-of?
                           __obj157654
                           'gerbil/core/contract~TypeInfo#union-type-info::t)
                          (##unchecked-structure-ref __obj157654 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#union-type-info::t
                           __obj157654
                           'members))))))))
    (define gerbil/core/contract~TypeInfo#union-type-info:::type::specialize
      (lambda (__klass145404 __method-table145405)
        (if (subclass?
             __klass145404
             gerbil/core/contract~TypeInfo#union-type-info::t)
            (let ((__members145406
                   (let ((__slot145407
                          (class-slot-offset __klass145404 'members)))
                     (if __slot145407
                         __slot145407
                         (error '"Unknown slot" 'members)))))
              (lambda (_%self58674%_)
                (let ((_%$e58676%_
                       (gerbil/core/contract~TypeInfo#nullable-base-type
                        _%self58674%_)))
                  (if _%$e58676%_
                      (cons 'nullable (cons _%$e58676%_ '()))
                      (cons 'union
                            (##unchecked-structure-ref
                             _%self58674%_
                             __members145406
                             '#f
                             '#f))))))
            gerbil/core/contract~TypeInfo#union-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#union-type-info:::type
     gerbil/core/contract~TypeInfo#union-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#union-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#union-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#union-type-info:::repr
      (lambda (_%self58548%_)
        (cons '%#call
              (cons (cons '%#ref
                          (cons gerbil/core/contract~TypeInfo#_g157889_ '()))
                    (cons (cons '%#call
                                (cons (cons '%#ref
                                            (cons gerbil/core/contract~TypeInfo#_g157890_
                                                  '()))
                                      (map (lambda (_%type58550%_)
                                             (call-method
                                              _%type58550%_
                                              ':repr))
                                           (let ((__obj157655 _%self58548%_))
                                             (if (##structure-direct-instance-of?
                                                  __obj157655
                                                  'gerbil/core/contract~TypeInfo#union-type-info::t)
                                                 (##unchecked-structure-ref
                                                  __obj157655
                                                  '1
                                                  '#f
                                                  '#f)
                                                 (class-slot-ref
                                                  gerbil/core/contract~TypeInfo#union-type-info::t
                                                  __obj157655
                                                  'members))))))
                          '())))))
    (define gerbil/core/contract~TypeInfo#union-type-info:::repr::specialize
      (lambda (__klass145408 __method-table145409)
        (if (subclass?
             __klass145408
             gerbil/core/contract~TypeInfo#union-type-info::t)
            (let ((__members145410
                   (let ((__slot145411
                          (class-slot-offset __klass145408 'members)))
                     (if __slot145411
                         __slot145411
                         (error '"Unknown slot" 'members)))))
              (lambda (_%self58548%_)
                (cons '%#call
                      (cons (cons '%#ref
                                  (cons gerbil/core/contract~TypeInfo#_g157889_
                                        '()))
                            (cons (cons '%#call
                                        (cons (cons '%#ref
                                                    (cons gerbil/core/contract~TypeInfo#_g157890_
                                                          '()))
                                              (map (lambda (_%type58550%_)
                                                     (call-method
                                                      _%type58550%_
                                                      ':repr))
                                                   (##unchecked-structure-ref
                                                    _%self58548%_
                                                    __members145410
                                                    '#f
                                                    '#f))))
                                  '())))))
            gerbil/core/contract~TypeInfo#union-type-info:::repr)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#union-type-info:::repr
     gerbil/core/contract~TypeInfo#union-type-info:::repr::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#union-type-info::t
     ':repr
     gerbil/core/contract~TypeInfo#union-type-info:::repr
     '#f)
    (define gerbil/core/contract~TypeInfo#union-type-info:::type-initializer
      (lambda (_%self58424%_) (call-method _%self58424%_ ':repr)))
    (define gerbil/core/contract~TypeInfo#union-type-info:::type-initializer::specialize
      (lambda (__klass145412 __method-table145413)
        (let ((__:repr145414
               (make-promise
                (lambda ()
                  (let ((__method145415
                         (symbolic-table-ref __method-table145413 ':repr '#f)))
                    (if __method145415
                        __method145415
                        (error '"Missing method" ':repr)))))))
          (lambda (_%self58424%_) ((force __:repr145414) _%self58424%_)))))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#union-type-info:::type-initializer
     gerbil/core/contract~TypeInfo#union-type-info:::type-initializer::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#union-type-info::t
     ':type-initializer
     gerbil/core/contract~TypeInfo#union-type-info:::type-initializer
     '#f)
    (define gerbil/core/contract~TypeInfo#runtime-type-info:::runtime-type
      (lambda (_%self58300%_)
        (let ((__obj157656 _%self58300%_))
          (if (##structure-direct-instance-of?
               __obj157656
               'gerbil/core#runtime-type-info::t)
              (##unchecked-structure-ref __obj157656 '4 '#f '#f)
              (class-slot-ref
               gerbil/core/mop~MOP-2#runtime-type-info::t
               __obj157656
               'type-identifier)))))
    (define gerbil/core/contract~TypeInfo#runtime-type-info:::runtime-type::specialize
      (lambda (__klass145416 __method-table145417)
        (if (subclass?
             __klass145416
             gerbil/core/mop~MOP-2#runtime-type-info::t)
            (let ((__type-identifier145418
                   (let ((__slot145419
                          (class-slot-offset __klass145416 'type-identifier)))
                     (if __slot145419
                         __slot145419
                         (error '"Unknown slot" 'type-identifier)))))
              (lambda (_%self58300%_)
                (##unchecked-structure-ref
                 _%self58300%_
                 __type-identifier145418
                 '#f
                 '#f)))
            gerbil/core/contract~TypeInfo#runtime-type-info:::runtime-type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#runtime-type-info:::runtime-type
     gerbil/core/contract~TypeInfo#runtime-type-info:::runtime-type::specialize)
    (bind-method!
     gerbil/core/mop~MOP-2#runtime-type-info::t
     ':runtime-type
     gerbil/core/contract~TypeInfo#runtime-type-info:::runtime-type
     '#f)
    (define gerbil/core/contract~TypeInfo#procedure-type-info:::runtime-type
      (lambda (_%self58176%_) (gx#datum->syntax '#f ':procedure)))
    (bind-method!
     gerbil/core/contract~TypeInfo#procedure-type-info::t
     ':runtime-type
     gerbil/core/contract~TypeInfo#procedure-type-info:::runtime-type
     '#f)
    (define gerbil/core/contract~TypeInfo#local-signature-syntax?
      (lambda (_%e58043%_)
        (letrec* ((_%anchor58045%_
                   (gx#core-quote-syntax
                    'signature
                    '#f
                    (gx#current-expander-context)
                    '())))
          (let _%recur58047%_ ((_%e58049%_ _%e58043%_))
            (if (gx#identifier? _%e58049%_)
                (gx#bound-identifier=?
                 (gx#core-quote-syntax _%e58049%_)
                 (gx#datum->syntax _%anchor58045%_ (gx#stx-e _%e58049%_)))
                (if (gx#stx-pair? _%e58049%_)
                    (gx#stx-andmap _%recur58047%_ _%e58049%_)
                    '#t))))))
    (define gerbil/core/contract~TypeInfo#local-signature-syntax
      (lambda (_%datum58041%_)
        (gx#datum->syntax
         (gx#core-quote-syntax
          'signature
          '#f
          (gx#current-expander-context)
          '())
         _%datum58041%_)))
    (define gerbil/core/contract~TypeInfo#capture-signature-syntax
      (lambda (_%e58036%_)
        (if (gx#identifier? _%e58036%_)
            (gx#core-quote-syntax _%e58036%_)
            (if (gx#stx-pair? _%e58036%_)
                (gx#stx-map
                 gerbil/core/contract~TypeInfo#capture-signature-syntax
                 _%e58036%_)
                _%e58036%_))))
    (define gerbil/core/contract~TypeInfo#source-fn-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'source-fn-type-info
       (list gerbil/core/contract~TypeInfo#fn-type-info::t)
       '(publish)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#source-fn-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#source-fn-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-source-fn-type-info
      (lambda _%$args58033%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#source-fn-type-info::t
               _%$args58033%_)))
    (define gerbil/core/contract~TypeInfo#source-fn-type-info-publish
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'publish))
    (define gerbil/core/contract~TypeInfo#source-fn-type-info-arms
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#source-fn-type-info-publish-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'publish))
    (define gerbil/core/contract~TypeInfo#source-fn-type-info-arms-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&source-fn-type-info-publish
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'publish))
    (define gerbil/core/contract~TypeInfo#&source-fn-type-info-arms
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&source-fn-type-info-publish-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'publish))
    (define gerbil/core/contract~TypeInfo#&source-fn-type-info-arms-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#publish-binding-type
      (lambda (_%type58008%_ _%lift58009%_)
        (if _%lift58009%_
            (if (##structure-instance-of?
                 _%type58008%_
                 'gerbil/core/contract~TypeInfo#type-application-info::t)
                (##structure
                 gerbil/core/contract~TypeInfo#type-application-info::t
                 (##unchecked-structure-ref _%type58008%_ '1 '#f '#f)
                 (##unchecked-structure-ref _%type58008%_ '2 '#f '#f)
                 (##unchecked-structure-ref _%type58008%_ '3 '#f '#f)
                 (map (lambda (_%$%g5801258014%_)
                        (gerbil/core/contract~TypeInfo#publish-binding-type
                         _%$%g5801258014%_
                         _%lift58009%_))
                      (##unchecked-structure-ref _%type58008%_ '4 '#f '#f)))
                (if (let ()
                      (declare (not safe))
                      (class-instance?
                       gerbil/core/contract~TypeInfo#quantified-type-info::t
                       _%type58008%_))
                    (let ((_%bindings58018%_
                           (let ((__obj157661 _%type58008%_))
                             (if (##structure-direct-instance-of?
                                  __obj157661
                                  'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                                 (##unchecked-structure-ref
                                  __obj157661
                                  '1
                                  '#f
                                  '#f)
                                 (unchecked-slot-ref __obj157661 'bindings)))))
                      (call-with-parameters
                       (lambda ()
                         (let ((__obj157663
                                (##structure
                                 gerbil/core/contract~TypeInfo#quantified-type-info::t
                                 '#f
                                 '#f)))
                           (##unchecked-structure-set!
                            __obj157663
                            _%bindings58018%_
                            '1
                            '#f
                            '#f)
                           (##unchecked-structure-set!
                            __obj157663
                            (gerbil/core/contract~TypeInfo#publish-binding-type
                             (let ((__obj157662 _%type58008%_))
                               (if (##structure-direct-instance-of?
                                    __obj157662
                                    'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                                   (##unchecked-structure-ref
                                    __obj157662
                                    '2
                                    '#f
                                    '#f)
                                   (unchecked-slot-ref
                                    __obj157662
                                    'signature)))
                             _%lift58009%_)
                            '2
                            '#f
                            '#f)
                           __obj157663))
                       gerbil/core/contract~TypeInfo#current-type-bindings
                       (append _%bindings58018%_
                               (let ()
                                 (declare (not safe))
                                 (gerbil/core/contract~TypeInfo#current-type-bindings)))))
                    (if (let ()
                          (declare (not safe))
                          (class-instance?
                           gerbil/core/contract~TypeInfo#values-type-info::t
                           _%type58008%_))
                        (gerbil/core/contract~TypeInfo#values-of
                         (map (lambda (_%$%g5802158023%_)
                                (gerbil/core/contract~TypeInfo#publish-binding-type
                                 _%$%g5802158023%_
                                 _%lift58009%_))
                              (let ((__obj157660 _%type58008%_))
                                (if (##structure-direct-instance-of?
                                     __obj157660
                                     'gerbil/core/contract~TypeInfo#values-type-info::t)
                                    (##unchecked-structure-ref
                                     __obj157660
                                     '1
                                     '#f
                                     '#f)
                                    (unchecked-slot-ref
                                     __obj157660
                                     'components)))))
                        (if (let ()
                              (declare (not safe))
                              (class-instance?
                               gerbil/core/contract~TypeInfo#source-fn-type-info::t
                               _%type58008%_))
                            ((let ((__obj157659 _%type58008%_))
                               (if (##structure-direct-instance-of?
                                    __obj157659
                                    'gerbil/core/contract~TypeInfo#source-fn-type-info::t)
                                   (##unchecked-structure-ref
                                    __obj157659
                                    '2
                                    '#f
                                    '#f)
                                   (unchecked-slot-ref __obj157659 'publish)))
                             _%lift58009%_)
                            (if (let ()
                                  (declare (not safe))
                                  (class-instance?
                                   gerbil/core/contract~TypeInfo#union-type-info::t
                                   _%type58008%_))
                                (gerbil/core/contract~TypeInfo#union-of
                                 (map (lambda (_%$%g5802758029%_)
                                        (gerbil/core/contract~TypeInfo#publish-binding-type
                                         _%$%g5802758029%_
                                         _%lift58009%_))
                                      (let ((__obj157658 _%type58008%_))
                                        (if (##structure-direct-instance-of?
                                             __obj157658
                                             'gerbil/core/contract~TypeInfo#union-type-info::t)
                                            (##unchecked-structure-ref
                                             __obj157658
                                             '1
                                             '#f
                                             '#f)
                                            (unchecked-slot-ref
                                             __obj157658
                                             'members)))))
                                _%type58008%_)))))
            _%type58008%_)))
    (define gerbil/core/contract~TypeInfo#declared-procedure-arm__%
      (lambda (_%formals57955%_
               _%result57956%_
               _%predicate-sigil57957%_
               _%lift57958%_
               _%capture?57959%_)
        (letrec ((_%capture57961%_
                  (lambda (_%e57990%_)
                    (if _%capture?57959%_
                        (gerbil/core/contract~TypeInfo#capture-signature-syntax
                         _%e57990%_)
                        _%e57990%_))))
          (let _%loop57963%_ ((_%rest57965%_ _%formals57955%_)
                              (_%prefix57966%_ '())
                              (_%out57967%_ '()))
            (if (null? _%rest57965%_)
                (##structure
                 gerbil/core/contract~TypeInfo#procedure-arm-info::t
                 (reverse! _%out57967%_)
                 _%result57956%_)
                (let* ((_%formal57969%_ (car _%rest57965%_))
                       (_%name57971%_
                        (##structure-ref
                         _%formal57969%_
                         '1
                         gerbil/core/contract~TypeInfo#procedure-formal-info::t
                         '#f))
                       (_%contract57973%_
                        (##structure-ref
                         _%formal57969%_
                         '4
                         gerbil/core/contract~TypeInfo#procedure-formal-info::t
                         '#f))
                       (_%helper57975%_
                        (if _%lift57958%_
                            (if (gx#stx-pair? _%contract57973%_)
                                (if (gx#free-identifier=?
                                     (gx#stx-car _%contract57973%_)
                                     _%predicate-sigil57957%_)
                                    (_%lift57958%_
                                     _%name57971%_
                                     (reverse _%prefix57966%_)
                                     (gx#stx-list-ref _%contract57973%_ '1))
                                    '#f)
                                '#f)
                            '#f))
                       (_%decl57980%_
                        (if _%helper57975%_
                            (##structure
                             gerbil/core/contract~TypeInfo#predicate-formal-info::t
                             (let ()
                               (declare (not safe))
                               (_%capture57961%_ _%name57971%_))
                             (##structure-ref
                              _%formal57969%_
                              '2
                              gerbil/core/contract~TypeInfo#procedure-formal-info::t
                              '#f)
                             (##structure-ref
                              _%formal57969%_
                              '3
                              gerbil/core/contract~TypeInfo#procedure-formal-info::t
                              '#f)
                             (let ()
                               (declare (not safe))
                               (_%capture57961%_ _%contract57973%_))
                             _%helper57975%_)
                            (if _%capture?57959%_
                                (##structure
                                 gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                 (if _%name57971%_
                                     (let ()
                                       (declare (not safe))
                                       (_%capture57961%_ _%name57971%_))
                                     '#f)
                                 (##structure-ref
                                  _%formal57969%_
                                  '2
                                  gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                  '#f)
                                 (##structure-ref
                                  _%formal57969%_
                                  '3
                                  gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                  '#f)
                                 (let ()
                                   (declare (not safe))
                                   (_%capture57961%_ _%contract57973%_)))
                                _%formal57969%_)))
                       (_%prior57988%_
                        (if _%lift57958%_
                            (let ((_%id57986%_
                                   (let ((_%$e57983%_ _%name57971%_))
                                     (if _%$e57983%_
                                         _%$e57983%_
                                         (gx#genident 'arg)))))
                              (cons (if (gx#stx-null? _%contract57973%_)
                                        _%id57986%_
                                        (cons _%id57986%_ _%contract57973%_))
                                    _%prefix57966%_))
                            '#f)))
                  (let ((__tmp157892 (cdr _%rest57965%_))
                        (__tmp157891 (cons _%decl57980%_ _%out57967%_)))
                    (declare (not safe))
                    (_%loop57963%_
                     __tmp157892
                     _%prior57988%_
                     __tmp157891))))))))
    (define gerbil/core/contract~TypeInfo#declared-procedure-arm__0
      (lambda (_%formals57995%_
               _%result57996%_
               _%predicate-sigil57997%_
               _%lift57998%_)
        (let ((_%capture?58000%_ '#f))
          (gerbil/core/contract~TypeInfo#declared-procedure-arm__%
           _%formals57995%_
           _%result57996%_
           _%predicate-sigil57997%_
           _%lift57998%_
           _%capture?58000%_))))
    (define gerbil/core/contract~TypeInfo#declared-procedure-arm
      (lambda (_g157893_
               _g157894_
               _g157895_
               _g157896_
               #!optional
               (_g157897_ '#!missing-argument))
        (cond ((##eq? _g157897_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#declared-procedure-arm__0
                _g157893_
                _g157894_
                _g157895_
                _g157896_))
              (else
               (gerbil/core/contract~TypeInfo#declared-procedure-arm__%
                _g157893_
                _g157894_
                _g157895_
                _g157896_
                _g157897_)))))
    (define gerbil/core/contract~TypeInfo#signature-syntax-repr__%
      (lambda (_%stx57926%_ _%compact?57927%_)
        (let _%recur57929%_ ((_%e57931%_ _%stx57926%_))
          (if (gx#identifier? _%e57931%_)
              (let* ((_%id57934%_ (gx#core-quote-syntax _%e57931%_))
                     (_%ref57936%_
                      (cons '%#quote-syntax (cons _%id57934%_ '()))))
                (if (and (interned-symbol? (gx#stx-e _%id57934%_))
                         (pair? (gx#core-identifier-key _%id57934%_))
                         (not (gx#syntax-binding?
                               (gx#resolve-identifier _%id57934%_))))
                    (cons '%#call
                          (cons (cons '%#ref
                                      (cons gerbil/core/contract~TypeInfo#_g157898_
                                            '()))
                                (cons _%ref57936%_
                                      (cons (cons '%#quote
                                                  (cons (gx#stx-e _%id57934%_)
                                                        '()))
                                            '()))))
                    _%ref57936%_))
              (if (gx#stx-pair? _%e57931%_)
                  (if (and _%compact?57927%_
                           (gerbil/core/contract~TypeInfo#local-signature-syntax?
                            _%e57931%_))
                      (cons '%#call
                            (cons (cons '%#ref
                                        (cons gerbil/core/contract~TypeInfo#_g157899_
                                              '()))
                                  (cons (cons '%#quote
                                              (cons (gx#syntax->datum
                                                     _%e57931%_)
                                                    '()))
                                        '())))
                      (if (gx#stx-list? _%e57931%_)
                          (cons '%#call
                                (cons (cons '%#ref
                                            (cons gerbil/core/contract~TypeInfo#_g157900_
                                                  '()))
                                      (gx#stx-map _%recur57929%_ _%e57931%_)))
                          (cons '%#call
                                (cons (cons '%#ref
                                            (cons gerbil/core/contract~TypeInfo#_g157901_
                                                  '()))
                                      (cons (let ((__tmp157902
                                                   (gx#stx-car _%e57931%_)))
                                              (declare (not safe))
                                              (_%recur57929%_ __tmp157902))
                                            (cons (let ((__tmp157903
                                                         (gx#stx-cdr
                                                          _%e57931%_)))
                                                    (declare (not safe))
                                                    (_%recur57929%_
                                                     __tmp157903))
                                                  '()))))))
                  (cons '%#quote (cons (gx#syntax->datum _%e57931%_) '())))))))
    (define gerbil/core/contract~TypeInfo#signature-syntax-repr__0
      (lambda (_%stx57947%_)
        (let ((_%compact?57949%_ '#t))
          (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
           _%stx57947%_
           _%compact?57949%_))))
    (define gerbil/core/contract~TypeInfo#signature-syntax-repr
      (lambda (_g157904_ #!optional (_g157905_ '#!missing-argument))
        (cond ((##eq? _g157905_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#signature-syntax-repr__0
                _g157904_))
              (else
               (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                _g157904_
                _g157905_)))))
    (define gerbil/core/contract~TypeInfo#signature-arms-syntax__%
      (lambda (_%sig57897%_ _%helpers?57898%_)
        (letrec ((_%formal-e57900%_
                  (lambda (_%formal57905%_)
                    (let* ((_%fields57907%_
                            (cons (##structure-ref
                                   _%formal57905%_
                                   '1
                                   gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                   '#f)
                                  (cons (##structure-ref
                                         _%formal57905%_
                                         '2
                                         gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                         '#f)
                                        (cons (##structure-ref
                                               _%formal57905%_
                                               '3
                                               gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                               '#f)
                                              (cons (##structure-ref
                                                     _%formal57905%_
                                                     '4
                                                     gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                                     '#f)
                                                    '())))))
                           (_%$e57909%_
                            (if _%helpers?57898%_
                                (gerbil/core/contract~TypeInfo#procedure-formal-helper
                                 _%formal57905%_)
                                '#f)))
                      (if _%$e57909%_
                          (append _%fields57907%_ (cons _%$e57909%_ '()))
                          _%fields57907%_))))
                 (_%arm-e57901%_
                  (lambda (_%arm57903%_)
                    (cons (map _%formal-e57900%_
                               (##structure-ref
                                _%arm57903%_
                                '1
                                gerbil/core/contract~TypeInfo#procedure-arm-info::t
                                '#f))
                          (cons (##structure-ref
                                 _%arm57903%_
                                 '2
                                 gerbil/core/contract~TypeInfo#procedure-arm-info::t
                                 '#f)
                                '())))))
          (map _%arm-e57901%_
               (let ((__obj157664 _%sig57897%_))
                 (if (##structure-direct-instance-of?
                      __obj157664
                      'gerbil/core/contract~TypeInfo#lambda-type-info::t)
                     (##unchecked-structure-ref __obj157664 '1 '#f '#f)
                     (class-slot-ref
                      gerbil/core/contract~TypeInfo#lambda-type-info::t
                      __obj157664
                      'arms)))))))
    (define gerbil/core/contract~TypeInfo#signature-arms-syntax__0
      (lambda (_%sig57918%_)
        (let ((_%helpers?57920%_ '#t))
          (gerbil/core/contract~TypeInfo#signature-arms-syntax__%
           _%sig57918%_
           _%helpers?57920%_))))
    (define gerbil/core/contract~TypeInfo#signature-arms-syntax
      (lambda (_g157906_ #!optional (_g157907_ '#!missing-argument))
        (cond ((##eq? _g157907_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#signature-arms-syntax__0
                _g157906_))
              (else
               (gerbil/core/contract~TypeInfo#signature-arms-syntax__%
                _g157906_
                _g157907_)))))
    (define gerbil/core/contract~TypeInfo#restore-procedure-arms
      (lambda (_%arms57659%_)
        (letrec ((_%restore-formal57661%_
                  (lambda (_%formal57719%_)
                    (let* ((_%__stx145613145614%_ _%formal57719%_)
                           (_%$%g5772257764%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx145613145614%_))))
                      (let ((_%__kont145615145616%_
                             (lambda (_%$%g5772457868%_
                                      _%$%g5772557869%_
                                      _%$%g5772657870%_
                                      _%$%g5772757871%_
                                      _%$%g5772857872%_)
                               (##structure
                                gerbil/core/contract~TypeInfo#predicate-formal-info::t
                                _%$%g5772857872%_
                                (gx#stx-e _%$%g5772757871%_)
                                (gx#stx-e _%$%g5772657870%_)
                                _%$%g5772557869%_
                                _%$%g5772457868%_)))
                            (_%__kont145617145618%_
                             (lambda (_%$%g5774457801%_
                                      _%$%g5774557802%_
                                      _%$%g5774657803%_
                                      _%$%g5774757804%_)
                               (##structure
                                gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                (if (gx#identifier? _%$%g5774757804%_)
                                    _%$%g5774757804%_
                                    '#f)
                                (gx#stx-e _%$%g5774657803%_)
                                (gx#stx-e _%$%g5774557802%_)
                                _%$%g5774457801%_))))
                        (let ((_%__match145674145675%_
                               (lambda (_%$%e5774857769%_
                                        _%$%hd5774957772%_
                                        _%$%tl5775057774%_
                                        _%$%e5775157777%_
                                        _%$%hd5775257780%_
                                        _%$%tl5775357782%_
                                        _%$%e5775457785%_
                                        _%$%hd5775557788%_
                                        _%$%tl5775657790%_
                                        _%$%e5775757793%_
                                        _%$%hd5775857796%_
                                        _%$%tl5775957798%_)
                                 (if (gx#stx-null? _%$%tl5775957798%_)
                                     (_%__kont145617145618%_
                                      _%$%hd5775857796%_
                                      _%$%hd5775557788%_
                                      _%$%hd5775257780%_
                                      _%$%hd5774957772%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g5772257764%_))))))
                          (if (gx#stx-pair? _%__stx145613145614%_)
                              (let ((_%$%e5772957828%_
                                     (gx#syntax-e _%__stx145613145614%_)))
                                (let ((_%$%tl5773157833%_
                                       (##cdr _%$%e5772957828%_))
                                      (_%$%hd5773057831%_
                                       (##car _%$%e5772957828%_)))
                                  (if (gx#stx-pair? _%$%tl5773157833%_)
                                      (let ((_%$%e5773257836%_
                                             (gx#syntax-e _%$%tl5773157833%_)))
                                        (let ((_%$%tl5773457841%_
                                               (##cdr _%$%e5773257836%_))
                                              (_%$%hd5773357839%_
                                               (##car _%$%e5773257836%_)))
                                          (if (gx#stx-pair? _%$%tl5773457841%_)
                                              (let ((_%$%e5773557844%_
                                                     (gx#syntax-e
                                                      _%$%tl5773457841%_)))
                                                (let ((_%$%tl5773757849%_
                                                       (##cdr _%$%e5773557844%_))
                                                      (_%$%hd5773657847%_
                                                       (##car _%$%e5773557844%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl5773757849%_)
                                                      (let ((_%$%e5773857852%_
                                                             (gx#syntax-e
                                                              _%$%tl5773757849%_)))
                                                        (let ((_%$%tl5774057857%_
                                                               (##cdr _%$%e5773857852%_))
                                                              (_%$%hd5773957855%_
                                                               (##car _%$%e5773857852%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl5774057857%_)
                                                              (let ((_%$%e5774157860%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl5774057857%_)))
                        (let ((_%$%tl5774357865%_ (##cdr _%$%e5774157860%_))
                              (_%$%hd5774257863%_ (##car _%$%e5774157860%_)))
                          (if (gx#stx-null? _%$%tl5774357865%_)
                              (_%__kont145615145616%_
                               _%$%hd5774257863%_
                               _%$%hd5773957855%_
                               _%$%hd5773657847%_
                               _%$%hd5773357839%_
                               _%$%hd5773057831%_)
                              (let ()
                                (declare (not safe))
                                (_%$%g5772257764%_)))))
                      (_%__match145674145675%_
                       _%$%e5772957828%_
                       _%$%hd5773057831%_
                       _%$%tl5773157833%_
                       _%$%e5773257836%_
                       _%$%hd5773357839%_
                       _%$%tl5773457841%_
                       _%$%e5773557844%_
                       _%$%hd5773657847%_
                       _%$%tl5773757849%_
                       _%$%e5773857852%_
                       _%$%hd5773957855%_
                       _%$%tl5774057857%_))))
              (let () (declare (not safe)) (_%$%g5772257764%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g5772257764%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5772257764%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5772257764%_)))))))))
          (gx#stx-map
           (lambda (_%arm57663%_)
             (let* ((_%$%g5766557679%_
                     (lambda (_%$%g5766657676%_)
                       (gx#raise-syntax-error
                        '#f
                        '"Bad syntax; invalid match target"
                        _%$%g5766657676%_)))
                    (_%$%g5766457716%_
                     (lambda (_%$%g5766657682%_)
                       (if (gx#stx-pair? _%$%g5766657682%_)
                           (let ((_%$%e5766957684%_
                                  (gx#syntax-e _%$%g5766657682%_)))
                             (let ((_%$%hd5767057687%_
                                    (##car _%$%e5766957684%_))
                                   (_%$%tl5767157689%_
                                    (##cdr _%$%e5766957684%_)))
                               (if (gx#stx-pair? _%$%tl5767157689%_)
                                   (let ((_%$%e5767257692%_
                                          (gx#syntax-e _%$%tl5767157689%_)))
                                     (let ((_%$%hd5767357695%_
                                            (##car _%$%e5767257692%_))
                                           (_%$%tl5767457697%_
                                            (##cdr _%$%e5767257692%_)))
                                       (if (gx#stx-null? _%$%tl5767457697%_)
                                           (##structure
                                            gerbil/core/contract~TypeInfo#procedure-arm-info::t
                                            (gx#stx-map
                                             _%restore-formal57661%_
                                             _%$%hd5767057687%_)
                                            (if (gx#stx-e _%$%hd5767357695%_)
                                                _%$%hd5767357695%_
                                                '#f))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g5766557679%_
                                              _%$%g5766657682%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g5766557679%_ _%$%g5766657682%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g5766557679%_ _%$%g5766657682%_))))))
               (declare (not safe))
               (_%$%g5766457716%_ _%arm57663%_)))
           _%arms57659%_))))
    (define gerbil/core/contract~TypeInfo#restore-signature__%
      (lambda (_%arms57593%_
               _%local?57594%_
               _%kind57595%_
               _%meta57596%_
               _%method57597%_
               _%checked?57598%_
               _%extension?57599%_)
        (let* ((_%arms57601%_
                (gerbil/core/contract~TypeInfo#restore-procedure-arms
                 (if _%local?57594%_
                     (gerbil/core/contract~TypeInfo#local-signature-syntax
                      _%arms57593%_)
                     _%arms57593%_)))
               (_%$e57603%_ _%kind57595%_))
          (if (eq? 'Fn _%$e57603%_)
              (let ((__obj157667
                     (##structure
                      gerbil/core/contract~TypeInfo#fn-type-info::t
                      '#f)))
                (##unchecked-structure-set!
                 __obj157667
                 _%arms57601%_
                 '1
                 '#f
                 '#f)
                __obj157667)
              (if (eq? 'interface-method _%$e57603%_)
                  (let ((__obj157666
                         (##structure
                          gerbil/core/contract~TypeInfo#interface-method-type-info::t
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f)))
                    (##unchecked-structure-set!
                     __obj157666
                     _%arms57601%_
                     '1
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     __obj157666
                     _%meta57596%_
                     '2
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     __obj157666
                     _%method57597%_
                     '3
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     __obj157666
                     _%checked?57598%_
                     '4
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     __obj157666
                     _%extension?57599%_
                     '5
                     '#f
                     '#f)
                    __obj157666)
                  (let ((__obj157665
                         (##structure
                          gerbil/core/contract~TypeInfo#lambda-type-info::t
                          '#f)))
                    (##unchecked-structure-set!
                     __obj157665
                     _%arms57601%_
                     '1
                     '#f
                     '#f)
                    __obj157665))))))
    (define gerbil/core/contract~TypeInfo#restore-signature__0
      (lambda (_%arms57609%_ _%local?57610%_ _%kind57611%_)
        (let* ((_%meta57613%_ '#f)
               (_%method57615%_ '#f)
               (_%checked?57617%_ '#f)
               (_%extension?57619%_ '#f))
          (gerbil/core/contract~TypeInfo#restore-signature__%
           _%arms57609%_
           _%local?57610%_
           _%kind57611%_
           _%meta57613%_
           _%method57615%_
           _%checked?57617%_
           _%extension?57619%_))))
    (define gerbil/core/contract~TypeInfo#restore-signature__1
      (lambda (_%arms57621%_ _%local?57622%_ _%kind57623%_ _%meta57624%_)
        (let* ((_%method57626%_ '#f)
               (_%checked?57628%_ '#f)
               (_%extension?57630%_ '#f))
          (gerbil/core/contract~TypeInfo#restore-signature__%
           _%arms57621%_
           _%local?57622%_
           _%kind57623%_
           _%meta57624%_
           _%method57626%_
           _%checked?57628%_
           _%extension?57630%_))))
    (define gerbil/core/contract~TypeInfo#restore-signature__2
      (lambda (_%arms57632%_
               _%local?57633%_
               _%kind57634%_
               _%meta57635%_
               _%method57636%_)
        (let* ((_%checked?57638%_ '#f) (_%extension?57640%_ '#f))
          (gerbil/core/contract~TypeInfo#restore-signature__%
           _%arms57632%_
           _%local?57633%_
           _%kind57634%_
           _%meta57635%_
           _%method57636%_
           _%checked?57638%_
           _%extension?57640%_))))
    (define gerbil/core/contract~TypeInfo#restore-signature__3
      (lambda (_%arms57642%_
               _%local?57643%_
               _%kind57644%_
               _%meta57645%_
               _%method57646%_
               _%checked?57647%_)
        (let ((_%extension?57649%_ '#f))
          (gerbil/core/contract~TypeInfo#restore-signature__%
           _%arms57642%_
           _%local?57643%_
           _%kind57644%_
           _%meta57645%_
           _%method57646%_
           _%checked?57647%_
           _%extension?57649%_))))
    (define gerbil/core/contract~TypeInfo#restore-signature
      (lambda (_g157908_
               _g157909_
               _g157910_
               #!optional
               (_g157911_ '#!missing-argument)
               (_g157912_ '#!missing-argument)
               (_g157913_ '#!missing-argument)
               (_g157914_ '#!missing-argument))
        (cond ((##eq? _g157911_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#restore-signature__0
                _g157908_
                _g157909_
                _g157910_))
              ((##eq? _g157912_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#restore-signature__1
                _g157908_
                _g157909_
                _g157910_
                _g157911_))
              ((##eq? _g157913_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#restore-signature__2
                _g157908_
                _g157909_
                _g157910_
                _g157911_
                _g157912_))
              ((##eq? _g157914_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#restore-signature__3
                _g157908_
                _g157909_
                _g157910_
                _g157911_
                _g157912_
                _g157913_))
              (else
               (gerbil/core/contract~TypeInfo#restore-signature__%
                _g157908_
                _g157909_
                _g157910_
                _g157911_
                _g157912_
                _g157913_
                _g157914_)))))
    (define gerbil/core/contract~TypeInfo#lambda-type-info:::repr__%
      (lambda (_%sig57569%_ _%compact?57570%_)
        (let* ((_%arms57572%_
                (gerbil/core/contract~TypeInfo#signature-arms-syntax__0
                 _%sig57569%_))
               (_%local?57574%_
                (if _%compact?57570%_
                    (gerbil/core/contract~TypeInfo#local-signature-syntax?
                     _%arms57572%_)
                    '#f))
               (_%kind57579%_
                (if (let ()
                      (declare (not safe))
                      (class-instance?
                       gerbil/core/contract~TypeInfo#interface-method-type-info::t
                       _%sig57569%_))
                    'interface-method
                    (if (let ()
                          (declare (not safe))
                          (class-instance?
                           gerbil/core/contract~TypeInfo#fn-type-info::t
                           _%sig57569%_))
                        'Fn
                        'lambda))))
          (cons '%#call
                (cons (cons '%#ref
                            (cons gerbil/core/contract~TypeInfo#_g157915_ '()))
                      (cons (if _%local?57574%_
                                (cons '%#quote
                                      (cons (gx#syntax->datum _%arms57572%_)
                                            '()))
                                (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                                 _%arms57572%_
                                 _%compact?57570%_))
                            (cons (cons '%#quote (cons _%local?57574%_ '()))
                                  (cons (cons '%#quote
                                              (cons _%kind57579%_ '()))
                                        (if (eq? _%kind57579%_
                                                 'interface-method)
                                            (cons (call-method
                                                   (let ((__obj157668
                                                          _%sig57569%_))
                                                     (if (##structure-direct-instance-of?
                                                          __obj157668
                                                          'gerbil/core/contract~TypeInfo#interface-method-type-info::t)
                                                         (##unchecked-structure-ref
                                                          __obj157668
                                                          '2
                                                          '#f
                                                          '#f)
                                                         (class-slot-ref
                                                          gerbil/core/contract~TypeInfo#interface-method-type-info::t
                                                          __obj157668
                                                          'meta)))
                                                   ':repr)
                                                  (cons (cons '%#quote
                                                              (cons (let ((__obj157669
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%sig57569%_))
                              (if (##structure-direct-instance-of?
                                   __obj157669
                                   'gerbil/core/contract~TypeInfo#interface-method-type-info::t)
                                  (##unchecked-structure-ref
                                   __obj157669
                                   '3
                                   '#f
                                   '#f)
                                  (class-slot-ref
                                   gerbil/core/contract~TypeInfo#interface-method-type-info::t
                                   __obj157669
                                   'method)))
                            '()))
                (cons (cons '%#quote
                            (cons (let ((__obj157670 _%sig57569%_))
                                    (if (##structure-direct-instance-of?
                                         __obj157670
                                         'gerbil/core/contract~TypeInfo#interface-method-type-info::t)
                                        (##unchecked-structure-ref
                                         __obj157670
                                         '4
                                         '#f
                                         '#f)
                                        (class-slot-ref
                                         gerbil/core/contract~TypeInfo#interface-method-type-info::t
                                         __obj157670
                                         'checked?)))
                                  '()))
                      (cons (cons '%#quote
                                  (cons (let ((__obj157671 _%sig57569%_))
                                          (if (##structure-direct-instance-of?
                                               __obj157671
                                               'gerbil/core/contract~TypeInfo#interface-method-type-info::t)
                                              (##unchecked-structure-ref
                                               __obj157671
                                               '5
                                               '#f
                                               '#f)
                                              (class-slot-ref
                                               gerbil/core/contract~TypeInfo#interface-method-type-info::t
                                               __obj157671
                                               'extension?)))
                                        '()))
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))))))))
    (define gerbil/core/contract~TypeInfo#lambda-type-info:::repr__0
      (lambda (_%sig57585%_)
        (let ((_%compact?57587%_ '#t))
          (gerbil/core/contract~TypeInfo#lambda-type-info:::repr__%
           _%sig57585%_
           _%compact?57587%_))))
    (define gerbil/core/contract~TypeInfo#lambda-type-info:::repr
      (lambda (_g157916_ #!optional (_g157917_ '#!missing-argument))
        (cond ((##eq? _g157917_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#lambda-type-info:::repr__0
                _g157916_))
              (else
               (gerbil/core/contract~TypeInfo#lambda-type-info:::repr__%
                _g157916_
                _g157917_)))))
    (define gerbil/core/contract~TypeInfo#lambda-type-info:::repr::specialize
      (lambda (__klass145420 __method-table145421)
        (if (subclass?
             __klass145420
             gerbil/core/contract~TypeInfo#interface-method-type-info::t)
            (let ((__method145422
                   (let ((__slot145426
                          (class-slot-offset __klass145420 'method)))
                     (if __slot145426
                         __slot145426
                         (error '"Unknown slot" 'method))))
                  (__meta145423
                   (let ((__slot145427
                          (class-slot-offset __klass145420 'meta)))
                     (if __slot145427
                         __slot145427
                         (error '"Unknown slot" 'meta))))
                  (__checked?145424
                   (let ((__slot145428
                          (class-slot-offset __klass145420 'checked?)))
                     (if __slot145428
                         __slot145428
                         (error '"Unknown slot" 'checked?))))
                  (__extension?145425
                   (let ((__slot145429
                          (class-slot-offset __klass145420 'extension?)))
                     (if __slot145429
                         __slot145429
                         (error '"Unknown slot" 'extension?)))))
              (let ((_%$%opt-lambda5756757582%_
                     (lambda (_%sig57569%_ _%compact?57570%_)
                       (let* ((_%arms57572%_
                               (gerbil/core/contract~TypeInfo#signature-arms-syntax__0
                                _%sig57569%_))
                              (_%local?57574%_
                               (if _%compact?57570%_
                                   (gerbil/core/contract~TypeInfo#local-signature-syntax?
                                    _%arms57572%_)
                                   '#f))
                              (_%kind57579%_
                               (if (let ()
                                     (declare (not safe))
                                     (class-instance?
                                      gerbil/core/contract~TypeInfo#interface-method-type-info::t
                                      _%sig57569%_))
                                   'interface-method
                                   (if (let ()
                                         (declare (not safe))
                                         (class-instance?
                                          gerbil/core/contract~TypeInfo#fn-type-info::t
                                          _%sig57569%_))
                                       'Fn
                                       'lambda))))
                         (cons '%#call
                               (cons (cons '%#ref
                                           (cons gerbil/core/contract~TypeInfo#_g157915_
                                                 '()))
                                     (cons (if _%local?57574%_
                                               (cons '%#quote
                                                     (cons (gx#syntax->datum
                                                            _%arms57572%_)
                                                           '()))
                                               (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                                                _%arms57572%_
                                                _%compact?57570%_))
                                           (cons (cons '%#quote
                                                       (cons _%local?57574%_
                                                             '()))
                                                 (cons (cons '%#quote
                                                             (cons _%kind57579%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               (if (eq? _%kind57579%_ 'interface-method)
                   (cons (call-method
                          (##unchecked-structure-ref
                           _%sig57569%_
                           __meta145423
                           '#f
                           '#f)
                          ':repr)
                         (cons (cons '%#quote
                                     (cons (##unchecked-structure-ref
                                            _%sig57569%_
                                            __method145422
                                            '#f
                                            '#f)
                                           '()))
                               (cons (cons '%#quote
                                           (cons (##unchecked-structure-ref
                                                  _%sig57569%_
                                                  __checked?145424
                                                  '#f
                                                  '#f)
                                                 '()))
                                     (cons (cons '%#quote
                                                 (cons (##unchecked-structure-ref
                                                        _%sig57569%_
                                                        __extension?145425
                                                        '#f
                                                        '#f)
                                                       '()))
                                           '()))))
                   '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                (lambda (_g157918_ #!optional (_g157919_ '#!missing-argument))
                  (cond ((##eq? _g157919_ '#!missing-argument)
                         ((lambda (_%sig57585%_)
                            (let ((_%compact?57587%_ '#t))
                              (declare (not safe))
                              (_%$%opt-lambda5756757582%_
                               _%sig57585%_
                               _%compact?57587%_)))
                          _g157918_))
                        (else
                         ((lambda (_%sig57589%_ _%compact?57590%_)
                            (let ()
                              (declare (not safe))
                              (_%$%opt-lambda5756757582%_
                               _%sig57589%_
                               _%compact?57590%_)))
                          _g157918_
                          _g157919_))))))
            gerbil/core/contract~TypeInfo#lambda-type-info:::repr)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#lambda-type-info:::repr
     gerbil/core/contract~TypeInfo#lambda-type-info:::repr::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#lambda-type-info::t
     ':repr
     gerbil/core/contract~TypeInfo#lambda-type-info:::repr
     '#f)
    (define gerbil/core/contract~TypeInfo#procedure-type-info:::type-initializer
      (lambda (_%self57444%_) (call-method _%self57444%_ ':repr)))
    (define gerbil/core/contract~TypeInfo#procedure-type-info:::type-initializer::specialize
      (lambda (__klass145430 __method-table145431)
        (let ((__:repr145432
               (make-promise
                (lambda ()
                  (let ((__method145433
                         (symbolic-table-ref __method-table145431 ':repr '#f)))
                    (if __method145433
                        __method145433
                        (error '"Missing method" ':repr)))))))
          (lambda (_%self57444%_) ((force __:repr145432) _%self57444%_)))))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#procedure-type-info:::type-initializer
     gerbil/core/contract~TypeInfo#procedure-type-info:::type-initializer::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#procedure-type-info::t
     ':type-initializer
     gerbil/core/contract~TypeInfo#procedure-type-info:::type-initializer
     '#f)
    (define gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
       'mop-procedure-type-info
       (list gerbil/core/contract~TypeInfo#procedure-type-info::t)
       '(meta)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#mop-procedure-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#mop-procedure-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-mop-procedure-type-info
      (lambda _%$args57319%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
               _%$args57319%_)))
    (define gerbil/core/contract~TypeInfo#mop-procedure-type-info-meta
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#mop-procedure-type-info-meta-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&mop-procedure-type-info-meta
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&mop-procedure-type-info-meta-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#predicate-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#predicate-type-info::t
       'predicate-type-info
       (list gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
       '()
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#predicate-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#predicate-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-predicate-type-info
      (lambda _%$args57316%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#predicate-type-info::t
               _%$args57316%_)))
    (define gerbil/core/contract~TypeInfo#predicate-type-info-meta
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#predicate-type-info-meta-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&predicate-type-info-meta
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&predicate-type-info-meta-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
       'instance-predicate-type-info
       (list gerbil/core/contract~TypeInfo#predicate-type-info::t)
       '()
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#instance-predicate-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#instance-predicate-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-instance-predicate-type-info
      (lambda _%$args57313%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
               _%$args57313%_)))
    (define gerbil/core/contract~TypeInfo#instance-predicate-type-info-meta
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#instance-predicate-type-info-meta-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&instance-predicate-type-info-meta
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&instance-predicate-type-info-meta-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
       'interface-satisfiability-predicate-type-info
       (list gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
       '()
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-interface-satisfiability-predicate-type-info
      (lambda _%$args57310%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
               _%$args57310%_)))
    (define gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info-meta
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info-meta-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&interface-satisfiability-predicate-type-info-meta
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&interface-satisfiability-predicate-type-info-meta-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#accessor-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#accessor-type-info::t
       'accessor-type-info
       (list gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
       '(slot checked?)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#accessor-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#accessor-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-accessor-type-info
      (lambda _%$args57307%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#accessor-type-info::t
               _%$args57307%_)))
    (define gerbil/core/contract~TypeInfo#accessor-type-info-slot
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#accessor-type-info-checked?
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#accessor-type-info-meta
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#accessor-type-info-slot-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#accessor-type-info-checked?-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#accessor-type-info-meta-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&accessor-type-info-slot
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#&accessor-type-info-checked?
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#&accessor-type-info-meta
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&accessor-type-info-slot-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#&accessor-type-info-checked?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#&accessor-type-info-meta-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#mutator-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#mutator-type-info::t
       'mutator-type-info
       (list gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
       '(slot checked? contract?)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#mutator-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#mutator-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-mutator-type-info
      (lambda _%$args57304%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#mutator-type-info::t
               _%$args57304%_)))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-slot
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-checked?
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-contract?
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'contract?))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-meta
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-slot-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-checked?-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-contract?-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'contract?))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-meta-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-slot
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-checked?
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-contract?
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'contract?))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-meta
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-slot-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-checked?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-contract?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'contract?))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-meta-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#predicate-type-info:::type
      (lambda (_%self57302%_)
        (cons 'predicate
              (cons (let ((__obj157678 _%self57302%_))
                      (if (##structure-direct-instance-of?
                           __obj157678
                           'gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                          (##unchecked-structure-ref __obj157678 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
                           __obj157678
                           'meta)))
                    '()))))
    (define gerbil/core/contract~TypeInfo#predicate-type-info:::type::specialize
      (lambda (__klass145434 __method-table145435)
        (if (subclass?
             __klass145434
             gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
            (let ((__meta145436
                   (let ((__slot145437
                          (class-slot-offset __klass145434 'meta)))
                     (if __slot145437
                         __slot145437
                         (error '"Unknown slot" 'meta)))))
              (lambda (_%self57302%_)
                (cons 'predicate
                      (cons (##unchecked-structure-ref
                             _%self57302%_
                             __meta145436
                             '#f
                             '#f)
                            '()))))
            gerbil/core/contract~TypeInfo#predicate-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#predicate-type-info:::type
     gerbil/core/contract~TypeInfo#predicate-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#predicate-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#predicate-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#instance-predicate-type-info:::type
      (lambda (_%self57178%_)
        (cons 'instance-predicate
              (cons (let ((__obj157679 _%self57178%_))
                      (if (##structure-direct-instance-of?
                           __obj157679
                           'gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                          (##unchecked-structure-ref __obj157679 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
                           __obj157679
                           'meta)))
                    '()))))
    (define gerbil/core/contract~TypeInfo#instance-predicate-type-info:::type::specialize
      (lambda (__klass145438 __method-table145439)
        (if (subclass?
             __klass145438
             gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
            (let ((__meta145440
                   (let ((__slot145441
                          (class-slot-offset __klass145438 'meta)))
                     (if __slot145441
                         __slot145441
                         (error '"Unknown slot" 'meta)))))
              (lambda (_%self57178%_)
                (cons 'instance-predicate
                      (cons (##unchecked-structure-ref
                             _%self57178%_
                             __meta145440
                             '#f
                             '#f)
                            '()))))
            gerbil/core/contract~TypeInfo#instance-predicate-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#instance-predicate-type-info:::type
     gerbil/core/contract~TypeInfo#instance-predicate-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#instance-predicate-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info:::type
      (lambda (_%self57054%_)
        (cons 'interface-satisfiability-predicate
              (cons (let ((__obj157680 _%self57054%_))
                      (if (##structure-direct-instance-of?
                           __obj157680
                           'gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                          (##unchecked-structure-ref __obj157680 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
                           __obj157680
                           'meta)))
                    '()))))
    (define gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info:::type::specialize
      (lambda (__klass145442 __method-table145443)
        (if (subclass?
             __klass145442
             gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
            (let ((__meta145444
                   (let ((__slot145445
                          (class-slot-offset __klass145442 'meta)))
                     (if __slot145445
                         __slot145445
                         (error '"Unknown slot" 'meta)))))
              (lambda (_%self57054%_)
                (cons 'interface-satisfiability-predicate
                      (cons (##unchecked-structure-ref
                             _%self57054%_
                             __meta145444
                             '#f
                             '#f)
                            '()))))
            gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info:::type
     gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#accessor-type-info:::type
      (lambda (_%self56930%_)
        (cons 'accessor
              (cons (let ((__obj157681 _%self56930%_))
                      (if (##structure-direct-instance-of?
                           __obj157681
                           'gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                          (##unchecked-structure-ref __obj157681 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
                           __obj157681
                           'meta)))
                    (cons (let ((__obj157682 _%self56930%_))
                            (if (##structure-direct-instance-of?
                                 __obj157682
                                 'gerbil/core/contract~TypeInfo#accessor-type-info::t)
                                (##unchecked-structure-ref
                                 __obj157682
                                 '2
                                 '#f
                                 '#f)
                                (class-slot-ref
                                 gerbil/core/contract~TypeInfo#accessor-type-info::t
                                 __obj157682
                                 'slot)))
                          (cons (let ((__obj157683 _%self56930%_))
                                  (if (##structure-direct-instance-of?
                                       __obj157683
                                       'gerbil/core/contract~TypeInfo#accessor-type-info::t)
                                      (##unchecked-structure-ref
                                       __obj157683
                                       '3
                                       '#f
                                       '#f)
                                      (class-slot-ref
                                       gerbil/core/contract~TypeInfo#accessor-type-info::t
                                       __obj157683
                                       'checked?)))
                                '()))))))
    (define gerbil/core/contract~TypeInfo#accessor-type-info:::type::specialize
      (lambda (__klass145446 __method-table145447)
        (if (subclass?
             __klass145446
             gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
            (if (subclass?
                 __klass145446
                 gerbil/core/contract~TypeInfo#accessor-type-info::t)
                (let ((__slot145448
                       (let ((__slot145451
                              (class-slot-offset __klass145446 'slot)))
                         (if __slot145451
                             __slot145451
                             (error '"Unknown slot" 'slot))))
                      (__meta145449
                       (let ((__slot145452
                              (class-slot-offset __klass145446 'meta)))
                         (if __slot145452
                             __slot145452
                             (error '"Unknown slot" 'meta))))
                      (__checked?145450
                       (let ((__slot145453
                              (class-slot-offset __klass145446 'checked?)))
                         (if __slot145453
                             __slot145453
                             (error '"Unknown slot" 'checked?)))))
                  (lambda (_%self56930%_)
                    (cons 'accessor
                          (cons (##unchecked-structure-ref
                                 _%self56930%_
                                 __meta145449
                                 '#f
                                 '#f)
                                (cons (##unchecked-structure-ref
                                       _%self56930%_
                                       __slot145448
                                       '#f
                                       '#f)
                                      (cons (##unchecked-structure-ref
                                             _%self56930%_
                                             __checked?145450
                                             '#f
                                             '#f)
                                            '()))))))
                gerbil/core/contract~TypeInfo#accessor-type-info:::type)
            gerbil/core/contract~TypeInfo#accessor-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#accessor-type-info:::type
     gerbil/core/contract~TypeInfo#accessor-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#accessor-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#accessor-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#mutator-type-info:::type
      (lambda (_%self56806%_)
        (cons 'mutator
              (cons (let ((__obj157684 _%self56806%_))
                      (if (##structure-direct-instance-of?
                           __obj157684
                           'gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                          (##unchecked-structure-ref __obj157684 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
                           __obj157684
                           'meta)))
                    (cons (let ((__obj157685 _%self56806%_))
                            (if (##structure-direct-instance-of?
                                 __obj157685
                                 'gerbil/core/contract~TypeInfo#mutator-type-info::t)
                                (##unchecked-structure-ref
                                 __obj157685
                                 '2
                                 '#f
                                 '#f)
                                (class-slot-ref
                                 gerbil/core/contract~TypeInfo#mutator-type-info::t
                                 __obj157685
                                 'slot)))
                          (cons (let ((__obj157686 _%self56806%_))
                                  (if (##structure-direct-instance-of?
                                       __obj157686
                                       'gerbil/core/contract~TypeInfo#mutator-type-info::t)
                                      (##unchecked-structure-ref
                                       __obj157686
                                       '3
                                       '#f
                                       '#f)
                                      (class-slot-ref
                                       gerbil/core/contract~TypeInfo#mutator-type-info::t
                                       __obj157686
                                       'checked?)))
                                (cons (let ((__obj157687 _%self56806%_))
                                        (if (##structure-direct-instance-of?
                                             __obj157687
                                             'gerbil/core/contract~TypeInfo#mutator-type-info::t)
                                            (##unchecked-structure-ref
                                             __obj157687
                                             '4
                                             '#f
                                             '#f)
                                            (class-slot-ref
                                             gerbil/core/contract~TypeInfo#mutator-type-info::t
                                             __obj157687
                                             'contract?)))
                                      '())))))))
    (define gerbil/core/contract~TypeInfo#mutator-type-info:::type::specialize
      (lambda (__klass145454 __method-table145455)
        (if (subclass?
             __klass145454
             gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
            (if (subclass?
                 __klass145454
                 gerbil/core/contract~TypeInfo#mutator-type-info::t)
                (let ((__slot145456
                       (let ((__slot145460
                              (class-slot-offset __klass145454 'slot)))
                         (if __slot145460
                             __slot145460
                             (error '"Unknown slot" 'slot))))
                      (__meta145457
                       (let ((__slot145461
                              (class-slot-offset __klass145454 'meta)))
                         (if __slot145461
                             __slot145461
                             (error '"Unknown slot" 'meta))))
                      (__checked?145458
                       (let ((__slot145462
                              (class-slot-offset __klass145454 'checked?)))
                         (if __slot145462
                             __slot145462
                             (error '"Unknown slot" 'checked?))))
                      (__contract?145459
                       (let ((__slot145463
                              (class-slot-offset __klass145454 'contract?)))
                         (if __slot145463
                             __slot145463
                             (error '"Unknown slot" 'contract?)))))
                  (lambda (_%self56806%_)
                    (cons 'mutator
                          (cons (##unchecked-structure-ref
                                 _%self56806%_
                                 __meta145457
                                 '#f
                                 '#f)
                                (cons (##unchecked-structure-ref
                                       _%self56806%_
                                       __slot145456
                                       '#f
                                       '#f)
                                      (cons (##unchecked-structure-ref
                                             _%self56806%_
                                             __checked?145458
                                             '#f
                                             '#f)
                                            (cons (##unchecked-structure-ref
                                                   _%self56806%_
                                                   __contract?145459
                                                   '#f
                                                   '#f)
                                                  '())))))))
                gerbil/core/contract~TypeInfo#mutator-type-info:::type)
            gerbil/core/contract~TypeInfo#mutator-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#mutator-type-info:::type
     gerbil/core/contract~TypeInfo#mutator-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#mutator-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#mutator-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#make-slot-operation
      (lambda (_%kind56675%_
               _%meta56676%_
               _%slot56677%_
               _%checked?56678%_
               _%contract?56679%_)
        (let ((_%$e56681%_ _%kind56675%_))
          (if (eq? 'predicate _%$e56681%_)
              (let ((__obj157692
                     (##structure
                      gerbil/core/contract~TypeInfo#predicate-type-info::t
                      '#f)))
                (##unchecked-structure-set!
                 __obj157692
                 _%meta56676%_
                 '1
                 '#f
                 '#f)
                __obj157692)
              (if (eq? 'instance-predicate _%$e56681%_)
                  (let ((__obj157691
                         (##structure
                          gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
                          '#f)))
                    (##unchecked-structure-set!
                     __obj157691
                     _%meta56676%_
                     '1
                     '#f
                     '#f)
                    __obj157691)
                  (if (eq? 'interface-satisfiability-predicate _%$e56681%_)
                      (let ((__obj157690
                             (##structure
                              gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
                              '#f)))
                        (##unchecked-structure-set!
                         __obj157690
                         _%meta56676%_
                         '1
                         '#f
                         '#f)
                        __obj157690)
                      (if (eq? 'accessor _%$e56681%_)
                          (let ((__obj157689
                                 (##structure
                                  gerbil/core/contract~TypeInfo#accessor-type-info::t
                                  '#f
                                  '#f
                                  '#f)))
                            (##unchecked-structure-set!
                             __obj157689
                             _%meta56676%_
                             '1
                             '#f
                             '#f)
                            (##unchecked-structure-set!
                             __obj157689
                             _%slot56677%_
                             '2
                             '#f
                             '#f)
                            (##unchecked-structure-set!
                             __obj157689
                             _%checked?56678%_
                             '3
                             '#f
                             '#f)
                            __obj157689)
                          (if (eq? 'mutator _%$e56681%_)
                              (let ((__obj157688
                                     (##structure
                                      gerbil/core/contract~TypeInfo#mutator-type-info::t
                                      '#f
                                      '#f
                                      '#f
                                      '#f)))
                                (##unchecked-structure-set!
                                 __obj157688
                                 _%meta56676%_
                                 '1
                                 '#f
                                 '#f)
                                (##unchecked-structure-set!
                                 __obj157688
                                 _%slot56677%_
                                 '2
                                 '#f
                                 '#f)
                                (##unchecked-structure-set!
                                 __obj157688
                                 _%checked?56678%_
                                 '3
                                 '#f
                                 '#f)
                                (##unchecked-structure-set!
                                 __obj157688
                                 _%contract?56679%_
                                 '4
                                 '#f
                                 '#f)
                                __obj157688)
                              '#!void))))))))
    (define gerbil/core/contract~TypeInfo#mop-procedure-type-info:::repr
      (lambda (_%self56664%_)
        (let* ((_%decl56666%_ (call-method _%self56664%_ ':type))
               (_%kind56668%_ (car _%decl56666%_))
               (_%meta56670%_ (cadr _%decl56666%_))
               (_%args56672%_ (cddr _%decl56666%_)))
          (cons '%#call
                (cons (cons '%#ref
                            (cons gerbil/core/contract~TypeInfo#_g157920_ '()))
                      (cons (cons '%#quote (cons _%kind56668%_ '()))
                            (cons (call-method _%meta56670%_ ':repr)
                                  (cons (cons '%#quote
                                              (cons (if (pair? _%args56672%_)
                                                        (##car _%args56672%_)
                                                        '#f)
                                                    '()))
                                        (cons (cons '%#quote
                                                    (cons (if (pair? _%args56672%_)
                                                              (cadr _%args56672%_)
                                                              '#f)
                                                          '()))
                                              (cons (cons '%#quote
                                                          (cons (if (eq? _%kind56668%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 'mutator)
                            (caddr _%args56672%_)
                            '#f)
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))))))))))
    (define gerbil/core/contract~TypeInfo#mop-procedure-type-info:::repr::specialize
      (lambda (__klass145464 __method-table145465)
        (let ((__:type145466
               (make-promise
                (lambda ()
                  (let ((__method145467
                         (symbolic-table-ref __method-table145465 ':type '#f)))
                    (if __method145467
                        __method145467
                        (error '"Missing method" ':type)))))))
          (lambda (_%self56664%_)
            (let* ((_%decl56666%_ ((force __:type145466) _%self56664%_))
                   (_%kind56668%_ (car _%decl56666%_))
                   (_%meta56670%_ (cadr _%decl56666%_))
                   (_%args56672%_ (cddr _%decl56666%_)))
              (cons '%#call
                    (cons (cons '%#ref
                                (cons gerbil/core/contract~TypeInfo#_g157920_
                                      '()))
                          (cons (cons '%#quote (cons _%kind56668%_ '()))
                                (cons (call-method _%meta56670%_ ':repr)
                                      (cons (cons '%#quote
                                                  (cons (if (pair? _%args56672%_)
                                                            (##car _%args56672%_)
                                                            '#f)
                                                        '()))
                                            (cons (cons '%#quote
                                                        (cons (if (pair? _%args56672%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cadr _%args56672%_)
                          '#f)
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons '%#quote
                                                              (cons (if (eq? _%kind56668%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     'mutator)
                                (caddr _%args56672%_)
                                '#f)
                            '()))
                '()))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
    (bind-specializer!
     gerbil/core/contract~TypeInfo#mop-procedure-type-info:::repr
     gerbil/core/contract~TypeInfo#mop-procedure-type-info:::repr::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
     ':repr
     gerbil/core/contract~TypeInfo#mop-procedure-type-info:::repr
     '#f)
    (define gerbil/core/contract~TypeInfo#interface-info:::type
      (lambda (_%self56536%_)
        (let ((_%id56538%_
               (let ((__obj157693 _%self56536%_))
                 (if (##structure-direct-instance-of?
                      __obj157693
                      'gerbil/core#runtime-type-info::t)
                     (##unchecked-structure-ref __obj157693 '1 '#f '#f)
                     (class-slot-ref
                      gerbil/core/mop~MOP-2#runtime-type-info::t
                      __obj157693
                      'id))))
              (_%wrapper56539%_
               (let ((__obj157694 _%self56536%_))
                 (if (##structure-direct-instance-of?
                      __obj157694
                      'gerbil/core#runtime-type-info::t)
                     (##unchecked-structure-ref __obj157694 '3 '#f '#f)
                     (class-slot-ref
                      gerbil/core/mop~MOP-2#runtime-type-info::t
                      __obj157694
                      'type-descriptor))))
              (_%methods56540%_
               (map car
                    (let ((__obj157695 _%self56536%_))
                      (if (##structure-direct-instance-of?
                           __obj157695
                           'gerbil/core/contract~TypeInfo#interface-info::t)
                          (##unchecked-structure-ref __obj157695 '7 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#interface-info::t
                           __obj157695
                           'interface-methods))))))
          (if (let ()
                (declare (not safe))
                (class-instance?
                 gerbil/core/contract~TypeInfo#template-interface-info::t
                 _%self56536%_))
              (cons 'class
                    (cons _%id56538%_
                          (cons _%wrapper56539%_
                                (cons (cons gerbil/core/contract~TypeInfo#_g157921_
                                            '())
                                      (cons _%methods56540%_
                                            (cons '#f
                                                  (cons '#t
                                                        (cons '#f
                                                              (cons '#f
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons '#f '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
              (cons 'interface
                    (cons _%id56538%_
                          (cons _%wrapper56539%_
                                (cons (let ((__obj157696 _%self56536%_))
                                        (if (##structure-direct-instance-of?
                                             __obj157696
                                             'gerbil/core/contract~TypeInfo#interface-info::t)
                                            (##unchecked-structure-ref
                                             __obj157696
                                             '9
                                             '#f
                                             '#f)
                                            (class-slot-ref
                                             gerbil/core/contract~TypeInfo#interface-info::t
                                             __obj157696
                                             'interface-descriptor)))
                                      (cons (if (let ()
                                                  (declare (not safe))
                                                  (class-instance?
                                                   gerbil/core/contract~TypeInfo#instantiated-interface-info::t
                                                   _%self56536%_))
                                                (let ((__obj157698
                                                       (gx#syntax-local-value
                                                        (car (let ((__obj157697
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%self56536%_))
                       (if (##structure-direct-instance-of?
                            __obj157697
                            'gerbil/core/contract~TypeInfo#interface-info::t)
                           (##unchecked-structure-ref __obj157697 '6 '#f '#f)
                           (unchecked-slot-ref
                            __obj157697
                            'interface-mixin)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (##structure-direct-instance-of?
                                                       __obj157698
                                                       'gerbil/core#runtime-type-info::t)
                                                      (##unchecked-structure-ref
                                                       __obj157698
                                                       '3
                                                       '#f
                                                       '#f)
                                                      (class-slot-ref
                                                       gerbil/core/mop~MOP-2#runtime-type-info::t
                                                       __obj157698
                                                       'type-descriptor)))
                                                gerbil/core/contract~TypeInfo#_g157921_)
                                            (cons _%methods56540%_
                                                  '()))))))))))
    (define gerbil/core/contract~TypeInfo#interface-info:::type::specialize
      (lambda (__klass145468 __method-table145469)
        (if (subclass?
             __klass145468
             gerbil/core/contract~TypeInfo#interface-info::t)
            (if (subclass?
                 __klass145468
                 gerbil/core/mop~MOP-2#runtime-type-info::t)
                (let ((__type-descriptor145470
                       (let ((__slot145475
                              (class-slot-offset
                               __klass145468
                               'type-descriptor)))
                         (if __slot145475
                             __slot145475
                             (error '"Unknown slot" 'type-descriptor))))
                      (__interface-methods145471
                       (let ((__slot145476
                              (class-slot-offset
                               __klass145468
                               'interface-methods)))
                         (if __slot145476
                             __slot145476
                             (error '"Unknown slot" 'interface-methods))))
                      (__id145472
                       (let ((__slot145477
                              (class-slot-offset __klass145468 'id)))
                         (if __slot145477
                             __slot145477
                             (error '"Unknown slot" 'id))))
                      (__interface-descriptor145473
                       (let ((__slot145478
                              (class-slot-offset
                               __klass145468
                               'interface-descriptor)))
                         (if __slot145478
                             __slot145478
                             (error '"Unknown slot" 'interface-descriptor))))
                      (__interface-mixin145474
                       (let ((__slot145479
                              (class-slot-offset
                               __klass145468
                               'interface-mixin)))
                         (if __slot145479
                             __slot145479
                             (error '"Unknown slot" 'interface-mixin)))))
                  (lambda (_%self56536%_)
                    (let ((_%id56538%_
                           (##unchecked-structure-ref
                            _%self56536%_
                            __id145472
                            '#f
                            '#f))
                          (_%wrapper56539%_
                           (##unchecked-structure-ref
                            _%self56536%_
                            __type-descriptor145470
                            '#f
                            '#f))
                          (_%methods56540%_
                           (map car
                                (##unchecked-structure-ref
                                 _%self56536%_
                                 __interface-methods145471
                                 '#f
                                 '#f))))
                      (if (let ()
                            (declare (not safe))
                            (class-instance?
                             gerbil/core/contract~TypeInfo#template-interface-info::t
                             _%self56536%_))
                          (cons 'class
                                (cons _%id56538%_
                                      (cons _%wrapper56539%_
                                            (cons (cons gerbil/core/contract~TypeInfo#_g157921_
                                                        '())
                                                  (cons _%methods56540%_
                                                        (cons '#f
                                                              (cons '#t
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons '#f (cons '#f (cons '#f '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                          (cons 'interface
                                (cons _%id56538%_
                                      (cons _%wrapper56539%_
                                            (cons (##unchecked-structure-ref
                                                   _%self56536%_
                                                   __interface-descriptor145473
                                                   '#f
                                                   '#f)
                                                  (cons (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (class-instance?
                                                               gerbil/core/contract~TypeInfo#instantiated-interface-info::t
                                                               _%self56536%_))
                                                            (let ((__obj157699
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-local-value
                            (car (##unchecked-structure-ref
                                  _%self56536%_
                                  __interface-mixin145474
                                  '#f
                                  '#f)))))
                      (if (##structure-direct-instance-of?
                           __obj157699
                           'gerbil/core#runtime-type-info::t)
                          (##unchecked-structure-ref __obj157699 '3 '#f '#f)
                          (class-slot-ref
                           gerbil/core/mop~MOP-2#runtime-type-info::t
                           __obj157699
                           'type-descriptor)))
                    gerbil/core/contract~TypeInfo#_g157921_)
                (cons _%methods56540%_ '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                gerbil/core/contract~TypeInfo#interface-info:::type)
            gerbil/core/contract~TypeInfo#interface-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#interface-info:::type
     gerbil/core/contract~TypeInfo#interface-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#interface-info::t
     ':type
     gerbil/core/contract~TypeInfo#interface-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#interface-info::apply-macro-expander
      (let* ((_%$%g5624856255%_
              (lambda (_%$%g5624956252%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g5624956252%_)))
             (_%$%g5624756411%_
              (lambda (_%$%g5624956258%_)
                (lambda (_%self56269%_ _%stx56270%_)
                  (let* ((_%__stx145679145680%_ _%stx56270%_)
                         (_%$%g5627356286%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx145679145680%_))))
                    (let ((_%__kont145681145682%_
                           (lambda (_%$%g5627556344%_)
                             (let* ((_%$%g5635556369%_
                                     (lambda (_%$%g5635656366%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g5635656366%_)))
                                    (_%$%g5635456405%_
                                     (lambda (_%$%g5635656372%_)
                                       (if (gx#stx-pair? _%$%g5635656372%_)
                                           (let ((_%$%e5635956374%_
                                                  (gx#syntax-e
                                                   _%$%g5635656372%_)))
                                             (let ((_%$%hd5636056377%_
                                                    (##car _%$%e5635956374%_))
                                                   (_%$%tl5636156379%_
                                                    (##cdr _%$%e5635956374%_)))
                                               (if (gx#stx-pair?
                                                    _%$%tl5636156379%_)
                                                   (let ((_%$%e5636256382%_
                                                          (gx#syntax-e
                                                           _%$%tl5636156379%_)))
                                                     (let ((_%$%hd5636356385%_
                                                            (##car _%$%e5636256382%_))
                                                           (_%$%tl5636456387%_
                                                            (##cdr _%$%e5636256382%_)))
                                                       (if (gx#stx-null?
                                                            _%$%tl5636456387%_)
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'begin-annotation)
                         (cons (cons (gx#datum->syntax '#f '@type)
                                     (cons _%$%hd5636356385%_ '()))
                               (cons (cons _%$%g5624956258%_
                                           (cons _%$%hd5636056377%_
                                                 (cons _%$%g5627556344%_ '())))
                                     '())))
                   (let ()
                     (declare (not safe))
                     (_%$%g5635556369%_ _%$%g5635656372%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g5635556369%_
                                                      _%$%g5635656372%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g5635556369%_
                                              _%$%g5635656372%_)))))
                                    (__tmp157922
                                     (list (let ((__obj157700 _%self56269%_))
                                             (if (##structure-direct-instance-of?
                                                  __obj157700
                                                  'gerbil/core/contract~TypeInfo#interface-info::t)
                                                 (##unchecked-structure-ref
                                                  __obj157700
                                                  '9
                                                  '#f
                                                  '#f)
                                                 (class-slot-ref
                                                  gerbil/core/contract~TypeInfo#interface-info::t
                                                  __obj157700
                                                  'interface-descriptor)))
                                           _%self56269%_)))
                               (declare (not safe))
                               (_%$%g5635456405%_ __tmp157922))))
                          (_%__kont145683145684%_
                           (lambda ()
                             (let* ((_%$%g5629356300%_
                                     (lambda (_%$%g5629456297%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g5629456297%_)))
                                    (_%$%g5629256320%_
                                     (lambda (_%$%g5629456303%_)
                                       _%$%g5629456303%_))
                                    (__tmp157923
                                     (let ((__obj157701 _%self56269%_))
                                       (if (##structure-direct-instance-of?
                                            __obj157701
                                            'gerbil/core/contract~TypeInfo#interface-info::t)
                                           (##unchecked-structure-ref
                                            __obj157701
                                            '9
                                            '#f
                                            '#f)
                                           (class-slot-ref
                                            gerbil/core/contract~TypeInfo#interface-info::t
                                            __obj157701
                                            'interface-descriptor)))))
                               (declare (not safe))
                               (_%$%g5629256320%_ __tmp157923)))))
                      (let ((_%$%g5627256323%_
                             (lambda ()
                               (if (gx#identifier? _%stx56270%_)
                                   (let ()
                                     (declare (not safe))
                                     (_%__kont145683145684%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g5627356286%_))))))
                        (if (gx#stx-pair? _%__stx145679145680%_)
                            (let ((_%$%e5627656328%_
                                   (gx#syntax-e _%__stx145679145680%_)))
                              (let ((_%$%tl5627856333%_
                                     (##cdr _%$%e5627656328%_))
                                    (_%$%hd5627756331%_
                                     (##car _%$%e5627656328%_)))
                                (if (gx#stx-pair? _%$%tl5627856333%_)
                                    (let ((_%$%e5627956336%_
                                           (gx#syntax-e _%$%tl5627856333%_)))
                                      (let ((_%$%tl5628156341%_
                                             (##cdr _%$%e5627956336%_))
                                            (_%$%hd5628056339%_
                                             (##car _%$%e5627956336%_)))
                                        (if (gx#stx-null? _%$%tl5628156341%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%__kont145681145682%_
                                               _%$%hd5628056339%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g5627256323%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g5627256323%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g5627256323%_)))))))))
             (__tmp157924 gerbil/core/contract~TypeInfo#_g157925_))
        (declare (not safe))
        (_%$%g5624756411%_ __tmp157924)))
    (bind-method!
     gerbil/core/contract~TypeInfo#interface-info::t
     'apply-macro-expander
     gerbil/core/contract~TypeInfo#interface-info::apply-macro-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#interface-identifier->precedence-list
      (lambda (_%id56124%_)
        (cons _%id56124%_
              (let ((__obj157702 (gx#syntax-local-value _%id56124%_)))
                (if (##structure-direct-instance-of?
                     __obj157702
                     'gerbil/core/contract~TypeInfo#interface-info::t)
                    (##unchecked-structure-ref __obj157702 '8 '#f '#f)
                    (class-slot-ref
                     gerbil/core/contract~TypeInfo#interface-info::t
                     __obj157702
                     'interface-precedence-list))))))
    (define gerbil/core/contract~TypeInfo#interface-mixin->precedence-list
      (lambda (_%lst56119%_)
        (let ((_g157926_
               (c4-linearize
                '()
                _%lst56119%_
                'get-precedence-list:
                gerbil/core/contract~TypeInfo#interface-identifier->precedence-list
                'struct:
                false
                'eq:
                gx#free-identifier=?
                'get-name:
                gx#stx-e)))
          (begin
            (let ((_g157927_
                   (if (##values? _g157926_) (##values-length _g157926_) 1)))
              (if (not (##fx= _g157927_ 2))
                  (error "Context expects 2 values" _g157927_)))
            (let ((_%linearized56121%_ (##values-ref _g157926_ 0))
                  (_%_56122%_ (##values-ref _g157926_ 1)))
              _%linearized56121%_)))))
    (define gerbil/core/contract~TypeInfo#make-interface-method-specs
      (lambda (_%specs56060%_)
        (letrec ((_%formal56062%_
                  (lambda (_%arg56114%_)
                    (if (gx#stx-pair? _%arg56114%_)
                        (gx#syntax->list _%arg56114%_)
                        (if (gx#stx-keyword? _%arg56114%_)
                            (gx#stx-e _%arg56114%_)
                            _%arg56114%_)))))
          (gx#stx-map
           (lambda (_%spec56064%_)
             (let* ((_%$%g5606556076%_ (gx#syntax->list _%spec56064%_))
                    (_%$%E5606756080%_
                     (lambda ()
                       (error '"No clause matching"
                              _%$%g5606556076%_
                              '([name args result . binders]))
                       (void)))
                    (_%$%K5606856088%_
                     (lambda (_%binders56083%_
                              _%result56084%_
                              _%args56085%_
                              _%name56086%_)
                       (cons (gx#stx-e _%name56086%_)
                             (cons (gx#stx-map _%formal56062%_ _%args56085%_)
                                   (cons _%result56084%_ _%binders56083%_))))))
               (if (pair? _%$%g5606556076%_)
                   (let ((_%$%hd5606956091%_ (##car _%$%g5606556076%_))
                         (_%$%tl5607056093%_ (##cdr _%$%g5606556076%_)))
                     (let ((_%name56096%_ _%$%hd5606956091%_))
                       (if (pair? _%$%tl5607056093%_)
                           (let ((_%$%hd5607156098%_
                                  (##car _%$%tl5607056093%_))
                                 (_%$%tl5607256100%_
                                  (##cdr _%$%tl5607056093%_)))
                             (let ((_%args56103%_ _%$%hd5607156098%_))
                               (if (pair? _%$%tl5607256100%_)
                                   (let ((_%$%hd5607356105%_
                                          (##car _%$%tl5607256100%_))
                                         (_%$%tl5607456107%_
                                          (##cdr _%$%tl5607256100%_)))
                                     (let* ((_%result56110%_
                                             _%$%hd5607356105%_)
                                            (_%binders56112%_
                                             _%$%tl5607456107%_))
                                       (declare (not safe))
                                       (_%$%K5606856088%_
                                        _%binders56112%_
                                        _%result56110%_
                                        _%args56103%_
                                        _%name56096%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E5606756080%_)))))
                           (let () (declare (not safe)) (_%$%E5606756080%_)))))
                   (let () (declare (not safe)) (_%$%E5606756080%_)))))
           _%specs56060%_))))
    (define gerbil/core/contract~TypeInfo#interface-info-method-signature
      (lambda (_%info56050%_ _%method56051%_)
        (let ((_%$%sig5605256056%_
               (find (lambda (_%sig56054%_)
                       (eq? _%method56051%_ (car _%sig56054%_)))
                     (let ((__obj157703 _%info56050%_))
                       (if (##structure-direct-instance-of?
                            __obj157703
                            'gerbil/core/contract~TypeInfo#interface-info::t)
                           (##unchecked-structure-ref __obj157703 '7 '#f '#f)
                           (class-slot-ref
                            gerbil/core/contract~TypeInfo#interface-info::t
                            __obj157703
                            'interface-methods))))))
          (if _%$%sig5605256056%_
              (let ((_%sig56058%_ _%$%sig5605256056%_)) (cdr _%sig56058%_))
              '#f))))
    (define gerbil/core/contract~TypeInfo#interface-info-method-offset
      (lambda (_%info56007%_ _%method56008%_)
        (let ((_%methods56010%_
               (let ((__obj157704 _%info56007%_))
                 (if (##structure-direct-instance-of?
                      __obj157704
                      'gerbil/core/contract~TypeInfo#interface-info::t)
                     (##unchecked-structure-ref __obj157704 '7 '#f '#f)
                     (class-slot-ref
                      gerbil/core/contract~TypeInfo#interface-info::t
                      __obj157704
                      'interface-methods)))))
          (let _%loop56012%_ ((_%rest56014%_ _%methods56010%_)
                              (_%index56015%_ '2))
            (let* ((_%$%rest5601656024%_ _%rest56014%_)
                   (_%$%else5601856032%_ (lambda () '#f))
                   (_%$%K5602056038%_
                    (lambda (_%rest56035%_ _%method-sig56036%_)
                      (if (eq? _%method56008%_ (car _%method-sig56036%_))
                          _%index56015%_
                          (let ((__tmp157928
                                 (let ((_g145556_ _%index56015%_)
                                       (_g145557_ '1))
                                   (let ((_g145558_
                                          (##fx+? _g145556_ _g145557_)))
                                     (if _g145558_
                                         _g145558_
                                         (fx+ _g145556_ _g145557_))))))
                            (declare (not safe))
                            (_%loop56012%_ _%rest56035%_ __tmp157928))))))
              (if (pair? _%$%rest5601656024%_)
                  (let ((_%$%hd5602156041%_ (##car _%$%rest5601656024%_))
                        (_%$%tl5602256043%_ (##cdr _%$%rest5601656024%_)))
                    (let* ((_%method-sig56046%_ _%$%hd5602156041%_)
                           (_%rest56048%_ _%$%tl5602256043%_))
                      (declare (not safe))
                      (_%$%K5602056038%_ _%rest56048%_ _%method-sig56046%_)))
                  (let () (declare (not safe)) (_%$%else5601856032%_))))))))
    (define gerbil/core/contract~TypeInfo#syntax-local-interface-info?__%
      (lambda (_%stx55989%_ _%is?55990%_)
        (if (gx#identifier? _%stx55989%_)
            (let ((_%$%e5599155993%_
                   (gx#syntax-local-value _%stx55989%_ false)))
              (if _%$%e5599155993%_
                  (let ((_%e55995%_ _%$%e5599155993%_))
                    (if (let ()
                          (declare (not safe))
                          (class-instance?
                           gerbil/core/contract~TypeInfo#interface-info::t
                           _%e55995%_))
                        (_%is?55990%_ _%e55995%_)
                        '#f))
                  '#f))
            '#f)))
    (define gerbil/core/contract~TypeInfo#syntax-local-interface-info?__0
      (lambda (_%stx56000%_)
        (let ((_%is?56002%_ true))
          (gerbil/core/contract~TypeInfo#syntax-local-interface-info?__%
           _%stx56000%_
           _%is?56002%_))))
    (define gerbil/core/contract~TypeInfo#syntax-local-interface-info?
      (lambda (_g157929_ #!optional (_g157930_ '#!missing-argument))
        (cond ((##eq? _g157930_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#syntax-local-interface-info?__0
                _g157929_))
              (else
               (gerbil/core/contract~TypeInfo#syntax-local-interface-info?__%
                _g157929_
                _g157930_)))))))
