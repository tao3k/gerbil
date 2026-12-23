# Buffered output operations

These extensions encode numbers and UTF-8 text into a BufferedWriter. Flush
the writer at a protocol boundary when a peer is waiting for the bytes.

In a request and reply protocol, flush at the end of the request before
waiting for a response. Otherwise a short request may still be sitting in the
local buffer while the peer waits for it.

```scheme
(import :std/io/bio/writer)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`bio-write-char-utf8`](#bio-write-char-utf8) | Encode one character and write its UTF-8 bytes. |
| [`bio-write-char-utf8-generic`](#bio-write-char-utf8-generic) | Encode one character and write its UTF-8 bytes. |
| [`bio-write-line-utf8`](#bio-write-line-utf8) | Write the string as UTF-8 followed by the requested separator, a newline by default. |
| [`bio-write-line-utf8-generic`](#bio-write-line-utf8-generic) | Write the string as UTF-8 followed by the requested separator, a newline by default. |
| [`bio-write-string-utf8`](#bio-write-string-utf8) | Encode the selected substring and write the resulting UTF-8 bytes. |
| [`bio-write-string-utf8-generic`](#bio-write-string-utf8-generic) | Encode the selected substring and write the resulting UTF-8 bytes. |
| [`bio-write-uint`](#bio-write-uint) | Write an unsigned integer in `len` bytes, most significant byte first. |
| [`bio-write-uint-generic`](#bio-write-uint-generic) | Write an unsigned integer in `len` bytes, most significant byte first. |
| [`bio-write-varuint`](#bio-write-varuint) | Emit seven-bit groups, least significant first, setting the continuation bit on all but the last byte. |
| [`bio-write-varuint-generic`](#bio-write-varuint-generic) | Emit seven-bit groups, least significant first, setting the continuation bit on all but the last byte. |
| [`BufferedWriter-write-char-utf8`](#bufferedwriter-write-char-utf8) | Encode one character and write its UTF-8 bytes. |
| [`BufferedWriter-write-f32`](#bufferedwriter-write-f32) | Write a 32-bit floating-point number in native byte order. |
| [`BufferedWriter-write-f64`](#bufferedwriter-write-f64) | Write a 64-bit floating-point number in native byte order. |
| [`BufferedWriter-write-line-utf8`](#bufferedwriter-write-line-utf8) | Write the string as UTF-8 followed by the requested separator, a newline by default. |
| [`BufferedWriter-write-s16`](#bufferedwriter-write-s16) | Write a 16-bit signed two's-complement integer in big-endian order. |
| [`BufferedWriter-write-s32`](#bufferedwriter-write-s32) | Write a 32-bit signed two's-complement integer in big-endian order. |
| [`BufferedWriter-write-s64`](#bufferedwriter-write-s64) | Write a 64-bit signed two's-complement integer in big-endian order. |
| [`BufferedWriter-write-s8`](#bufferedwriter-write-s8) | Write a 8-bit signed two's-complement integer. |
| [`BufferedWriter-write-sint`](#bufferedwriter-write-sint) | Write the two's-complement representation in the specified number of bytes, most significant first. |
| [`BufferedWriter-write-string-utf8`](#bufferedwriter-write-string-utf8) | Encode the selected substring and write the resulting UTF-8 bytes. |
| [`BufferedWriter-write-u16`](#bufferedwriter-write-u16) | Write a 16-bit unsigned integer in big-endian order. |
| [`BufferedWriter-write-u32`](#bufferedwriter-write-u32) | Write a 32-bit unsigned integer in big-endian order. |
| [`BufferedWriter-write-u64`](#bufferedwriter-write-u64) | Write a 64-bit unsigned integer in big-endian order. |
| [`BufferedWriter-write-uint`](#bufferedwriter-write-uint) | Write an unsigned integer in `len` bytes, most significant byte first. |
| [`BufferedWriter-write-varint`](#bufferedwriter-write-varint) | Write a signed integer using zigzag and variable-length encoding. |
| [`BufferedWriter-write-varuint`](#bufferedwriter-write-varuint) | Write an unsigned integer in seven-bit groups, low bits first. |
| [`complement-output`](#complement-output) | Convert a signed value to its unsigned two's-complement representation for `len` bytes. |

See also [Buffered byte streams](../bio.md).

## Reference

### Procedures

#### bio-write-char-utf8

```scheme def
(def (bio-write-char-utf8 (bio : basic-output-buffer) (char : :char))
  => :fixnum)
```

Encode one character and write its UTF-8 bytes.

#### bio-write-char-utf8-generic

```scheme def
(def (bio-write-char-utf8-generic (writer : BufferedWriter) (char : :char))
  => :fixnum)
