# Multibase Encoding

A multibase string identifies its encoding in the first character. For
example, `z` selects [Bitcoin Base58](base58.md) and `u` selects unpadded
[URL-safe Base64](base64.md). The decoder reads this prefix to decide
how to recover the bytes.

Keep the prefix when storing or forwarding a value. Removing it leaves just
the payload, and several alphabets may accept the same sequence of characters.

```scheme
(import :std/encoding/multibase)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`multibase-base58-btc`](#multibase-base58-btc), [`multibase-base64`](#multibase-base58-btc), [`multibase-base64-pad`](#multibase-base58-btc), [`multibase-base64-url`](#multibase-base58-btc), [`multibase-base64-url-pad`](#multibase-base58-btc) | Select an encoding prefix. |
| [`multibase-encode`](#multibase-encode), [`multibase-decode`](#multibase-encode) | Encode and decode prefixed data. |
| [`multibase-valid?`](#multibase-valid) | Validate a prefix and payload. |

## Reference

### Constants

#### multibase-base58-btc

```scheme def
(def multibase-base58-btc #\z)
(def multibase-base64 #\m)
(def multibase-base64-pad #\M)
(def multibase-base64-url #\u)
(def multibase-base64-url-pad #\U)
```

Pass one of these characters as `encoding` to `multibase-encode`.
Uppercase Base64 prefixes select padded output. The [prefix table](#multibase-valid)
gives the validation rules for each encoding.

### Procedures

#### multibase-encode

```scheme def
(def (multibase-encode (encoding : :char)
                       (bytes    : :u8vector))
  => :string)
(def (multibase-decode (str : :string))
  => :u8vector)
```

`multibase-encode` returns a string beginning with the selected prefix.

`(multibase-decode str)` returns a u8vector. Its existing decoder semantics are
unchanged; in particular, validation is stricter than the legacy Base64 decoder.
Use `multibase-valid?` when canonical input is required. Missing or unsupported
prefixes raise `ContractViolation` when decoding.

#### multibase-valid?

```scheme def
(def (multibase-valid? (str   : :string)
                       (start : :fixnum := 0)
                       (end   : :fixnum := (string-length str)))
  => :boolean)
```

`multibase-valid?` returns `#t` when
`str[start,end)` has a supported prefix and a valid canonical payload, otherwise
`#f`. The prefix is the character at `start`.

| Prefix | Encoding | Payload Validation |
| --- | --- | --- |
| `z` | Base58 Bitcoin | `base58-valid?` with the Bitcoin alphabet |
| `u` | Base64 URL-safe, unpadded | URL-safe alphabet; padding forbidden |
| `U` | Base64 URL-safe, padded | URL-safe alphabet; required padding |
| `m` | Base64, unpadded | Standard alphabet; padding forbidden |
| `M` | Base64, padded | Standard alphabet; required padding |

Base64 validation uses `base64-decoded-length` with the corresponding `padding:`
and `urlsafe:` flags. It rejects whitespace, junk, incorrect padding, invalid
lengths, and nonzero unused pad bits. Complete four-character groups need no
padding in either mode. A successful length, including zero, becomes `#t`.

A prefix alone (`z`, `u`, `U`, `m`, or `M`) is valid: its payload is empty.
An empty substring or unknown prefix is invalid. Validation does not allocate
a substring or decoded bytes.

`str` must be a string; `start` and `end` must be fixnums satisfying
`0 <= start <= end <= (string-length str)`. Invalid argument types or bounds
raise `ContractViolation`.

There is no `multibase-decoded-length` API: exact Base58 decoded sizing requires
numeric conversion, unlike the linear alphabet scan used here. Callers needing
the bytes can decode after validation.
