# Marshalling values

## Overview

Marshal a value into its external representation. The write context controls
graph handling and the state shared by the operations for one encoding.

If two fields point to the same mutable object, encode the containing object
in one call. The writer can then see both references together and preserve
their relationship across a round trip.

```scheme
(import :std/serde/marshal)
```

### Sharing across a round trip

```scheme
(import :std/serde/unmarshal)
(def item (vector 42))
(def packet (marshal (vector item item)))
(def result (unmarshal packet))
(eq? (vector-ref result 0) (vector-ref result 1))   ; => #t
```

The two elements of `result` refer to the same reconstructed vector.
The [scanner](scan.md) discovers the repeated occurrence. The
[writer](serialize.md) emits an anchor for the first occurrence and
a reference for the second.

Use a fresh context for each independent message. A context remembers
what has already been written. The optional `dag: #t` rejects cycles
while still allowing shared subgraphs. The `allow-class:` procedure
receives a class descriptor. The default integer limit is 16,384 bits.

## Exports

| Binding | Description |
| --- | --- |
| [`MarshalEnv`](#marshalenv) | Implement the binary encoding of primitive values and delimiters. |
| [`marshal`](#marshal) | Encode one object graph as a byte vector. |
| [`marshal-context`](#marshal-context) | Select cycle handling, class policy and the integer size limit. |

See also [Serialization](../serde.md).

## Reference

### Types and templates

#### MarshalEnv

```scheme def
(defstruct MarshalEnv
  ((max-integer-bits     :- :fixnum)
   (hvector-write-packed :- :procedure))
  final: #t)
```

Holds the options used by the binary writer, including the integer width limit.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| [`MarshalEnv`](#marshalenv) | [`WriteTraits`](interface.md#writetraits) |

### Procedures

#### marshal

```scheme def
(def (marshal (obj : :t) (ctx (marshal-context) : WriteContext))
  => :u8vector)
```

Serialize one value into a byte vector using the supplied binary write context.

#### marshal-context

```scheme def
(def (marshal-context dag:         (dag?                  : :boolean := #f)
                      allow-class: (allow-class?          : :procedure := (lambda (x) #t) )
                      max-integer-bits: (max-integer-bits : :fixnum := 16384))
  => WriteContext)
```

Set up binary output with the requested sharing policy, class filter and maximum
integer width.
