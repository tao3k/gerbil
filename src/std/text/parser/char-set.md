# Char Sets

Use the `char-` predicates when reading characters and their `codepoint-`
counterparts when scanning integer values. A scanner can classify a digit
or a letter without constructing a character first.

A lexer reading a character port already has characters. A scanner decoding
bytes may have integer code points. Choose the matching predicates to avoid
converting every input item just to classify it.

```scheme
(import :std/text/parser/char-set)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`def-codepoint`](#def-codepoint) | Define code point operations. |
| [`char-bmp?`](#unicode-and-surrogate-pairs), [`char-surrogates`](#unicode-and-surrogate-pairs), [`codepoint-bmp?`](#unicode-and-surrogate-pairs), [`codepoint-high-surrogate?`](#unicode-and-surrogate-pairs), [`codepoint-low-surrogate?`](#unicode-and-surrogate-pairs), [`codepoint-surrogate?`](#unicode-and-surrogate-pairs), [`codepoint-surrogate-pair?`](#unicode-and-surrogate-pairs), [`codepoint-surrogates`](#unicode-and-surrogate-pairs), [`surrogates->char`](#unicode-and-surrogate-pairs), [`surrogates->codepoint`](#unicode-and-surrogate-pairs) | Recognize and convert UTF-16 surrogate pairs. |
| [`char-eol?`](#char-eol) | Recognize line endings. |
| [`codepoint-ascii-alphabetic?`](#codepoint-ascii-alphabetic-char-ascii-alphabetic), [`char-ascii-alphabetic?`](#codepoint-ascii-alphabetic-char-ascii-alphabetic) | Test for ASCII alphabetic. |
| [`codepoint-ascii-alphanumeric-or-underscore?`](#codepoint-ascii-alphanumeric-or-underscore-char-ascii-alphanumeric-or-underscore), [`char-ascii-alphanumeric-or-underscore?`](#codepoint-ascii-alphanumeric-or-underscore-char-ascii-alphanumeric-or-underscore) | Test for ASCII alphanumeric or underscore. |
| [`codepoint-ascii-alphanumeric?`](#codepoint-ascii-alphanumeric-char-ascii-alphanumeric), [`char-ascii-alphanumeric?`](#codepoint-ascii-alphanumeric-char-ascii-alphanumeric) | Test for ASCII alphanumeric. |
| [`codepoint-ascii-digit`](#codepoint-ascii-digit-char-ascii-digit), [`char-ascii-digit`](#codepoint-ascii-digit-char-ascii-digit) | Convert an ASCII digit. |
| [`codepoint-ascii-lowercase?`](#codepoint-ascii-lowercase-char-ascii-lowercase), [`char-ascii-lowercase?`](#codepoint-ascii-lowercase-char-ascii-lowercase) | Test for ASCII lowercase. |
| [`codepoint-ascii-numeric?`](#codepoint-ascii-numeric-char-ascii-numeric), [`char-ascii-numeric?`](#codepoint-ascii-numeric-char-ascii-numeric) | Test for ASCII numeric. |
| [`codepoint-ascii-printable-or-whitespace?`](#codepoint-ascii-printable-or-whitespace-char-ascii-printable-or-whitespace), [`char-ascii-printable-or-whitespace?`](#codepoint-ascii-printable-or-whitespace-char-ascii-printable-or-whitespace) | Test for ASCII printable or whitespace. |
| [`codepoint-ascii-printable?`](#codepoint-ascii-printable-char-ascii-printable), [`char-ascii-printable?`](#codepoint-ascii-printable-char-ascii-printable) | Test for ASCII printable. |
| [`codepoint-ascii-uppercase?`](#codepoint-ascii-uppercase-char-ascii-uppercase), [`char-ascii-uppercase?`](#codepoint-ascii-uppercase-char-ascii-uppercase) | Test for ASCII uppercase. |
| [`codepoint-ascii-whitespace?`](#codepoint-ascii-whitespace-char-ascii-whitespace), [`char-ascii-whitespace?`](#codepoint-ascii-whitespace-char-ascii-whitespace) | Test for ASCII whitespace. |
| [`codepoint-ascii?`](#codepoint-ascii-char-ascii), [`char-ascii?`](#codepoint-ascii-char-ascii) | Test for ascii. |
| [`codepoint-scheme-whitespace?`](#codepoint-scheme-whitespace-char-scheme-whitespace), [`char-scheme-whitespace?`](#codepoint-scheme-whitespace-char-scheme-whitespace) | Test for scheme whitespace. |
| [`codepoint-strict-whitespace?`](#codepoint-strict-whitespace-char-strict-whitespace), [`char-strict-whitespace?`](#codepoint-strict-whitespace-char-strict-whitespace) | Test for strict whitespace. |
| [`digit-char`](#digit-char) | Convert a digit to a character. |
| [`unsafe-digit-char-integer`](#unsafe-digit-char-integer) | Convert a digit to its ASCII code without checks. |

## Reference

### Macros

#### def-codepoint
```scheme def
(def-codepoint (name x y ...) body ...)
```
This macro defines two functions, `codepoint-name` and and `char-name`
(where the name is interpolated for the provided symbol).

The first one takes a fixnum `x` as first argument
and optionally more arguments `y ...`, and evaluates the `body ...`.
Typically, it is a predicate returning a boolean, but could be anything.

The second one takes any value `x` as first argument
and optionally more arguments `y ...`;
if `x` is a character, the previous function is called with its codepoint
and the rest of the arguments, otherwise `#f` is returned.

