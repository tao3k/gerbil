# Binary representation tags

## Overview

The binary reader and writer use these tags to distinguish encoded values. A
tag identifies the representation to read next. It is not a class
descriptor.

For example, a decoder needs both the number of elements in a homogeneous
vector and the width of each element to know how many bytes to read. The
vector tag supplies the representation even for an empty vector.

```scheme
(import :std/serde/binary)
```

### Homogeneous vectors

```scheme
(def bytes #u8(1 2 3))
(= (hvector-tag bytes) u8vector-tag)   ; => #t
(hvector-length bytes)                 ; => 3
```

The length counts elements. The tag selects their representation.
`hvector-write-packed-proc` returns the corresponding bulk write operation.
Use [`marshal`](marshal.md#marshal) to write a complete value, including
the tag and length.

## Exports

| Binding | Description |
| --- | --- |
| [Binary tags](#binary-tags) | Tag values used on the wire |
| [`hvector-length`](#hvector-length) | Count elements in a homogeneous vector. |
| [`hvector-tag`](#hvector-tag) | Select the tag for a homogeneous vector. |
| [`hvector-write-packed-proc`](#hvector-write-packed-proc) | Select the bulk writer for the element type. |

See also [Serialization](../serde.md).

## Reference

### Constants

#### Binary tags

| Binding | Value |
| --- | ---: |
| `absent-tag` | `30` |
| `anchor-tag` | `0` |
| `box-tag` | `41` |
| `char-tag` | `20` |
| `class-tag` | `2` |
| `cpxnum-tag` | `60` |
| `deleted-tag` | `29` |
| `eof-tag` | `25` |
| `f32vector-tag` | `54` |
| `f64vector-tag` | `55` |
| `false-tag` | `22` |
| `float32-tag` | `18` |
| `float64-tag` | `19` |
| `hash-table-tag` | `5` |
| `key-tag` | `32` |
| `keyword-tag` | `58` |
| `list-begin-tag` | `70` |
| `list-end-tag` | `71` |
| `list-tail-tag` | `72` |
| `null-tag` | `21` |
| `object-begin-tag` | `3` |
| `object-end-tag` | `4` |
| `optional-tag` | `31` |
| `ratnum-tag` | `59` |
| `reference-tag` | `1` |
| `rest-tag` | `33` |
| `s16vector-tag` | `48` |
| `s32vector-tag` | `50` |
| `s64vector-tag` | `52` |
| `s8vector-tag` | `42` |
| `sint-tag` | `17` |
| `string-tag` | `56` |
| `symbol-tag` | `57` |
| `true-tag` | `23` |
| `u16vector-tag` | `49` |
| `u32vector-tag` | `51` |
| `u64vector-tag` | `53` |
| `u8vector-tag` | `43` |
| `uint-tag` | `16` |
| `unbound-tag` | `26` |
| `unbound2-tag` | `27` |
| `unused-tag` | `28` |
| `values-tag` | `63` |
| `vector-tag` | `40` |
| `void-tag` | `24` |

### Procedures

#### hvector-length

```scheme def
(def (hvector-length (v : :hvector))
  => :fixnum)
```

Return the element count using the length operation for the vector's
representation.

#### hvector-tag

```scheme def
(def (hvector-tag (v : :hvector))
  => :fixnum)
```

Return the binary format tag identifying the vector's element type.

#### hvector-write-packed-proc

```scheme def
(def (hvector-write-packed-proc (v : :hvector))
  => :procedure)
```

Select the procedure that writes this kind of homogeneous vector as packed data.
