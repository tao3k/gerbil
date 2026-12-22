# Integer output

## Overview

Write an integer directly to a buffered writer. Use
[`:std/format`](../format.md) to combine numbers with surrounding text.

A length-prefixed text field needs its size before its contents. Use
`integer-write-length` with the same radix as `write-integer` to size the
field without allocating a temporary string.

```scheme
(import :std/number/writer)
```

### Sizing a field

```scheme
(integer-write-length -42 base: 16 min-digits: 4)   ; => 5
(integer-write-length 42 width: 8)                 ; => 8
```

The minimum digit count excludes the sign. Field width includes it and
never truncates the number. For example, `-42` in hexadecimal with four
digits occupies five positions as `-002a`.

## Exports

| Binding | Purpose |
| --- | --- |
| [`integer-write-length`](#integer-write-length) | Compute the field length. |
| [`write-integer`](#write-integer) | Write a field and return its length. |

## Reference

### Procedures

#### integer-write-length

```scheme def
(def (integer-write-length (n : :integer)
                           base:        (base        : :fixnum  := 10)
                           sign?:       (sign?       : :boolean := #f)
                           min-digits:  (min-digits  :? :fixnum := #f)
                           upper-case?: (upper-case? : :boolean := #f)
                           pad:         (pad         : :char    := #\space)
                           width:       (width       :? :fixnum := #f)
                           align:       (align       : :symbol  := 'right))
  => :fixnum)
```

Return the width that `write-integer` would produce. Letter case, pad character and alignment do not affect the count.

#### write-integer

```scheme def
(def (write-integer (writer      : BufferedWriter)
                    (n           : :integer)
                    base:        (base        : :fixnum  := 10)
                    width:       (width       :? :fixnum := #f)
                    sign?:       (sign?       : :boolean := #f)
                    pad:         (pad         : :char    := #\space)
                    align:       (align       : :symbol  := 'right)
                    upper-case?: (upper-case? : :boolean := #f)
                    min-digits:  (min-digits  :? :fixnum := #f)) => :fixnum)
```

Choose base 2 through 36, optional uppercase digits and an optional plus sign. Use an ASCII padding character and `left`, `right` or `center` alignment. With right alignment and zero padding, the sign precedes the padding. The caller retains the writer and controls flushing.
