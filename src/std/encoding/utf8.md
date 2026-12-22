# UTF-8

## Overview

Convert between strings and UTF-8 byte vectors without an intermediate
port. A conversion error identifies the offending byte or character.
Scanners and serializers that establish their own bounds can use the
[unchecked primitives](#utf8-code-at).

Keep track of which side of the conversion an offset refers to. In `"λx"` the
letter `x` is at character index 1 and byte offset 2. That distinction matters
when reporting an error in a source file.

```scheme
(import :std/encoding/utf8)
```

### Ranges and offsets

The checked operations use the half-open range `[start, end)`. Invalid bounds
raise `ContractViolation`. Offsets count from the beginning of the original
string or byte vector, even when `start` is nonzero.

```scheme
(utf8-decode (u8vector #x61 #xc3 #xa9)) ;; => "aé"
(with-catch UTF8Error-offset (cut utf8-decode (u8vector #x61 #x62 #xe0 #x80 #x80))) ;; => 2
```

### Performance

The checked conversions are two passes, like Gambit's: `utf8-decode` validates and counts, then decodes into a string of the exact length; `utf8-encode` copies ASCII until the first non-ASCII character, then sizes the rest and encodes it. The unchecked primitives let a scanner validate while it scans, with exact offsets, and decode spans whose length it already knows without validating them again.

## Migration notes

Replace `:std/text/utf8` with `:std/encoding/utf8`. The procedures
`utf8-encode` and `utf8-decode` keep their names and raise `UTF8Error`
on invalid input. Importing the module leaves the core procedures in
place. Core `utf8->string` raises Gambit's exception without an offset,
and core `string->utf8` can encode a lone surrogate as ill-formed UTF-8.

## Exports

| Binding | Purpose |
| --- | --- |
| [`UTF8Error`](#utf8error), [`UTF8Error?`](#utf8error), [`UTF8Error-offset`](#utf8error), [`utf8-error?`](#utf8error) | Locate an encoding error. |
| [`&utf8-code-at`](#utf8-code-at), [`&utf8-count-continuations`](#utf8-code-at), [`&utf8-check-run`](#utf8-code-at), [`&utf8-decode`](#utf8-code-at), [`&utf8-encode`](#utf8-code-at), [`&utf8-sequence-length`](#utf8-code-at), [`&put-utf8!`](#utf8-code-at) | Operate on validated input. |
| [`string-utf8-length`](#string-utf8-length) | Measure the encoded byte length. |
| [`utf8-decode`](#utf8-decode) | Decode bytes to a string. |
| [`utf8-decoded-length`](#utf8-decoded-length) | Validate UTF-8 and count characters. |
| [`utf8-encode`](#utf8-encode) | Encode a string as UTF-8. |

## Reference

### Types and templates

#### UTF8Error

```scheme def
(deferror-class (UTF8Error IOError) (offset) utf8-error?)
```

`UTF8Error` is an `IOError` whose `offset` (`UTF8Error-offset`) is the index of the invalid input: a byte index for decoding, a character index for encoding.

### Procedures

#### &utf8-code-at

```scheme def
(definline (&put-utf8! (buf :- :u8vector)
                       (j   :- :fixnum)
                       (c   :- :fixnum))
  => :fixnum)
(def (&utf8-encode (str   :- :string)
                   (start :- :fixnum)
                   (end   :- :fixnum)
                   (tail  :- :fixnum))
  => :u8vector)
(definline (&utf8-sequence-length (bytes :- :u8vector)
                                  (k     :- :fixnum))
  => :fixnum)
(definline (&utf8-code-at (bytes :- :u8vector)
                          (k     :- :fixnum))
  => :fixnum)
(&utf8-check-run bytes-expr k-expr end-expr count fail resume)
(definline (&utf8-count-continuations (bytes :- :u8vector)
                                      (start :- :fixnum)
                                      (end   :- :fixnum))
  => :fixnum)
(definline (&utf8-decode (bytes :- :u8vector)
                         (start :- :fixnum)
                         (end   :- :fixnum)
                         (n     :- :fixnum))
  => :string)
```

These take no optional arguments and check no bounds or well-formedness: out-of-range indexes or ill-formed input are undefined behaviour, as for the `&` accessors of `:std/vector/u8vector`. They exist for code that already knows its bounds and validity, such as a scanner over a buffer ending with a sentinel byte.

The inline primitives are `definline`: a call expands in place.

- `&put-utf8!`: stores the encoding of code point `c`, not a surrogate, at `buf[j]` and returns the index after it; `buf` must have room for 4 bytes.
- `&utf8-encode`: the encoding of `str[start, end)` followed by `tail` zero bytes (a sentinel for a scanner); a lone surrogate raises `UTF8Error` at its index, as in `utf8-encode`. ASCII text is encoded in one pass.
- `&utf8-sequence-length`: the length of the well-formed sequence at `bytes[k]`, whose first byte is at least `#x80`, or 0 when it is ill-formed. It reads a byte only after the previous one proved to be a continuation byte, so `bytes` must hold a byte below `#x80` somewhere after `k`, as a 0 sentinel is.
- `&utf8-code-at`: the code point of the well-formed sequence at `bytes[k]`.
- `&utf8-check-run`: checks the sequences from `bytes[k]` up to the next byte below `#x80` or `end`, then evaluates `(resume i n)` at that index `i`, `n` being `count` plus their continuation bytes; at an ill-formed sequence `i` it evaluates `(fail i)` instead. It reads no byte at or past `end`. A macro, for scanning loops: `fail` and `resume` name the caller's macros or procedures. `utf8-decoded-length` is a loop over it.
- `&utf8-count-continuations`: the number of continuation bytes (`#x80` to `#xbf`) in `bytes[start, end)`.
- `&utf8-decode`: the string of the well-formed `bytes[start, end)`, which holds `n` characters: `(- end start)` less its continuation bytes. When `n` is `(- end start)` the bytes are ASCII and are copied four at a time.

#### string-utf8-length

```scheme def
(def (string-utf8-length (str   :  :string)
                         (start :~ (in-range-inclusive? 0 (string-length str))
                                :- :fixnum := 0)
                         (end   :~ (in-range-inclusive? start (string-length str))
                                :- :fixnum := (string-length str)))
  => (:- :fixnum))
```

Return the number of bytes needed to encode the selected characters.
A lone surrogate counts as three bytes here, although `utf8-encode` rejects
it. This procedure comes from [String UTF-8 utilities](../string/utf8.md).

#### utf8-decode

```scheme def
(def (utf8-decode (bytes : :u8vector)
                  (start :~ (in-range-inclusive? 0 (u8vector-length bytes))
                         :- :fixnum := 0)
                  (end   :~ (in-range-inclusive? start (u8vector-length bytes))
                         :- :fixnum := (u8vector-length bytes)))
  => :string)
```

Return the decoded string. Malformed input raises `UTF8Error` at the
first byte of the first invalid sequence. This includes overlong forms,
encoded surrogates, code points above U+10FFFF, stray continuation bytes
and sequences cut short by `end`.

#### utf8-decoded-length

```scheme def
(def (utf8-decoded-length (bytes : :u8vector)
                          (start :~ (in-range-inclusive? 0 (u8vector-length bytes))
                                 :- :fixnum := 0)
                          (end   :~ (in-range-inclusive? start (u8vector-length bytes))
                                 :- :fixnum := (u8vector-length bytes)))
  => :fixnum)
```

Validate the byte range and return its character count without allocating
a decoded string. Invalid input raises `UTF8Error` at the same offset as
`utf8-decode`. Use this operation when you only need validation or a size.

#### utf8-encode

```scheme def
(def (utf8-encode (str   : :string)
                  (start :~ (in-range-inclusive? 0 (string-length str))
                         :- :fixnum := 0)
                  (end   :~ (in-range-inclusive? start (string-length str))
                         :- :fixnum := (string-length str)))
  => :u8vector)
```

Return a fresh byte vector containing the UTF-8 encoding of the selected
characters. A Gambit string can contain a lone surrogate. Encountering
one raises `UTF8Error` at its character index in `str`.
