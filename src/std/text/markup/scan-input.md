# Markup scanner buffers

The scanners consume UTF-8 bytes followed by a zero sentinel. The helpers in
this module assume that layout. Use the input adapter to prepare an
arbitrary document.

When reporting a position, distinguish the byte offset used by the scanner
from the number of characters a reader sees. The two diverge as soon as the
source contains a multibyte character.

```scheme
(import :std/text/markup/scan-input)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`fnv-basis`](#fnv-basis) | Initial hash value selected for the target fixnum width. |
| [`ascii`](#ascii) | Expand an ASCII literal to its byte representation. |
| [`match-ascii?`](#match-ascii) | Compare the input with an ASCII literal. |
| [`skip-plain`](#skip-plain) | Skip bytes classified as plain and return the first index with a nonzero class. |
| [`after-cr`](#after-cr) | Advance past a carriage return and its following line feed if present. |
| [`ascii-fold-code`](#ascii-fold-code) | Convert an ASCII uppercase character code to lowercase, leaving other codes alone. |
| [`bytes=?`](#bytes) | Compare two byte ranges of the same specified length without allocating slices. |
| [`fnv`](#fnv) | Update the scanner's FNV-1a name hash with one byte. |
| [`latin1->utf8`](#latin1-utf8) | Transcode the Latin-1 input range to UTF-8 and add the scanner's zero sentinel. |
| [`make-byte-table`](#make-byte-table) | Build a byte classification table by applying the classifier to each possible byte. |
| [`scan-input-offset`](#scan-input-offset) | Translate a scanner index to a byte offset for byte input or a character position for mapped input. |
| [`string->scan-input`](#string-scan-input) | Encode a string as UTF-8 with a trailing zero sentinel. |
| [`u8vector->scan-input`](#u8vector-scan-input) | Copy the selected byte range into a fresh buffer followed by a zero sentinel. |
| [`vector-grow`](#vector-grow) | Allocate a larger vector and copy the used prefix, filling unused slots with `#f`. |

See also [Markup languages](../markup.md).

## Reference

### Constants

#### fnv-basis

```scheme def
(defconst fnv-basis 2166136261)
```

Initial hash value selected for the target fixnum width.

### Macros

#### ascii

```scheme def
(ascii c)
```

Expand an ASCII literal to its byte representation.

#### match-ascii?

```scheme def
(match-ascii? buf i str)
```

Compare the input with an ASCII literal.

#### skip-plain

```scheme def
(skip-plain buf table j)
```

Skip bytes classified as plain and return the first index with a nonzero class.

### Procedures

#### after-cr

```scheme def
(definline (after-cr (buf :- :u8vector)
                     (j   :- :fixnum))
  => :fixnum)
```

Advance past a carriage return and its following line feed if present.

#### ascii-fold-code

```scheme def
(definline (ascii-fold-code (c :- :fixnum))
  => :fixnum)
```

Convert an ASCII uppercase character code to lowercase, leaving other codes alone.

#### bytes=?

```scheme def
(definline (bytes=? (a  :- :u8vector)
                    (as :- :fixnum)
                    (b  :- :u8vector)
                    (bs :- :fixnum)
                    (n  :- :fixnum))
  => :boolean)
```

Compare two byte ranges of the same specified length without allocating slices.

#### fnv

```scheme def
(def (fnv (h :- :fixnum)
          (b :- :fixnum))
  => :fixnum)
```

Update the scanner's FNV-1a name hash `h` with the byte `b` and return the new
hash. Start from [`fnv-basis`](#fnv-basis). On the C target the hash keeps 32
bits. On the JavaScript target it keeps 29 bits and starts from a different
basis, so the two targets compute different hashes for the same name.

#### latin1->utf8

```scheme def
(def (latin1->utf8 (buf :- :u8vector)
                   (end :- :fixnum))
  => :u8vector)
```

Transcode the Latin-1 input range to UTF-8 and add the scanner's zero sentinel.

#### make-byte-table

```scheme def
(def (make-byte-table (classify :- :procedure))
  => :u8vector)
```

Build a byte classification table by applying the classifier to each possible
byte.

#### scan-input-offset

```scheme def
(def (scan-input-offset (buf     :- :u8vector)
                        (end     :- :fixnum)
                        (mapped? :- :boolean)
                        (i       :- :fixnum))
  => :fixnum)
```

Translate a scanner index to a byte offset for byte input or a character position
for mapped input.

#### string->scan-input

```scheme def
(def (string->scan-input (str :- :string))
  => :u8vector)
```

Encode a string as UTF-8 with a trailing zero sentinel, replacing lone surrogates
with the replacement character.

#### u8vector->scan-input

```scheme def
(def (u8vector->scan-input (bytes :- :u8vector)
                           (start :- :fixnum)
                           (end   :- :fixnum))
  => :u8vector)
```

Copy the selected byte range into a fresh buffer followed by a zero sentinel.

#### vector-grow

```scheme def
(def (vector-grow (vec  :- :vector)
                  (fill :- :fixnum)
                  (need :- :fixnum))
  => :vector)
```

Allocate a larger vector and copy the used prefix, filling unused slots with `#f`.
