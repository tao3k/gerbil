# Buffered input operations

These methods decode integers, floating-point values and UTF-8 text. Use a
fixed-width read when the external format fixes the field size.
Variable-length reads consume only the bytes of the encoded value.

A single decoder can mix binary fields and text. If a length prefix counts
bytes, limit the input to that many bytes before decoding the text. A UTF-8
character may occupy several of them.

```scheme
(import :std/io/bio/reader)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`bio-peek-char-utf8`](#bio-peek-char-utf8) | Peek at the next UTF-8 character without consuming its bytes. |
| [`bio-peek-char-utf8-generic`](#bio-peek-char-utf8-generic) | Peek at the next UTF-8 character without consuming its bytes. |
| [`bio-read-char-utf8`](#bio-read-char-utf8) | Consume one UTF-8 character or return the end-of-file object. |
| [`bio-read-char-utf8-generic`](#bio-read-char-utf8-generic) | Consume one UTF-8 character or return the end-of-file object. |
| [`bio-read-line-utf8`](#bio-read-line-utf8) | Decode a line using the supplied separators and line handling procedures. |
| [`bio-read-line-utf8-generic`](#bio-read-line-utf8-generic) | Decode a line using the supplied separators and line handling procedures. |
| [`bio-read-string-utf8`](#bio-read-string-utf8) | Decode UTF-8 into the destination string range, counting characters rather than bytes. |
| [`bio-read-string-utf8-generic`](#bio-read-string-utf8-generic) | Decode UTF-8 into the destination string range, counting characters rather than bytes. |
| [`bio-read-uint`](#bio-read-uint) | Read exactly `len` bytes as a big-endian unsigned integer. |
| [`bio-read-uint-generic`](#bio-read-uint-generic) | Read exactly `len` bytes as a big-endian unsigned integer. |
| [`bio-read-varuint`](#bio-read-varuint) | Read successive seven-bit groups, least significant first, limiting the encoding to `max-bits`. |
| [`bio-read-varuint-generic`](#bio-read-varuint-generic) | Read successive seven-bit groups, least significant first, limiting the encoding to `max-bits`. |
| [`BufferedReader-peek-char-utf8`](#bufferedreader-peek-char-utf8) | Peek at the next UTF-8 character without consuming its bytes. |
| [`BufferedReader-read-char-utf8`](#bufferedreader-read-char-utf8) | Consume one UTF-8 character or return the end-of-file object. |
| [`BufferedReader-read-char-utf8!`](#bufferedreader-read-char-utf8-mutator) | Read a UTF-8 character and raise a premature end-of-input error at EOF. |
| [`BufferedReader-read-f32`](#bufferedreader-read-f32) | Extension method returning `:flonum` |
| [`BufferedReader-read-f64`](#bufferedreader-read-f64) | Extension method returning `:flonum` |
| [`BufferedReader-read-line-utf8`](#bufferedreader-read-line-utf8) | Read up to a separator or EOF. |
| [`BufferedReader-read-s16`](#bufferedreader-read-s16) | Extension method returning `:fixnum` |
| [`BufferedReader-read-s32`](#bufferedreader-read-s32) | Extension method returning `:integer` |
| [`BufferedReader-read-s64`](#bufferedreader-read-s64) | Extension method returning `:integer` |
| [`BufferedReader-read-s8`](#bufferedreader-read-s8) | Extension method returning `:fixnum` |
| [`BufferedReader-read-sint`](#bufferedreader-read-sint) | Extension method returning `:integer` |
| [`BufferedReader-read-string-utf8`](#bufferedreader-read-string-utf8) | Extension method returning `:fixnum` |
| [`BufferedReader-read-string-utf8-bytes`](#bufferedreader-read-string-utf8-bytes) | Extension method returning `:string` |
| [`BufferedReader-read-u16`](#bufferedreader-read-u16) | Extension method returning `:fixnum` |
| [`BufferedReader-read-u32`](#bufferedreader-read-u32) | Extension method returning `:integer` |
| [`BufferedReader-read-u64`](#bufferedreader-read-u64) | Extension method returning `:integer` |
| [`BufferedReader-read-u8!`](#bufferedreader-read-u8) | Extension method returning `:fixnum` |
| [`BufferedReader-read-uint`](#bufferedreader-read-uint) | Extension method returning `:integer` |
| [`BufferedReader-read-varint`](#bufferedreader-read-varint) | Extension method returning `:integer` |
| [`BufferedReader-read-varuint`](#bufferedreader-read-varuint) | Extension method returning `:integer` |
| [`complement-input`](#complement-input) | Interpret the unsigned value as a signed two's-complement integer of width `len` bytes. |

See also [Buffered byte streams](../bio.md).

## Reference

### Procedures

#### bio-peek-char-utf8

```scheme def
(def (bio-peek-char-utf8 (bio : basic-input-buffer)))
```

Decode the next UTF-8 character without consuming its bytes, returning end of file
if there is no input.

#### bio-peek-char-utf8-generic

```scheme def
(def (bio-peek-char-utf8-generic (reader : BufferedReader)))
```

Decode the next UTF-8 character without consuming its bytes, returning end of file
if there is no input. This path uses the public operations of the supplied reader.

#### bio-read-char-utf8

```scheme def
(def (bio-read-char-utf8 (bio : basic-input-buffer)))
```

Consume one UTF-8 character or return the end-of-file object.

#### bio-read-char-utf8-generic

```scheme def
(def (bio-read-char-utf8-generic (reader : BufferedReader)))
```

Consume one UTF-8 character or return the end-of-file object. This path uses the
public operations of the supplied reader.

#### bio-read-line-utf8

```scheme def
(def (bio-read-line-utf8 (bio        : basic-input-buffer)
                         (separators : List)
                         (read-more? : :procedure)
                         (finish     : :procedure)))
