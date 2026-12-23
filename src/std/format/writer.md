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
(def (buffer-cache-get-float-format-buffer flags width precision (flonum-repr : :fixnum))
  => :u8vector)
```

Take a buffer from [`buffer-cache.get`](../io/bio/cache.md#buffer-cacheget),
sized for the conversion, and write a NUL-terminated C `printf` conversion into it: `%`, then the
characters of the `flags` list, the `width` digits, `.` and the `precision`
digits, and the conversion character with code `flonum-repr`. `flags`,
`width` and `precision` may each be `#f` to omit that part. Return the
buffer to the cache with [`buffer-cache.put!`](../io/bio/cache.md#buffer-cacheput)
when done.
This procedure exists only on the C target.

```scheme
> (def f (buffer-cache-get-float-format-buffer [#\+] 8 3 (char->integer #\f)))
> (utf8->string (subu8vector f 0 7))
"%+8.3f\x0;"
```

#### buffer-cache-get-float-output-buffer

```scheme def
(def (buffer-cache-get-float-output-buffer flags width precision (flonum-repr : :fixnum))
  => :u8vector)
```

Take a buffer from [`buffer-cache.get`](../io/bio/cache.md#buffer-cacheget)
large enough for `printf` to format a double with this conversion,
including the terminating NUL. It reserves room for 311 integer digits
with `f` or `F` and 8 bytes otherwise, plus the precision (6 when `#f`),
and at least `width` and 31 bytes. `flags` is ignored. The cache may hand
back a larger buffer. Return it with
[`buffer-cache.put!`](../io/bio/cache.md#buffer-cacheput) when done.
This procedure exists only on the C target.

```scheme
> (u8vector-length (buffer-cache-get-float-output-buffer #f #f 2 (char->integer #\e)))
32
```

#### buffer-write-digits

```scheme def
(def (buffer-write-digits (buf : :u8vector) (i : :fixnum) (int :~ nonnegative-fixnum? :- :fixnum))
  => :fixnum)
```

Write the decimal digits of the nonnegative `int` as ASCII into `buf`
starting at index `i`, and return the index after the last digit.
A negative `int` is a contract violation. When the digits
do not fit, `u8vector-set!` raises an out-of-range error after writing the
digits that fit. This procedure exists only on
the C target.

```scheme
> (def b (make-u8vector 8 0))
> (buffer-write-digits b 1 4096)
5
> b
#u8(0 52 48 57 54 0 0 0)
```

#### BufferedWriter-format-float

```scheme def
(def (BufferedWriter-format-float (writer : BufferedWriter) (num : :flonum) flags width precision (flonum-repr :- :fixnum)) => :fixnum)
```

Format a floating-point value and send its representation to the buffered output.
On the C target it formats with `snprintf`, which takes an `int` width and
precision: a `width` or `precision` above 2147483647 raises a
`ContractViolation` before any buffer is allocated.

#### hvector-prefix

```scheme def
(def (hvector-prefix (v : :hvector))
  => :u8vector)
```

Return the reader prefix that identifies the element type of a homogeneous vector.