::: tip Examples:
```scheme
> (def-codepoint (chess-piece? c) (<= 9812 c 9823))
> (codepoint-chess-piece? 9817)
#t
> (codepoint-chess-piece? 9999)
#f
> (char-chess-piece? #\♞)
#t
> (char-chess-piece? #\A)
#f
```
:::

### Procedures

#### Unicode and surrogate pairs

```scheme def
(def (char-bmp? c)
  => :boolean)
(def (char-surrogates c))
(def (codepoint-bmp? (c : :fixnum))
  => :boolean)
(definline (codepoint-high-surrogate? (c : :fixnum))
  => :boolean)
(definline (codepoint-low-surrogate? (c : :fixnum))
  => :boolean)
(definline (codepoint-surrogate? (c : :fixnum))
  => :boolean)
(definline (codepoint-surrogate-pair? (hi : :fixnum) (lo : :fixnum))
  => :boolean)
(definline (codepoint-surrogates (c : :fixnum))
  => (Values :fixnum :fixnum))
(definline (surrogates->char (hi : :fixnum) (lo : :fixnum))
  => :char)
(definline (surrogates->codepoint (hi : :fixnum) (lo : :fixnum))
  => :fixnum)
```

The basic multilingual plane ends at `#xffff`. A supplementary character
requires a high and a low surrogate in UTF-16. `codepoint-surrogates`
returns the two integers as separate values. Use `surrogates->codepoint`
for the integer or `surrogates->char` for the character.

#### char-eol?

```scheme def
(def (char-eol? x))
```

Is `x`, a result from calling `read-char` or `peek-char`
from a `Port` or `Reader`, a line terminator?
This is the case if `x` is one of the characters `#\newline` or `#\return`,
or the special object `#!eof`.

#### codepoint-ascii-alphabetic? char-ascii-alphabetic?

```scheme def
(def (codepoint-ascii-alphabetic? (c : :fixnum))
  => :boolean)
(def (char-ascii-alphabetic? c)
  => :boolean)
```

Returns true if the designated character is a valid ASCII letter,
either uppercase from `#\A` to `#\Z` or lowercase from `#\a` to `#\z`.

#### codepoint-ascii-alphanumeric-or-underscore? char-ascii-alphanumeric-or-underscore?

```scheme def
(def (codepoint-ascii-alphanumeric-or-underscore? (c : :fixnum))
  => :boolean)
(def (char-ascii-alphanumeric-or-underscore? c)
  => :boolean)
```

Returns true if the designated character is a valid ASCII letter or digit
or the underscore character `#\_` (codepoint 95).

#### codepoint-ascii-alphanumeric? char-ascii-alphanumeric?

```scheme def
(def (codepoint-ascii-alphanumeric? (c : :fixnum))
  => :boolean)
(def (char-ascii-alphanumeric? c)
  => :boolean)
```

Returns true if the designated character is valid ASCII letter or digit.

#### codepoint-ascii-digit char-ascii-digit

```scheme def
(def (codepoint-ascii-digit c (base : :fixnum := 10)))
(def (char-ascii-digit c (base : :fixnum := 10)))
```

Given a character `x` and a `base` from 2 to 36 (defaults to 10),
if that character represents a digit in that base
(with letters being the digits from 10 to 35),
return the numerical value of the digit.
Otherwise return `#f`.

#### codepoint-ascii-lowercase? char-ascii-lowercase?

```scheme def
(def (codepoint-ascii-lowercase? (c : :fixnum))
  => :boolean)
(def (char-ascii-lowercase? c)
  => :boolean)
```

Returns true if the designated character is
a valid ASCII lowercase letter from `#\a` to `#\z`,
with codepoint between 97 and 122 included.

#### codepoint-ascii-numeric? char-ascii-numeric?

```scheme def
(def (codepoint-ascii-numeric? (c : :fixnum))
  => :boolean)
(def (char-ascii-numeric? c)
  => :boolean)
```

Returns true if the designated character is a valid ASCII digit
between `#\0` and `#\9` included,
with codepoint from 48 to 57 included.

#### codepoint-ascii-printable-or-whitespace? char-ascii-printable-or-whitespace?

```scheme def
(def (codepoint-ascii-printable-or-whitespace? (c : :fixnum))
  => :boolean)
(def (char-ascii-printable-or-whitespace? c)
  => :boolean)
```

These predicates recognize ASCII characters that are either printable or whitespace
(the C definition, which also equals
the intersection of the underlying Scheme definition and ASCII).

