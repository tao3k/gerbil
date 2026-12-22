# The metaobject protocol

A class descriptor is a value. The type binding `Point` enables syntax
such as `(Point 2 3)`. Its descriptor `Point::t` enables code that chooses
the class dynamically. A descriptor holds the class identity, representation,
precedence list and method tables. Consult the [object system guide](../../guide/object-system.md)
for worked examples of metaclasses and specialization.

```scheme
(defstruct Point (x y))
(defmethod {sum Point}
  (lambda (self) (+ self.x self.y)))

(def p (make-instance Point::t 2 3))
(eq? (class-of p) Point::t)           ; #t
(class-type-slot-list Point::t)       ; (x y)
(call-method p 'sum)                  ; 5
```

## Descriptors

### class-of

```scheme def
(def (class-of obj)
  => (:- :class))
```

`(class-of value)` returns the descriptor used for method lookup,
including for values represented natively by Gambit. `(object? x)`
recognizes structures with Gerbil class descriptors. `(object-class x)`
expects such an object and retrieves its descriptor directly.
`(type-of x)` reports a lower-level representation category. Use
`class-of` for dispatch.

### class-type? and class-type=?

```scheme def
(def (class-type? obj))
(def (class-type=? (x : :class) (y : :class))
  => :boolean)
```

`(class-type? x)` recognizes a class descriptor.
`(class-type=? a b)` compares the type IDs. Printed class names need
not be unique. Two separate template instantiations with the same
parameters normally have distinct IDs.

| Accessor on a descriptor | Result |
| --- | --- |
| `class-type-id`, `class-type-name` | Unique ID and printable name |
| `class-type-flags` | Representation and class flags. Prefer the predicates below |
| `class-type-super`, `class-type-fields` | Native supertype and field metadata |
| `class-type-precedence-list` | Ordered ancestors used for inheritance and method resolution |
| `class-type-slot-vector`, `class-type-slot-table` | Slots in physical layout order and name-to-offset information |
| `class-type-slot-list`, `class-type-field-count` | Slot names and payload size, excluding the descriptor word |
| `class-type-field-list` | Field names, taking account of an underlying system type. `type-field-list` works on the underlying type |
| `class-type-properties` | Property association list. `(class-type-properties-put! klass key value)` updates a keyword property |
| `class-type-constructor` | Initializer selector, or `#f` |
| `class-type-initializer` | Cached effective constructor procedure, which can be absent even when there is a selector |
| `class-type-methods` | Methods installed on this descriptor. Use `bind-method!` to modify dispatch |

`class-type-struct?` identifies a structure layout. `class-type-metaclass?`
identifies a class of descriptors. `class-type-system?` identifies
a system class. `class-type-abstract?` tests whether allocation is
forbidden. `class-type-final?` tests whether subclassing is forbidden.
`class-type-sealed?` concerns method specialization. `class-type-opaque?`
and `class-type-acyclic?` describe representation properties.

### subclass? and substruct?

```scheme def
(def (subclass? (maybe-sub-class : :class) (maybe-super-class : :class)))
(def (substruct? (maybe-sub-struct : :class) (maybe-super-struct : :class))
  => :boolean)
```

`(subclass? sub super)` accepts the class itself and any class with
`super` in its precedence list. `(substruct? sub super)` follows the
single native structure chain. It cannot establish arbitrary mixin
membership.

| Instance test | Meaning |
| --- | --- |
| `(direct-instance? klass x)` | The structure's exact type has this ID |
| `(struct-instance? klass x)` | The structure's native inheritance chain contains this ID |
| `(class-instance? klass x)` | The result of `class-of` is a subclass of `klass` |

