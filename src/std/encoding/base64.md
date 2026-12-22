# Base64

## Overview

Encode byte vectors as text or decode a string. Validate first if your
format requires canonical encoding.

The alphabet and padding are independent choices. For an unpadded URL
component, encode with `urlsafe: #t` and `padding: #f`. Use the same options
with `base64-decoded-length` to check the spelling and get the size in bytes.

```scheme
(import :std/encoding/base64)
```

### Padding and URL-safe text

```scheme
(base64-encode #u8(255 255))   ; => "//8="
(base64-encode #u8(255 255) urlsafe: #t padding: #f)   ; => "__8"
(base64-decoded-length "__8" urlsafe: #t padding: #f)   ; => 2
(base64-decode "__8" urlsafe: #t no-padding: #t)   ; => #u8(255 255)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`base64-decode`](#base64-decode), [`base64-substring->u8vector`](#base64-decode) | Decode a string or character range. |
| [`base64-decoded-length`](#base64-decoded-length) | Validate and count decoded bytes. |
| [`base64-encode`](#base64-encode), [`subu8vector->base64-string`](#base64-encode) | Encode a vector or byte range. |

## Reference

### Procedures

#### base64-decode

```scheme def
(def (base64-decode (str   : :string)
                    no-padding: (nopadding-ok? #f)
                    urlsafe:    (urlsafe? #f))
  => :u8vector)
(def (base64-substring->u8vector (str   : :string)
                                 (start : :fixnum)
                                 (end   : :fixnum)
                                 no-padding: (nopadding-ok? #f)
                                 urlsafe:    (urlsafe? #f))
  => :u8vector)
```

Returns a byte vector. The range form reads the half-open character
interval `[start,end)`. The decoder accepts some noncanonical inputs.

#### base64-decoded-length

```scheme def
(def (base64-decoded-length (str   : :string)
                            (start : :fixnum := 0)
                            (end   : :fixnum := (string-length str))
                            padding: (padding? : :boolean := #t)
                            urlsafe: (urlsafe? : :boolean := #f))
  => (Maybe :fixnum))
```

Validates only the half-open range `str[start,end)` and returns its exact decoded
byte count, or `#f` if the selected text is not canonical Base64. An empty range
returns `0`. Characters outside the range do not affect validation.

- `str` must be a string; `start` and `end` must be fixnums satisfying
  `0 <= start <= end <= (string-length str)`. Invalid arguments raise
  `ContractViolation`; invalid bounds use `raise-bad-argument`.
- `padding:` and `urlsafe:` are booleans.
- With `padding: #t`, incomplete groups require exactly two `=` characters for
  one decoded byte or one `=` for two decoded bytes. Complete groups have no
  padding. Padding is allowed only at the end of the selected range.
- With `padding: #f`, every `=` is rejected. The character count modulo four
  must be zero, two, or three, never one.
- With `urlsafe: #f`, the alphabet is `A-Z`, `a-z`, `0-9`, `+`, `/`.
  With `urlsafe: #t`, `-` and `_` replace `+` and `/`; mixed alphabets are invalid.
- Whitespace, non-ASCII characters, and all other nonalphabet characters are
  rejected. The low four bits of a two-sextet tail and the low two bits of a
  three-sextet tail must be zero, in both padding modes.

The validator scans the original string in linear time and constant auxiliary
space. It allocates neither a substring nor decoded byte vectors. Index and
byte-count arithmetic stays within the validated string length; no multiplied
input length or speculative index past `end` is needed.

This API does not change `base64-decode` or `base64-substring->u8vector`.
Those decoders remain permissive: they can skip nonalphabet characters, ignore
unused bits, and stop at padding without checking the remaining input. Their
`no-padding: #t` option permits omitted padding rather than forbidding padding.
For strict decoding, validate the same range and modes before using the decoder;
do not mutate the string between validation and decoding.

#### base64-encode

```scheme def
(def (base64-encode (u8vect : :u8vector)
                    width:   (width 0)
                    padding: (padding? #t)
                    urlsafe: (urlsafe? #f))
  => :string)
(def (subu8vector->base64-string (u8vect : :u8vector)
                                 (start  : :fixnum)
                                 (end    : :fixnum)
                                 width:   (width 0)
                                 padding: (padding? #t)
                                 urlsafe: (urlsafe? #f))
  => :string)
```

Returns a string. A positive width wraps the output. The range form
encodes bytes from `start` up to but excluding `end`.
