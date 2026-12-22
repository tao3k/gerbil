# UTF-8 lengths

## Overview

Compute encoded sizes without constructing a byte vector.
Use [the UTF-8 codec](../encoding/utf8.md) to encode or decode data.

A length field in a network protocol often counts bytes. The two characters in
`"λx"` take three bytes in UTF-8. Use `string-utf8-length` to write the length
field before sending the text.

```scheme
(import :std/string/utf8)
```

### Sizing a substring

```scheme
(string-length "aλ")          ; => 2
(string-utf8-length "aλ")     ; => 3
(string-utf8-length "aλ" 1 2) ; => 2
(utf8-char-length #\λ)        ; => 2
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`string-utf8-length`](#string-utf8-length) | Count bytes in a string slice. |
| [`utf8-char-length`](#utf8-char-length) | Count bytes for a single character. |

## Reference

### Procedures

#### string-utf8-length

```scheme def
(def (string-utf8-length (str   :  :string)
                         (start :~ (in-range-inclusive? 0 (string-length str))
                                :- :fixnum := 0)
                         (end   :~ (in-range-inclusive? start (string-length str))
                                :- :fixnum := (string-length str)))
  => (:- :fixnum))
```

The arguments are character indices with `0 ≤ start ≤ end ≤ (string-length str)`. The exclusive end defaults to the length. An empty slice occupies zero bytes.

#### utf8-char-length

```scheme def
(def (utf8-char-length (char : :char))
  => :fixnum)
```

Return the UTF-8 width of the character, from one to four bytes.
