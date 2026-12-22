# Implementing interfaces

## Overview

Use `implement` to bind a set of methods and prepare the interface prototype for a concrete class. The [object system guide](../guide/object-system.md) introduces interface declarations, casts and method dispatch.

A type that already has procedures for its operations can bind them to
interface methods in one place. Clients can then call through the interface
without depending on the concrete class.

```scheme
(import :std/interface)
```

### A named operation

The method receives the underlying object. The exported procedure can take
either a raw object that implements the interface or an interface wrapper.

```scheme
(interface Sized (size) => :fixnum)
(defstruct Packet (payload))
(implement Sized Packet
  (size (lambda (self) (string-length (Packet-payload self)))))
(defcall-interface-method Sized size (size-of obj))
(size-of (Packet "abc"))             ; => 3
(size-of (Sized (Packet "abc")))     ; => 3
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`defcall-interface-method`](#defcall-interface-method) | Define a procedure for an interface operation. |
| [`implement`](#implement) | Bind methods for a concrete type. |
| [`class-interface-prototype`](#class-interface-prototype) | Obtain a class prototype. |

## Reference

### Macros

#### defcall-interface-method

```scheme def
(defcall-interface-method Interface method (proc obj arg ...))
(defcall-interface-method Interface method (proc obj arg ...) ~ Type)
```

`(defcall-interface-method Interface method (proc receiver arg ...))` defines a procedure that calls the indicated method. The method must exist at expansion time. The generated call observes its argument contracts and defaults. An optional trailing result annotation specifies how to check or assert the result.

#### implement

```scheme def
(implement Interface klass (method proc) ...)
(implement Interface (klass (method proc) ...) ...)
(implement (Interface (klass (method proc) ...) ...) ...)
```

`(implement Interface Type (method procedure) ...)` binds each procedure with `defmethod` and `interface: Interface`, then prepares the prototype. Use `(implement Interface (Type (method procedure) ...) ...)` for several types, or group these clauses by interface in a single `implement` form.

### Procedures

#### class-interface-prototype

```scheme def
(def (class-interface-prototype (klass          : :class)
				(descriptor     : interface-descriptor)
				(instance-class : :class)))
```

Return the cached prototype when one exists, otherwise create it. This low-level operation supplies no receiver. Use it only with methods designed to run without one.