```

Encode one character and write its UTF-8 bytes. This path uses the public
operations of the supplied writer.

#### bio-write-line-utf8

```scheme def
(def (bio-write-line-utf8 (bio : basic-output-buffer) (str : :string) (separator #\newline : :t))
  => :fixnum)
```

Write the string as UTF-8 followed by the requested separator, a newline by
default.

#### bio-write-line-utf8-generic

```scheme def
(def (bio-write-line-utf8-generic (writer : BufferedWriter) (str : :string) (separator #\newline : :t))
  => :fixnum)
```

Write the string as UTF-8 followed by the requested separator, a newline by
default. This path uses the public operations of the supplied writer.

#### bio-write-string-utf8

```scheme def
(def (bio-write-string-utf8 (bio   : basic-output-buffer)
                            (str   : :string)
                            (start : :fixnum)
                            (end   : :fixnum))
  => :fixnum)
```

Encode the selected substring and write the resulting UTF-8 bytes.

#### bio-write-string-utf8-generic

```scheme def
(def (bio-write-string-utf8-generic (writer : BufferedWriter)
                                    (str    : :string)
                                    (start  : :fixnum)
                                    (end    : :fixnum))
  => :fixnum)
```

Encode the selected substring and write the resulting UTF-8 bytes. This path uses
the public operations of the supplied writer.

#### bio-write-uint

```scheme def
(def (bio-write-uint (bio : basic-output-buffer) (uint : :integer) (len : :fixnum))
  => :fixnum)
```

Write an unsigned integer in `len` bytes, most significant byte first.

#### bio-write-uint-generic

```scheme def
(def (bio-write-uint-generic (writer : BufferedWriter) (uint : :integer) (len : :fixnum))
  => :fixnum)
```

Write an unsigned integer in `len` bytes, most significant byte first. This path
uses the public operations of the supplied writer.

#### bio-write-varuint

```scheme def
(def (bio-write-varuint (bio : basic-output-buffer) (uint : :integer) (max-bits : :fixnum))
  => :fixnum)
```

Emit seven-bit groups, least significant first, setting the continuation bit on
all but the last byte.

#### bio-write-varuint-generic

```scheme def
(def (bio-write-varuint-generic (writer : BufferedWriter) (uint : :integer) (max-bits : :fixnum))
  => :fixnum)
```

Emit seven-bit groups, least significant first, setting the continuation bit on
all but the last byte. This path uses the public operations of the supplied
writer.

#### BufferedWriter-write-char-utf8

```scheme def
(def (BufferedWriter-write-char-utf8 (writer : BufferedWriter) (char : :char)) => :fixnum)
```

Encode one character and write its UTF-8 bytes.

#### BufferedWriter-write-f32

```scheme def
(def (BufferedWriter-write-f32 (writer : BufferedWriter) (float  : :flonum)) => :fixnum)
```

Write a 32-bit floating-point number in native byte order.

#### BufferedWriter-write-f64

```scheme def
(def (BufferedWriter-write-f64 (writer : BufferedWriter) (float  : :flonum)) => :fixnum)
```

Write a 64-bit floating-point number in native byte order.

#### BufferedWriter-write-line-utf8

```scheme def
(def (BufferedWriter-write-line-utf8 (writer : BufferedWriter) (str : :string) (separator #\newline : :t)) => :fixnum)
```

Write the string as UTF-8 followed by the requested separator, a newline by
default.

#### BufferedWriter-write-s16

```scheme def
(def (BufferedWriter-write-s16 (writer : BufferedWriter) (int  : :fixnum)) => :fixnum)
```

Write a 16-bit signed two's-complement integer in big-endian order.

#### BufferedWriter-write-s32

```scheme def
(def (BufferedWriter-write-s32 (writer : BufferedWriter) (int  : :integer)) => :fixnum)
```

Write a 32-bit signed two's-complement integer in big-endian order.

#### BufferedWriter-write-s64

```scheme def
(def (BufferedWriter-write-s64 (writer : BufferedWriter) (int  : :integer)) => :fixnum)
```

Write a 64-bit signed two's-complement integer in big-endian order.

#### BufferedWriter-write-s8

```scheme def
(def (BufferedWriter-write-s8 (writer : BufferedWriter) (int : :fixnum)) => :fixnum)
```

Write a 8-bit signed two's-complement integer.

#### BufferedWriter-write-sint

```scheme def
(def (BufferedWriter-write-sint (writer : BufferedWriter) (int : :integer)
                           (len :~ signed-byte-width? :- :fixnum))
  => :fixnum)
```

Write the two's-complement representation in the specified number of bytes, most
significant first.

#### BufferedWriter-write-string-utf8

```scheme def
(def (BufferedWriter-write-string-utf8 (writer : BufferedWriter)
                                  (str   : :string)
                                  (start 0
                                         :~ (in-range-inclusive? 0 (string-length str))
                                         :- :fixnum)
                                  (end   (string-length str)
                                         :~ (in-range-inclusive? start (string-length str))
                                         : :fixnum))
  => :fixnum)
```

Encode the selected substring and write the resulting UTF-8 bytes.

#### BufferedWriter-write-u16

```scheme def
(def (BufferedWriter-write-u16 (writer : BufferedWriter) (uint : :fixnum)) => :fixnum)
```

Write a 16-bit unsigned integer in big-endian order.

#### BufferedWriter-write-u32

```scheme def
(def (BufferedWriter-write-u32 (writer : BufferedWriter) (uint : :integer)) => :fixnum)
```

Write a 32-bit unsigned integer in big-endian order.

#### BufferedWriter-write-u64

```scheme def
(def (BufferedWriter-write-u64 (writer : BufferedWriter) (int  : :integer)) => :fixnum)
```

Write a 64-bit unsigned integer in big-endian order.

#### BufferedWriter-write-uint

```scheme def
(def (BufferedWriter-write-uint (writer : BufferedWriter) (uint : :integer) (len : :fixnum)) => :fixnum)
```

Write an unsigned integer in `len` bytes, most significant byte first.

#### BufferedWriter-write-varint

```scheme def
(def (BufferedWriter-write-varint (writer : BufferedWriter) (int : :integer) (max-bits 64 : :fixnum)) => :fixnum)
```

Map signed integers to alternating even and odd unsigned values and write the
result as a variable-length integer.

#### BufferedWriter-write-varuint

```scheme def
(def (BufferedWriter-write-varuint (writer : BufferedWriter) (uint : :integer) (max-bits 64 : :fixnum)) => :fixnum)
```

Emit seven-bit groups, least significant first, setting the continuation bit on
all but the last byte.

#### complement-output

```scheme def
(def (complement-output (int : :integer) (len : :fixnum))
  => :integer)
```

Convert a signed value to its unsigned two's-complement representation for `len`
bytes.
