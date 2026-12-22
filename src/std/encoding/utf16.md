# UTF-16

Convert between strings and UTF-16 byte vectors. The encoder defaults to
big-endian order without a byte order mark. The decoder can take the byte
order from a mark or use the order specified by the caller.

An emoji outside the Basic Multilingual Plane occupies two UTF-16 code units.
Account for both when a file format gives lengths in code units, and check
whether it counts the byte order mark.

```scheme
(import :std/encoding/utf16)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`string->utf16`](#string-utf16) | Encode a string. |
| [`utf16->string`](#utf16-string) | Decode a byte sequence. |

## Reference

### Procedures

#### string->utf16

```scheme def
(def (string->utf16
      (str : :string)
      (endianness : :symbol := big)
      (bom? : :boolean := #f))
  => :u8vector)
```

Returns a newly allocated u8vector with UTF-16 data from *str* converted to
bytes.

#### utf16->string

```scheme def
(def (utf16->string
      (bytes : :u8vector)
      (endianness : :symbol := big)
      (endianness-mandatory? : :boolean := #f))
  => :string)
```

Returns a newly allocated string with UTF-16 contents from *u8v*.
