# Base58 Encoding

Encode a byte vector as text using the Bitcoin or Flickr alphabet. Both omit
easily confused characters such as `0` and `O`, but give different values to
some of the same letters. A string can pass an alphabet check and still decode
to the wrong bytes if the two ends disagree.

Leading zero bytes survive a round trip. Each contributes a leading `1` to the
encoded string, including in an all-zero input.

```scheme
(import :std/encoding/base58)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`base58-btc-alphabet`](#base58-btc-alphabet), [`base58-flickr-alphabet`](#base58-btc-alphabet) | Select the digit order. |
| [`base58-encode`](#base58-encode), [`base58-decode`](#base58-encode) | Convert between bytes and Base58 text. |
| [`base58-valid?`](#base58-valid) | Validate a substring. |

## Reference

### Constants

#### base58-btc-alphabet

```scheme def
(def base58-btc-alphabet
  (make-alphabet "123456789ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz"))
(def base58-flickr-alphabet
  (make-alphabet "123456789abcdefghijkmnopqrstuvwxyzABCDEFGHJKLMNPQRSTUVWXYZ"))
```

The two alphabets contain the same characters in different orders.
Choose the same alphabet when encoding and decoding. The default is
`base58-btc-alphabet`.

### Procedures

#### base58-encode

```scheme def
(def (base58-encode bytes (ab base58-btc-alphabet)))
(def (base58-decode str (ab base58-btc-alphabet)))
```

`base58-encode` returns a string.
`base58-decode` returns a u8vector and
raises `IOError` for invalid characters. Leading zero bytes are preserved as
leading zero digits (`1` in both supplied alphabets). Empty input encodes or
decodes to empty output. The validator does not change either codec's behavior.

#### base58-valid?

```scheme def
(def (base58-valid? (str   : :string)
                    (start : :fixnum := 0)
                    (end   : :fixnum := (string-length str))
                    (ab    : alphabet := base58-btc-alphabet))
  => :boolean)
```

`base58-valid?` returns a boolean indicating whether every character in `str[start,end)` belongs
to the selected alphabet. Both `base58-btc-alphabet` and
`base58-flickr-alphabet` are supported. They use the same characters in different
orders, so membership validation gives the same result for either alphabet.

The empty substring is valid. Whitespace, padding, non-ASCII characters, and the
excluded characters `0`, `O`, `I`, and `l` are invalid. The scan does not allocate
a substring or decoded bytes, and does not perform numeric conversion.

`str` must be a string; `start` and `end` must be fixnums satisfying
`0 <= start <= end <= (string-length str)`. Invalid argument types or bounds
raise `ContractViolation`, rather than returning `#f`.
