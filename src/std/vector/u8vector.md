# u8vector Utilities

Read or write numbers in a byte vector using a chosen byte order.
For a binary format, specify the field width and endianness explicitly.
The conversion procedures also handle lists of signed or unsigned integers.

For a packet header, keep offsets in bytes and read each field directly from
the packet. This lets a decoder inspect a length or a version number without
first copying the header into a separate buffer.

```scheme
(import :std/vector/u8vector)
```

## Migration notes

In v0.19 this moved from `:std/misc/bytes`. `n-bits->n-u8` is now in
`:std/number/misc`; `nat->u8vector`, `u8vector->nat`, `integer->u8vector`,
`u8vector->integer`, `nat-length-in-u8` and `integer-length-in-u8` are gone: use
`uint->u8vector`, `u8vector->uint`, `sint->u8vector` and `u8vector->sint`, whose
optional arguments are the endianness and then the size.

## Exports

| Binding | Purpose |
| --- | --- |
| [`big`](#big), [`little`](#big), [`native`](#big), [`native-endianness`](#big) | Select byte order. |
| [`endianness`](#endianness) | Check a byte order at expansion time. |
| [`&u8vector-uint-ref/le`](#u8vector-uint-refle), [`&u8vector-uint-set!/le`](#u8vector-uint-refle), [`&u8vector-uint-ref/be`](#u8vector-uint-refle), [`&u8vector-uint-set!/be`](#u8vector-uint-refle) | Access bytes without validation. |
| [`bytestring->u8vector`](#bytestring-u8vector) | Encode a byte string. |
| [`bytevector-u8-ref`](#bytevector-u8-ref), [`bytevector-u8-set!`](#bytevector-u8-ref) | Use bytevector names. |
| [`sint->u8vector`](#sint-u8vector) | Encode a signed integer. |
| [`sint-list->u8vector`](#sint-list-u8vector) | Encode signed integers. |
| [`u8vector->bytestring`](#u8vector-bytestring) | Decode a byte string. |
| [`u8vector->sint`](#u8vector-sint) | Decode a signed integer. |
| [`u8vector->sint-list`](#u8vector-sint-list) | Decode signed integers. |
| [`u8vector->uint`](#u8vector-uint) | Decode an unsigned integer. |
| [`u8vector->uint-list`](#u8vector-uint-list) | Decode unsigned integers. |
| [`u8vector-every`](#u8vector-every) | Test every byte. |
| [`u8vector-float-ref`](#u8vector-float-ref), [`u8vector-float-set!`](#u8vector-float-ref), [`u8vector-double-ref`](#u8vector-float-ref), [`u8vector-double-set!`](#u8vector-float-ref) | Access IEEE floating-point values. |
| [`u8vector-init!`](#u8vector-init-bytevector-init), [`bytevector-init!`](#u8vector-init-bytevector-init) | Initialize a byte range. |
| [`u8vector-reverse`](#u8vector-reverse) | Copy bytes in reverse order. |
| [`u8vector-reverse!`](#u8vector-reverse-1) | Reverse bytes in place. |
| [`u8vector-s8-ref`](#u8vector-s8-ref) | Read a signed byte. |
| [`u8vector-s8-set!`](#u8vector-s8-set) | Write a signed byte. |
| [`u8vector-sint-ref`](#u8vector-sint-ref) | Read a signed integer. |
| [`u8vector-sint-set!`](#u8vector-sint-set) | Write a signed integer. |
| [`u8vector-swap!`](#u8vector-swap) | Exchange two bytes. |
| [`u8vector-u16-ref`](#u8vector-u16-ref), [`u8vector-u32-ref`](#u8vector-u16-ref), [`u8vector-u64-ref`](#u8vector-u16-ref) | Access fixed-width integers. |
| [`u8vector-uint-ref`](#u8vector-uint-ref) | Read an unsigned integer. |
| [`u8vector-uint-set!`](#u8vector-uint-set) | Write an unsigned integer. |
| [`uint->u8vector`](#uint-u8vector) | Encode an unsigned integer. |
| [`uint-list->u8vector`](#uint-list-u8vector) | Encode unsigned integers. |

## Reference

### Constants

#### big

```scheme def
(def big 'big)
(def little 'little)
(def native 'native)
native-endianness
```

Pass `big` to store the most significant byte first, `little` to store
it last, or `native` to use the target's byte order. The value of
`native-endianness` is either `big` or `little`.

### Macros

#### endianness

```scheme def
(endianness big)
(endianness little)
(endianness native)
```

Expand to the named constant. Any other identifier is a syntax error.
For a byte order selected at run time, pass the value directly.

### Procedures

#### &u8vector-uint-ref/le

```scheme def
(def (&u8vector-s8-ref v i))
(def (&u8vector-s8-set! v i s8))

(def (&u8vector-uint-ref/be v k size))
(def (&u8vector-uint-ref/le v k size))
(def (&u8vector-uint-set!/be v k uint size))
(def (&u8vector-uint-set!/le v k uint size))

(def (&u8vector-sint-ref/be v k size))
(def (&u8vector-sint-ref/le v k size))
(def (&u8vector-sint-set!/be v k sint size))
(def (&u8vector-sint-set!/le v k sint size))

(def-C-lambda &u8vector-u16-ref/native (scheme-object int) unsigned-int16)
(def-C-lambda &u8vector-u16-set!/native (scheme-object int unsigned-int16) void)
(def-C-lambda &u8vector-s16-ref/native (scheme-object int) int16)
(def-C-lambda &u8vector-s16-set!/native (scheme-object int int16) void)

(def-C-lambda &u8vector-u32-ref/native (scheme-object int) unsigned-int32)
(def-C-lambda &u8vector-u32-set!/native (scheme-object int unsigned-int32) void)
(def-C-lambda &u8vector-s32-ref/native (scheme-object int) int32)
(def-C-lambda &u8vector-s32-set!/native (scheme-object int int32) void)

(def-C-lambda &u8vector-u64-ref/native (scheme-object int) unsigned-int64)
(def-C-lambda &u8vector-u64-set!/native (scheme-object int unsigned-int64) void)
(def-C-lambda &u8vector-s64-ref/native (scheme-object int) int64)
(def-C-lambda &u8vector-s64-set!/native (scheme-object int int64) void)

(def-C-lambda &u8vector-float-ref/native (scheme-object int) float)
(def-C-lambda &u8vector-float-set!/native (scheme-object int float) void)
(def-C-lambda &u8vector-double-ref/native (scheme-object int) double)
(def-C-lambda &u8vector-double-set!/native (scheme-object int double) void)

(def (&u8vector-swap! v j k))
```

The following low level unsafe operations are also exported.

#### bytestring->u8vector

```scheme def
(def (bytestring->u8vector bs (delim #\space)))
(def (bytestring->bytevector bs (delim #\space)))
```

`bytestring->bytevector` is an alias of `bytestring->u8vector`.

- `bs` — bytestring

Constructs a `u8vector` from bytestring *bs*.

This function expects a string of bytes delimited by *delim*, which can be `#f` to indicate
no delimiter. Each byte consists of two hexadecimal characters.

::: tip Examples:
```scheme
> (bytestring->u8vector "FF AB 00")
#u8(255 171 0)
> (u8vector->bytestring (bytestring->u8vector "FF AB 00"))
"FF AB 00"
> (string->bytes "FF AB 00")
#u8(70 70 32 65 66 32 48 48)
```
:::

#### bytevector-u8-ref

```scheme def
(defalias bytevector-u8-ref u8vector-ref)
(defalias bytevector-u8-set! u8vector-set!)
(defalias bytevector-s8-ref u8vector-s8-ref)
(defalias bytevector-s8-set! u8vector-s8-set!)

(defalias bytevector-uint-ref u8vector-uint-ref)
(defalias bytevector-uint-set! u8vector-uint-set!)
(defalias bytevector-sint-ref u8vector-sint-ref)
(defalias bytevector-sint-set! u8vector-sint-set!)

(defalias bytevector->uint-list u8vector->uint-list)
(defalias bytevector->sint-list u8vector->sint-list)
(defalias uint-list->bytevector uint-list->u8vector)
(defalias sint-list->bytevector sint-list->u8vector)

(defalias bytevector-u16-ref u8vector-u16-ref)
(defalias bytevector-u16-native-ref u8vector-u16-native-ref)
(defalias bytevector-u16-set! u8vector-u16-set!)
(defalias bytevector-u16-native-set! u8vector-u16-native-set!)

(defalias bytevector-s16-ref u8vector-s16-ref)
(defalias bytevector-s16-native-ref u8vector-s16-native-ref)
(defalias bytevector-s16-set! u8vector-s16-set!)
(defalias bytevector-s16-native-set! u8vector-s16-native-set!)

(defalias bytevector-u32-ref u8vector-u32-ref)
(defalias bytevector-u32-native-ref u8vector-u32-native-ref)
(defalias bytevector-u32-set! u8vector-u32-set!)
(defalias bytevector-u32-native-set! u8vector-u32-native-set!)

(defalias bytevector-s32-ref u8vector-s32-ref)
(defalias bytevector-s32-native-ref u8vector-s32-native-ref)
(defalias bytevector-s32-set! u8vector-s32-set!)
(defalias bytevector-s32-native-set! u8vector-s32-native-set!)

(defalias bytevector-u64-ref u8vector-u64-ref)
(defalias bytevector-u64-native-ref u8vector-u64-native-ref)
(defalias bytevector-u64-set! u8vector-u64-set!)
(defalias bytevector-u64-native-set! u8vector-u64-native-set!)

(defalias bytevector-s64-ref u8vector-s64-ref)
(defalias bytevector-s64-native-ref u8vector-s64-native-ref)
(defalias bytevector-s64-set! u8vector-s64-set!)
(defalias bytevector-s64-native-set! u8vector-s64-native-set!)

(defalias bytevector-ieee-single-ref u8vector-float-ref)
(defalias bytevector-ieee-single-set! u8vector-float-set!)
(defalias bytevector-ieee-single-native-ref u8vector-float-native-ref)
(defalias bytevector-ieee-single-native-set! u8vector-float-native-set!)

(defalias bytevector-ieee-double-ref u8vector-double-ref)
(defalias bytevector-ieee-double-set! u8vector-double-set!)
(defalias bytevector-ieee-double-native-ref u8vector-double-native-ref)
(defalias bytevector-ieee-double-native-set! u8vector-double-native-set!)

(defalias bytevector-swap! u8vector-swap!)
(defalias bytevector-reverse! u8vector-reverse!)
(defalias bytevector-reverse u8vector-reverse)
(defalias bytevector->bytestring u8vector->bytestring)
(defalias bytestring->bytevector bytestring->u8vector)
(defalias bytevector->uint u8vector->uint)
(defalias uint->bytevector uint->u8vector)
(defalias bytevector->sint u8vector->sint)
(defalias sint->bytevector sint->u8vector)
(defalias bytevector-init! u8vector-init!)
```

These aliases use the Scheme name `bytevector` for `u8vector`. Each alias accepts
the same arguments and has the same result and effects as its target.

#### sint->u8vector

```scheme def
(def (sint->u8vector (sint :~ sint? :- :integer)
                     (endianness big)
                     (size (sint-length-in-u8 sint))))
(def (sint->bytevector (sint :~ sint? :- :integer)
                       (endianness big)
                       (size (sint-length-in-u8 sint))))
```

`sint->bytevector` is an alias of `sint->u8vector`.

- `n` — exact integer
- `endianness` — endianness symbol
- `size` — size of the sint in bytes

Encodes a signed integer to its binary representation, in 2's complement.
The default size is the least number of bytes that hold *n* and its sign.

::: tip Examples:
```scheme
> (sint->u8vector 1 big 2)
#u8(0 1)
> (sint->u8vector 1 little 2)
#u8(1 0)
> (sint->u8vector 258)
#u8(1 2)
> (sint->u8vector 18446744073709551615)
#u8(0 255 255 255 255 255 255 255 255)
> (sint->u8vector 66051)
#u8(1 2 3)
> (sint->u8vector 66051 little 4)
#u8(3 2 1 0)
> (sint->u8vector 233)
#u8(0 233)
> (sint->u8vector -23)
#u8(233)
> (sint->u8vector -66051 little 4)
#u8(253 253 254 255)
```
:::

#### sint-list->u8vector

```scheme def
(def (sint-list->u8vector lst endianness size))
```

- `lst` — list of exact integers
- `endianness` — endianness symbol; the endianness of the binary representation of each integer
- `size` — integer; the size of each integer in bytes

Encodes a list of signed integers to a u8vector.

::: tip Examples:
```scheme
> (sint-list->u8vector [-1 2] little 2)
#u8(255 255 2 0)
```
:::

#### u8vector->bytestring

```scheme def
(def (u8vector->bytestring v (delim #\space)))
(def (bytevector->bytestring v (delim #\space)))
```

`bytevector->bytestring` is an alias of `u8vector->bytestring`.

Constructs a string of bytes in hexadecimal from `u8vector` *v*.

Each byte is formatted as two uppercase hex characters
and separated using the specified delimiter character; the delimiter can
be `#f` to specify simple concatenation.

::: tip Examples:
```scheme
> (u8vector->bytestring (u8vector 255 127 11 1 0))
"FF 7F 0B 01 00"
> (displayln (u8vector->bytestring (u8vector 255 127 11 1 0)))
FF 7F 0B 01 00
> (u8vector->bytestring (u8vector 1 2 3) #f)
"010203"
```
:::

#### u8vector->sint

```scheme def
(def (u8vector->sint v (endianness big) (size (u8vector-length v))))
(def (bytevector->sint v (endianness big) (size (u8vector-length v))))
```

`bytevector->sint` is an alias of `u8vector->sint`.

- `endianness` — endianness symbol
- `size` — size of the sint in bytes

Decodes a u8vector as a signed integer, in 2's complement.

::: tip Examples:
```scheme
> (u8vector->sint #u8(0 1))
1
> (u8vector->sint (make-u8vector 2 #xFF))
-1
> (u8vector->sint #u8(1 2 3))
66051
> (u8vector->sint #u8(3 2 1 0) little 4)
66051
> (u8vector->sint #u8(0 233))
233
> (u8vector->sint #u8(233))
-23
```
:::

#### u8vector->sint-list

```scheme def
(def (u8vector->sint-list v endianness size))
```

- `endianness` — endianness symbol; the endianness of the binary representation of each integer
- `size` — integer; the size of each integer in bytes

Decodes a u8vector *v* into a list of exact integers.

#### u8vector->uint

```scheme def
(def (u8vector->uint v (endianness big) (size (u8vector-length v))))
(def (bytevector->uint v (endianness big) (size (u8vector-length v))))
```

`bytevector->uint` is an alias of `u8vector->uint`.

- `endianness` — endianness symbol
- `size` — size of the uint in bytes

Decodes a u8vector as an unsigned integer.

::: tip Examples:
```scheme
> (u8vector->uint #u8(0 1))
1
> (u8vector->uint (make-u8vector 2 #xFF))
65535
> (u8vector->uint (make-u8vector 8 #xFF))
18446744073709551615
> (equal? (- (expt 2 64) 1) (u8vector->uint (make-u8vector 8 #xFF)))
#t
> (u8vector->uint #u8(1 2 3))
66051
> (u8vector->uint #u8(3 2 1 0) little 4)
66051
```
:::

#### u8vector->uint-list

```scheme def
(def (u8vector->uint-list v endianness size))
```

- `endianness` — endianness symbol; the endianness of the binary representation of each integer
- `size` — integer; the size of each integer in bytes

Decodes a u8vector *v* into a list of exact nonnegative integers.

::: tip Examples:
```scheme
> (u8vector->uint-list #u8(0 1 0 2) big 2)
(1 2)
```
:::

#### u8vector-every

```scheme def
(def (u8vector-every pred bytes))
```

Return true if every element of the given `u8vector` satisfies the unary predicate `pred?`.

::: tip Examples:
```scheme
> (u8vector-every odd? #u8(1 3 5))
#t
> (u8vector-every odd? #u8(1 2 3))
#f
```
:::

#### u8vector-float-ref

```scheme def
(def (u8vector-float-ref v k endianness))
(def (u8vector-float-set! v k x endianness))
(def (u8vector-float-native-ref v k))
(def (u8vector-float-native-set! v k x))
(def (u8vector-double-ref v k endianness))
(def (u8vector-double-set! v k x endianness))
(def (u8vector-double-native-ref v k))
(def (u8vector-double-native-set! v k x))
```

Operations for encoding and decoding floating point numbers using the IEEE-754 representation.

::: tip Examples:
```scheme
> (def v (make-u8vector 8))
> (u8vector-double-set! v 0 1.5 big)
> v
#u8(63 248 0 0 0 0 0 0)
> (u8vector-double-ref v 0 big)
1.5
```
:::

#### u8vector-init!, bytevector-init!

```scheme def
(def (u8vector-init! len fun))
(def (bytevector-init! len fun))
```

`u8vector-init!` takes a non-negative fixnum `len` and a one-argument function `fun`
and creates a new `u8vector` of length `len` where each element is initialized
in increasing index order with the result of calling `fun` with the index as argument
(starting with `0`, assuming `len` is positive).

::: tip Examples:
```scheme
> (u8vector-init! 5 (lambda (x) (* x x)))
#u8(0 1 4 9 16)
```
:::

#### u8vector-reverse

```scheme def
(def (u8vector-reverse v))
```

Reverses the elements of `u8vector` *v*. Produces a new `u8vector`.

::: tip Examples:
```scheme
> (def u (u8vector 1 2 3 4 5))
> (u8vector-reverse u)
#u8(5 4 3 2 1)
```
:::

#### u8vector-reverse!

```scheme def
(def (u8vector-reverse! v))
```

Reverses the elements of `u8vector` *v* in-place. Mutates the vector.

::: tip Examples:
```scheme
> (def u (u8vector 1 2 3 4 5))
> (u8vector-reverse! u)
> u
#u8(5 4 3 2 1)
```
:::

#### u8vector-s8-ref

```scheme def
(def (u8vector-s8-ref v i))
```

- `i` — integer; offset index in v

Retrieves the signed byte from *v* in position *i*, decoding from a 2's complement representation.

::: tip Examples:
```scheme
> (u8vector-s8-ref #u8(233) 0)
-23
```
:::

#### u8vector-s8-set!

```scheme def
(def (u8vector-s8-set! v i s8))
```

- `i` — integer; offset index in v
- `n` — signed byte

Sets the signed byte in *v* at position *i* from the value *n*, encoding to 2's complement representation.

#### u8vector-sint-ref

```scheme def
(def (u8vector-sint-ref v k endianness size))
```

- `i` — integer; offset index in v
- `endianness` — endianness symbol; the endianness of the binary representation of the integer
- `size` — integer; the size of the integer in bytes

Retrieves a signed integer from its binary representation from *v*, starting at index *i*.

::: tip Examples:
```scheme
> (u8vector-sint-ref #u8(255 254) 0 big 2)
-2
```
:::

#### u8vector-sint-set!

```scheme def
(def (u8vector-sint-set! v k sint endianness size))
```

- `i` — integer; offset index in v
- `n` — exact integer; the value to set
- `endianness` — endianness symbol; the endianness of the binary representation of the integer
- `size` — integer; the size of the integer in bytes

Encodes the signed integer *n* in its binary representation in *v*, starting at offset *i*.

#### u8vector-swap!

```scheme def
(def (u8vector-swap! v j k))
```

- `i` — integer element position
- `j` — integer element position

Swaps elements *i* and *j* of `u8vector` *v*.

::: tip Examples:
```scheme
> (def u (u8vector 1 2))
> (u8vector-swap! u 0 1)
> u
#u8(2 1)
```
:::

#### u8vector-u16-ref

```scheme def
(def (u8vector-u16-ref v k endianness))
(def (u8vector-u16-native-ref v k))
(def (u8vector-u16-set! v k n endianness))
(def (u8vector-u16-native-set! v k n))

(def (u8vector-s16-ref v k endianness))
(def (u8vector-s16-native-ref v k))
(def (u8vector-s16-set! v k n endianness))
(def (u8vector-s16-native-set! v k n))

(def (u8vector-u32-ref v k endianness))
(def (u8vector-u32-native-ref v k))
(def (u8vector-u32-set! v k n endianness))
(def (u8vector-u32-native-set! v k n))

(def (u8vector-s32-ref v k endianness))
(def (u8vector-s32-native-ref v k))
(def (u8vector-s32-set! v k n endianness))
(def (u8vector-s32-native-set! v k n))

(def (u8vector-u64-ref v k endianness))
(def (u8vector-u64-native-ref v k))
(def (u8vector-u64-set! v k n endianness))
(def (u8vector-u64-native-set! v k n))

(def (u8vector-s64-ref v k endianness))
(def (u8vector-s64-native-ref v k))
(def (u8vector-s64-set! v k n endianness))
(def (u8vector-s64-native-set! v k n))
```

Operations for encoding and decoding machine-sized integers.
When the endianness is `native`, a faster native implementation is used.

::: tip Examples:
```scheme
> (u8vector-u16-ref #u8(1 2) 0 big)
258
> (def v (make-u8vector 2))
> (u8vector-s16-set! v 0 -2 big)
> v
#u8(255 254)
```
:::

#### u8vector-uint-ref

```scheme def
(def (u8vector-uint-ref v k endianness size))
```

- `i` — integer; offset index in v
- `endianness` — endianness symbol; the endianness of the binary representation of the integer
- `size` — integer; the size of the integer in bytes

Retrieves an unsigned integer from its binary representation from *v*, starting at index *i*.

::: tip Examples:
```scheme
> (u8vector-uint-ref #u8(1 2 3 4) 1 big 2)
515
```
:::

#### u8vector-uint-set!

```scheme def
(def (u8vector-uint-set! v k uint endianness size))
```

- `i` — integer; offset index in v
- `n` — exact nonnegative integer; the value to set
- `endianness` — endianness symbol; the endianness of the binary representation of the integer
- `size` — integer; the size of the integer in bytes

Encodes the unsigned integer *n* in its binary representation in *v*, starting at offset *i*.

#### uint->u8vector

```scheme def
(def (uint->u8vector (uint :~ uint? :- :integer)
                     (endianness big)
                     (size (uint-length-in-u8 uint))))
(def (uint->bytevector (uint :~ uint? :- :integer)
                       (endianness big)
                       (size (uint-length-in-u8 uint))))
```

`uint->bytevector` is an alias of `uint->u8vector`.

- `n` — exact nonnegative integer
- `endianness` — endianness symbol
- `size` — size of the uint in bytes

Encodes an unsigned integer to its binary representation.

::: tip Examples:
```scheme
> (uint->u8vector 1 big 2)
#u8(0 1)
> (uint->u8vector 1 little 2)
#u8(1 0)
> (uint->u8vector 258)
#u8(1 2)
> (uint->u8vector 18446744073709551615)
#u8(255 255 255 255 255 255 255 255)
> (uint->u8vector 66051)
#u8(1 2 3)
> (uint->u8vector 66051 little 4)
#u8(3 2 1 0)
```
:::

#### uint-list->u8vector

```scheme def
(def (uint-list->u8vector lst endianness size))
```

- `lst` — list of exact nonnegative integers
- `endianness` — endianness symbol; the endianness of the binary representation of each integer
- `size` — integer; the size of each integer in bytes

Encodes a list of unsigned integers to a u8vector.
