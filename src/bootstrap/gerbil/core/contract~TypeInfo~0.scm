(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/core/contract~TypeInfo#_g157642_
    (##structure
     gx#syntax-quote::t
     'restore-quantified-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157647_
    (##structure
     gx#syntax-quote::t
     'values-of
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157648_
    (##structure
     gx#syntax-quote::t
     'list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157651_
    (##structure
     gx#syntax-quote::t
     'make-type-application-info
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157652_
    (##structure
     gx#syntax-quote::t
     'declaration-type-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157653_
    (##structure
     gx#syntax-quote::t
     'list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157660_
    (##structure
     gx#syntax-quote::t
     'union-of
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157661_
    (##structure
     gx#syntax-quote::t
     'list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157669_
    (##structure
     gx#syntax-quote::t
     'datum->syntax
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157670_
    (##structure
     gx#syntax-quote::t
     'local-signature-syntax
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157671_
    (##structure
     gx#syntax-quote::t
     'list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157672_
    (##structure
     gx#syntax-quote::t
     'cons
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157686_
    (##structure
     gx#syntax-quote::t
     'restore-signature
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157691_
    (##structure
     gx#syntax-quote::t
     'make-slot-operation
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157692_
    (##structure
     gx#syntax-quote::t
     'interface-instance::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g157696_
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
      (lambda _%$args61980%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#interface-info::t
               _%$args61980%_)))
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
      (lambda _%$args61977%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#template-interface-info::t
               _%$args61977%_)))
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
      (lambda _%$args61974%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#instantiated-interface-info::t
               _%$args61974%_)))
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
      (lambda _%$args61971%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#procedure-type-info::t
               _%$args61971%_)))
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
      (lambda _%$args61968%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#procedure-formal-info::t
               _%$args61968%_)))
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
      (lambda _%$args61965%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#predicate-formal-info::t
               _%$args61965%_)))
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
      (lambda (_%formal61963%_)
        (if (##structure-instance-of?
             _%formal61963%_
             'gerbil/core/contract~TypeInfo#predicate-formal-info::t)
            (##unchecked-structure-ref _%formal61963%_ '5 '#f '#f)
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
      (lambda _%$args61960%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#procedure-arm-info::t
               _%$args61960%_)))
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
      (lambda _%$args61957%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#lambda-type-info::t
               _%$args61957%_)))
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
      (lambda _%$args61954%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#fn-type-info::t
               _%$args61954%_)))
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
      (lambda _%$args61951%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#type-parameter-info::t
               _%$args61951%_)))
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
      (lambda _%$args61948%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#variadic-parameter-info::t
               _%$args61948%_)))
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
      (lambda _%$args61945%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#quantified-type-info::t
               _%$args61945%_)))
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
      (lambda _%$args61942%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#scoped-signature::t
               _%$args61942%_)))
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
      (lambda (_%names61928%_)
        (let* ((_%dots61930%_
                (if (pair? _%names61928%_)
                    (if (gx#ellipsis? (##last _%names61928%_))
                        (##last _%names61928%_)
                        '#f)
                    '#f))
               (_%ids61932%_
                (if _%dots61930%_
                    (drop-right _%names61928%_ '1)
                    _%names61928%_)))
          (if (or (and _%dots61930%_ (null? _%ids61932%_))
                  (ormap gx#ellipsis? _%ids61932%_))
              (gx#raise-syntax-error
               '#f
               '"Expected one trailing variadic type parameter"
               _%names61928%_)
              '#!void)
          (let ((_%pack61938%_ (if _%dots61930%_ (last _%ids61932%_) '#f)))
            (map (lambda (_%id61940%_)
                   (cons _%id61940%_
                         (if (eq? _%id61940%_ _%pack61938%_)
                             (let ((__obj157393
                                    (##structure
                                     gerbil/core/contract~TypeInfo#variadic-parameter-info::t
                                     '#f)))
                               (##unchecked-structure-set!
                                __obj157393
                                _%dots61930%_
                                '1
                                '#f
                                '#f)
                               __obj157393)
                             (let ((__obj157392
                                    (##structure
                                     gerbil/core/contract~TypeInfo#type-parameter-info::t)))
                               __obj157392))))
                 _%ids61932%_)))))
    (define gerbil/core/contract~TypeInfo#variadic-binding
      (lambda (_%bindings61924%_)
        (find (lambda (_%p61926%_)
                (let ((__tmp157638 (cdr _%p61926%_)))
                  (declare (not safe))
                  (class-instance?
                   gerbil/core/contract~TypeInfo#variadic-parameter-info::t
                   __tmp157638)))
              _%bindings61924%_)))
    (define gerbil/core/contract~TypeInfo#parameter-syntax
      (lambda (_%bindings61914%_)
        (let* ((_%names61916%_ (map car _%bindings61914%_))
               (_%$e61918%_
                (gerbil/core/contract~TypeInfo#variadic-binding
                 _%bindings61914%_)))
          (if _%$e61918%_
              (append _%names61916%_
                      (cons (let ((__obj157394 (cdr _%$e61918%_)))
                              (if (##structure-direct-instance-of?
                                   __obj157394
                                   'gerbil/core/contract~TypeInfo#variadic-parameter-info::t)
                                  (##unchecked-structure-ref
                                   __obj157394
                                   '1
                                   '#f
                                   '#f)
                                  (class-slot-ref
                                   gerbil/core/contract~TypeInfo#variadic-parameter-info::t
                                   __obj157394
                                   'dots)))
                            '()))
              _%names61916%_))))
    (define gerbil/core/contract~TypeInfo#repeated-formal?
      (lambda (_%f61912%_)
        (eq? (##structure-ref
              _%f61912%_
              '2
              gerbil/core/contract~TypeInfo#procedure-formal-info::t
              '#f)
             'repeat)))
    (define gerbil/core/contract~TypeInfo#repeated-arm?
      (lambda (_%arm61910%_)
        (ormap gerbil/core/contract~TypeInfo#repeated-formal?
               (##structure-ref
                _%arm61910%_
                '1
                gerbil/core/contract~TypeInfo#procedure-arm-info::t
                '#f))))
    (define gerbil/core/contract~TypeInfo#check-variadic-arm!
      (lambda (_%stx61793%_ _%arm61794%_ _%pack61795%_)
        (letrec ((_%contains?61797%_
                  (lambda (_%e61905%_)
                    (if (gx#stx-pair? _%e61905%_)
                        (let ((_%$e61907%_
                               (let ((__tmp157639 (gx#stx-car _%e61905%_)))
                                 (declare (not safe))
                                 (_%contains?61797%_ __tmp157639))))
                          (if _%$e61907%_
                              _%$e61907%_
                              (let ((__tmp157640 (gx#stx-cdr _%e61905%_)))
                                (declare (not safe))
                                (_%contains?61797%_ __tmp157640))))
                        (if (gx#identifier? _%e61905%_)
                            (gx#bound-identifier=?
                             (gx#core-quote-syntax _%e61905%_)
                             _%pack61795%_)
                            '#f))))
                 (_%check61798%_
                  (lambda (_%e61807%_)
                    (let* ((_%__stx145356145357%_ _%e61807%_)
                           (_%$%g6181161831%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx145356145357%_))))
                      (let ((_%__kont145358145359%_
                             (lambda (_%$%g6181361887%_
                                      _%$%g6181461888%_
                                      _%$%g6181561889%_)
                               (if (let ()
                                     (declare (not safe))
                                     (_%contains?61797%_ _%$%g6181561889%_))
                                   '#!void
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Repeated type must contain the variadic parameter"
                                    _%stx61793%_
                                    _%$%g6181561889%_))
                               (let ()
                                 (declare (not safe))
                                 (_%check61798%_ _%$%g6181361887%_))))
                            (_%__kont145360145361%_
                             (lambda (_%$%g6182261851%_ _%$%g6182361852%_)
                               (let ()
                                 (declare (not safe))
                                 (_%check61798%_ _%$%g6182361852%_))
                               (let ()
                                 (declare (not safe))
                                 (_%check61798%_ _%$%g6182261851%_))))
                            (_%__kont145362145363%_
                             (lambda ()
                               (if (let ()
                                     (declare (not safe))
                                     (_%contains?61797%_ _%e61807%_))
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Variadic type parameter requires an ellipsis"
                                    _%stx61793%_
                                    _%e61807%_)
                                   '#!void))))
                        (let ((_%__match145375145376%_
                               (lambda (_%$%e6181661871%_
                                        _%$%hd6181761874%_
                                        _%$%tl6181861876%_
                                        _%$%e6181961879%_
                                        _%$%hd6182061882%_
                                        _%$%tl6182161884%_)
                                 (let ((_%$%g6181361887%_ _%$%tl6182161884%_)
                                       (_%$%g6181461888%_ _%$%hd6182061882%_)
                                       (_%$%g6181561889%_ _%$%hd6181761874%_))
                                   (if (gx#ellipsis? _%$%g6181461888%_)
                                       (_%__kont145358145359%_
                                        _%$%g6181361887%_
                                        _%$%g6181461888%_
                                        _%$%g6181561889%_)
                                       (_%__kont145360145361%_
                                        _%$%tl6181861876%_
                                        _%$%hd6181761874%_))))))
                          (if (gx#stx-pair? _%__stx145356145357%_)
                              (let ((_%$%e6181661871%_
                                     (gx#syntax-e _%__stx145356145357%_)))
                                (let ((_%$%tl6181861876%_
                                       (##cdr _%$%e6181661871%_))
                                      (_%$%hd6181761874%_
                                       (##car _%$%e6181661871%_)))
                                  (if (gx#stx-pair? _%$%tl6181861876%_)
                                      (let ((_%$%e6181961879%_
                                             (gx#syntax-e _%$%tl6181861876%_)))
                                        (let ((_%$%tl6182161884%_
                                               (##cdr _%$%e6181961879%_))
                                              (_%$%hd6182061882%_
                                               (##car _%$%e6181961879%_)))
                                          (_%__match145375145376%_
                                           _%$%e6181661871%_
                                           _%$%hd6181761874%_
                                           _%$%tl6181861876%_
                                           _%$%e6181961879%_
                                           _%$%hd6182061882%_
                                           _%$%tl6182161884%_)))
                                      (_%__kont145360145361%_
                                       _%$%tl6181861876%_
                                       _%$%hd6181761874%_))))
                              (_%__kont145362145363%_))))))))
          (for-each
           (lambda (_%formal61800%_)
             (let* ((_%contract61802%_
                     (##structure-ref
                      _%formal61800%_
                      '4
                      gerbil/core/contract~TypeInfo#procedure-formal-info::t
                      '#f))
                    (_%$e61804%_
                     (##structure-ref
                      _%formal61800%_
                      '2
                      gerbil/core/contract~TypeInfo#procedure-formal-info::t
                      '#f)))
               (if (eq? 'repeat _%$e61804%_)
                   (if (let ()
                         (declare (not safe))
                         (_%contains?61797%_ _%contract61802%_))
                       '#!void
                       (gx#raise-syntax-error
                        '#f
                        '"Repeated type must contain the variadic parameter"
                        _%stx61793%_
                        _%contract61802%_))
                   (if (eq? 'required _%$e61804%_)
                       (begin
                         (if (##structure-ref
                              _%formal61800%_
                              '3
                              gerbil/core/contract~TypeInfo#procedure-formal-info::t
                              '#f)
                             (gx#raise-syntax-error
                              '#f
                              '"Unexpected keyword in a variadic signature"
                              _%stx61793%_)
                             '#!void)
                         (let ()
                           (declare (not safe))
                           (_%check61798%_ _%contract61802%_)))
                       (gx#raise-syntax-error
                        '#f
                        '"Expected positional arguments in a variadic signature"
                        _%stx61793%_)))))
           (##structure-ref
            _%arm61794%_
            '1
            gerbil/core/contract~TypeInfo#procedure-arm-info::t
            '#f))
          (let ((__tmp157641
                 (##structure-ref
                  _%arm61794%_
                  '2
                  gerbil/core/contract~TypeInfo#procedure-arm-info::t
                  '#f)))
            (declare (not safe))
            (_%check61798%_ __tmp157641)))))
    (define gerbil/core/contract~TypeInfo#restore-quantified-type
      (lambda (_%names61790%_ _%signature61791%_)
        (let ((__obj157395
               (##structure
                gerbil/core/contract~TypeInfo#quantified-type-info::t
                '#f
                '#f)))
          (##unchecked-structure-set!
           __obj157395
           (gerbil/core/contract~TypeInfo#type-parameter-bindings
            (gx#syntax->list _%names61790%_))
           '1
           '#f
           '#f)
          (##unchecked-structure-set!
           __obj157395
           _%signature61791%_
           '2
           '#f
           '#f)
          __obj157395)))
    (define gerbil/core/contract~TypeInfo#quantified-type-info:::type
      (lambda (_%self61786%_)
        (let ((_%bindings61788%_
               (let ((__obj157396 _%self61786%_))
                 (if (##structure-direct-instance-of?
                      __obj157396
                      'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                     (##unchecked-structure-ref __obj157396 '1 '#f '#f)
                     (class-slot-ref
                      gerbil/core/contract~TypeInfo#quantified-type-info::t
                      __obj157396
                      'bindings)))))
          (cons 'forall
                (cons (map cdr _%bindings61788%_)
                      (cons (##structure
                             gerbil/core/contract~TypeInfo#scoped-signature::t
                             _%bindings61788%_
                             (let ((__obj157397 _%self61786%_))
                               (if (##structure-direct-instance-of?
                                    __obj157397
                                    'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                                   (##unchecked-structure-ref
                                    __obj157397
                                    '2
                                    '#f
                                    '#f)
                                   (class-slot-ref
                                    gerbil/core/contract~TypeInfo#quantified-type-info::t
                                    __obj157397
                                    'signature))))
                            '()))))))
    (define gerbil/core/contract~TypeInfo#quantified-type-info:::type::specialize
      (lambda (__klass145095 __method-table145096)
        (if (subclass?
             __klass145095
             gerbil/core/contract~TypeInfo#quantified-type-info::t)
            (let ((__signature145097
                   (let ((__slot145099
                          (class-slot-offset __klass145095 'signature)))
                     (if __slot145099
                         __slot145099
                         (error '"Unknown slot" 'signature))))
                  (__bindings145098
                   (let ((__slot145100
                          (class-slot-offset __klass145095 'bindings)))
                     (if __slot145100
                         __slot145100
                         (error '"Unknown slot" 'bindings)))))
              (lambda (_%self61786%_)
                (let ((_%bindings61788%_
                       (##unchecked-structure-ref
                        _%self61786%_
                        __bindings145098
                        '#f
                        '#f)))
                  (cons 'forall
                        (cons (map cdr _%bindings61788%_)
                              (cons (##structure
                                     gerbil/core/contract~TypeInfo#scoped-signature::t
                                     _%bindings61788%_
                                     (##unchecked-structure-ref
                                      _%self61786%_
                                      __signature145097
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
      (lambda (_%self61660%_ _%project61661%_)
        (call-with-parameters
         (lambda ()
           (call-method
            (##structure-ref
             _%self61660%_
             '2
             gerbil/core/contract~TypeInfo#scoped-signature::t
             '#f)
            ':cast-signature
            _%project61661%_))
         gerbil/core/contract~TypeInfo#current-type-bindings
         (append (##structure-ref
                  _%self61660%_
                  '1
                  gerbil/core/contract~TypeInfo#scoped-signature::t
                  '#f)
                 (let ()
                   (declare (not safe))
                   (gerbil/core/contract~TypeInfo#current-type-bindings))))))
    (define gerbil/core/contract~TypeInfo#scoped-signature:::cast-signature::specialize
      (lambda (__klass145101 __method-table145102)
        (if (subclass?
             __klass145101
             gerbil/core/contract~TypeInfo#scoped-signature::t)
            (let ((__signature145103
                   (let ((__slot145105
                          (class-slot-offset __klass145101 'signature)))
                     (if __slot145105
                         __slot145105
                         (error '"Unknown slot" 'signature))))
                  (__bindings145104
                   (let ((__slot145106
                          (class-slot-offset __klass145101 'bindings)))
                     (if __slot145106
                         __slot145106
                         (error '"Unknown slot" 'bindings)))))
              (lambda (_%self61660%_ _%project61661%_)
                (call-with-parameters
                 (lambda ()
                   (call-method
                    (##unchecked-structure-ref
                     _%self61660%_
                     __signature145103
                     '#f
                     '#f)
                    ':cast-signature
                    _%project61661%_))
                 gerbil/core/contract~TypeInfo#current-type-bindings
                 (append (##unchecked-structure-ref
                          _%self61660%_
                          __bindings145104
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
      (lambda (_%self61525%_ _%compact?61526%_)
        (cons '%#call
              (cons (cons '%#ref
                          (cons gerbil/core/contract~TypeInfo#_g157642_ '()))
                    (cons (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                           (gerbil/core/contract~TypeInfo#parameter-syntax
                            (let ((__obj157398 _%self61525%_))
                              (if (##structure-direct-instance-of?
                                   __obj157398
                                   'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                                  (##unchecked-structure-ref
                                   __obj157398
                                   '1
                                   '#f
                                   '#f)
                                  (class-slot-ref
                                   gerbil/core/contract~TypeInfo#quantified-type-info::t
                                   __obj157398
                                   'bindings))))
                           '#f)
                          (cons (call-method
                                 (let ((__obj157399 _%self61525%_))
                                   (if (##structure-direct-instance-of?
                                        __obj157399
                                        'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                                       (##unchecked-structure-ref
                                        __obj157399
                                        '2
                                        '#f
                                        '#f)
                                       (class-slot-ref
                                        gerbil/core/contract~TypeInfo#quantified-type-info::t
                                        __obj157399
                                        'signature)))
                                 ':repr
                                 _%compact?61526%_)
                                '()))))))
    (define gerbil/core/contract~TypeInfo#quantified-type-info:::repr__0
      (lambda (_%self61531%_)
        (let ((_%compact?61533%_ '#t))
          (gerbil/core/contract~TypeInfo#quantified-type-info:::repr__%
           _%self61531%_
           _%compact?61533%_))))
    (define gerbil/core/contract~TypeInfo#quantified-type-info:::repr
      (lambda (_g157643_ #!optional (_g157644_ '#!missing-argument))
        (cond ((##eq? _g157644_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#quantified-type-info:::repr__0
                _g157643_))
              (else
               (gerbil/core/contract~TypeInfo#quantified-type-info:::repr__%
                _g157643_
                _g157644_)))))
    (define gerbil/core/contract~TypeInfo#quantified-type-info:::repr::specialize
      (lambda (__klass145107 __method-table145108)
        (if (subclass?
             __klass145107
             gerbil/core/contract~TypeInfo#quantified-type-info::t)
            (let ((__signature145109
                   (let ((__slot145111
                          (class-slot-offset __klass145107 'signature)))
                     (if __slot145111
                         __slot145111
                         (error '"Unknown slot" 'signature))))
                  (__bindings145110
                   (let ((__slot145112
                          (class-slot-offset __klass145107 'bindings)))
                     (if __slot145112
                         __slot145112
                         (error '"Unknown slot" 'bindings)))))
              (let ((_%$%opt-lambda6152361528%_
                     (lambda (_%self61525%_ _%compact?61526%_)
                       (cons '%#call
                             (cons (cons '%#ref
                                         (cons gerbil/core/contract~TypeInfo#_g157642_
                                               '()))
                                   (cons (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                                          (gerbil/core/contract~TypeInfo#parameter-syntax
                                           (##unchecked-structure-ref
                                            _%self61525%_
                                            __bindings145110
                                            '#f
                                            '#f))
                                          '#f)
                                         (cons (call-method
                                                (##unchecked-structure-ref
                                                 _%self61525%_
                                                 __signature145109
                                                 '#f
                                                 '#f)
                                                ':repr
                                                _%compact?61526%_)
                                               '())))))))
                (lambda (_g157645_ #!optional (_g157646_ '#!missing-argument))
                  (cond ((##eq? _g157646_ '#!missing-argument)
                         ((lambda (_%self61531%_)
                            (let ((_%compact?61533%_ '#t))
                              (declare (not safe))
                              (_%$%opt-lambda6152361528%_
                               _%self61531%_
                               _%compact?61533%_)))
                          _g157645_))
                        (else
                         ((lambda (_%self61535%_ _%compact?61536%_)
                            (let ()
                              (declare (not safe))
                              (_%$%opt-lambda6152361528%_
                               _%self61535%_
                               _%compact?61536%_)))
                          _g157645_
                          _g157646_))))))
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
      (lambda _%$args61399%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#interface-method-type-info::t
               _%$args61399%_)))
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
      (lambda _%$args61396%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#type-macro::t
               _%$args61396%_)))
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
      (lambda (_%self61393%_ _%stx61394%_)
        ((let ((__obj157402 _%self61393%_))
           (if (##structure-direct-instance-of?
                __obj157402
                'gerbil/core/contract~TypeInfo#type-macro::t)
               (##unchecked-structure-ref __obj157402 '1 '#f '#f)
               (class-slot-ref
                gerbil/core/contract~TypeInfo#type-macro::t
                __obj157402
                'transformer)))
         _%stx61394%_)))
    (define gerbil/core/contract~TypeInfo#type-macro::apply-type-expander::specialize
      (lambda (__klass145113 __method-table145114)
        (if (subclass?
             __klass145113
             gerbil/core/contract~TypeInfo#type-macro::t)
            (let ((__transformer145115
                   (let ((__slot145116
                          (class-slot-offset __klass145113 'transformer)))
                     (if __slot145116
                         __slot145116
                         (error '"Unknown slot" 'transformer)))))
              (lambda (_%self61393%_ _%stx61394%_)
                ((##unchecked-structure-ref
                  _%self61393%_
                  __transformer145115
                  '#f
                  '#f)
                 _%stx61394%_)))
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
      (lambda (_%self61268%_ _%stx61269%_)
        (if (gx#stx-pair? _%stx61269%_)
            (gx#raise-syntax-error
             '#f
             '"This type takes no arguments; use its name"
             _%stx61269%_)
            '#!void)
        _%self61268%_))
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
      (lambda (_%_60900%_) '(rigid)))
    (bind-method!
     gerbil/core/contract~TypeInfo#type-parameter-info::t
     ':type
     gerbil/core/contract~TypeInfo#type-parameter-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#type-parameter-info:::runtime-type
      (lambda (_%_60776%_) (gx#datum->syntax '#f ':t)))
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
      (lambda _%$args60651%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#union-type-info::t
               _%$args60651%_)))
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
      (lambda _%$args60526%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#values-type-info::t
               _%$args60526%_)))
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
      (lambda (_%components60402%_)
        (if (and (pair? _%components60402%_)
                 (null? (##cdr _%components60402%_)))
            (##car _%components60402%_)
            (let ((__obj157405
                   (##structure
                    gerbil/core/contract~TypeInfo#values-type-info::t
                    '#f)))
              (##unchecked-structure-set!
               __obj157405
               _%components60402%_
               '1
               '#f
               '#f)
              __obj157405))))
    (define gerbil/core/contract~TypeInfo#values-type-info:::type
      (lambda (_%self60400%_)
        (cons 'values
              (let ((__obj157406 _%self60400%_))
                (if (##structure-direct-instance-of?
                     __obj157406
                     'gerbil/core/contract~TypeInfo#values-type-info::t)
                    (##unchecked-structure-ref __obj157406 '1 '#f '#f)
                    (class-slot-ref
                     gerbil/core/contract~TypeInfo#values-type-info::t
                     __obj157406
                     'components))))))
    (define gerbil/core/contract~TypeInfo#values-type-info:::type::specialize
      (lambda (__klass145117 __method-table145118)
        (if (subclass?
             __klass145117
             gerbil/core/contract~TypeInfo#values-type-info::t)
            (let ((__components145119
                   (let ((__slot145120
                          (class-slot-offset __klass145117 'components)))
                     (if __slot145120
                         __slot145120
                         (error '"Unknown slot" 'components)))))
              (lambda (_%self60400%_)
                (cons 'values
                      (##unchecked-structure-ref
                       _%self60400%_
                       __components145119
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
      (lambda (_%self60274%_)
        (cons '%#call
              (cons (cons '%#ref
                          (cons gerbil/core/contract~TypeInfo#_g157647_ '()))
                    (cons (cons '%#call
                                (cons (cons '%#ref
                                            (cons gerbil/core/contract~TypeInfo#_g157648_
                                                  '()))
                                      (map (lambda (_%type60276%_)
                                             (call-method
                                              _%type60276%_
                                              ':repr))
                                           (let ((__obj157407 _%self60274%_))
                                             (if (##structure-direct-instance-of?
                                                  __obj157407
                                                  'gerbil/core/contract~TypeInfo#values-type-info::t)
                                                 (##unchecked-structure-ref
                                                  __obj157407
                                                  '1
                                                  '#f
                                                  '#f)
                                                 (class-slot-ref
                                                  gerbil/core/contract~TypeInfo#values-type-info::t
                                                  __obj157407
                                                  'components))))))
                          '())))))
    (define gerbil/core/contract~TypeInfo#values-type-info:::repr::specialize
      (lambda (__klass145121 __method-table145122)
        (if (subclass?
             __klass145121
             gerbil/core/contract~TypeInfo#values-type-info::t)
            (let ((__components145123
                   (let ((__slot145124
                          (class-slot-offset __klass145121 'components)))
                     (if __slot145124
                         __slot145124
                         (error '"Unknown slot" 'components)))))
              (lambda (_%self60274%_)
                (cons '%#call
                      (cons (cons '%#ref
                                  (cons gerbil/core/contract~TypeInfo#_g157647_
                                        '()))
                            (cons (cons '%#call
                                        (cons (cons '%#ref
                                                    (cons gerbil/core/contract~TypeInfo#_g157648_
                                                          '()))
                                              (map (lambda (_%type60276%_)
                                                     (call-method
                                                      _%type60276%_
                                                      ':repr))
                                                   (##unchecked-structure-ref
                                                    _%self60274%_
                                                    __components145123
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
      (lambda (_%self60150%_) (call-method _%self60150%_ ':repr)))
    (define gerbil/core/contract~TypeInfo#values-type-info:::type-initializer::specialize
      (lambda (__klass145125 __method-table145126)
        (let ((__:repr145127
               (make-promise
                (lambda ()
                  (let ((__method145128
                         (symbolic-table-ref __method-table145126 ':repr '#f)))
                    (if __method145128
                        __method145128
                        (error '"Missing method" ':repr)))))))
          (lambda (_%self60150%_) ((force __:repr145127) _%self60150%_)))))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#values-type-info:::type-initializer
     gerbil/core/contract~TypeInfo#values-type-info:::type-initializer::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#values-type-info::t
     ':type-initializer
     gerbil/core/contract~TypeInfo#values-type-info:::type-initializer
     '#f)
    (define gerbil/core/contract~TypeInfo#values-type-info:::runtime-type
      (lambda (_%_60026%_) (gx#datum->syntax '#f ':values)))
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
      (lambda _%$args59901%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#type-operation::t
               _%$args59901%_)))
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
      (lambda _%$args59898%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#type-constructor-info::t
               _%$args59898%_)))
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
      (lambda _%$args59895%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#template-info::t
               _%$args59895%_)))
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
      (lambda (_%family59892%_ _%index59893%_)
        (make-symbol
         _%family59892%_
         '"::check-argument-"
         (number->string _%index59893%_))))
    (define gerbil/core/contract~TypeInfo#slot-set-selector
      (lambda (_%slot59890%_) (make-symbol 'slot-set! '"::" _%slot59890%_)))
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
      (lambda _%$args59887%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#construction-result::t
               _%$args59887%_)))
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
      (lambda (_%self59884%_ _%stx59885%_)
        (gerbil/core/contract~TypeInfo#expand-type-value
         _%self59884%_
         _%stx59885%_)
        (##structure-ref
         _%self59884%_
         '1
         gerbil/core/contract~TypeInfo#construction-result::t
         '#f)))
    (define gerbil/core/contract~TypeInfo#construction-result::apply-type-expander::specialize
      (lambda (__klass145129 __method-table145130)
        (if (subclass?
             __klass145129
             gerbil/core/contract~TypeInfo#construction-result::t)
            (let ((__type145131
                   (let ((__slot145132
                          (class-slot-offset __klass145129 'type)))
                     (if __slot145132
                         __slot145132
                         (error '"Unknown slot" 'type)))))
              (lambda (_%self59884%_ _%stx59885%_)
                (gerbil/core/contract~TypeInfo#expand-type-value
                 _%self59884%_
                 _%stx59885%_)
                (##unchecked-structure-ref
                 _%self59884%_
                 __type145131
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
      (lambda (_%self59653%_ _%stx59654%_)
        (let* ((_%$%g5965659666%_
                (lambda (_%$%g5965759663%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g5965759663%_)))
               (_%$%g5965559759%_
                (lambda (_%$%g5965759669%_)
                  (if (gx#stx-pair? _%$%g5965759669%_)
                      (let ((_%$%e5965959671%_
                             (gx#syntax-e _%$%g5965759669%_)))
                        (let ((_%$%hd5966059674%_ (##car _%$%e5965959671%_))
                              (_%$%tl5966159676%_ (##cdr _%$%e5965959671%_)))
                          (let* ((_%$%g5969059708%_
                                  (lambda (_%$%g5969159705%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g5969159705%_)))
                                 (_%$%g5968959756%_
                                  (lambda (_%$%g5969159711%_)
                                    (if (gx#stx-pair? _%$%g5969159711%_)
                                        (let ((_%$%e5969559713%_
                                               (gx#syntax-e
                                                _%$%g5969159711%_)))
                                          (let ((_%$%hd5969659716%_
                                                 (##car _%$%e5969559713%_))
                                                (_%$%tl5969759718%_
                                                 (##cdr _%$%e5969559713%_)))
                                            (if (gx#stx-pair?
                                                 _%$%tl5969759718%_)
                                                (let ((_%$%e5969859721%_
                                                       (gx#syntax-e
                                                        _%$%tl5969759718%_)))
                                                  (let ((_%$%hd5969959724%_
                                                         (##car _%$%e5969859721%_))
                                                        (_%$%tl5970059726%_
                                                         (##cdr _%$%e5969859721%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl5970059726%_)
                                                        (let ((_%$%e5970159729%_
                                                               (gx#syntax-e
                                                                _%$%tl5970059726%_)))
                                                          (let ((_%$%hd5970259732%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e5970159729%_))
                        (_%$%tl5970359734%_ (##cdr _%$%e5970159729%_)))
                    (if (gx#stx-null? _%$%tl5970359734%_)
                        (cons _%$%hd5969959724%_
                              (cons (cons _%$%hd5969659716%_
                                          _%$%tl5966159676%_)
                                    (cons _%$%hd5970259732%_ '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g5969059708%_ _%$%g5969159711%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g5969059708%_ _%$%g5969159711%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g5969059708%_
                                                   _%$%g5969159711%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g5969059708%_
                                           _%$%g5969159711%_)))))
                                 (__tmp157649
                                  (list (##structure-ref
                                         _%self59653%_
                                         '2
                                         gerbil/core/contract~TypeInfo#construction-result::t
                                         '#f)
                                        (##structure-ref
                                         _%self59653%_
                                         '3
                                         gerbil/core/contract~TypeInfo#construction-result::t
                                         '#f)
                                        (##structure-ref
                                         _%self59653%_
                                         '1
                                         gerbil/core/contract~TypeInfo#construction-result::t
                                         '#f))))
                            (declare (not safe))
                            (_%$%g5968959756%_ __tmp157649))))
                      (let ()
                        (declare (not safe))
                        (_%$%g5965659666%_ _%$%g5965759669%_))))))
          (declare (not safe))
          (_%$%g5965559759%_ _%stx59654%_))))
    (define gerbil/core/contract~TypeInfo#construction-result::apply-macro-expander::specialize
      (lambda (__klass145133 __method-table145134)
        (if (subclass?
             __klass145133
             gerbil/core/contract~TypeInfo#construction-result::t)
            (let ((__constructor145135
                   (let ((__slot145138
                          (class-slot-offset __klass145133 'constructor)))
                     (if __slot145138
                         __slot145138
                         (error '"Unknown slot" 'constructor))))
                  (__type145136
                   (let ((__slot145139
                          (class-slot-offset __klass145133 'type)))
                     (if __slot145139
                         __slot145139
                         (error '"Unknown slot" 'type))))
                  (__assertion145137
                   (let ((__slot145140
                          (class-slot-offset __klass145133 'assertion)))
                     (if __slot145140
                         __slot145140
                         (error '"Unknown slot" 'assertion)))))
              (lambda (_%self59653%_ _%stx59654%_)
                (let* ((_%$%g5965659666%_
                        (lambda (_%$%g5965759663%_)
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%$%g5965759663%_)))
                       (_%$%g5965559759%_
                        (lambda (_%$%g5965759669%_)
                          (if (gx#stx-pair? _%$%g5965759669%_)
                              (let ((_%$%e5965959671%_
                                     (gx#syntax-e _%$%g5965759669%_)))
                                (let ((_%$%hd5966059674%_
                                       (##car _%$%e5965959671%_))
                                      (_%$%tl5966159676%_
                                       (##cdr _%$%e5965959671%_)))
                                  (let* ((_%$%g5969059708%_
                                          (lambda (_%$%g5969159705%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g5969159705%_)))
                                         (_%$%g5968959756%_
                                          (lambda (_%$%g5969159711%_)
                                            (if (gx#stx-pair?
                                                 _%$%g5969159711%_)
                                                (let ((_%$%e5969559713%_
                                                       (gx#syntax-e
                                                        _%$%g5969159711%_)))
                                                  (let ((_%$%hd5969659716%_
                                                         (##car _%$%e5969559713%_))
                                                        (_%$%tl5969759718%_
                                                         (##cdr _%$%e5969559713%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl5969759718%_)
                                                        (let ((_%$%e5969859721%_
                                                               (gx#syntax-e
                                                                _%$%tl5969759718%_)))
                                                          (let ((_%$%hd5969959724%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e5969859721%_))
                        (_%$%tl5970059726%_ (##cdr _%$%e5969859721%_)))
                    (if (gx#stx-pair? _%$%tl5970059726%_)
                        (let ((_%$%e5970159729%_
                               (gx#syntax-e _%$%tl5970059726%_)))
                          (let ((_%$%hd5970259732%_ (##car _%$%e5970159729%_))
                                (_%$%tl5970359734%_ (##cdr _%$%e5970159729%_)))
                            (if (gx#stx-null? _%$%tl5970359734%_)
                                (cons _%$%hd5969959724%_
                                      (cons (cons _%$%hd5969659716%_
                                                  _%$%tl5966159676%_)
                                            (cons _%$%hd5970259732%_ '())))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g5969059708%_ _%$%g5969159711%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g5969059708%_ _%$%g5969159711%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g5969059708%_ _%$%g5969159711%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g5969059708%_
                                                   _%$%g5969159711%_)))))
                                         (__tmp157650
                                          (list (##unchecked-structure-ref
                                                 _%self59653%_
                                                 __constructor145135
                                                 '#f
                                                 '#f)
                                                (##unchecked-structure-ref
                                                 _%self59653%_
                                                 __assertion145137
                                                 '#f
                                                 '#f)
                                                (##unchecked-structure-ref
                                                 _%self59653%_
                                                 __type145136
                                                 '#f
                                                 '#f))))
                                    (declare (not safe))
                                    (_%$%g5968959756%_ __tmp157650))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5965659666%_ _%$%g5965759669%_))))))
                  (declare (not safe))
                  (_%$%g5965559759%_ _%stx59654%_))))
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
      (lambda _%$args59528%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#default-type-constructor-info::t
               _%$args59528%_)))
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
      (lambda _%$args59525%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#type-application-info::t
               _%$args59525%_)))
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
      (lambda (_%type59523%_)
        (if (##structure-instance-of?
             _%type59523%_
             'gerbil/core/contract~TypeInfo#type-application-info::t)
            (##structure-instance-of?
             (##unchecked-structure-ref _%type59523%_ '2 '#f '#f)
             'gerbil/core/contract~TypeInfo#template-info::t)
            '#f)))
    (define gerbil/core/contract~TypeInfo#apply-type-constructor
      (lambda (_%id59518%_ _%constructor59519%_ _%runtime59520%_ _%args59521%_)
        (if (and (##structure-ref
                  _%constructor59519%_
                  '5
                  gerbil/core/contract~TypeInfo#type-constructor-info::t
                  '#f)
                 (##structure-instance-of?
                  (car _%args59521%_)
                  'gerbil/core/contract~TypeInfo#type-application-info::t)
                 (eq? _%id59518%_
                      (##structure-ref
                       (car _%args59521%_)
                       '1
                       gerbil/core/contract~TypeInfo#type-application-info::t
                       '#f)))
            (car _%args59521%_)
            (##structure
             gerbil/core/contract~TypeInfo#type-application-info::t
             _%id59518%_
             _%constructor59519%_
             _%runtime59520%_
             _%args59521%_))))
    (define gerbil/core/contract~TypeInfo#type-application-info::apply-type-expander
      gerbil/core/contract~TypeInfo#expand-type-value)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#type-application-info::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#type-application-info:::type
      (lambda (_%self59391%_)
        (let ((_%id59393%_
               (##structure-ref
                _%self59391%_
                '1
                gerbil/core/contract~TypeInfo#type-application-info::t
                '#f))
              (_%law59394%_
               (##structure-ref
                (##structure-ref
                 _%self59391%_
                 '2
                 gerbil/core/contract~TypeInfo#type-application-info::t
                 '#f)
                '5
                gerbil/core/contract~TypeInfo#type-constructor-info::t
                '#f)))
          (cons 'application
                (cons (if _%law59394%_
                          (cons 'flatten
                                (cons _%law59394%_ (cons _%id59393%_ '())))
                          _%id59393%_)
                      (cons (##structure-ref
                             _%self59391%_
                             '3
                             gerbil/core/contract~TypeInfo#type-application-info::t
                             '#f)
                            (##structure-ref
                             _%self59391%_
                             '4
                             gerbil/core/contract~TypeInfo#type-application-info::t
                             '#f)))))))
    (define gerbil/core/contract~TypeInfo#type-application-info:::type::specialize
      (lambda (__klass145141 __method-table145142)
        (if (subclass?
             __klass145141
             gerbil/core/contract~TypeInfo#type-application-info::t)
            (let ((__arguments145143
                   (let ((__slot145147
                          (class-slot-offset __klass145141 'arguments)))
                     (if __slot145147
                         __slot145147
                         (error '"Unknown slot" 'arguments))))
                  (__constructor145144
                   (let ((__slot145148
                          (class-slot-offset __klass145141 'constructor)))
                     (if __slot145148
                         __slot145148
                         (error '"Unknown slot" 'constructor))))
                  (__id145145
                   (let ((__slot145149 (class-slot-offset __klass145141 'id)))
                     (if __slot145149
                         __slot145149
                         (error '"Unknown slot" 'id))))
                  (__runtime145146
                   (let ((__slot145150
                          (class-slot-offset __klass145141 'runtime)))
                     (if __slot145150
                         __slot145150
                         (error '"Unknown slot" 'runtime)))))
              (lambda (_%self59391%_)
                (let ((_%id59393%_
                       (##unchecked-structure-ref
                        _%self59391%_
                        __id145145
                        '#f
                        '#f))
                      (_%law59394%_
                       (##structure-ref
                        (##unchecked-structure-ref
                         _%self59391%_
                         __constructor145144
                         '#f
                         '#f)
                        '5
                        gerbil/core/contract~TypeInfo#type-constructor-info::t
                        '#f)))
                  (cons 'application
                        (cons (if _%law59394%_
                                  (cons 'flatten
                                        (cons _%law59394%_
                                              (cons _%id59393%_ '())))
                                  _%id59393%_)
                              (cons (##unchecked-structure-ref
                                     _%self59391%_
                                     __runtime145146
                                     '#f
                                     '#f)
                                    (##unchecked-structure-ref
                                     _%self59391%_
                                     __arguments145143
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
      (lambda (_%self59261%_)
        (let ((_%family59263%_
               (##structure-ref
                _%self59261%_
                '1
                gerbil/core/contract~TypeInfo#type-application-info::t
                '#f)))
          (map (lambda (_%op59265%_)
                 (let ((_%value59267%_
                        (##structure-ref
                         _%op59265%_
                         '4
                         gerbil/core/contract~TypeInfo#type-operation::t
                         '#f)))
                   (cons (##structure-ref
                          _%op59265%_
                          '1
                          gerbil/core/contract~TypeInfo#type-operation::t
                          '#f)
                         (cons (if _%value59267%_ 'call-argument 'call-result)
                               (cons (##structure-ref
                                      _%op59265%_
                                      '2
                                      gerbil/core/contract~TypeInfo#type-operation::t
                                      '#f)
                                     (cons 'component
                                           (cons _%family59263%_
                                                 (cons (##structure-ref
                                                        _%op59265%_
                                                        '3
                                                        gerbil/core/contract~TypeInfo#type-operation::t
                                                        '#f)
                                                       (cons (##structure-ref
                                                              _%op59265%_
                                                              '5
                                                              gerbil/core/contract~TypeInfo#type-operation::t
                                                              '#f)
                                                             (if _%value59267%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%value59267%_ '())
                         '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
               (##structure-ref
                (##structure-ref
                 _%self59261%_
                 '2
                 gerbil/core/contract~TypeInfo#type-application-info::t
                 '#f)
                '6
                gerbil/core/contract~TypeInfo#type-constructor-info::t
                '#f)))))
    (define gerbil/core/contract~TypeInfo#type-application-info:::type-operation-rules::specialize
      (lambda (__klass145151 __method-table145152)
        (if (subclass?
             __klass145151
             gerbil/core/contract~TypeInfo#type-application-info::t)
            (let ((__constructor145153
                   (let ((__slot145155
                          (class-slot-offset __klass145151 'constructor)))
                     (if __slot145155
                         __slot145155
                         (error '"Unknown slot" 'constructor))))
                  (__id145154
                   (let ((__slot145156 (class-slot-offset __klass145151 'id)))
                     (if __slot145156
                         __slot145156
                         (error '"Unknown slot" 'id)))))
              (lambda (_%self59261%_)
                (let ((_%family59263%_
                       (##unchecked-structure-ref
                        _%self59261%_
                        __id145154
                        '#f
                        '#f)))
                  (map (lambda (_%op59265%_)
                         (let ((_%value59267%_
                                (##structure-ref
                                 _%op59265%_
                                 '4
                                 gerbil/core/contract~TypeInfo#type-operation::t
                                 '#f)))
                           (cons (##structure-ref
                                  _%op59265%_
                                  '1
                                  gerbil/core/contract~TypeInfo#type-operation::t
                                  '#f)
                                 (cons (if _%value59267%_
                                           'call-argument
                                           'call-result)
                                       (cons (##structure-ref
                                              _%op59265%_
                                              '2
                                              gerbil/core/contract~TypeInfo#type-operation::t
                                              '#f)
                                             (cons 'component
                                                   (cons _%family59263%_
                                                         (cons (##structure-ref
                                                                _%op59265%_
                                                                '3
                                                                gerbil/core/contract~TypeInfo#type-operation::t
                                                                '#f)
                                                               (cons (##structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%op59265%_
                              '5
                              gerbil/core/contract~TypeInfo#type-operation::t
                              '#f)
                             (if _%value59267%_
                                 (cons _%value59267%_ '())
                                 '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                       (##structure-ref
                        (##unchecked-structure-ref
                         _%self59261%_
                         __constructor145153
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
      (lambda (_%self59137%_)
        (call-method
         (##structure-ref
          _%self59137%_
          '3
          gerbil/core/contract~TypeInfo#type-application-info::t
          '#f)
         ':runtime-type)))
    (define gerbil/core/contract~TypeInfo#type-application-info:::runtime-type::specialize
      (lambda (__klass145157 __method-table145158)
        (if (subclass?
             __klass145157
             gerbil/core/contract~TypeInfo#type-application-info::t)
            (let ((__runtime145159
                   (let ((__slot145160
                          (class-slot-offset __klass145157 'runtime)))
                     (if __slot145160
                         __slot145160
                         (error '"Unknown slot" 'runtime)))))
              (lambda (_%self59137%_)
                (call-method
                 (##unchecked-structure-ref
                  _%self59137%_
                  __runtime145159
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
      (lambda (_%self59009%_)
        (let ((_%name59011%_
               (##structure-ref
                (##structure-ref
                 _%self59009%_
                 '2
                 gerbil/core/contract~TypeInfo#type-application-info::t
                 '#f)
                '1
                gerbil/core/contract~TypeInfo#type-constructor-info::t
                '#f)))
          (cons '%#call
                (cons (cons '%#ref
                            (cons gerbil/core/contract~TypeInfo#_g157651_ '()))
                      (cons (cons '%#quote
                                  (cons (##structure-ref
                                         _%self59009%_
                                         '1
                                         gerbil/core/contract~TypeInfo#type-application-info::t
                                         '#f)
                                        '()))
                            (cons (cons '%#call
                                        (cons (cons '%#ref
                                                    (cons gerbil/core/contract~TypeInfo#_g157652_
                                                          '()))
                                              (cons (cons '%#quote-syntax
                                                          (cons _%name59011%_
                                                                '()))
                                                    '())))
                                  (cons (call-method
                                         (##structure-ref
                                          _%self59009%_
                                          '3
                                          gerbil/core/contract~TypeInfo#type-application-info::t
                                          '#f)
                                         ':repr)
                                        (cons (cons '%#call
                                                    (cons (cons '%#ref
                                                                (cons gerbil/core/contract~TypeInfo#_g157653_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '()))
                  (map (lambda (_%type59013%_)
                         (call-method _%type59013%_ ':repr))
                       (##structure-ref
                        _%self59009%_
                        '4
                        gerbil/core/contract~TypeInfo#type-application-info::t
                        '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))))))))
    (define gerbil/core/contract~TypeInfo#type-application-info:::repr::specialize
      (lambda (__klass145161 __method-table145162)
        (if (subclass?
             __klass145161
             gerbil/core/contract~TypeInfo#type-application-info::t)
            (let ((__arguments145163
                   (let ((__slot145167
                          (class-slot-offset __klass145161 'arguments)))
                     (if __slot145167
                         __slot145167
                         (error '"Unknown slot" 'arguments))))
                  (__constructor145164
                   (let ((__slot145168
                          (class-slot-offset __klass145161 'constructor)))
                     (if __slot145168
                         __slot145168
                         (error '"Unknown slot" 'constructor))))
                  (__id145165
                   (let ((__slot145169 (class-slot-offset __klass145161 'id)))
                     (if __slot145169
                         __slot145169
                         (error '"Unknown slot" 'id))))
                  (__runtime145166
                   (let ((__slot145170
                          (class-slot-offset __klass145161 'runtime)))
                     (if __slot145170
                         __slot145170
                         (error '"Unknown slot" 'runtime)))))
              (lambda (_%self59009%_)
                (let ((_%name59011%_
                       (##structure-ref
                        (##unchecked-structure-ref
                         _%self59009%_
                         __constructor145164
                         '#f
                         '#f)
                        '1
                        gerbil/core/contract~TypeInfo#type-constructor-info::t
                        '#f)))
                  (cons '%#call
                        (cons (cons '%#ref
                                    (cons gerbil/core/contract~TypeInfo#_g157651_
                                          '()))
                              (cons (cons '%#quote
                                          (cons (##unchecked-structure-ref
                                                 _%self59009%_
                                                 __id145165
                                                 '#f
                                                 '#f)
                                                '()))
                                    (cons (cons '%#call
                                                (cons (cons '%#ref
                                                            (cons gerbil/core/contract~TypeInfo#_g157652_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons (cons '%#quote-syntax (cons _%name59011%_ '())) '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (call-method
                                                 (##unchecked-structure-ref
                                                  _%self59009%_
                                                  __runtime145166
                                                  '#f
                                                  '#f)
                                                 ':repr)
                                                (cons (cons '%#call
                                                            (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons gerbil/core/contract~TypeInfo#_g157653_
                                      '()))
                          (map (lambda (_%type59013%_)
                                 (call-method _%type59013%_ ':repr))
                               (##unchecked-structure-ref
                                _%self59009%_
                                __arguments145163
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
      (lambda (_%self58885%_) (call-method _%self58885%_ ':repr)))
    (define gerbil/core/contract~TypeInfo#type-application-info:::type-initializer::specialize
      (lambda (__klass145171 __method-table145172)
        (let ((__:repr145173
               (make-promise
                (lambda ()
                  (let ((__method145174
                         (symbolic-table-ref __method-table145172 ':repr '#f)))
                    (if __method145174
                        __method145174
                        (error '"Missing method" ':repr)))))))
          (lambda (_%self58885%_) ((force __:repr145173) _%self58885%_)))))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#type-application-info:::type-initializer
     gerbil/core/contract~TypeInfo#type-application-info:::type-initializer::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     ':type-initializer
     gerbil/core/contract~TypeInfo#type-application-info:::type-initializer
     '#f)
    (define gerbil/core/contract~TypeInfo#runtime-type-info:::same-type?
      (lambda (_%self58760%_ _%other58761%_)
        (gerbil/core/contract~TypeInfo#same-type?
         _%self58760%_
         _%other58761%_)))
    (bind-method!
     gerbil/core/mop~MOP-2#runtime-type-info::t
     ':same-type?
     gerbil/core/contract~TypeInfo#runtime-type-info:::same-type?
     '#f)
    (define gerbil/core/contract~TypeInfo#type-application-info:::same-type?
      (lambda (_%self58635%_ _%other58636%_)
        (gerbil/core/contract~TypeInfo#same-type?
         _%self58635%_
         _%other58636%_)))
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     ':same-type?
     gerbil/core/contract~TypeInfo#type-application-info:::same-type?
     '#f)
    (define gerbil/core/contract~TypeInfo#same-type?
      (lambda (_%left58479%_ _%right58480%_)
        (letrec ((_%same-syntax?58482%_
                  (lambda (_%a58507%_ _%b58508%_)
                    (if (gx#identifier? _%a58507%_)
                        (if (gx#identifier? _%b58508%_)
                            (gx#free-identifier=? _%a58507%_ _%b58508%_)
                            '#f)
                        (if (gx#stx-pair? _%a58507%_)
                            (if (gx#stx-pair? _%b58508%_)
                                (if (let ((__tmp157655 (gx#stx-car _%a58507%_))
                                          (__tmp157654
                                           (gx#stx-car _%b58508%_)))
                                      (declare (not safe))
                                      (_%same-syntax?58482%_
                                       __tmp157655
                                       __tmp157654))
                                    (let ((__tmp157657 (gx#stx-cdr _%a58507%_))
                                          (__tmp157656
                                           (gx#stx-cdr _%b58508%_)))
                                      (declare (not safe))
                                      (_%same-syntax?58482%_
                                       __tmp157657
                                       __tmp157656))
                                    '#f)
                                '#f)
                            (equal? (gx#stx-e _%a58507%_)
                                    (gx#stx-e _%b58508%_)))))))
          (let ((_%$e58484%_ (eq? _%left58479%_ _%right58480%_)))
            (if _%$e58484%_
                _%$e58484%_
                (let ((_%$e58487%_
                       (if (##structure-instance-of?
                            _%left58479%_
                            'gerbil/core/contract~TypeInfo#type-application-info::t)
                           (if (##structure-instance-of?
                                _%right58480%_
                                'gerbil/core/contract~TypeInfo#type-application-info::t)
                               (if (eq? (##unchecked-structure-ref
                                         _%left58479%_
                                         '1
                                         '#f
                                         '#f)
                                        (##unchecked-structure-ref
                                         _%right58480%_
                                         '1
                                         '#f
                                         '#f))
                                   (andmap gerbil/core/contract~TypeInfo#same-type?
                                           (##unchecked-structure-ref
                                            _%left58479%_
                                            '4
                                            '#f
                                            '#f)
                                           (##unchecked-structure-ref
                                            _%right58480%_
                                            '4
                                            '#f
                                            '#f))
                                   '#f)
                               '#f)
                           '#f)))
                  (if _%$e58487%_
                      _%$e58487%_
                      (let ((_%$e58490%_
                             (if (let ()
                                   (declare (not safe))
                                   (class-instance?
                                    gerbil/core/mop~MOP-2#runtime-type-info::t
                                    _%left58479%_))
                                 (if (let ()
                                       (declare (not safe))
                                       (class-instance?
                                        gerbil/core/mop~MOP-2#runtime-type-info::t
                                        _%right58480%_))
                                     (eq? (let ((__obj157414 _%left58479%_))
                                            (if (##structure-direct-instance-of?
                                                 __obj157414
                                                 'gerbil/core#runtime-type-info::t)
                                                (##unchecked-structure-ref
                                                 __obj157414
                                                 '1
                                                 '#f
                                                 '#f)
                                                (unchecked-slot-ref
                                                 __obj157414
                                                 'id)))
                                          (let ((__obj157415 _%right58480%_))
                                            (if (##structure-direct-instance-of?
                                                 __obj157415
                                                 'gerbil/core#runtime-type-info::t)
                                                (##unchecked-structure-ref
                                                 __obj157415
                                                 '1
                                                 '#f
                                                 '#f)
                                                (unchecked-slot-ref
                                                 __obj157415
                                                 'id))))
                                     '#f)
                                 '#f)))
                        (if _%$e58490%_
                            _%$e58490%_
                            (let ((_%$e58493%_
                                   (if (let ()
                                         (declare (not safe))
                                         (class-instance?
                                          gerbil/core/contract~TypeInfo#fn-type-info::t
                                          _%left58479%_))
                                       (if (let ()
                                             (declare (not safe))
                                             (class-instance?
                                              gerbil/core/contract~TypeInfo#fn-type-info::t
                                              _%right58480%_))
                                           (let ((__tmp157659
                                                  (gerbil/core/contract~TypeInfo#signature-arms-syntax__%
                                                   _%left58479%_
                                                   '#f))
                                                 (__tmp157658
                                                  (gerbil/core/contract~TypeInfo#signature-arms-syntax__%
                                                   _%right58480%_
                                                   '#f)))
                                             (declare (not safe))
                                             (_%same-syntax?58482%_
                                              __tmp157659
                                              __tmp157658))
                                           '#f)
                                       '#f)))
                              (if _%$e58493%_
                                  _%$e58493%_
                                  (let ((_%$e58499%_
                                         (if (let ()
                                               (declare (not safe))
                                               (class-instance?
                                                gerbil/core/contract~TypeInfo#values-type-info::t
                                                _%left58479%_))
                                             (if (let ()
                                                   (declare (not safe))
                                                   (class-instance?
                                                    gerbil/core/contract~TypeInfo#values-type-info::t
                                                    _%right58480%_))
                                                 (let ((_%a58496%_
                                                        (let ((__obj157416
                                                               _%left58479%_))
                                                          (if (##structure-direct-instance-of?
                                                               __obj157416
                                                               'gerbil/core/contract~TypeInfo#values-type-info::t)
                                                              (##unchecked-structure-ref
                                                               __obj157416
                                                               '1
                                                               '#f
                                                               '#f)
                                                              (unchecked-slot-ref
                                                               __obj157416
                                                               'components))))
                                                       (_%b58497%_
                                                        (let ((__obj157417
                                                               _%right58480%_))
                                                          (if (##structure-direct-instance-of?
                                                               __obj157417
                                                               'gerbil/core/contract~TypeInfo#values-type-info::t)
                                                              (##unchecked-structure-ref
                                                               __obj157417
                                                               '1
                                                               '#f
                                                               '#f)
                                                              (unchecked-slot-ref
                                                               __obj157417
                                                               'components)))))
                                                   (if (##fx= (length _%a58496%_)
                                                              (length _%b58497%_))
                                                       (andmap gerbil/core/contract~TypeInfo#same-type?
                                                               _%a58496%_
                                                               _%b58497%_)
                                                       '#f))
                                                 '#f)
                                             '#f)))
                                    (if _%$e58499%_
                                        _%$e58499%_
                                        (if (let ()
                                              (declare (not safe))
                                              (class-instance?
                                               gerbil/core/contract~TypeInfo#union-type-info::t
                                               _%left58479%_))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (class-instance?
                                                   gerbil/core/contract~TypeInfo#union-type-info::t
                                                   _%right58480%_))
                                                (let ((_%a58502%_
                                                       (let ((__obj157418
                                                              _%left58479%_))
                                                         (if (##structure-direct-instance-of?
                                                              __obj157418
                                                              'gerbil/core/contract~TypeInfo#union-type-info::t)
                                                             (##unchecked-structure-ref
                                                              __obj157418
                                                              '1
                                                              '#f
                                                              '#f)
                                                             (unchecked-slot-ref
                                                              __obj157418
                                                              'members))))
                                                      (_%b58503%_
                                                       (let ((__obj157419
                                                              _%right58480%_))
                                                         (if (##structure-direct-instance-of?
                                                              __obj157419
                                                              'gerbil/core/contract~TypeInfo#union-type-info::t)
                                                             (##unchecked-structure-ref
                                                              __obj157419
                                                              '1
                                                              '#f
                                                              '#f)
                                                             (unchecked-slot-ref
                                                              __obj157419
                                                              'members)))))
                                                  (if (##fx= (length _%a58502%_)
                                                             (length _%b58503%_))
                                                      (andmap (lambda (_%t58505%_)
                                                                (member _%t58505%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%b58503%_
                                gerbil/core/contract~TypeInfo#same-type?))
                      _%a58502%_)
              '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#f)
                                            '#f))))))))))))))
    (define gerbil/core/contract~TypeInfo#union-of
      (lambda (_%types58464%_)
        (##call-with-current-continuation
         (lambda (_%return58466%_)
           (letrec ((_%add58468%_
                     (lambda (_%type58472%_ _%members58473%_)
                       (if (let ()
                             (declare (not safe))
                             (class-instance?
                              gerbil/core/contract~TypeInfo#union-type-info::t
                              _%type58472%_))
                           (foldl _%add58468%_
                                  _%members58473%_
                                  (let ((__obj157421 _%type58472%_))
                                    (if (##structure-direct-instance-of?
                                         __obj157421
                                         'gerbil/core/contract~TypeInfo#union-type-info::t)
                                        (##unchecked-structure-ref
                                         __obj157421
                                         '1
                                         '#f
                                         '#f)
                                        (unchecked-slot-ref
                                         __obj157421
                                         'members))))
                           (if (and (let ()
                                      (declare (not safe))
                                      (class-instance?
                                       gerbil/core/mop~MOP-2#class-type-info::t
                                       _%type58472%_))
                                    (eq? (let ((__obj157420 _%type58472%_))
                                           (if (##structure-direct-instance-of?
                                                __obj157420
                                                'gerbil/core#class-type-info::t)
                                               (##unchecked-structure-ref
                                                __obj157420
                                                '2
                                                '#f
                                                '#f)
                                               (unchecked-slot-ref
                                                __obj157420
                                                'id)))
                                         't))
                               (_%return58466%_ _%type58472%_)
                               (if (member _%type58472%_
                                           _%members58473%_
                                           gerbil/core/contract~TypeInfo#same-type?)
                                   _%members58473%_
                                   (cons _%type58472%_ _%members58473%_)))))))
             (let ((_%members58470%_ (foldl _%add58468%_ '() _%types58464%_)))
               (if (and (pair? _%members58470%_)
                        (null? (##cdr _%members58470%_)))
                   (##car _%members58470%_)
                   (let ((__obj157422
                          (##structure
                           gerbil/core/contract~TypeInfo#union-type-info::t
                           '#f)))
                     (##unchecked-structure-set!
                      __obj157422
                      (reverse! _%members58470%_)
                      '1
                      '#f
                      '#f)
                     __obj157422))))))))
    (define gerbil/core/contract~TypeInfo#nullable-base-type
      (lambda (_%type58453%_)
        (if (let ()
              (declare (not safe))
              (class-instance?
               gerbil/core/contract~TypeInfo#union-type-info::t
               _%type58453%_))
            (let* ((_%members58455%_
                    (let ((__obj157423 _%type58453%_))
                      (if (##structure-direct-instance-of?
                           __obj157423
                           'gerbil/core/contract~TypeInfo#union-type-info::t)
                          (##unchecked-structure-ref __obj157423 '1 '#f '#f)
                          (unchecked-slot-ref __obj157423 'members))))
                   (_%$%false-type5845658460%_
                    (find (lambda (_%member58458%_)
                            (if (let ()
                                  (declare (not safe))
                                  (class-instance?
                                   gerbil/core/mop~MOP-2#class-type-info::t
                                   _%member58458%_))
                                (eq? (let ((__obj157424 _%member58458%_))
                                       (if (##structure-direct-instance-of?
                                            __obj157424
                                            'gerbil/core#class-type-info::t)
                                           (##unchecked-structure-ref
                                            __obj157424
                                            '2
                                            '#f
                                            '#f)
                                           (unchecked-slot-ref
                                            __obj157424
                                            'id)))
                                     'false)
                                '#f))
                          _%members58455%_)))
              (if _%$%false-type5845658460%_
                  (let ((_%false-type58462%_ _%$%false-type5845658460%_))
                    (gerbil/core/contract~TypeInfo#union-of
                     (remq _%false-type58462%_ _%members58455%_)))
                  '#f))
            '#f)))
    (define gerbil/core/contract~TypeInfo#union-type-info:::type
      (lambda (_%self58445%_)
        (let ((_%$e58447%_
               (gerbil/core/contract~TypeInfo#nullable-base-type
                _%self58445%_)))
          (if _%$e58447%_
              (cons 'nullable (cons _%$e58447%_ '()))
              (cons 'union
                    (let ((__obj157425 _%self58445%_))
                      (if (##structure-direct-instance-of?
                           __obj157425
                           'gerbil/core/contract~TypeInfo#union-type-info::t)
                          (##unchecked-structure-ref __obj157425 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#union-type-info::t
                           __obj157425
                           'members))))))))
    (define gerbil/core/contract~TypeInfo#union-type-info:::type::specialize
      (lambda (__klass145175 __method-table145176)
        (if (subclass?
             __klass145175
             gerbil/core/contract~TypeInfo#union-type-info::t)
            (let ((__members145177
                   (let ((__slot145178
                          (class-slot-offset __klass145175 'members)))
                     (if __slot145178
                         __slot145178
                         (error '"Unknown slot" 'members)))))
              (lambda (_%self58445%_)
                (let ((_%$e58447%_
                       (gerbil/core/contract~TypeInfo#nullable-base-type
                        _%self58445%_)))
                  (if _%$e58447%_
                      (cons 'nullable (cons _%$e58447%_ '()))
                      (cons 'union
                            (##unchecked-structure-ref
                             _%self58445%_
                             __members145177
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
      (lambda (_%self58319%_)
        (cons '%#call
              (cons (cons '%#ref
                          (cons gerbil/core/contract~TypeInfo#_g157660_ '()))
                    (cons (cons '%#call
                                (cons (cons '%#ref
                                            (cons gerbil/core/contract~TypeInfo#_g157661_
                                                  '()))
                                      (map (lambda (_%type58321%_)
                                             (call-method
                                              _%type58321%_
                                              ':repr))
                                           (let ((__obj157426 _%self58319%_))
                                             (if (##structure-direct-instance-of?
                                                  __obj157426
                                                  'gerbil/core/contract~TypeInfo#union-type-info::t)
                                                 (##unchecked-structure-ref
                                                  __obj157426
                                                  '1
                                                  '#f
                                                  '#f)
                                                 (class-slot-ref
                                                  gerbil/core/contract~TypeInfo#union-type-info::t
                                                  __obj157426
                                                  'members))))))
                          '())))))
    (define gerbil/core/contract~TypeInfo#union-type-info:::repr::specialize
      (lambda (__klass145179 __method-table145180)
        (if (subclass?
             __klass145179
             gerbil/core/contract~TypeInfo#union-type-info::t)
            (let ((__members145181
                   (let ((__slot145182
                          (class-slot-offset __klass145179 'members)))
                     (if __slot145182
                         __slot145182
                         (error '"Unknown slot" 'members)))))
              (lambda (_%self58319%_)
                (cons '%#call
                      (cons (cons '%#ref
                                  (cons gerbil/core/contract~TypeInfo#_g157660_
                                        '()))
                            (cons (cons '%#call
                                        (cons (cons '%#ref
                                                    (cons gerbil/core/contract~TypeInfo#_g157661_
                                                          '()))
                                              (map (lambda (_%type58321%_)
                                                     (call-method
                                                      _%type58321%_
                                                      ':repr))
                                                   (##unchecked-structure-ref
                                                    _%self58319%_
                                                    __members145181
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
      (lambda (_%self58195%_) (call-method _%self58195%_ ':repr)))
    (define gerbil/core/contract~TypeInfo#union-type-info:::type-initializer::specialize
      (lambda (__klass145183 __method-table145184)
        (let ((__:repr145185
               (make-promise
                (lambda ()
                  (let ((__method145186
                         (symbolic-table-ref __method-table145184 ':repr '#f)))
                    (if __method145186
                        __method145186
                        (error '"Missing method" ':repr)))))))
          (lambda (_%self58195%_) ((force __:repr145185) _%self58195%_)))))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#union-type-info:::type-initializer
     gerbil/core/contract~TypeInfo#union-type-info:::type-initializer::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#union-type-info::t
     ':type-initializer
     gerbil/core/contract~TypeInfo#union-type-info:::type-initializer
     '#f)
    (define gerbil/core/contract~TypeInfo#runtime-type-info:::runtime-type
      (lambda (_%self58071%_)
        (let ((__obj157427 _%self58071%_))
          (if (##structure-direct-instance-of?
               __obj157427
               'gerbil/core#runtime-type-info::t)
              (##unchecked-structure-ref __obj157427 '4 '#f '#f)
              (class-slot-ref
               gerbil/core/mop~MOP-2#runtime-type-info::t
               __obj157427
               'type-identifier)))))
    (define gerbil/core/contract~TypeInfo#runtime-type-info:::runtime-type::specialize
      (lambda (__klass145187 __method-table145188)
        (if (subclass?
             __klass145187
             gerbil/core/mop~MOP-2#runtime-type-info::t)
            (let ((__type-identifier145189
                   (let ((__slot145190
                          (class-slot-offset __klass145187 'type-identifier)))
                     (if __slot145190
                         __slot145190
                         (error '"Unknown slot" 'type-identifier)))))
              (lambda (_%self58071%_)
                (##unchecked-structure-ref
                 _%self58071%_
                 __type-identifier145189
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
      (lambda (_%self57947%_) (gx#datum->syntax '#f ':procedure)))
    (bind-method!
     gerbil/core/contract~TypeInfo#procedure-type-info::t
     ':runtime-type
     gerbil/core/contract~TypeInfo#procedure-type-info:::runtime-type
     '#f)
    (define gerbil/core/contract~TypeInfo#local-signature-syntax?
      (lambda (_%e57814%_)
        (letrec* ((_%anchor57816%_
                   (gx#core-quote-syntax
                    'signature
                    '#f
                    (gx#current-expander-context)
                    '())))
          (let _%recur57818%_ ((_%e57820%_ _%e57814%_))
            (if (gx#identifier? _%e57820%_)
                (gx#bound-identifier=?
                 (gx#core-quote-syntax _%e57820%_)
                 (gx#datum->syntax _%anchor57816%_ (gx#stx-e _%e57820%_)))
                (if (gx#stx-pair? _%e57820%_)
                    (gx#stx-andmap _%recur57818%_ _%e57820%_)
                    '#t))))))
    (define gerbil/core/contract~TypeInfo#local-signature-syntax
      (lambda (_%datum57812%_)
        (gx#datum->syntax
         (gx#core-quote-syntax
          'signature
          '#f
          (gx#current-expander-context)
          '())
         _%datum57812%_)))
    (define gerbil/core/contract~TypeInfo#capture-signature-syntax
      (lambda (_%e57807%_)
        (if (gx#identifier? _%e57807%_)
            (gx#core-quote-syntax _%e57807%_)
            (if (gx#stx-pair? _%e57807%_)
                (gx#stx-map
                 gerbil/core/contract~TypeInfo#capture-signature-syntax
                 _%e57807%_)
                _%e57807%_))))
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
      (lambda _%$args57804%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#source-fn-type-info::t
               _%$args57804%_)))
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
      (lambda (_%type57779%_ _%lift57780%_)
        (if _%lift57780%_
            (if (##structure-instance-of?
                 _%type57779%_
                 'gerbil/core/contract~TypeInfo#type-application-info::t)
                (##structure
                 gerbil/core/contract~TypeInfo#type-application-info::t
                 (##unchecked-structure-ref _%type57779%_ '1 '#f '#f)
                 (##unchecked-structure-ref _%type57779%_ '2 '#f '#f)
                 (##unchecked-structure-ref _%type57779%_ '3 '#f '#f)
                 (map (lambda (_%$%g5778357785%_)
                        (gerbil/core/contract~TypeInfo#publish-binding-type
                         _%$%g5778357785%_
                         _%lift57780%_))
                      (##unchecked-structure-ref _%type57779%_ '4 '#f '#f)))
                (if (let ()
                      (declare (not safe))
                      (class-instance?
                       gerbil/core/contract~TypeInfo#quantified-type-info::t
                       _%type57779%_))
                    (let ((_%bindings57789%_
                           (let ((__obj157432 _%type57779%_))
                             (if (##structure-direct-instance-of?
                                  __obj157432
                                  'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                                 (##unchecked-structure-ref
                                  __obj157432
                                  '1
                                  '#f
                                  '#f)
                                 (unchecked-slot-ref __obj157432 'bindings)))))
                      (call-with-parameters
                       (lambda ()
                         (let ((__obj157434
                                (##structure
                                 gerbil/core/contract~TypeInfo#quantified-type-info::t
                                 '#f
                                 '#f)))
                           (##unchecked-structure-set!
                            __obj157434
                            _%bindings57789%_
                            '1
                            '#f
                            '#f)
                           (##unchecked-structure-set!
                            __obj157434
                            (gerbil/core/contract~TypeInfo#publish-binding-type
                             (let ((__obj157433 _%type57779%_))
                               (if (##structure-direct-instance-of?
                                    __obj157433
                                    'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                                   (##unchecked-structure-ref
                                    __obj157433
                                    '2
                                    '#f
                                    '#f)
                                   (unchecked-slot-ref
                                    __obj157433
                                    'signature)))
                             _%lift57780%_)
                            '2
                            '#f
                            '#f)
                           __obj157434))
                       gerbil/core/contract~TypeInfo#current-type-bindings
                       (append _%bindings57789%_
                               (let ()
                                 (declare (not safe))
                                 (gerbil/core/contract~TypeInfo#current-type-bindings)))))
                    (if (let ()
                          (declare (not safe))
                          (class-instance?
                           gerbil/core/contract~TypeInfo#values-type-info::t
                           _%type57779%_))
                        (gerbil/core/contract~TypeInfo#values-of
                         (map (lambda (_%$%g5779257794%_)
                                (gerbil/core/contract~TypeInfo#publish-binding-type
                                 _%$%g5779257794%_
                                 _%lift57780%_))
                              (let ((__obj157431 _%type57779%_))
                                (if (##structure-direct-instance-of?
                                     __obj157431
                                     'gerbil/core/contract~TypeInfo#values-type-info::t)
                                    (##unchecked-structure-ref
                                     __obj157431
                                     '1
                                     '#f
                                     '#f)
                                    (unchecked-slot-ref
                                     __obj157431
                                     'components)))))
                        (if (let ()
                              (declare (not safe))
                              (class-instance?
                               gerbil/core/contract~TypeInfo#source-fn-type-info::t
                               _%type57779%_))
                            ((let ((__obj157430 _%type57779%_))
                               (if (##structure-direct-instance-of?
                                    __obj157430
                                    'gerbil/core/contract~TypeInfo#source-fn-type-info::t)
                                   (##unchecked-structure-ref
                                    __obj157430
                                    '2
                                    '#f
                                    '#f)
                                   (unchecked-slot-ref __obj157430 'publish)))
                             _%lift57780%_)
                            (if (let ()
                                  (declare (not safe))
                                  (class-instance?
                                   gerbil/core/contract~TypeInfo#union-type-info::t
                                   _%type57779%_))
                                (gerbil/core/contract~TypeInfo#union-of
                                 (map (lambda (_%$%g5779857800%_)
                                        (gerbil/core/contract~TypeInfo#publish-binding-type
                                         _%$%g5779857800%_
                                         _%lift57780%_))
                                      (let ((__obj157429 _%type57779%_))
                                        (if (##structure-direct-instance-of?
                                             __obj157429
                                             'gerbil/core/contract~TypeInfo#union-type-info::t)
                                            (##unchecked-structure-ref
                                             __obj157429
                                             '1
                                             '#f
                                             '#f)
                                            (unchecked-slot-ref
                                             __obj157429
                                             'members)))))
                                _%type57779%_)))))
            _%type57779%_)))
    (define gerbil/core/contract~TypeInfo#declared-procedure-arm__%
      (lambda (_%formals57726%_
               _%result57727%_
               _%predicate-sigil57728%_
               _%lift57729%_
               _%capture?57730%_)
        (letrec ((_%capture57732%_
                  (lambda (_%e57761%_)
                    (if _%capture?57730%_
                        (gerbil/core/contract~TypeInfo#capture-signature-syntax
                         _%e57761%_)
                        _%e57761%_))))
          (let _%loop57734%_ ((_%rest57736%_ _%formals57726%_)
                              (_%prefix57737%_ '())
                              (_%out57738%_ '()))
            (if (null? _%rest57736%_)
                (##structure
                 gerbil/core/contract~TypeInfo#procedure-arm-info::t
                 (reverse! _%out57738%_)
                 _%result57727%_)
                (let* ((_%formal57740%_ (car _%rest57736%_))
                       (_%name57742%_
                        (##structure-ref
                         _%formal57740%_
                         '1
                         gerbil/core/contract~TypeInfo#procedure-formal-info::t
                         '#f))
                       (_%contract57744%_
                        (##structure-ref
                         _%formal57740%_
                         '4
                         gerbil/core/contract~TypeInfo#procedure-formal-info::t
                         '#f))
                       (_%helper57746%_
                        (if _%lift57729%_
                            (if (gx#stx-pair? _%contract57744%_)
                                (if (gx#free-identifier=?
                                     (gx#stx-car _%contract57744%_)
                                     _%predicate-sigil57728%_)
                                    (_%lift57729%_
                                     _%name57742%_
                                     (reverse _%prefix57737%_)
                                     (gx#stx-list-ref _%contract57744%_ '1))
                                    '#f)
                                '#f)
                            '#f))
                       (_%decl57751%_
                        (if _%helper57746%_
                            (##structure
                             gerbil/core/contract~TypeInfo#predicate-formal-info::t
                             (let ()
                               (declare (not safe))
                               (_%capture57732%_ _%name57742%_))
                             (##structure-ref
                              _%formal57740%_
                              '2
                              gerbil/core/contract~TypeInfo#procedure-formal-info::t
                              '#f)
                             (##structure-ref
                              _%formal57740%_
                              '3
                              gerbil/core/contract~TypeInfo#procedure-formal-info::t
                              '#f)
                             (let ()
                               (declare (not safe))
                               (_%capture57732%_ _%contract57744%_))
                             _%helper57746%_)
                            (if _%capture?57730%_
                                (##structure
                                 gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                 (if _%name57742%_
                                     (let ()
                                       (declare (not safe))
                                       (_%capture57732%_ _%name57742%_))
                                     '#f)
                                 (##structure-ref
                                  _%formal57740%_
                                  '2
                                  gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                  '#f)
                                 (##structure-ref
                                  _%formal57740%_
                                  '3
                                  gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                  '#f)
                                 (let ()
                                   (declare (not safe))
                                   (_%capture57732%_ _%contract57744%_)))
                                _%formal57740%_)))
                       (_%prior57759%_
                        (if _%lift57729%_
                            (let ((_%id57757%_
                                   (let ((_%$e57754%_ _%name57742%_))
                                     (if _%$e57754%_
                                         _%$e57754%_
                                         (gx#genident 'arg)))))
                              (cons (if (gx#stx-null? _%contract57744%_)
                                        _%id57757%_
                                        (cons _%id57757%_ _%contract57744%_))
                                    _%prefix57737%_))
                            '#f)))
                  (let ((__tmp157663 (cdr _%rest57736%_))
                        (__tmp157662 (cons _%decl57751%_ _%out57738%_)))
                    (declare (not safe))
                    (_%loop57734%_
                     __tmp157663
                     _%prior57759%_
                     __tmp157662))))))))
    (define gerbil/core/contract~TypeInfo#declared-procedure-arm__0
      (lambda (_%formals57766%_
               _%result57767%_
               _%predicate-sigil57768%_
               _%lift57769%_)
        (let ((_%capture?57771%_ '#f))
          (gerbil/core/contract~TypeInfo#declared-procedure-arm__%
           _%formals57766%_
           _%result57767%_
           _%predicate-sigil57768%_
           _%lift57769%_
           _%capture?57771%_))))
    (define gerbil/core/contract~TypeInfo#declared-procedure-arm
      (lambda (_g157664_
               _g157665_
               _g157666_
               _g157667_
               #!optional
               (_g157668_ '#!missing-argument))
        (cond ((##eq? _g157668_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#declared-procedure-arm__0
                _g157664_
                _g157665_
                _g157666_
                _g157667_))
              (else
               (gerbil/core/contract~TypeInfo#declared-procedure-arm__%
                _g157664_
                _g157665_
                _g157666_
                _g157667_
                _g157668_)))))
    (define gerbil/core/contract~TypeInfo#signature-syntax-repr__%
      (lambda (_%stx57697%_ _%compact?57698%_)
        (let _%recur57700%_ ((_%e57702%_ _%stx57697%_))
          (if (gx#identifier? _%e57702%_)
              (let* ((_%id57705%_ (gx#core-quote-syntax _%e57702%_))
                     (_%ref57707%_
                      (cons '%#quote-syntax (cons _%id57705%_ '()))))
                (if (and (interned-symbol? (gx#stx-e _%id57705%_))
                         (pair? (gx#core-identifier-key _%id57705%_))
                         (not (gx#syntax-binding?
                               (gx#resolve-identifier _%id57705%_))))
                    (cons '%#call
                          (cons (cons '%#ref
                                      (cons gerbil/core/contract~TypeInfo#_g157669_
                                            '()))
                                (cons _%ref57707%_
                                      (cons (cons '%#quote
                                                  (cons (gx#stx-e _%id57705%_)
                                                        '()))
                                            '()))))
                    _%ref57707%_))
              (if (gx#stx-pair? _%e57702%_)
                  (if (and _%compact?57698%_
                           (gerbil/core/contract~TypeInfo#local-signature-syntax?
                            _%e57702%_))
                      (cons '%#call
                            (cons (cons '%#ref
                                        (cons gerbil/core/contract~TypeInfo#_g157670_
                                              '()))
                                  (cons (cons '%#quote
                                              (cons (gx#syntax->datum
                                                     _%e57702%_)
                                                    '()))
                                        '())))
                      (if (gx#stx-list? _%e57702%_)
                          (cons '%#call
                                (cons (cons '%#ref
                                            (cons gerbil/core/contract~TypeInfo#_g157671_
                                                  '()))
                                      (gx#stx-map _%recur57700%_ _%e57702%_)))
                          (cons '%#call
                                (cons (cons '%#ref
                                            (cons gerbil/core/contract~TypeInfo#_g157672_
                                                  '()))
                                      (cons (let ((__tmp157673
                                                   (gx#stx-car _%e57702%_)))
                                              (declare (not safe))
                                              (_%recur57700%_ __tmp157673))
                                            (cons (let ((__tmp157674
                                                         (gx#stx-cdr
                                                          _%e57702%_)))
                                                    (declare (not safe))
                                                    (_%recur57700%_
                                                     __tmp157674))
                                                  '()))))))
                  (cons '%#quote (cons (gx#syntax->datum _%e57702%_) '())))))))
    (define gerbil/core/contract~TypeInfo#signature-syntax-repr__0
      (lambda (_%stx57718%_)
        (let ((_%compact?57720%_ '#t))
          (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
           _%stx57718%_
           _%compact?57720%_))))
    (define gerbil/core/contract~TypeInfo#signature-syntax-repr
      (lambda (_g157675_ #!optional (_g157676_ '#!missing-argument))
        (cond ((##eq? _g157676_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#signature-syntax-repr__0
                _g157675_))
              (else
               (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                _g157675_
                _g157676_)))))
    (define gerbil/core/contract~TypeInfo#signature-arms-syntax__%
      (lambda (_%sig57668%_ _%helpers?57669%_)
        (letrec ((_%formal-e57671%_
                  (lambda (_%formal57676%_)
                    (let* ((_%fields57678%_
                            (cons (##structure-ref
                                   _%formal57676%_
                                   '1
                                   gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                   '#f)
                                  (cons (##structure-ref
                                         _%formal57676%_
                                         '2
                                         gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                         '#f)
                                        (cons (##structure-ref
                                               _%formal57676%_
                                               '3
                                               gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                               '#f)
                                              (cons (##structure-ref
                                                     _%formal57676%_
                                                     '4
                                                     gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                                     '#f)
                                                    '())))))
                           (_%$e57680%_
                            (if _%helpers?57669%_
                                (gerbil/core/contract~TypeInfo#procedure-formal-helper
                                 _%formal57676%_)
                                '#f)))
                      (if _%$e57680%_
                          (append _%fields57678%_ (cons _%$e57680%_ '()))
                          _%fields57678%_))))
                 (_%arm-e57672%_
                  (lambda (_%arm57674%_)
                    (cons (map _%formal-e57671%_
                               (##structure-ref
                                _%arm57674%_
                                '1
                                gerbil/core/contract~TypeInfo#procedure-arm-info::t
                                '#f))
                          (cons (##structure-ref
                                 _%arm57674%_
                                 '2
                                 gerbil/core/contract~TypeInfo#procedure-arm-info::t
                                 '#f)
                                '())))))
          (map _%arm-e57672%_
               (let ((__obj157435 _%sig57668%_))
                 (if (##structure-direct-instance-of?
                      __obj157435
                      'gerbil/core/contract~TypeInfo#lambda-type-info::t)
                     (##unchecked-structure-ref __obj157435 '1 '#f '#f)
                     (class-slot-ref
                      gerbil/core/contract~TypeInfo#lambda-type-info::t
                      __obj157435
                      'arms)))))))
    (define gerbil/core/contract~TypeInfo#signature-arms-syntax__0
      (lambda (_%sig57689%_)
        (let ((_%helpers?57691%_ '#t))
          (gerbil/core/contract~TypeInfo#signature-arms-syntax__%
           _%sig57689%_
           _%helpers?57691%_))))
    (define gerbil/core/contract~TypeInfo#signature-arms-syntax
      (lambda (_g157677_ #!optional (_g157678_ '#!missing-argument))
        (cond ((##eq? _g157678_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#signature-arms-syntax__0
                _g157677_))
              (else
               (gerbil/core/contract~TypeInfo#signature-arms-syntax__%
                _g157677_
                _g157678_)))))
    (define gerbil/core/contract~TypeInfo#restore-procedure-arms
      (lambda (_%arms57430%_)
        (letrec ((_%restore-formal57432%_
                  (lambda (_%formal57490%_)
                    (let* ((_%__stx145384145385%_ _%formal57490%_)
                           (_%$%g5749357535%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx145384145385%_))))
                      (let ((_%__kont145386145387%_
                             (lambda (_%$%g5749557639%_
                                      _%$%g5749657640%_
                                      _%$%g5749757641%_
                                      _%$%g5749857642%_
                                      _%$%g5749957643%_)
                               (##structure
                                gerbil/core/contract~TypeInfo#predicate-formal-info::t
                                _%$%g5749957643%_
                                (gx#stx-e _%$%g5749857642%_)
                                (gx#stx-e _%$%g5749757641%_)
                                _%$%g5749657640%_
                                _%$%g5749557639%_)))
                            (_%__kont145388145389%_
                             (lambda (_%$%g5751557572%_
                                      _%$%g5751657573%_
                                      _%$%g5751757574%_
                                      _%$%g5751857575%_)
                               (##structure
                                gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                (if (gx#identifier? _%$%g5751857575%_)
                                    _%$%g5751857575%_
                                    '#f)
                                (gx#stx-e _%$%g5751757574%_)
                                (gx#stx-e _%$%g5751657573%_)
                                _%$%g5751557572%_))))
                        (let ((_%__match145445145446%_
                               (lambda (_%$%e5751957540%_
                                        _%$%hd5752057543%_
                                        _%$%tl5752157545%_
                                        _%$%e5752257548%_
                                        _%$%hd5752357551%_
                                        _%$%tl5752457553%_
                                        _%$%e5752557556%_
                                        _%$%hd5752657559%_
                                        _%$%tl5752757561%_
                                        _%$%e5752857564%_
                                        _%$%hd5752957567%_
                                        _%$%tl5753057569%_)
                                 (if (gx#stx-null? _%$%tl5753057569%_)
                                     (_%__kont145388145389%_
                                      _%$%hd5752957567%_
                                      _%$%hd5752657559%_
                                      _%$%hd5752357551%_
                                      _%$%hd5752057543%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g5749357535%_))))))
                          (if (gx#stx-pair? _%__stx145384145385%_)
                              (let ((_%$%e5750057599%_
                                     (gx#syntax-e _%__stx145384145385%_)))
                                (let ((_%$%tl5750257604%_
                                       (##cdr _%$%e5750057599%_))
                                      (_%$%hd5750157602%_
                                       (##car _%$%e5750057599%_)))
                                  (if (gx#stx-pair? _%$%tl5750257604%_)
                                      (let ((_%$%e5750357607%_
                                             (gx#syntax-e _%$%tl5750257604%_)))
                                        (let ((_%$%tl5750557612%_
                                               (##cdr _%$%e5750357607%_))
                                              (_%$%hd5750457610%_
                                               (##car _%$%e5750357607%_)))
                                          (if (gx#stx-pair? _%$%tl5750557612%_)
                                              (let ((_%$%e5750657615%_
                                                     (gx#syntax-e
                                                      _%$%tl5750557612%_)))
                                                (let ((_%$%tl5750857620%_
                                                       (##cdr _%$%e5750657615%_))
                                                      (_%$%hd5750757618%_
                                                       (##car _%$%e5750657615%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl5750857620%_)
                                                      (let ((_%$%e5750957623%_
                                                             (gx#syntax-e
                                                              _%$%tl5750857620%_)))
                                                        (let ((_%$%tl5751157628%_
                                                               (##cdr _%$%e5750957623%_))
                                                              (_%$%hd5751057626%_
                                                               (##car _%$%e5750957623%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl5751157628%_)
                                                              (let ((_%$%e5751257631%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl5751157628%_)))
                        (let ((_%$%tl5751457636%_ (##cdr _%$%e5751257631%_))
                              (_%$%hd5751357634%_ (##car _%$%e5751257631%_)))
                          (if (gx#stx-null? _%$%tl5751457636%_)
                              (_%__kont145386145387%_
                               _%$%hd5751357634%_
                               _%$%hd5751057626%_
                               _%$%hd5750757618%_
                               _%$%hd5750457610%_
                               _%$%hd5750157602%_)
                              (let ()
                                (declare (not safe))
                                (_%$%g5749357535%_)))))
                      (_%__match145445145446%_
                       _%$%e5750057599%_
                       _%$%hd5750157602%_
                       _%$%tl5750257604%_
                       _%$%e5750357607%_
                       _%$%hd5750457610%_
                       _%$%tl5750557612%_
                       _%$%e5750657615%_
                       _%$%hd5750757618%_
                       _%$%tl5750857620%_
                       _%$%e5750957623%_
                       _%$%hd5751057626%_
                       _%$%tl5751157628%_))))
              (let () (declare (not safe)) (_%$%g5749357535%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g5749357535%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5749357535%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5749357535%_)))))))))
          (gx#stx-map
           (lambda (_%arm57434%_)
             (let* ((_%$%g5743657450%_
                     (lambda (_%$%g5743757447%_)
                       (gx#raise-syntax-error
                        '#f
                        '"Bad syntax; invalid match target"
                        _%$%g5743757447%_)))
                    (_%$%g5743557487%_
                     (lambda (_%$%g5743757453%_)
                       (if (gx#stx-pair? _%$%g5743757453%_)
                           (let ((_%$%e5744057455%_
                                  (gx#syntax-e _%$%g5743757453%_)))
                             (let ((_%$%hd5744157458%_
                                    (##car _%$%e5744057455%_))
                                   (_%$%tl5744257460%_
                                    (##cdr _%$%e5744057455%_)))
                               (if (gx#stx-pair? _%$%tl5744257460%_)
                                   (let ((_%$%e5744357463%_
                                          (gx#syntax-e _%$%tl5744257460%_)))
                                     (let ((_%$%hd5744457466%_
                                            (##car _%$%e5744357463%_))
                                           (_%$%tl5744557468%_
                                            (##cdr _%$%e5744357463%_)))
                                       (if (gx#stx-null? _%$%tl5744557468%_)
                                           (##structure
                                            gerbil/core/contract~TypeInfo#procedure-arm-info::t
                                            (gx#stx-map
                                             _%restore-formal57432%_
                                             _%$%hd5744157458%_)
                                            (if (gx#stx-e _%$%hd5744457466%_)
                                                _%$%hd5744457466%_
                                                '#f))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g5743657450%_
                                              _%$%g5743757453%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g5743657450%_ _%$%g5743757453%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g5743657450%_ _%$%g5743757453%_))))))
               (declare (not safe))
               (_%$%g5743557487%_ _%arm57434%_)))
           _%arms57430%_))))
    (define gerbil/core/contract~TypeInfo#restore-signature__%
      (lambda (_%arms57364%_
               _%local?57365%_
               _%kind57366%_
               _%meta57367%_
               _%method57368%_
               _%checked?57369%_
               _%extension?57370%_)
        (let* ((_%arms57372%_
                (gerbil/core/contract~TypeInfo#restore-procedure-arms
                 (if _%local?57365%_
                     (gerbil/core/contract~TypeInfo#local-signature-syntax
                      _%arms57364%_)
                     _%arms57364%_)))
               (_%$e57374%_ _%kind57366%_))
          (if (eq? 'Fn _%$e57374%_)
              (let ((__obj157438
                     (##structure
                      gerbil/core/contract~TypeInfo#fn-type-info::t
                      '#f)))
                (##unchecked-structure-set!
                 __obj157438
                 _%arms57372%_
                 '1
                 '#f
                 '#f)
                __obj157438)
              (if (eq? 'interface-method _%$e57374%_)
                  (let ((__obj157437
                         (##structure
                          gerbil/core/contract~TypeInfo#interface-method-type-info::t
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f)))
                    (##unchecked-structure-set!
                     __obj157437
                     _%arms57372%_
                     '1
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     __obj157437
                     _%meta57367%_
                     '2
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     __obj157437
                     _%method57368%_
                     '3
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     __obj157437
                     _%checked?57369%_
                     '4
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     __obj157437
                     _%extension?57370%_
                     '5
                     '#f
                     '#f)
                    __obj157437)
                  (let ((__obj157436
                         (##structure
                          gerbil/core/contract~TypeInfo#lambda-type-info::t
                          '#f)))
                    (##unchecked-structure-set!
                     __obj157436
                     _%arms57372%_
                     '1
                     '#f
                     '#f)
                    __obj157436))))))
    (define gerbil/core/contract~TypeInfo#restore-signature__0
      (lambda (_%arms57380%_ _%local?57381%_ _%kind57382%_)
        (let* ((_%meta57384%_ '#f)
               (_%method57386%_ '#f)
               (_%checked?57388%_ '#f)
               (_%extension?57390%_ '#f))
          (gerbil/core/contract~TypeInfo#restore-signature__%
           _%arms57380%_
           _%local?57381%_
           _%kind57382%_
           _%meta57384%_
           _%method57386%_
           _%checked?57388%_
           _%extension?57390%_))))
    (define gerbil/core/contract~TypeInfo#restore-signature__1
      (lambda (_%arms57392%_ _%local?57393%_ _%kind57394%_ _%meta57395%_)
        (let* ((_%method57397%_ '#f)
               (_%checked?57399%_ '#f)
               (_%extension?57401%_ '#f))
          (gerbil/core/contract~TypeInfo#restore-signature__%
           _%arms57392%_
           _%local?57393%_
           _%kind57394%_
           _%meta57395%_
           _%method57397%_
           _%checked?57399%_
           _%extension?57401%_))))
    (define gerbil/core/contract~TypeInfo#restore-signature__2
      (lambda (_%arms57403%_
               _%local?57404%_
               _%kind57405%_
               _%meta57406%_
               _%method57407%_)
        (let* ((_%checked?57409%_ '#f) (_%extension?57411%_ '#f))
          (gerbil/core/contract~TypeInfo#restore-signature__%
           _%arms57403%_
           _%local?57404%_
           _%kind57405%_
           _%meta57406%_
           _%method57407%_
           _%checked?57409%_
           _%extension?57411%_))))
    (define gerbil/core/contract~TypeInfo#restore-signature__3
      (lambda (_%arms57413%_
               _%local?57414%_
               _%kind57415%_
               _%meta57416%_
               _%method57417%_
               _%checked?57418%_)
        (let ((_%extension?57420%_ '#f))
          (gerbil/core/contract~TypeInfo#restore-signature__%
           _%arms57413%_
           _%local?57414%_
           _%kind57415%_
           _%meta57416%_
           _%method57417%_
           _%checked?57418%_
           _%extension?57420%_))))
    (define gerbil/core/contract~TypeInfo#restore-signature
      (lambda (_g157679_
               _g157680_
               _g157681_
               #!optional
               (_g157682_ '#!missing-argument)
               (_g157683_ '#!missing-argument)
               (_g157684_ '#!missing-argument)
               (_g157685_ '#!missing-argument))
        (cond ((##eq? _g157682_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#restore-signature__0
                _g157679_
                _g157680_
                _g157681_))
              ((##eq? _g157683_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#restore-signature__1
                _g157679_
                _g157680_
                _g157681_
                _g157682_))
              ((##eq? _g157684_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#restore-signature__2
                _g157679_
                _g157680_
                _g157681_
                _g157682_
                _g157683_))
              ((##eq? _g157685_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#restore-signature__3
                _g157679_
                _g157680_
                _g157681_
                _g157682_
                _g157683_
                _g157684_))
              (else
               (gerbil/core/contract~TypeInfo#restore-signature__%
                _g157679_
                _g157680_
                _g157681_
                _g157682_
                _g157683_
                _g157684_
                _g157685_)))))
    (define gerbil/core/contract~TypeInfo#lambda-type-info:::repr__%
      (lambda (_%sig57340%_ _%compact?57341%_)
        (let* ((_%arms57343%_
                (gerbil/core/contract~TypeInfo#signature-arms-syntax__0
                 _%sig57340%_))
               (_%local?57345%_
                (if _%compact?57341%_
                    (gerbil/core/contract~TypeInfo#local-signature-syntax?
                     _%arms57343%_)
                    '#f))
               (_%kind57350%_
                (if (let ()
                      (declare (not safe))
                      (class-instance?
                       gerbil/core/contract~TypeInfo#interface-method-type-info::t
                       _%sig57340%_))
                    'interface-method
                    (if (let ()
                          (declare (not safe))
                          (class-instance?
                           gerbil/core/contract~TypeInfo#fn-type-info::t
                           _%sig57340%_))
                        'Fn
                        'lambda))))
          (cons '%#call
                (cons (cons '%#ref
                            (cons gerbil/core/contract~TypeInfo#_g157686_ '()))
                      (cons (if _%local?57345%_
                                (cons '%#quote
                                      (cons (gx#syntax->datum _%arms57343%_)
                                            '()))
                                (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                                 _%arms57343%_
                                 _%compact?57341%_))
                            (cons (cons '%#quote (cons _%local?57345%_ '()))
                                  (cons (cons '%#quote
                                              (cons _%kind57350%_ '()))
                                        (if (eq? _%kind57350%_
                                                 'interface-method)
                                            (cons (call-method
                                                   (let ((__obj157439
                                                          _%sig57340%_))
                                                     (if (##structure-direct-instance-of?
                                                          __obj157439
                                                          'gerbil/core/contract~TypeInfo#interface-method-type-info::t)
                                                         (##unchecked-structure-ref
                                                          __obj157439
                                                          '2
                                                          '#f
                                                          '#f)
                                                         (class-slot-ref
                                                          gerbil/core/contract~TypeInfo#interface-method-type-info::t
                                                          __obj157439
                                                          'meta)))
                                                   ':repr)
                                                  (cons (cons '%#quote
                                                              (cons (let ((__obj157440
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%sig57340%_))
                              (if (##structure-direct-instance-of?
                                   __obj157440
                                   'gerbil/core/contract~TypeInfo#interface-method-type-info::t)
                                  (##unchecked-structure-ref
                                   __obj157440
                                   '3
                                   '#f
                                   '#f)
                                  (class-slot-ref
                                   gerbil/core/contract~TypeInfo#interface-method-type-info::t
                                   __obj157440
                                   'method)))
                            '()))
                (cons (cons '%#quote
                            (cons (let ((__obj157441 _%sig57340%_))
                                    (if (##structure-direct-instance-of?
                                         __obj157441
                                         'gerbil/core/contract~TypeInfo#interface-method-type-info::t)
                                        (##unchecked-structure-ref
                                         __obj157441
                                         '4
                                         '#f
                                         '#f)
                                        (class-slot-ref
                                         gerbil/core/contract~TypeInfo#interface-method-type-info::t
                                         __obj157441
                                         'checked?)))
                                  '()))
                      (cons (cons '%#quote
                                  (cons (let ((__obj157442 _%sig57340%_))
                                          (if (##structure-direct-instance-of?
                                               __obj157442
                                               'gerbil/core/contract~TypeInfo#interface-method-type-info::t)
                                              (##unchecked-structure-ref
                                               __obj157442
                                               '5
                                               '#f
                                               '#f)
                                              (class-slot-ref
                                               gerbil/core/contract~TypeInfo#interface-method-type-info::t
                                               __obj157442
                                               'extension?)))
                                        '()))
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))))))))
    (define gerbil/core/contract~TypeInfo#lambda-type-info:::repr__0
      (lambda (_%sig57356%_)
        (let ((_%compact?57358%_ '#t))
          (gerbil/core/contract~TypeInfo#lambda-type-info:::repr__%
           _%sig57356%_
           _%compact?57358%_))))
    (define gerbil/core/contract~TypeInfo#lambda-type-info:::repr
      (lambda (_g157687_ #!optional (_g157688_ '#!missing-argument))
        (cond ((##eq? _g157688_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#lambda-type-info:::repr__0
                _g157687_))
              (else
               (gerbil/core/contract~TypeInfo#lambda-type-info:::repr__%
                _g157687_
                _g157688_)))))
    (define gerbil/core/contract~TypeInfo#lambda-type-info:::repr::specialize
      (lambda (__klass145191 __method-table145192)
        (if (subclass?
             __klass145191
             gerbil/core/contract~TypeInfo#interface-method-type-info::t)
            (let ((__meta145193
                   (let ((__slot145197
                          (class-slot-offset __klass145191 'meta)))
                     (if __slot145197
                         __slot145197
                         (error '"Unknown slot" 'meta))))
                  (__extension?145194
                   (let ((__slot145198
                          (class-slot-offset __klass145191 'extension?)))
                     (if __slot145198
                         __slot145198
                         (error '"Unknown slot" 'extension?))))
                  (__checked?145195
                   (let ((__slot145199
                          (class-slot-offset __klass145191 'checked?)))
                     (if __slot145199
                         __slot145199
                         (error '"Unknown slot" 'checked?))))
                  (__method145196
                   (let ((__slot145200
                          (class-slot-offset __klass145191 'method)))
                     (if __slot145200
                         __slot145200
                         (error '"Unknown slot" 'method)))))
              (let ((_%$%opt-lambda5733857353%_
                     (lambda (_%sig57340%_ _%compact?57341%_)
                       (let* ((_%arms57343%_
                               (gerbil/core/contract~TypeInfo#signature-arms-syntax__0
                                _%sig57340%_))
                              (_%local?57345%_
                               (if _%compact?57341%_
                                   (gerbil/core/contract~TypeInfo#local-signature-syntax?
                                    _%arms57343%_)
                                   '#f))
                              (_%kind57350%_
                               (if (let ()
                                     (declare (not safe))
                                     (class-instance?
                                      gerbil/core/contract~TypeInfo#interface-method-type-info::t
                                      _%sig57340%_))
                                   'interface-method
                                   (if (let ()
                                         (declare (not safe))
                                         (class-instance?
                                          gerbil/core/contract~TypeInfo#fn-type-info::t
                                          _%sig57340%_))
                                       'Fn
                                       'lambda))))
                         (cons '%#call
                               (cons (cons '%#ref
                                           (cons gerbil/core/contract~TypeInfo#_g157686_
                                                 '()))
                                     (cons (if _%local?57345%_
                                               (cons '%#quote
                                                     (cons (gx#syntax->datum
                                                            _%arms57343%_)
                                                           '()))
                                               (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                                                _%arms57343%_
                                                _%compact?57341%_))
                                           (cons (cons '%#quote
                                                       (cons _%local?57345%_
                                                             '()))
                                                 (cons (cons '%#quote
                                                             (cons _%kind57350%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               (if (eq? _%kind57350%_ 'interface-method)
                   (cons (call-method
                          (##unchecked-structure-ref
                           _%sig57340%_
                           __meta145193
                           '#f
                           '#f)
                          ':repr)
                         (cons (cons '%#quote
                                     (cons (##unchecked-structure-ref
                                            _%sig57340%_
                                            __method145196
                                            '#f
                                            '#f)
                                           '()))
                               (cons (cons '%#quote
                                           (cons (##unchecked-structure-ref
                                                  _%sig57340%_
                                                  __checked?145195
                                                  '#f
                                                  '#f)
                                                 '()))
                                     (cons (cons '%#quote
                                                 (cons (##unchecked-structure-ref
                                                        _%sig57340%_
                                                        __extension?145194
                                                        '#f
                                                        '#f)
                                                       '()))
                                           '()))))
                   '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                (lambda (_g157689_ #!optional (_g157690_ '#!missing-argument))
                  (cond ((##eq? _g157690_ '#!missing-argument)
                         ((lambda (_%sig57356%_)
                            (let ((_%compact?57358%_ '#t))
                              (declare (not safe))
                              (_%$%opt-lambda5733857353%_
                               _%sig57356%_
                               _%compact?57358%_)))
                          _g157689_))
                        (else
                         ((lambda (_%sig57360%_ _%compact?57361%_)
                            (let ()
                              (declare (not safe))
                              (_%$%opt-lambda5733857353%_
                               _%sig57360%_
                               _%compact?57361%_)))
                          _g157689_
                          _g157690_))))))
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
      (lambda (_%self57215%_) (call-method _%self57215%_ ':repr)))
    (define gerbil/core/contract~TypeInfo#procedure-type-info:::type-initializer::specialize
      (lambda (__klass145201 __method-table145202)
        (let ((__:repr145203
               (make-promise
                (lambda ()
                  (let ((__method145204
                         (symbolic-table-ref __method-table145202 ':repr '#f)))
                    (if __method145204
                        __method145204
                        (error '"Missing method" ':repr)))))))
          (lambda (_%self57215%_) ((force __:repr145203) _%self57215%_)))))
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
      (lambda _%$args57090%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
               _%$args57090%_)))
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
      (lambda _%$args57087%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#predicate-type-info::t
               _%$args57087%_)))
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
      (lambda _%$args57084%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
               _%$args57084%_)))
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
      (lambda _%$args57081%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
               _%$args57081%_)))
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
      (lambda _%$args57078%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#accessor-type-info::t
               _%$args57078%_)))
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
      (lambda _%$args57075%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#mutator-type-info::t
               _%$args57075%_)))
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
      (lambda (_%self57073%_)
        (cons 'predicate
              (cons (let ((__obj157449 _%self57073%_))
                      (if (##structure-direct-instance-of?
                           __obj157449
                           'gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                          (##unchecked-structure-ref __obj157449 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
                           __obj157449
                           'meta)))
                    '()))))
    (define gerbil/core/contract~TypeInfo#predicate-type-info:::type::specialize
      (lambda (__klass145205 __method-table145206)
        (if (subclass?
             __klass145205
             gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
            (let ((__meta145207
                   (let ((__slot145208
                          (class-slot-offset __klass145205 'meta)))
                     (if __slot145208
                         __slot145208
                         (error '"Unknown slot" 'meta)))))
              (lambda (_%self57073%_)
                (cons 'predicate
                      (cons (##unchecked-structure-ref
                             _%self57073%_
                             __meta145207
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
      (lambda (_%self56949%_)
        (cons 'instance-predicate
              (cons (let ((__obj157450 _%self56949%_))
                      (if (##structure-direct-instance-of?
                           __obj157450
                           'gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                          (##unchecked-structure-ref __obj157450 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
                           __obj157450
                           'meta)))
                    '()))))
    (define gerbil/core/contract~TypeInfo#instance-predicate-type-info:::type::specialize
      (lambda (__klass145209 __method-table145210)
        (if (subclass?
             __klass145209
             gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
            (let ((__meta145211
                   (let ((__slot145212
                          (class-slot-offset __klass145209 'meta)))
                     (if __slot145212
                         __slot145212
                         (error '"Unknown slot" 'meta)))))
              (lambda (_%self56949%_)
                (cons 'instance-predicate
                      (cons (##unchecked-structure-ref
                             _%self56949%_
                             __meta145211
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
      (lambda (_%self56825%_)
        (cons 'interface-satisfiability-predicate
              (cons (let ((__obj157451 _%self56825%_))
                      (if (##structure-direct-instance-of?
                           __obj157451
                           'gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                          (##unchecked-structure-ref __obj157451 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
                           __obj157451
                           'meta)))
                    '()))))
    (define gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info:::type::specialize
      (lambda (__klass145213 __method-table145214)
        (if (subclass?
             __klass145213
             gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
            (let ((__meta145215
                   (let ((__slot145216
                          (class-slot-offset __klass145213 'meta)))
                     (if __slot145216
                         __slot145216
                         (error '"Unknown slot" 'meta)))))
              (lambda (_%self56825%_)
                (cons 'interface-satisfiability-predicate
                      (cons (##unchecked-structure-ref
                             _%self56825%_
                             __meta145215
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
      (lambda (_%self56701%_)
        (cons 'accessor
              (cons (let ((__obj157452 _%self56701%_))
                      (if (##structure-direct-instance-of?
                           __obj157452
                           'gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                          (##unchecked-structure-ref __obj157452 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
                           __obj157452
                           'meta)))
                    (cons (let ((__obj157453 _%self56701%_))
                            (if (##structure-direct-instance-of?
                                 __obj157453
                                 'gerbil/core/contract~TypeInfo#accessor-type-info::t)
                                (##unchecked-structure-ref
                                 __obj157453
                                 '2
                                 '#f
                                 '#f)
                                (class-slot-ref
                                 gerbil/core/contract~TypeInfo#accessor-type-info::t
                                 __obj157453
                                 'slot)))
                          (cons (let ((__obj157454 _%self56701%_))
                                  (if (##structure-direct-instance-of?
                                       __obj157454
                                       'gerbil/core/contract~TypeInfo#accessor-type-info::t)
                                      (##unchecked-structure-ref
                                       __obj157454
                                       '3
                                       '#f
                                       '#f)
                                      (class-slot-ref
                                       gerbil/core/contract~TypeInfo#accessor-type-info::t
                                       __obj157454
                                       'checked?)))
                                '()))))))
    (define gerbil/core/contract~TypeInfo#accessor-type-info:::type::specialize
      (lambda (__klass145217 __method-table145218)
        (if (subclass?
             __klass145217
             gerbil/core/contract~TypeInfo#accessor-type-info::t)
            (if (subclass?
                 __klass145217
                 gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                (let ((__slot145219
                       (let ((__slot145222
                              (class-slot-offset __klass145217 'slot)))
                         (if __slot145222
                             __slot145222
                             (error '"Unknown slot" 'slot))))
                      (__meta145220
                       (let ((__slot145223
                              (class-slot-offset __klass145217 'meta)))
                         (if __slot145223
                             __slot145223
                             (error '"Unknown slot" 'meta))))
                      (__checked?145221
                       (let ((__slot145224
                              (class-slot-offset __klass145217 'checked?)))
                         (if __slot145224
                             __slot145224
                             (error '"Unknown slot" 'checked?)))))
                  (lambda (_%self56701%_)
                    (cons 'accessor
                          (cons (##unchecked-structure-ref
                                 _%self56701%_
                                 __meta145220
                                 '#f
                                 '#f)
                                (cons (##unchecked-structure-ref
                                       _%self56701%_
                                       __slot145219
                                       '#f
                                       '#f)
                                      (cons (##unchecked-structure-ref
                                             _%self56701%_
                                             __checked?145221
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
      (lambda (_%self56577%_)
        (cons 'mutator
              (cons (let ((__obj157455 _%self56577%_))
                      (if (##structure-direct-instance-of?
                           __obj157455
                           'gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                          (##unchecked-structure-ref __obj157455 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
                           __obj157455
                           'meta)))
                    (cons (let ((__obj157456 _%self56577%_))
                            (if (##structure-direct-instance-of?
                                 __obj157456
                                 'gerbil/core/contract~TypeInfo#mutator-type-info::t)
                                (##unchecked-structure-ref
                                 __obj157456
                                 '2
                                 '#f
                                 '#f)
                                (class-slot-ref
                                 gerbil/core/contract~TypeInfo#mutator-type-info::t
                                 __obj157456
                                 'slot)))
                          (cons (let ((__obj157457 _%self56577%_))
                                  (if (##structure-direct-instance-of?
                                       __obj157457
                                       'gerbil/core/contract~TypeInfo#mutator-type-info::t)
                                      (##unchecked-structure-ref
                                       __obj157457
                                       '3
                                       '#f
                                       '#f)
                                      (class-slot-ref
                                       gerbil/core/contract~TypeInfo#mutator-type-info::t
                                       __obj157457
                                       'checked?)))
                                (cons (let ((__obj157458 _%self56577%_))
                                        (if (##structure-direct-instance-of?
                                             __obj157458
                                             'gerbil/core/contract~TypeInfo#mutator-type-info::t)
                                            (##unchecked-structure-ref
                                             __obj157458
                                             '4
                                             '#f
                                             '#f)
                                            (class-slot-ref
                                             gerbil/core/contract~TypeInfo#mutator-type-info::t
                                             __obj157458
                                             'contract?)))
                                      '())))))))
    (define gerbil/core/contract~TypeInfo#mutator-type-info:::type::specialize
      (lambda (__klass145225 __method-table145226)
        (if (subclass?
             __klass145225
             gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
            (if (subclass?
                 __klass145225
                 gerbil/core/contract~TypeInfo#mutator-type-info::t)
                (let ((__slot145227
                       (let ((__slot145231
                              (class-slot-offset __klass145225 'slot)))
                         (if __slot145231
                             __slot145231
                             (error '"Unknown slot" 'slot))))
                      (__meta145228
                       (let ((__slot145232
                              (class-slot-offset __klass145225 'meta)))
                         (if __slot145232
                             __slot145232
                             (error '"Unknown slot" 'meta))))
                      (__contract?145229
                       (let ((__slot145233
                              (class-slot-offset __klass145225 'contract?)))
                         (if __slot145233
                             __slot145233
                             (error '"Unknown slot" 'contract?))))
                      (__checked?145230
                       (let ((__slot145234
                              (class-slot-offset __klass145225 'checked?)))
                         (if __slot145234
                             __slot145234
                             (error '"Unknown slot" 'checked?)))))
                  (lambda (_%self56577%_)
                    (cons 'mutator
                          (cons (##unchecked-structure-ref
                                 _%self56577%_
                                 __meta145228
                                 '#f
                                 '#f)
                                (cons (##unchecked-structure-ref
                                       _%self56577%_
                                       __slot145227
                                       '#f
                                       '#f)
                                      (cons (##unchecked-structure-ref
                                             _%self56577%_
                                             __checked?145230
                                             '#f
                                             '#f)
                                            (cons (##unchecked-structure-ref
                                                   _%self56577%_
                                                   __contract?145229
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
      (lambda (_%kind56446%_
               _%meta56447%_
               _%slot56448%_
               _%checked?56449%_
               _%contract?56450%_)
        (let ((_%$e56452%_ _%kind56446%_))
          (if (eq? 'predicate _%$e56452%_)
              (let ((__obj157463
                     (##structure
                      gerbil/core/contract~TypeInfo#predicate-type-info::t
                      '#f)))
                (##unchecked-structure-set!
                 __obj157463
                 _%meta56447%_
                 '1
                 '#f
                 '#f)
                __obj157463)
              (if (eq? 'instance-predicate _%$e56452%_)
                  (let ((__obj157462
                         (##structure
                          gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
                          '#f)))
                    (##unchecked-structure-set!
                     __obj157462
                     _%meta56447%_
                     '1
                     '#f
                     '#f)
                    __obj157462)
                  (if (eq? 'interface-satisfiability-predicate _%$e56452%_)
                      (let ((__obj157461
                             (##structure
                              gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
                              '#f)))
                        (##unchecked-structure-set!
                         __obj157461
                         _%meta56447%_
                         '1
                         '#f
                         '#f)
                        __obj157461)
                      (if (eq? 'accessor _%$e56452%_)
                          (let ((__obj157460
                                 (##structure
                                  gerbil/core/contract~TypeInfo#accessor-type-info::t
                                  '#f
                                  '#f
                                  '#f)))
                            (##unchecked-structure-set!
                             __obj157460
                             _%meta56447%_
                             '1
                             '#f
                             '#f)
                            (##unchecked-structure-set!
                             __obj157460
                             _%slot56448%_
                             '2
                             '#f
                             '#f)
                            (##unchecked-structure-set!
                             __obj157460
                             _%checked?56449%_
                             '3
                             '#f
                             '#f)
                            __obj157460)
                          (if (eq? 'mutator _%$e56452%_)
                              (let ((__obj157459
                                     (##structure
                                      gerbil/core/contract~TypeInfo#mutator-type-info::t
                                      '#f
                                      '#f
                                      '#f
                                      '#f)))
                                (##unchecked-structure-set!
                                 __obj157459
                                 _%meta56447%_
                                 '1
                                 '#f
                                 '#f)
                                (##unchecked-structure-set!
                                 __obj157459
                                 _%slot56448%_
                                 '2
                                 '#f
                                 '#f)
                                (##unchecked-structure-set!
                                 __obj157459
                                 _%checked?56449%_
                                 '3
                                 '#f
                                 '#f)
                                (##unchecked-structure-set!
                                 __obj157459
                                 _%contract?56450%_
                                 '4
                                 '#f
                                 '#f)
                                __obj157459)
                              '#!void))))))))
    (define gerbil/core/contract~TypeInfo#mop-procedure-type-info:::repr
      (lambda (_%self56435%_)
        (let* ((_%decl56437%_ (call-method _%self56435%_ ':type))
               (_%kind56439%_ (car _%decl56437%_))
               (_%meta56441%_ (cadr _%decl56437%_))
               (_%args56443%_ (cddr _%decl56437%_)))
          (cons '%#call
                (cons (cons '%#ref
                            (cons gerbil/core/contract~TypeInfo#_g157691_ '()))
                      (cons (cons '%#quote (cons _%kind56439%_ '()))
                            (cons (call-method _%meta56441%_ ':repr)
                                  (cons (cons '%#quote
                                              (cons (if (pair? _%args56443%_)
                                                        (##car _%args56443%_)
                                                        '#f)
                                                    '()))
                                        (cons (cons '%#quote
                                                    (cons (if (pair? _%args56443%_)
                                                              (cadr _%args56443%_)
                                                              '#f)
                                                          '()))
                                              (cons (cons '%#quote
                                                          (cons (if (eq? _%kind56439%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 'mutator)
                            (caddr _%args56443%_)
                            '#f)
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))))))))))
    (define gerbil/core/contract~TypeInfo#mop-procedure-type-info:::repr::specialize
      (lambda (__klass145235 __method-table145236)
        (let ((__:type145237
               (make-promise
                (lambda ()
                  (let ((__method145238
                         (symbolic-table-ref __method-table145236 ':type '#f)))
                    (if __method145238
                        __method145238
                        (error '"Missing method" ':type)))))))
          (lambda (_%self56435%_)
            (let* ((_%decl56437%_ ((force __:type145237) _%self56435%_))
                   (_%kind56439%_ (car _%decl56437%_))
                   (_%meta56441%_ (cadr _%decl56437%_))
                   (_%args56443%_ (cddr _%decl56437%_)))
              (cons '%#call
                    (cons (cons '%#ref
                                (cons gerbil/core/contract~TypeInfo#_g157691_
                                      '()))
                          (cons (cons '%#quote (cons _%kind56439%_ '()))
                                (cons (call-method _%meta56441%_ ':repr)
                                      (cons (cons '%#quote
                                                  (cons (if (pair? _%args56443%_)
                                                            (##car _%args56443%_)
                                                            '#f)
                                                        '()))
                                            (cons (cons '%#quote
                                                        (cons (if (pair? _%args56443%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cadr _%args56443%_)
                          '#f)
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons '%#quote
                                                              (cons (if (eq? _%kind56439%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     'mutator)
                                (caddr _%args56443%_)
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
      (lambda (_%self56307%_)
        (let ((_%id56309%_
               (let ((__obj157464 _%self56307%_))
                 (if (##structure-direct-instance-of?
                      __obj157464
                      'gerbil/core#runtime-type-info::t)
                     (##unchecked-structure-ref __obj157464 '1 '#f '#f)
                     (class-slot-ref
                      gerbil/core/mop~MOP-2#runtime-type-info::t
                      __obj157464
                      'id))))
              (_%wrapper56310%_
               (let ((__obj157465 _%self56307%_))
                 (if (##structure-direct-instance-of?
                      __obj157465
                      'gerbil/core#runtime-type-info::t)
                     (##unchecked-structure-ref __obj157465 '3 '#f '#f)
                     (class-slot-ref
                      gerbil/core/mop~MOP-2#runtime-type-info::t
                      __obj157465
                      'type-descriptor))))
              (_%methods56311%_
               (map car
                    (let ((__obj157466 _%self56307%_))
                      (if (##structure-direct-instance-of?
                           __obj157466
                           'gerbil/core/contract~TypeInfo#interface-info::t)
                          (##unchecked-structure-ref __obj157466 '7 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#interface-info::t
                           __obj157466
                           'interface-methods))))))
          (if (let ()
                (declare (not safe))
                (class-instance?
                 gerbil/core/contract~TypeInfo#template-interface-info::t
                 _%self56307%_))
              (cons 'class
                    (cons _%id56309%_
                          (cons _%wrapper56310%_
                                (cons (cons gerbil/core/contract~TypeInfo#_g157692_
                                            '())
                                      (cons _%methods56311%_
                                            (cons '#f
                                                  (cons '#t
                                                        (cons '#f
                                                              (cons '#f
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons '#f '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
              (cons 'interface
                    (cons _%id56309%_
                          (cons _%wrapper56310%_
                                (cons (let ((__obj157467 _%self56307%_))
                                        (if (##structure-direct-instance-of?
                                             __obj157467
                                             'gerbil/core/contract~TypeInfo#interface-info::t)
                                            (##unchecked-structure-ref
                                             __obj157467
                                             '9
                                             '#f
                                             '#f)
                                            (class-slot-ref
                                             gerbil/core/contract~TypeInfo#interface-info::t
                                             __obj157467
                                             'interface-descriptor)))
                                      (cons (if (let ()
                                                  (declare (not safe))
                                                  (class-instance?
                                                   gerbil/core/contract~TypeInfo#instantiated-interface-info::t
                                                   _%self56307%_))
                                                (let ((__obj157469
                                                       (gx#syntax-local-value
                                                        (car (let ((__obj157468
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%self56307%_))
                       (if (##structure-direct-instance-of?
                            __obj157468
                            'gerbil/core/contract~TypeInfo#interface-info::t)
                           (##unchecked-structure-ref __obj157468 '6 '#f '#f)
                           (unchecked-slot-ref
                            __obj157468
                            'interface-mixin)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (##structure-direct-instance-of?
                                                       __obj157469
                                                       'gerbil/core#runtime-type-info::t)
                                                      (##unchecked-structure-ref
                                                       __obj157469
                                                       '3
                                                       '#f
                                                       '#f)
                                                      (class-slot-ref
                                                       gerbil/core/mop~MOP-2#runtime-type-info::t
                                                       __obj157469
                                                       'type-descriptor)))
                                                gerbil/core/contract~TypeInfo#_g157692_)
                                            (cons _%methods56311%_
                                                  '()))))))))))
    (define gerbil/core/contract~TypeInfo#interface-info:::type::specialize
      (lambda (__klass145239 __method-table145240)
        (if (subclass?
             __klass145239
             gerbil/core/contract~TypeInfo#interface-info::t)
            (if (subclass?
                 __klass145239
                 gerbil/core/mop~MOP-2#runtime-type-info::t)
                (let ((__interface-mixin145241
                       (let ((__slot145246
                              (class-slot-offset
                               __klass145239
                               'interface-mixin)))
                         (if __slot145246
                             __slot145246
                             (error '"Unknown slot" 'interface-mixin))))
                      (__interface-descriptor145242
                       (let ((__slot145247
                              (class-slot-offset
                               __klass145239
                               'interface-descriptor)))
                         (if __slot145247
                             __slot145247
                             (error '"Unknown slot" 'interface-descriptor))))
                      (__interface-methods145243
                       (let ((__slot145248
                              (class-slot-offset
                               __klass145239
                               'interface-methods)))
                         (if __slot145248
                             __slot145248
                             (error '"Unknown slot" 'interface-methods))))
                      (__id145244
                       (let ((__slot145249
                              (class-slot-offset __klass145239 'id)))
                         (if __slot145249
                             __slot145249
                             (error '"Unknown slot" 'id))))
                      (__type-descriptor145245
                       (let ((__slot145250
                              (class-slot-offset
                               __klass145239
                               'type-descriptor)))
                         (if __slot145250
                             __slot145250
                             (error '"Unknown slot" 'type-descriptor)))))
                  (lambda (_%self56307%_)
                    (let ((_%id56309%_
                           (##unchecked-structure-ref
                            _%self56307%_
                            __id145244
                            '#f
                            '#f))
                          (_%wrapper56310%_
                           (##unchecked-structure-ref
                            _%self56307%_
                            __type-descriptor145245
                            '#f
                            '#f))
                          (_%methods56311%_
                           (map car
                                (##unchecked-structure-ref
                                 _%self56307%_
                                 __interface-methods145243
                                 '#f
                                 '#f))))
                      (if (let ()
                            (declare (not safe))
                            (class-instance?
                             gerbil/core/contract~TypeInfo#template-interface-info::t
                             _%self56307%_))
                          (cons 'class
                                (cons _%id56309%_
                                      (cons _%wrapper56310%_
                                            (cons (cons gerbil/core/contract~TypeInfo#_g157692_
                                                        '())
                                                  (cons _%methods56311%_
                                                        (cons '#f
                                                              (cons '#t
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons '#f (cons '#f (cons '#f '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                          (cons 'interface
                                (cons _%id56309%_
                                      (cons _%wrapper56310%_
                                            (cons (##unchecked-structure-ref
                                                   _%self56307%_
                                                   __interface-descriptor145242
                                                   '#f
                                                   '#f)
                                                  (cons (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (class-instance?
                                                               gerbil/core/contract~TypeInfo#instantiated-interface-info::t
                                                               _%self56307%_))
                                                            (let ((__obj157470
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-local-value
                            (car (##unchecked-structure-ref
                                  _%self56307%_
                                  __interface-mixin145241
                                  '#f
                                  '#f)))))
                      (if (##structure-direct-instance-of?
                           __obj157470
                           'gerbil/core#runtime-type-info::t)
                          (##unchecked-structure-ref __obj157470 '3 '#f '#f)
                          (class-slot-ref
                           gerbil/core/mop~MOP-2#runtime-type-info::t
                           __obj157470
                           'type-descriptor)))
                    gerbil/core/contract~TypeInfo#_g157692_)
                (cons _%methods56311%_ '()))))))))))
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
      (let* ((_%$%g5601956026%_
              (lambda (_%$%g5602056023%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g5602056023%_)))
             (_%$%g5601856182%_
              (lambda (_%$%g5602056029%_)
                (lambda (_%self56040%_ _%stx56041%_)
                  (let* ((_%__stx145450145451%_ _%stx56041%_)
                         (_%$%g5604456057%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx145450145451%_))))
                    (let ((_%__kont145452145453%_
                           (lambda (_%$%g5604656115%_)
                             (let* ((_%$%g5612656140%_
                                     (lambda (_%$%g5612756137%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g5612756137%_)))
                                    (_%$%g5612556176%_
                                     (lambda (_%$%g5612756143%_)
                                       (if (gx#stx-pair? _%$%g5612756143%_)
                                           (let ((_%$%e5613056145%_
                                                  (gx#syntax-e
                                                   _%$%g5612756143%_)))
                                             (let ((_%$%hd5613156148%_
                                                    (##car _%$%e5613056145%_))
                                                   (_%$%tl5613256150%_
                                                    (##cdr _%$%e5613056145%_)))
                                               (if (gx#stx-pair?
                                                    _%$%tl5613256150%_)
                                                   (let ((_%$%e5613356153%_
                                                          (gx#syntax-e
                                                           _%$%tl5613256150%_)))
                                                     (let ((_%$%hd5613456156%_
                                                            (##car _%$%e5613356153%_))
                                                           (_%$%tl5613556158%_
                                                            (##cdr _%$%e5613356153%_)))
                                                       (if (gx#stx-null?
                                                            _%$%tl5613556158%_)
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'begin-annotation)
                         (cons (cons (gx#datum->syntax '#f '@type)
                                     (cons _%$%hd5613456156%_ '()))
                               (cons (cons _%$%g5602056029%_
                                           (cons _%$%hd5613156148%_
                                                 (cons _%$%g5604656115%_ '())))
                                     '())))
                   (let ()
                     (declare (not safe))
                     (_%$%g5612656140%_ _%$%g5612756143%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g5612656140%_
                                                      _%$%g5612756143%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g5612656140%_
                                              _%$%g5612756143%_)))))
                                    (__tmp157693
                                     (list (let ((__obj157471 _%self56040%_))
                                             (if (##structure-direct-instance-of?
                                                  __obj157471
                                                  'gerbil/core/contract~TypeInfo#interface-info::t)
                                                 (##unchecked-structure-ref
                                                  __obj157471
                                                  '9
                                                  '#f
                                                  '#f)
                                                 (class-slot-ref
                                                  gerbil/core/contract~TypeInfo#interface-info::t
                                                  __obj157471
                                                  'interface-descriptor)))
                                           _%self56040%_)))
                               (declare (not safe))
                               (_%$%g5612556176%_ __tmp157693))))
                          (_%__kont145454145455%_
                           (lambda ()
                             (let* ((_%$%g5606456071%_
                                     (lambda (_%$%g5606556068%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g5606556068%_)))
                                    (_%$%g5606356091%_
                                     (lambda (_%$%g5606556074%_)
                                       _%$%g5606556074%_))
                                    (__tmp157694
                                     (let ((__obj157472 _%self56040%_))
                                       (if (##structure-direct-instance-of?
                                            __obj157472
                                            'gerbil/core/contract~TypeInfo#interface-info::t)
                                           (##unchecked-structure-ref
                                            __obj157472
                                            '9
                                            '#f
                                            '#f)
                                           (class-slot-ref
                                            gerbil/core/contract~TypeInfo#interface-info::t
                                            __obj157472
                                            'interface-descriptor)))))
                               (declare (not safe))
                               (_%$%g5606356091%_ __tmp157694)))))
                      (let ((_%$%g5604356094%_
                             (lambda ()
                               (if (gx#identifier? _%stx56041%_)
                                   (let ()
                                     (declare (not safe))
                                     (_%__kont145454145455%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g5604456057%_))))))
                        (if (gx#stx-pair? _%__stx145450145451%_)
                            (let ((_%$%e5604756099%_
                                   (gx#syntax-e _%__stx145450145451%_)))
                              (let ((_%$%tl5604956104%_
                                     (##cdr _%$%e5604756099%_))
                                    (_%$%hd5604856102%_
                                     (##car _%$%e5604756099%_)))
                                (if (gx#stx-pair? _%$%tl5604956104%_)
                                    (let ((_%$%e5605056107%_
                                           (gx#syntax-e _%$%tl5604956104%_)))
                                      (let ((_%$%tl5605256112%_
                                             (##cdr _%$%e5605056107%_))
                                            (_%$%hd5605156110%_
                                             (##car _%$%e5605056107%_)))
                                        (if (gx#stx-null? _%$%tl5605256112%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%__kont145452145453%_
                                               _%$%hd5605156110%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g5604356094%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g5604356094%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g5604356094%_)))))))))
             (__tmp157695 gerbil/core/contract~TypeInfo#_g157696_))
        (declare (not safe))
        (_%$%g5601856182%_ __tmp157695)))
    (bind-method!
     gerbil/core/contract~TypeInfo#interface-info::t
     'apply-macro-expander
     gerbil/core/contract~TypeInfo#interface-info::apply-macro-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#interface-identifier->precedence-list
      (lambda (_%id55895%_)
        (cons _%id55895%_
              (let ((__obj157473 (gx#syntax-local-value _%id55895%_)))
                (if (##structure-direct-instance-of?
                     __obj157473
                     'gerbil/core/contract~TypeInfo#interface-info::t)
                    (##unchecked-structure-ref __obj157473 '8 '#f '#f)
                    (class-slot-ref
                     gerbil/core/contract~TypeInfo#interface-info::t
                     __obj157473
                     'interface-precedence-list))))))
    (define gerbil/core/contract~TypeInfo#interface-mixin->precedence-list
      (lambda (_%lst55890%_)
        (let ((_g157697_
               (c4-linearize
                '()
                _%lst55890%_
                'get-precedence-list:
                gerbil/core/contract~TypeInfo#interface-identifier->precedence-list
                'struct:
                false
                'eq:
                gx#free-identifier=?
                'get-name:
                gx#stx-e)))
          (begin
            (let ((_g157698_
                   (if (##values? _g157697_) (##values-length _g157697_) 1)))
              (if (not (##fx= _g157698_ 2))
                  (error "Context expects 2 values" _g157698_)))
            (let ((_%linearized55892%_ (##values-ref _g157697_ 0))
                  (_%_55893%_ (##values-ref _g157697_ 1)))
              _%linearized55892%_)))))
    (define gerbil/core/contract~TypeInfo#make-interface-method-specs
      (lambda (_%specs55831%_)
        (letrec ((_%formal55833%_
                  (lambda (_%arg55885%_)
                    (if (gx#stx-pair? _%arg55885%_)
                        (gx#syntax->list _%arg55885%_)
                        (if (gx#stx-keyword? _%arg55885%_)
                            (gx#stx-e _%arg55885%_)
                            _%arg55885%_)))))
          (gx#stx-map
           (lambda (_%spec55835%_)
             (let* ((_%$%g5583655847%_ (gx#syntax->list _%spec55835%_))
                    (_%$%E5583855851%_
                     (lambda ()
                       (error '"No clause matching"
                              _%$%g5583655847%_
                              '([name args result . binders]))
                       (void)))
                    (_%$%K5583955859%_
                     (lambda (_%binders55854%_
                              _%result55855%_
                              _%args55856%_
                              _%name55857%_)
                       (cons (gx#stx-e _%name55857%_)
                             (cons (gx#stx-map _%formal55833%_ _%args55856%_)
                                   (cons _%result55855%_ _%binders55854%_))))))
               (if (pair? _%$%g5583655847%_)
                   (let ((_%$%hd5584055862%_ (##car _%$%g5583655847%_))
                         (_%$%tl5584155864%_ (##cdr _%$%g5583655847%_)))
                     (let ((_%name55867%_ _%$%hd5584055862%_))
                       (if (pair? _%$%tl5584155864%_)
                           (let ((_%$%hd5584255869%_
                                  (##car _%$%tl5584155864%_))
                                 (_%$%tl5584355871%_
                                  (##cdr _%$%tl5584155864%_)))
                             (let ((_%args55874%_ _%$%hd5584255869%_))
                               (if (pair? _%$%tl5584355871%_)
                                   (let ((_%$%hd5584455876%_
                                          (##car _%$%tl5584355871%_))
                                         (_%$%tl5584555878%_
                                          (##cdr _%$%tl5584355871%_)))
                                     (let* ((_%result55881%_
                                             _%$%hd5584455876%_)
                                            (_%binders55883%_
                                             _%$%tl5584555878%_))
                                       (declare (not safe))
                                       (_%$%K5583955859%_
                                        _%binders55883%_
                                        _%result55881%_
                                        _%args55874%_
                                        _%name55867%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E5583855851%_)))))
                           (let () (declare (not safe)) (_%$%E5583855851%_)))))
                   (let () (declare (not safe)) (_%$%E5583855851%_)))))
           _%specs55831%_))))
    (define gerbil/core/contract~TypeInfo#interface-info-method-signature
      (lambda (_%info55821%_ _%method55822%_)
        (let ((_%$%sig5582355827%_
               (find (lambda (_%sig55825%_)
                       (eq? _%method55822%_ (car _%sig55825%_)))
                     (let ((__obj157474 _%info55821%_))
                       (if (##structure-direct-instance-of?
                            __obj157474
                            'gerbil/core/contract~TypeInfo#interface-info::t)
                           (##unchecked-structure-ref __obj157474 '7 '#f '#f)
                           (class-slot-ref
                            gerbil/core/contract~TypeInfo#interface-info::t
                            __obj157474
                            'interface-methods))))))
          (if _%$%sig5582355827%_
              (let ((_%sig55829%_ _%$%sig5582355827%_)) (cdr _%sig55829%_))
              '#f))))
    (define gerbil/core/contract~TypeInfo#interface-info-method-offset
      (lambda (_%info55778%_ _%method55779%_)
        (let ((_%methods55781%_
               (let ((__obj157475 _%info55778%_))
                 (if (##structure-direct-instance-of?
                      __obj157475
                      'gerbil/core/contract~TypeInfo#interface-info::t)
                     (##unchecked-structure-ref __obj157475 '7 '#f '#f)
                     (class-slot-ref
                      gerbil/core/contract~TypeInfo#interface-info::t
                      __obj157475
                      'interface-methods)))))
          (let _%loop55783%_ ((_%rest55785%_ _%methods55781%_)
                              (_%index55786%_ '2))
            (let* ((_%$%rest5578755795%_ _%rest55785%_)
                   (_%$%else5578955803%_ (lambda () '#f))
                   (_%$%K5579155809%_
                    (lambda (_%rest55806%_ _%method-sig55807%_)
                      (if (eq? _%method55779%_ (car _%method-sig55807%_))
                          _%index55786%_
                          (let ((__tmp157699
                                 (let ((_g145327_ _%index55786%_)
                                       (_g145328_ '1))
                                   (let ((_g145329_
                                          (##fx+? _g145327_ _g145328_)))
                                     (if _g145329_
                                         _g145329_
                                         (fx+ _g145327_ _g145328_))))))
                            (declare (not safe))
                            (_%loop55783%_ _%rest55806%_ __tmp157699))))))
              (if (pair? _%$%rest5578755795%_)
                  (let ((_%$%hd5579255812%_ (##car _%$%rest5578755795%_))
                        (_%$%tl5579355814%_ (##cdr _%$%rest5578755795%_)))
                    (let* ((_%method-sig55817%_ _%$%hd5579255812%_)
                           (_%rest55819%_ _%$%tl5579355814%_))
                      (declare (not safe))
                      (_%$%K5579155809%_ _%rest55819%_ _%method-sig55817%_)))
                  (let () (declare (not safe)) (_%$%else5578955803%_))))))))
    (define gerbil/core/contract~TypeInfo#syntax-local-interface-info?__%
      (lambda (_%stx55760%_ _%is?55761%_)
        (if (gx#identifier? _%stx55760%_)
            (let ((_%$%e5576255764%_
                   (gx#syntax-local-value _%stx55760%_ false)))
              (if _%$%e5576255764%_
                  (let ((_%e55766%_ _%$%e5576255764%_))
                    (if (let ()
                          (declare (not safe))
                          (class-instance?
                           gerbil/core/contract~TypeInfo#interface-info::t
                           _%e55766%_))
                        (_%is?55761%_ _%e55766%_)
                        '#f))
                  '#f))
            '#f)))
    (define gerbil/core/contract~TypeInfo#syntax-local-interface-info?__0
      (lambda (_%stx55771%_)
        (let ((_%is?55773%_ true))
          (gerbil/core/contract~TypeInfo#syntax-local-interface-info?__%
           _%stx55771%_
           _%is?55773%_))))
    (define gerbil/core/contract~TypeInfo#syntax-local-interface-info?
      (lambda (_g157700_ #!optional (_g157701_ '#!missing-argument))
        (cond ((##eq? _g157701_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#syntax-local-interface-info?__0
                _g157700_))
              (else
               (gerbil/core/contract~TypeInfo#syntax-local-interface-info?__%
                _g157700_
                _g157701_)))))))
