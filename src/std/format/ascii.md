# ASCII escapes

The reader and writer share tables for characters with short escape
sequences. A named escape must have a consistent spelling in both
directions.

The newline character illustrates why both directions need the same table. A
printer can represent it with a short escape inside a quoted string, and the
reader must turn that escape back into one character.

```scheme
(import :std/format/ascii)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`ascii-special-char-info`](#ascii-special-char-info) | Records how an ASCII character is escaped in strings, symbolic names and character literals. |
| [`defascii-encoding`](#defascii-encoding) | Build a table mapping the specified ASCII characters to their numeric encodings. |
| [`defascii-special-char`](#defascii-special-char) | Declare the escaping and printable names of one special character. |
| [`defascii-special-chars`](#defascii-special-chars) | Declare a group of special characters in the ASCII lookup tables. |
| [`try-ascii-special-char`](#try-ascii-special-char) | Look up an ASCII code and evaluate the success branch with its special-character data when present. |
| [`try-string-escape-char`](#try-string-escape-char) | Select a string escape or evaluate the fallback. |

See also [Formatting](../format.md).

## Reference

### Types and templates

#### ascii-special-char-info

```scheme def
(defstruct ascii-special-char-info
  ((char            :- :char)
   (ascii           :- :fixnum)
   (string-esc?     :- :boolean)
   (string-esc-char :- :fixnum)
   (symbol-quote?   :- :boolean)
   (symbol-esc?     :- :boolean)
   (symbol-esc-char :- :fixnum)
   (char-esc?       :- :boolean)
   (char-scm-name   :- :symbol)
   (char-std-name   :- :symbol))
  final: #t)
```

Records how an ASCII character is escaped in strings, symbolic names and character
literals.

### Macros

#### defascii-encoding

```scheme def
(defascii-encoding name (char int) ...)
```

Build a table mapping the specified ASCII characters to their numeric encodings.

#### defascii-special-char

```scheme def
(defascii-special-char (char-or-ascii
       str-esc?
       str-esc-char
       symbol-quote?
       symbol-esc?
       symbol-esc-char
       char-esc?
       char-esc-scheme-name
       char-esc-std-name))
```

Declare the escaping and printable names of one special character.

#### defascii-special-chars

```scheme def
(defascii-special-chars spec ...)
```

Declare a group of special characters in the ASCII lookup tables.

#### try-ascii-special-char

```scheme def
(try-ascii-special-char aint K E)
(try-ascii-special-char aint K)
```

Look up an ASCII code and evaluate the success branch with its special-character
data when present.

#### try-string-escape-char

```scheme def
(try-string-escape-char char K E)
```

Select the escape for a character inside a string, taking the fallback branch when
no escape applies.
