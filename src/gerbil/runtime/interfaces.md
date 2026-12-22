# Interface dispatch

An interface wrapper pairs a receiver with a set of resolved method
procedures. Two objects of the same implementing class can share the
work of resolving those methods. A wrapper still points to a particular
receiver. See [interface definitions](../core/interfaces.md#interface)
for the source syntax.

A loop that processes a stream can obtain the interface once and use its
resolved operations for each block. The receiver stays the same throughout the
traversal, even when different calls to the loop use different stream classes.

```scheme
(defstruct Gauge (n))
(interface Readable
  (reading) => :t)
(defmethod {reading Gauge}
  (lambda (self) self.n)
  interface: Readable)

(def sensor (Gauge 42))
(def view (Readable sensor))
(eq? (interface-instance-object view) sensor) ; #t
(eq? (Readable view) view)                    ; #t
```

## Descriptors and wrappers

```scheme def
(defstruct interface-instance (object)
  print: (object))
(defstruct interface-descriptor
  (type methods
   (index : :fixnum))
  final: #t
  print: (type index)
  constructor: :init!)
(defclass (CastError Error) ()
  constructor: :init!)
```

`interface-instance::t` is the base descriptor for wrappers.
`interface-instance?` recognizes one and `interface-instance-object`
retrieves its receiver. An `interface-descriptor` records the concrete
wrapper type, method selectors and a dispatch index. Its accessors are
`interface-descriptor-type`, `interface-descriptor-methods` and
`interface-descriptor-index`. The wrapper's class descriptor is distinct
from the descriptor used by the cast procedures.

## Casts

```scheme def
(def (cast descriptor obj))
(def (try-cast descriptor obj))
(def (satisfies? descriptor obj))
(def (cast-to (exemplar : interface-instance) obj))
```

| Operation | Behavior |
| --- | --- |
| `(cast descriptor obj)` | Return a matching wrapper unchanged or adapt the object. Raise a cast error on failure |
| `(try-cast descriptor obj)` | Attempt the same conversion, returning `#f` if the receiver cannot implement the interface |
| `(satisfies? descriptor obj)` | Test whether adaptation is possible |
| `(cast-to exemplar obj)` | Adapt `obj` to the concrete interface represented by `exemplar` |

`interface-cast-error?` recognizes a failed cast. An abstract interface
template can test that an existing wrapper belongs to its family.
Adapting a raw receiver requires a concrete interface. For instance,
`hash-copy` uses the input table as the exemplar when wrapping the new
storage. This preserves the concrete type even inside generic code.

## Resolution and invocation

```scheme def
(def (resolve-interface-prototype descriptor obj))
(def (with-prototype (descriptor : interface-descriptor) obj
       (with-prototype+receiver : :procedure)
       (with-receiver           : :procedure)))
```

The first adaptation may resolve and specialize implementations for the
receiver's class. The runtime retains the resulting prototype for later
casts. A subsequent adaptation copies the prototype and installs the
receiver. A checked call through a wrapper enforces the declared argument
contracts before invoking the implementation. A direct compiled call
can unpack the wrapper in place and eliminate checks the caller proves.

`(resolve-interface-prototype descriptor obj)` returns two values, the
prototype or existing wrapper and the actual receiver. `with-prototype`
takes a descriptor, object and two procedures. For adaptation it calls
the first with the descriptor, prototype and receiver. For an existing
instance it calls the second with the instance. These operations support
direct dispatch without allocating an intermediate wrapper.
