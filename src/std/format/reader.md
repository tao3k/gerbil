# Reading Gerbil values

The reader interprets textual representations of objects. Its environment
controls the accepted forms. For a single in-memory value start with
`read-object-from-string` in `:std/format`.

A reader may need to resolve a printed name or recognize a type before it can
build a value. For a round trip, make the same type definitions available when
reading as when writing.

```scheme
(import :std/format/reader)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`@parse-hvector`](#parse-hvector) | Generate code to choose a homogeneous vector reader by element width. |
| [`@parse-sharp-integer`](#parse-sharp-integer) | Generate a radix-specific integer reader using a digit table and a shift per digit. |
| [`@sharp-alphabet`](#sharp-alphabet) | Build a table of numeric digit values for a radix. |
| [`char-readable?`](#char-readable) | Test whether a character can appear as ordinary input in a readable token. |
| [`char-symbolic-delimiter?`](#char-symbolic-delimiter) | Test whether a character ends an unquoted symbolic token. |
| [`parse`](#parse) | Read the next datum into the supplied anchor, using the environment for nested objects. |
| [`parse-char-name`](#parse-char-name) | Look up a named character in the reader's character vocabulary. |
| [`parse-hex-char`](#parse-hex-char) | Decode hexadecimal digits into a character. |
| [`parse-list`](#parse-list) | Read elements through the closing delimiter, handling a dotted tail when allowed. |
| [`parse-quote`](#parse-quote) | Expand quotation syntax around the following datum. |
| [`parse-sharp`](#parse-sharp) | Dispatch on the character following `#` to read a prefixed datum. |
| [`parse-sharp-anchor`](#parse-sharp-anchor) | Associate a numeric label with the following datum so later references can share it. |
| [`parse-sharp-bang`](#parse-sharp-bang) | Read a named special object introduced by `#!`. |
| [`parse-sharp-binary`](#parse-sharp-binary) | Read the base-two integer following `#b`. |
| [`parse-sharp-box`](#parse-sharp-box) | Read the contents of a box introduced by `#&`. |
| [`parse-sharp-char`](#parse-sharp-char) | Decode a character literal, including named and hexadecimal spellings. |
| [`parse-sharp-comment`](#parse-sharp-comment) | Skip the datum following `#;` and resume reading. |
| [`parse-sharp-false-or-fhvector`](#parse-sharp-false-or-fhvector) | Disambiguate the false literal from a floating-point vector prefix. |
| [`parse-sharp-fhvector`](#parse-sharp-fhvector) | Read a homogeneous floating-point vector using the width in the prefix. |
| [`parse-sharp-hex`](#parse-sharp-hex) | Read the base-sixteen integer following `#x`. |
| [`parse-sharp-index`](#parse-sharp-index) | Read a decimal label and dispatch to its definition or reference. |
| [`parse-sharp-object`](#parse-sharp-object) | Read a class name and slot data to reconstruct an object. |
| [`parse-sharp-octal`](#parse-sharp-octal) | Read the base-eight integer following `#o`. |
| [`parse-sharp-reference`](#parse-sharp-reference) | Resolve a numbered reference to a shared datum through the read context. |
| [`parse-sharp-shvector`](#parse-sharp-shvector) | Read a homogeneous signed integer vector of the indicated width. |
| [`parse-sharp-syntax`](#parse-sharp-syntax) | Read a syntax quotation form and its operand. |
| [`parse-sharp-table`](#parse-sharp-table) | Read entries of a hash table literal. |
| [`parse-sharp-true`](#parse-sharp-true) | Recognize the true literal. |
| [`parse-sharp-uhvector`](#parse-sharp-uhvector) | Read a homogeneous unsigned integer vector of the indicated width. |
| [`parse-sharp-values`](#parse-sharp-values) | Read a sequence representing multiple values. |
| [`parse-sharp-vector`](#parse-sharp-vector) | Read the elements of a vector literal through its closing delimiter. |
| [`parse-string`](#parse-string) | Read through the closing double quote and decode escaped characters. |
| [`parse-symbolic`](#parse-symbolic) | Interpret the collected token according to the reader's rules for symbolic names and numbers. |
| [`reader-environment`](#reader-environment) | Create the environment that holds reader options and tracks objects during reconstruction. |
| [`sharp-bang->special`](#sharp-bang-special) | Map a name following `#!` to its special object or raise a parse error for an unknown name. |
| [`skip-line-comment`](#skip-line-comment) | Consume the remainder of a line comment. |

See also [Formatting](../format.md).

## Reference

### Macros

#### @parse-hvector

```scheme def
(@parse-hvector reader env anchor case-clause ...)
```

Generate code to choose a homogeneous vector reader by element width.

#### @parse-sharp-integer

```scheme def
(@parse-sharp-integer reader env anchor alphabet shift)
```

Generate a radix-specific integer reader using a digit table and a shift per
digit.

#### @sharp-alphabet

```scheme def
(@sharp-alphabet (char int) ...)
```

Build a table of numeric digit values for a radix.

### Procedures

#### char-readable?

```scheme def
(def (char-readable? (char : :char))
  => :boolean)
```

Test whether a character can appear as ordinary input in a readable token.

#### char-symbolic-delimiter?

```scheme def
(def (char-symbolic-delimiter? (char : :char))
  => :boolean)
```

Test whether a character ends an unquoted symbolic token.

#### parse

```scheme def
(def (parse (reader : BufferedReader)
            (env    : ReaderEnv)
            (anchor : Anchor)
            (prefix : List := [])))
```

Read the next datum into the supplied anchor, using the environment for nested
objects.

#### parse-char-name

```scheme def
(def (parse-char-name (name : :string))
  => (:- :char))
```

Look up a named character in the reader's character vocabulary.

#### parse-hex-char

```scheme def
(def (parse-hex-char (reader : BufferedReader)
                     (env    : ReaderEnv)
                     (anchor : Anchor)
                     (digits :? :fixnum)))
```

Decode hexadecimal digits into a character.

#### parse-list

```scheme def
(def (parse-list (reader : BufferedReader)
                 (env    : ReaderEnv)
                 (anchor : Anchor)
                 (allow-improper? #t : :boolean)))
```

Read elements through the closing delimiter, handling a dotted tail when allowed.

#### parse-quote

```scheme def
(def (parse-quote (reader  : BufferedReader)
                  (env     : ReaderEnv)
                  (anchor  : Anchor)
                  (syntax? : :boolean := #f)))
```

Expand quotation syntax around the following datum.

#### parse-sharp

```scheme def
(def (parse-sharp (reader : BufferedReader)
                  (env : ReaderEnv)
                  (anchor : Anchor)))
```

Dispatch on the character following `#` to read a prefixed datum.

#### parse-sharp-anchor

```scheme def
(def (parse-sharp-anchor (index  : :fixnum)
                         (reader : BufferedReader)
                         (env    : ReaderEnv)
                         (anchor : Anchor)))
```

Associate a numeric label with the following datum so later references can share
it.

#### parse-sharp-bang

```scheme def
(def (parse-sharp-bang (reader : BufferedReader)
                       (env    : ReaderEnv)
                       (anchor : Anchor)))
```

Read a named special object introduced by `#!`.

#### parse-sharp-binary

```scheme def
(def (parse-sharp-binary (reader : BufferedReader)
                         (env    : ReaderEnv)
                         (anchor : Anchor)))
```

Read the base-two integer following `#b`.

#### parse-sharp-box

```scheme def
(def (parse-sharp-box (reader : BufferedReader)
                      (env    : ReaderEnv)
                      (anchor : Anchor)))
```

Read the contents of a box introduced by `#&`.

#### parse-sharp-char

```scheme def
(def (parse-sharp-char (reader : BufferedReader)
                       (env    : ReaderEnv)
                       (anchor : Anchor)))
```

Decode a character literal, including named and hexadecimal spellings.

#### parse-sharp-comment

```scheme def
(def (parse-sharp-comment (reader : BufferedReader)
                          (env    : ReaderEnv)
                          (anchor : Anchor)))
```

Skip the datum following `#;` and resume reading.

#### parse-sharp-false-or-fhvector

```scheme def
(def (parse-sharp-false-or-fhvector (reader : BufferedReader)
                                    (env    : ReaderEnv)
                                    (anchor : Anchor)))
```

Disambiguate the false literal from a floating-point vector prefix.

#### parse-sharp-fhvector

```scheme def
(def (parse-sharp-fhvector (reader : BufferedReader)
                           (env    : ReaderEnv)
                           (anchor : Anchor)))
```

Read a homogeneous floating-point vector using the width in the prefix.

#### parse-sharp-hex

```scheme def
(def (parse-sharp-hex (reader : BufferedReader)
                      (env    : ReaderEnv)
                      (anchor : Anchor)))
```

Read the base-sixteen integer following `#x`.

#### parse-sharp-index

```scheme def
(def (parse-sharp-index (reader : BufferedReader)
                        (env    : ReaderEnv)
                        (anchor : Anchor)))
```

Read a decimal label and dispatch to its definition or reference.

#### parse-sharp-object

```scheme def
(def (parse-sharp-object (reader : BufferedReader)
                         (env    : ReaderEnv)
                         (anchor : Anchor)))
```

Read a class name and slot data to reconstruct an object.

#### parse-sharp-octal

```scheme def
(def (parse-sharp-octal (reader : BufferedReader)
                        (env    : ReaderEnv)
                        (anchor : Anchor)))
```

Read the base-eight integer following `#o`.

#### parse-sharp-reference

```scheme def
(def (parse-sharp-reference (index  : :fixnum)
                            (env    : ReaderEnv)
                            (anchor : Anchor)))
```

Resolve a numbered reference to a shared datum through the read context.

#### parse-sharp-shvector

```scheme def
(def (parse-sharp-shvector (reader : BufferedReader)
                           (env    : ReaderEnv)
                           (anchor : Anchor)))
```

Read a homogeneous signed integer vector of the indicated width.

#### parse-sharp-syntax

```scheme def
(def (parse-sharp-syntax (reader : BufferedReader)
                         (env    : ReaderEnv)
                         (anchor : Anchor)))
```

Read a syntax quotation form and its operand.

#### parse-sharp-table

```scheme def
(def (parse-sharp-table (reader : BufferedReader)
                        (env    : ReaderEnv)
                        (anchor : Anchor)))
```

Read entries of a hash table literal.

#### parse-sharp-true

```scheme def
(def (parse-sharp-true (reader : BufferedReader)
                       (env    : ReaderEnv)
                       (anchor : Anchor)))
```

Recognize the true literal.

#### parse-sharp-uhvector

```scheme def
(def (parse-sharp-uhvector (reader : BufferedReader)
                           (env    : ReaderEnv)
                           (anchor : Anchor)))
```

Read a homogeneous unsigned integer vector of the indicated width.

#### parse-sharp-values

```scheme def
(def (parse-sharp-values (reader : BufferedReader)
                         (env    : ReaderEnv)
                         (anchor : Anchor)))
```

Read a sequence representing multiple values.

#### parse-sharp-vector

```scheme def
(def (parse-sharp-vector (reader : BufferedReader)
                         (env    : ReaderEnv)
                         (anchor : Anchor)))
```

Read the elements of a vector literal through its closing delimiter.

#### parse-string

```scheme def
(def (parse-string (reader : BufferedReader)
                   (env : ReaderEnv)
                   (anchor : Anchor)))
```

Read through the closing double quote and decode escaped characters.

#### parse-symbolic

```scheme def
(def (parse-symbolic (sk : List) (env : ReaderEnv) (anchor : Anchor)))
```

Interpret the collected token according to the reader's rules for symbolic names
and numbers.

#### reader-environment

```scheme def
(def (reader-environment opt:             (opt : ReaderOpt := (ReaderOpt))
                         allow-class:     (allow-class? : :procedure := (lambda (x) #t))
                         allow-procedure: (allow-procedure? : :procedure := (lambda (x) #f))
                         intern-symbol:   (intern-symbol : :procedure := string->symbol)
                         intern-keyword:  (intern-keyword : :procedure := string->keyword)
                         dag:             (dag?            : :boolean := #f))
  => ReaderEnv)
```

Create the environment that holds reader options and tracks objects during
reconstruction.

#### sharp-bang->special

```scheme def
(def (sharp-bang->special (sk : List))
  => (:- :special))
```

Map a name following `#!` to its special object or raise a parse error for an
unknown name.

#### skip-line-comment

```scheme def
(def (skip-line-comment (reader : BufferedReader))
  => :void)
```

Consume the remainder of a line comment.