The [system class table](../core/objects.md#system-classes) pairs
prelude type names with runtime descriptors, parents and predicates.
For example, `:pair` names `pair::t`. Proper lists use a structural
contract. A pair alone establishes nothing about its cdr.

### make-class-type

```scheme def
(def (make-class-type (id            : :symbol)
                      (name          : :symbol)
                      (direct-supers : (List :class))
                      (direct-slots  : (List :symbol))
                      (properties    : (AList :t :t))
                      (constructor   :~ (? (or not symbol?)) :- :symbol))
  => :class)
```

The first two arguments are symbols, the next two lists of descriptors
and slot symbols. Properties are an association list. The constructor
is a selector or `#f`. The runtime computes a consistent precedence
order and physical layout using [C4](c3.md). A final superclass or
inconsistent inheritance order is an error. Prefer `defclass` or
`defstruct` when the definition is known at expansion time. Those
forms supply the corresponding static type information as well.

`(make-class-predicate klass)` builds the instance predicate.
`(make-class-slot-accessor klass slot)` and
`(make-class-slot-mutator klass slot)` produce reader and writer
procedures. `make-class-slot-unchecked-accessor` and
`make-class-slot-unchecked-mutator` assume suitable receivers.
A declaration's component contracts can impose additional obligations
beyond selecting the right slot.

## Allocation and initialization

### new-instance

```scheme def
(def (new-instance (klass : :class))
  => :object)
```

`(new-instance klass)` allocates a concrete instance with its fields
initially set to `#f`. It **does not call the constructor**. A serializer
or custom constructor must establish every slot invariant before exposing
the result. Abstract classes, including template bases, cannot be
instantiated. A known abstract descriptor can cause a compile-time error.

### make-instance

```scheme def
(def (make-instance (klass : :class) . args))
(def (constructor-init! (klass : :class) (kons-id : :symbol) (obj : :object) . args)
  => :void)
(def (struct-instance-init! (obj : :object) . args)
  => :void)
(def (class-instance-init! (obj : :object) . args)
  => :void)
(def (object-fill! (obj : :object) fill)
  => :object)
(def (struct-copy (struct : :object))
  => (:- :object))
(def (struct->list (obj : :object))
  => (:- List))
(def (class->list (obj : :object))
  => (:- (Pair :class (PList :keyword :t))))
```

`(make-instance klass arg ...)` selects the declared constructor, the
metaclass protocol or default initialization. It returns the new object.
Default structure construction expects one argument per field. Class
initialization uses keyword and value pairs. `make-class-instance` is
an alias of `make-instance`.

| Procedure | Effect |
| --- | --- |
| `(constructor-init! klass selector obj arg ...)` | Invoke the constructor for an allocated receiver |
| `(struct-instance-init! obj arg ...)` | Fill fields left to right. Fewer arguments leave remaining fields alone. Excess arguments are an error |
| `(class-instance-init! obj key: value ...)` | Initialize named slots. Unknown slots and malformed pairs are errors |
| `(object-fill! obj value)` | Overwrite all payload fields and return the object. The caller must maintain any declared invariants |
| `(struct-copy obj)` | Shallow copy with the same descriptor |
| `(struct->list obj)` | Descriptor followed by positional contents |
| `(class->list obj)` | Descriptor followed by keyword and value pairs |

The implementation primitive `__make-object` assumes an instantiable
descriptor and its exact representation size, including the class
word. Use `new-instance` when allocating from a descriptor.

## Slots

```scheme def
(def (slot-ref obj (slot : :symbol) (E : :procedure := __slot-error)))
(def (slot-set! obj (slot : :symbol) val (E : :procedure := __slot-error)))
(def (unchecked-slot-ref obj slot))
(def (unchecked-slot-set! obj slot val))
```

`(slot-ref obj slot)` and `(slot-set! obj slot value)` use a symbol
and the actual class's slot table. A missing slot raises an error.
An optional final procedure receives `obj` and `slot` on lookup failure.
For example, `(slot-ref obj 'comment false)` yields `#f` if that slot is
missing. `unchecked-slot-ref` and `unchecked-slot-set!` require a valid
object and slot. Reflective writes must respect the same invariants as
generated mutators. Use declared accessors when the type is known.

## Method resolution

### call-method

```scheme def
(def (call-method obj (id : :symbol) . args))
(def (method-ref obj (id : :symbol)))
(def (bound-method-ref obj (id : :symbol)))
(def (checked-method-ref obj id))
(def (checked-bound-method-ref obj (id : :symbol)))
```

`(call-method obj id arg ...)` resolves the selector symbol and invokes
the method with `obj` as its first argument. Failure to resolve is an
error. The procedure returned by lookup can be an unchecked entry.

```scheme
(defstruct Counter (value))
(defmethod {plus Counter}
  (lambda (self n) (+ self.value n)))
(def c (Counter 9))
((method-ref c 'plus) c 3)           ; 12
((bound-method-ref c 'plus) 3)       ; 12
```

| Lookup | Receiver and failure behavior |
| --- | --- |
| `(method-ref obj id)` | Raw procedure taking the receiver first, or `#f` |
| `(checked-method-ref obj id)` | Same calling convention, raises on a missing method |
| `(bound-method-ref obj id)` | Closure capturing the receiver, or `#f` |
| `(checked-bound-method-ref obj id)` | Closure capturing the receiver, raises on a missing method |
| `(direct-method-ref klass obj id)` | Ask the specified class for a direct implementation |
| `(find-method klass obj id)` | Look up the effective implementation, including inheritance |
| `(next-method klass obj id)` | Find the next implementation after the defining class in the receiver's precedence order |
| `(call-next-method klass obj id arg ...)` | Invoke that next implementation |

### bind-method!

```scheme def
(def (bind-method! klass (id : :symbol) (proc : :procedure) (rebind? #f))
  => :void)
```

`(bind-method! klass id proc rebind?)` installs an implementation.
The final argument defaults to `#f`. Explicit rebinding allows
replacement. Use this operation instead of modifying a method table
directly so that specialization and initializer caches can be maintained.
A method matching the constructor selector affects initializer lookup.
Changing an unrelated selector leaves the initializer intact.

### bind-specializer! and seal-class!

```scheme def
(def (bind-specializer! method-proc specializer))
(def (seal-class! (klass : :class))
  => :void)
```

`(bind-specializer! method-proc specializer)` associates an implementation
with a procedure of the concrete class and specialized method table.
It can resolve known slot offsets and method calls once per class.
Creating an [interface prototype](interfaces.md) also uses specialization.

`(seal-class! klass)` prepares a combined method table and marks the
class sealed. Subclasses can be sealed independently. Finality is a
separate constraint on inheritance. The lower-level `class-type-seal!`
sets the flag and clears the cached initializer. It omits the preparation
performed by `seal-class!`.