```

Decode a line using the supplied separators and line handling procedures.

#### bio-read-line-utf8-generic

```scheme def
(def (bio-read-line-utf8-generic (reader     : BufferedReader)
                                 (separators : List)
                                 (read-more? : :procedure)
                                 (finish     : :procedure)))
```

Decode a line using the supplied separators and line handling procedures. This
path uses the public operations of the supplied reader.

#### bio-read-string-utf8

```scheme def
(def (bio-read-string-utf8 (bio                       : basic-input-buffer)
                           (str                       : :string)
                           (start 0                   : :fixnum)
                           (end   (string-length str) : :fixnum)
                           (need  0                   : :fixnum)
                           (chars #f                  :? :box))
  => :fixnum)
```

Decode UTF-8 into the destination string range, counting characters rather than
bytes.

#### bio-read-string-utf8-generic

```scheme def
(def (bio-read-string-utf8-generic (reader                    : BufferedReader)
                                   (str                       : :string)
                                   (start 0                   : :fixnum)
                                   (end   (string-length str) : :fixnum)
                                   (need  0                   : :fixnum)
                                   (chars #f                  :? :box))
  => :fixnum)
```

Decode UTF-8 into the destination string range, counting characters rather than
bytes. This path uses the public operations of the supplied reader.

#### bio-read-uint

```scheme def
(def (bio-read-uint (bio : basic-input-buffer) (len : :fixnum))
  => :integer)
```

Read exactly `len` bytes as a big-endian unsigned integer.

#### bio-read-uint-generic

```scheme def
(def (bio-read-uint-generic (reader : BufferedReader) (len : :fixnum))
  => :integer)
```

Read exactly `len` bytes as a big-endian unsigned integer. This path uses the
public operations of the supplied reader.

#### bio-read-varuint

```scheme def
(def (bio-read-varuint (bio : basic-input-buffer) (max-bits : :fixnum))
  => :integer)
```

Read successive seven-bit groups, least significant first, limiting the encoding
to `max-bits`.

#### bio-read-varuint-generic

```scheme def
(def (bio-read-varuint-generic (reader : BufferedReader) (max-bits : :fixnum))
  => :integer)
```

Read successive seven-bit groups, least significant first, limiting the encoding
to `max-bits`. This path uses the public operations of the supplied reader.

#### BufferedReader-peek-char-utf8

```scheme def
(def (BufferedReader-peek-char-utf8 (reader : BufferedReader)))
```

Decode the next UTF-8 character without consuming its bytes, returning end of file
if there is no input.

#### BufferedReader-read-char-utf8

```scheme def
(def (BufferedReader-read-char-utf8 (reader : BufferedReader)))
```

Consume one UTF-8 character or return the end-of-file object.

#### BufferedReader-read-char-utf8! {#bufferedreader-read-char-utf8-mutator}

```scheme def
(def (BufferedReader-read-char-utf8! (reader : BufferedReader)))
```

Read a UTF-8 character and raise a premature end-of-input error at EOF.

#### BufferedReader-read-f32

```scheme def
(def (BufferedReader-read-f32 (reader : BufferedReader))
  => :flonum)
```

Read a 32-bit floating-point number in native byte order.

#### BufferedReader-read-f64

```scheme def
(def (BufferedReader-read-f64 (reader : BufferedReader))
  => :flonum)
```

Read a 64-bit floating-point number in native byte order.

#### BufferedReader-read-line-utf8

```scheme def
(def (BufferedReader-read-line-utf8 (reader : BufferedReader)
                               (sep          #\newline : :t)
                               (include-sep? #f        : :boolean)
                               (max-chars    0         : :fixnum)))
```

Read up to a separator or EOF. The default consumes a newline and omits it from
the string. Set `include-sep?` to retain the separator or give a positive
`max-chars` to bound the read.

#### BufferedReader-read-s16

```scheme def
(def (BufferedReader-read-s16 (reader : BufferedReader))
  => :fixnum)
```

Read a 16-bit signed two's-complement integer in big-endian order.

#### BufferedReader-read-s32

```scheme def
(def (BufferedReader-read-s32 (reader : BufferedReader))
  => :integer)
```

Read a 32-bit signed two's-complement integer in big-endian order.

#### BufferedReader-read-s64

```scheme def
(def (BufferedReader-read-s64 (reader : BufferedReader))
  => :integer)
```

Read a 64-bit signed two's-complement integer in big-endian order.

#### BufferedReader-read-s8

```scheme def
(def (BufferedReader-read-s8 (reader : BufferedReader))
  => :fixnum)
```

Read a 8-bit signed two's-complement integer.

#### BufferedReader-read-sint

```scheme def
(def (BufferedReader-read-sint (reader : BufferedReader) (len :~ signed-byte-width? :- :fixnum))
  => :integer)
```

Decode a big-endian two's-complement integer of the given byte width.

#### BufferedReader-read-string-utf8

```scheme def
(def (BufferedReader-read-string-utf8 (reader : BufferedReader)
                                 (str   : :string)
                                 (start 0
                                        :~ (in-range? 0 (string-length str))
                                        :- :fixnum)
                                 (end   (string-length str)
                                        :~ (in-range-inclusive? start (string-length str))
                                        :- :fixnum)
                                 (need  0
                                        :~ nonnegative-fixnum?
                                        :- :fixnum)
                                 (chars #f
                                        :? :box))
  => :fixnum)
```

Decode characters into the selected string range and return the character count.
EOF before `need` characters raises a premature end-of-input error.

#### BufferedReader-read-string-utf8-bytes

```scheme def
(def (BufferedReader-read-string-utf8-bytes (reader : BufferedReader)
                                      (byte-count :~ nonnegative-fixnum? :- :fixnum))
  => :string)
```

Read exactly the specified byte count as a string. A partial final character
becomes a replacement character. Missing bytes raise an input error.

#### BufferedReader-read-u16

```scheme def
(def (BufferedReader-read-u16 (reader : BufferedReader))
  => :fixnum)
```

Read a 16-bit unsigned integer in big-endian order.

#### BufferedReader-read-u32

```scheme def
(def (BufferedReader-read-u32 (reader : BufferedReader))
  => :integer)
```

Read a 32-bit unsigned integer in big-endian order.

#### BufferedReader-read-u64

```scheme def
(def (BufferedReader-read-u64 (reader : BufferedReader))
  => :integer)
```

Read a 64-bit unsigned integer in big-endian order.

#### BufferedReader-read-u8!

```scheme def
(def (BufferedReader-read-u8! (reader : BufferedReader))
  => :fixnum)
```

Read one byte and raise a premature end-of-input error at EOF.

#### BufferedReader-read-uint

```scheme def
(def (BufferedReader-read-uint (reader : BufferedReader) (len : :fixnum))
  => :integer)
```

Read exactly `len` bytes as a big-endian unsigned integer.

#### BufferedReader-read-varint

```scheme def
(def (BufferedReader-read-varint (reader : BufferedReader) (max-bits 64 : :fixnum))
  => :integer)
```

Decode a variable-length unsigned integer and undo the zigzag mapping to recover
its sign.

#### BufferedReader-read-varuint

```scheme def
(def (BufferedReader-read-varuint (reader : BufferedReader) (max-bits 64 : :fixnum))
  => :integer)
```

Read successive seven-bit groups, least significant first, limiting the encoding
to `max-bits`.

#### complement-input

```scheme def
(def (complement-input (uint : :integer) (len : :fixnum))
  => :integer)
```

Interpret the unsigned value as a signed two's-complement integer of width `len`
bytes.