#### codepoint-ascii-printable? char-ascii-printable?

```scheme def
(def (codepoint-ascii-printable? (c : :fixnum))
  => :boolean)
(def (char-ascii-printable? c)
  => :boolean)
```

Returns true if the designated character is a valid
[ASCII](https://en.wikipedia.org/wiki/ASCII) graphic character,
codepoint from 32 to 126 included.
Note that codepoint 32 is actually the `#\space` that prints to a blank space,
but that other whitespace characters are not included.
Codepoint 127 is actually `#\delete` which isn’t printable.

#### codepoint-ascii-uppercase? char-ascii-uppercase?

```scheme def
(def (codepoint-ascii-uppercase? (c : :fixnum))
  => :boolean)
(def (char-ascii-uppercase? c)
  => :boolean)
```

Returns true if the designated character is
a valid ASCII uppercase letter from `#\a` to `#\z`,
with codepoint between 65 and 90 included.

#### codepoint-ascii-whitespace? char-ascii-whitespace?

```scheme def
(def (codepoint-ascii-whitespace? (c : :fixnum))
  => :boolean)
(def (char-ascii-whitespace? c)
  => :boolean)
```

These predicates recognize ASCII whitespace characters
as defined by C, C++ and Python.
In addition to the four strict whitespace characters, they also accept
codepoints 12 (`#\vtab`, vertical tab, C `'\v'`) and
13 (`#\page`, page break, form feed, C `'\f'`).

#### codepoint-ascii? char-ascii?

```scheme def
(def (codepoint-ascii? (c : :fixnum))
  => :boolean)
(def (char-ascii? c)
  => :boolean)
```

Returns true if the designated character is valid ASCII,
with codepoint between 0 and 127 included.

#### codepoint-scheme-whitespace? char-scheme-whitespace?

```scheme def
(def (codepoint-scheme-whitespace? (c : :fixnum))
  => :boolean)
(def (char-scheme-whitespace? c)
  => :boolean)
```

These predicates recognize the same whitespace characters
as the underlying Scheme implementation.
For Gambit and thus Gerbil (so far), it is the union of the ASCII whitespace above
plus Unicode Space Separators
(codepoints `#x20` `#xA0` `#x1680` `#x2000`-`#x200a` `#x202f` `#x205f` `#x3000`)
plus Unicode Line Separators (codepoints `#x0A` `#x0D` `#x85` `#x2028` `#x2029`).

Note that JavaScript accepts the ASCII whitespace, the Unicode Space Separators,
`#xFEFF` (ZWNBSP), but doesn't consider the line separators whitespace;
rather it considers `#x0A` `#x0D` `#x2028` `#x2029` as line terminators
but not `#x85` (Next Line).

Meanwhile Rust recognizes the ASCII whitespace plus `#x85` `#x200E` `#x200F` `#x2028` `#x2029`.

Whichever language or grammar you parse, be sure to look at its latest specification
to identify its specific definition of “whitespace”.

#### codepoint-strict-whitespace? char-strict-whitespace?

```scheme def
(def (codepoint-strict-whitespace? (c : :fixnum))
  => :boolean)
(def (char-strict-whitespace? c)
  => :boolean)
```

These functions are the first of several predicates that recognize *whitespace*.
There is no consensus as to what is a
[whitespace character](https://en.wikipedia.org/wiki/Whitespace_character)
for either ASCII or Unicode,
and these follow the strictest definition, as specified by HTML and JSON:
whitespace characters are codepoints
32 (`#\space`), 9 (`#\tab`), 10 (`#\newline`), 13 (`#\return`).
The latest Scheme standard R7RS also specifies that this is
the set of whitespace accepted by all Scheme implementations,
though implementations may allow additional whitespace “such as page-break”.

#### digit-char

```scheme def
(def (digit-char n (base 10) (upper-case? #f)))
```

Given a number `n` and a `base` from 2 to 36 (defaults to 10),
if the number is an `exact-integer` between 0 (included) and `base` (excluded),
then return an ASCII character that represents that digit in the given `base`.
If the digit value is 10 to 35, then use a lowercase letter if `upper-case?` is false,
an uppercase letter if `upper-case?` is true.
If the argument `n` is not a valid digit for that `base`, return `#f`.

#### unsafe-digit-char-integer

```scheme def
(def (unsafe-digit-char-integer (n :- :fixnum) (upper-case? :- :boolean))
  => :fixnum)
```

Return the ASCII code of the character for the digit value `n`: `0` to `9`
below 10, otherwise a letter starting from `a`, or from `A` when `upper-case?`
is true. [`digit-char`](#digit-char) uses it after validating its arguments.
This procedure checks nothing: a negative `n`, or one of 36 or more, gives a
code outside the digit characters.

```scheme
> (unsafe-digit-char-integer 7 #f)
55
> (unsafe-digit-char-integer 11 #f)
98
> (unsafe-digit-char-integer 11 #t)
66
```
