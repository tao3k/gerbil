# UTF-32

Encode each Unicode scalar value in four bytes or decode a UTF-32 byte
vector into a string. The encoder defaults to big-endian order. Supply
the byte order explicitly when the input format fixes it.

Fixed-width fields make offsets simple. After any byte order mark, the fifth
scalar starts 16 bytes into the payload. A displayed character may still
consist of several scalars.

```scheme
(import :std/encoding/utf32)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`string->utf32`](#string-utf32) | Encode a string. |
| [`utf32->string`](#utf32-string) | Decode a byte sequence. |

## Reference

### Procedures

#### string->utf32

```scheme def
(def (string->utf32
      (str : :string)
      (endianness : :symbol := big)
      (bom? : :boolean := #f))
  => :u8vector)
```

Returns a newly allocated u8vector with UTF-32 data from *str* converted to
bytes.

#### utf32->string

```scheme def
(def (utf32->string
      (bytes : :u8vector)
      (endianness : :symbol := big)
      (endianness-mandatory? : :boolean := #f))
  => :string)
```

Returns a newly allocated string with UTF-32 contents from *u8v*.
