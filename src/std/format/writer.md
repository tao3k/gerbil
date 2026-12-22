# Writing Gerbil values

The writer handles the representation of individual values on a buffered
destination. The formatting API supplies the surrounding text and the
destination.

A value nested inside a pair or vector still belongs to the same output
operation. Carry the writing environment into the nested call so that a
reference back to an enclosing object is visible.

```scheme
(import :std/format/writer)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`buffer-cache-get-float-format-buffer`](#buffer-cache-get-float-format-buffer) | Borrow scratch storage for assembling the floating-point format specification. |
| [`buffer-cache-get-float-output-buffer`](#buffer-cache-get-float-output-buffer) | Borrow a byte vector to hold the formatted floating-point output. |
| [`buffer-write-digits`](#buffer-write-digits) | Place decimal digits in a byte buffer at the supplied position. |
| [`BufferedWriter-format-float`](#bufferedwriter-format-float) | Format a floating-point value and send its representation to the buffered output. |
| [`hvector-prefix`](#hvector-prefix) | Return the reader prefix that identifies the element type of a homogeneous vector. |

See also [Formatting](../format.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `FormatEnv` | [`WriteTraits`](../serde/interface.md#writetraits) |

### Procedures

#### buffer-cache-get-float-format-buffer

```scheme def
(buffer-cache-get-float-format-buffer flags width precision flonum-repr)
```

Borrow scratch storage for assembling the floating-point format specification.

#### buffer-cache-get-float-output-buffer

```scheme def
(buffer-cache-get-float-output-buffer flags width precision flonum-repr)
```

Borrow a byte vector to hold the formatted floating-point output.

#### buffer-write-digits

```scheme def
(buffer-write-digits buf i int)
```

Place decimal digits in a byte buffer at the supplied position.

#### BufferedWriter-format-float

```scheme def
(def (BufferedWriter-format-float writer (num : :flonum) flags width precision (flonum-repr :- :fixnum)))
```

Format a floating-point value and send its representation to the buffered output.

#### hvector-prefix

```scheme def
(def (hvector-prefix (v : :hvector))
  => :u8vector)
```

Return the reader prefix that identifies the element type of a homogeneous vector.
