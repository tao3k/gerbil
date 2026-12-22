# Implementing an interface with instance

## Overview

Group method definitions for a class under one interface. The expansion
uses `defmethod` with `interface:` for each implementation. See
[the object system](../guide/object-system.md) for dispatch and method contracts.

This form is useful when reading or maintaining a group of related methods.
The common class and interface appear once, so the individual definitions can
concentrate on the operations they implement.

```scheme
(import :std/instance)
```

### Naming the receiver

The class binding gives access to fields. The interface binding lets one
method call another through the same interface.

```scheme
(interface Counter
  (value)
  (twice))
(defstruct tally (n))

(instance (counter Counter) (self tally)
  ((value) self.n)
  ((twice) (* 2 (counter.value))))

(def c (Counter (tally 21)) : Counter)
(c.twice)   ; => 42
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`definstance-method`](#definstance-method) | Bind one method. |
| [`instance`](#instance) | Bind a group of methods. |

## Reference

### Macros

#### definstance-method

```scheme def
(definstance-method interface-spec class-spec
  ((method . arguments) body ...)
  rebind: boolean)
```

Accepts the same receiver specifications and optional flag as `instance`.
This is the single-method form used by its expansion.

#### instance

```scheme def
(instance interface-spec class-spec
  ((method . arguments) body ...) ...
  rebind: boolean)
```

Use an interface name or `(name Interface)` for `interface-spec`.
Use a class name or `(self Class)` for `class-spec`. A bare class name
introduces a fresh receiver identifier, so a free `self` in the body
still refers to its outer binding. The method argument list omits the
receiver. The optional `rebind:` flag defaults to `#f` and must be a
literal boolean. Use `#t` to replace existing method bindings.
