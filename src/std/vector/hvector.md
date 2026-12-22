# Homogeneous vector types

## Overview

Identify the numeric representation of a homogeneous vector using a
small integer. This operation examines the type of the vector independently
of its length.

A serializer can use the index to select a writer once per vector. An empty
vector still carries its representation, so the same dispatch works even when
there is no first element to inspect.

```scheme
(import :std/vector/hvector)
```

### Looking up the representation

```scheme
(hvector-type-index (u8vector 1 2))   ; => 1
(hvector-type-index (f64vector))      ; => 9
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`hvector-type-index`](#hvector-type-index) | Index the vector element type. |

## Reference

### Procedures

#### hvector-type-index

```scheme def
(def (hvector-type-index (v : :hvector)) => :fixnum)
```

Indices 0 through 9 correspond in order to `s8`, `u8`, `s16`, `u16`, `s32`, `u32`, `f32`, `s64`, `u64` and `f64`.
