# Format stream operations

The reader and printer use these buffered operations to recognize
delimiters, escape characters and move UTF-8 data across the stream
boundary.

A delimiter can be the last character in the current buffer, and an escape can
straddle two buffers. These operations let the reader work with the logical
stream across refills.

```scheme
(import :std/format/ioutil)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`@char->int`](#char-int) | Convert a literal character to its code or use an integer code directly. |
| [`@maybe-char->int`](#maybe-char-int) | Convert an optional character to its code, preserving `#f`. |
| [`@maybe-symbol->string`](#maybe-symbol-string) | Extract the name of a symbol, preserving `#f` for an absent symbol. |
| [`@string->utf8`](#string-utf8) | Encode a string literal as a UTF-8 byte vector during expansion. |
| [`@symbol->string`](#symbol-string) | Extract the string name of a literal symbol during expansion. |
| [`defascii-writer`](#defascii-writer) | Define a buffered writer operation for one ASCII character. |
| [`defascii-writers`](#defascii-writers) | Generate a family of single-character ASCII writer operations. |
| [`do-write-integer`](#do-write-integer) | Emit the digits of an integer in the selected radix and accumulate the byte count. |
| [`BufferedWriter-write-ampersand`](#bufferedwriter-write-ampersand) | Write one ASCII ampersand. |
| [`BufferedWriter-write-backslash`](#bufferedwriter-write-backslash) | Write one ASCII backslash. |
| [`BufferedWriter-write-bang`](#bufferedwriter-write-bang) | Write one ASCII exclamation mark. |
| [`BufferedWriter-write-colon`](#bufferedwriter-write-colon) | Write one ASCII colon. |
| [`BufferedWriter-write-coma`](#bufferedwriter-write-coma) | Write one ASCII comma. |
| [`BufferedWriter-write-dot`](#bufferedwriter-write-dot) | Write one ASCII period. |
| [`BufferedWriter-write-equal`](#bufferedwriter-write-equal) | Write one ASCII equals sign. |
| [`BufferedWriter-write-fixnum-binary`](#bufferedwriter-write-fixnum-binary) | Write the integer in binary notation. |
| [`BufferedWriter-write-fixnum-decimal`](#bufferedwriter-write-fixnum-decimal) | Write the integer in decimal notation. |
| [`BufferedWriter-write-fixnum-HEX`](#bufferedwriter-write-fixnum-hex) | Write the integer in hexadecimal with uppercase letters notation. |
| [`BufferedWriter-write-fixnum-hex`](#bufferedwriter-write-fixnum-hex-binding) | Write the integer in hexadecimal with lowercase letters notation. |
| [`BufferedWriter-write-fixnum-octal`](#bufferedwriter-write-fixnum-octal) | Write the integer in octal notation. |
| [`BufferedWriter-write-interned-keyword`](#bufferedwriter-write-interned-keyword) | Write the keyword name as UTF-8 without quoting. |
| [`BufferedWriter-write-interned-keyword/quote`](#bufferedwriter-write-interned-keywordquote) | Write the keyword name, quoting it when required by the reader and appending a colon. |
| [`BufferedWriter-write-interned-symbol`](#bufferedwriter-write-interned-symbol) | Write the symbol name as UTF-8 without quoting. |
| [`BufferedWriter-write-interned-symbol/quote`](#bufferedwriter-write-interned-symbolquote) | Write the symbol name, quoting it when required by the reader. |
| [`BufferedWriter-write-interned-symbol/string`](#bufferedwriter-write-interned-symbolstring) | Write the symbol name with special characters escaped and no surrounding delimiters. |
| [`BufferedWriter-write-keyword/quote`](#bufferedwriter-write-keywordquote) | Write the keyword name, quoting it when required by the reader and appending a colon. |
| [`BufferedWriter-write-keyword/raw`](#bufferedwriter-write-keywordraw) | Write the keyword name as UTF-8 without quoting. |
| [`BufferedWriter-write-lbrace`](#bufferedwriter-write-lbrace) | Write one ASCII opening brace. |
| [`BufferedWriter-write-lbracket`](#bufferedwriter-write-lbracket) | Write one ASCII opening square bracket. |
| [`BufferedWriter-write-lparen`](#bufferedwriter-write-lparen) | Write one ASCII opening parenthesis. |
| [`BufferedWriter-write-minus`](#bufferedwriter-write-minus) | Write one ASCII minus sign. |
| [`BufferedWriter-write-newline`](#bufferedwriter-write-newline) | Write one ASCII newline. |
| [`BufferedWriter-write-pipe`](#bufferedwriter-write-pipe) | Write one ASCII vertical bar. |
| [`BufferedWriter-write-plus`](#bufferedwriter-write-plus) | Write one ASCII plus sign. |
| [`BufferedWriter-write-quote`](#bufferedwriter-write-quote) | Write one ASCII single quote. |
| [`BufferedWriter-write-raw-keyword`](#bufferedwriter-write-raw-keyword) | Write the keyword name as UTF-8 without quoting directly from the name string. |
| [`BufferedWriter-write-raw-keyword/quote`](#bufferedwriter-write-raw-keywordquote) | Write a keyword name with quoting as needed and a trailing colon. |
| [`BufferedWriter-write-raw-symbol`](#bufferedwriter-write-raw-symbol) | Write the symbol name as UTF-8 without quoting directly from the name string. |
| [`BufferedWriter-write-raw-symbol/quote`](#bufferedwriter-write-raw-symbolquote) | Write the symbol name, quoting it when required by the reader directly from the name string. |
| [`BufferedWriter-write-raw-symbol/string`](#bufferedwriter-write-raw-symbolstring) | Write an escaped symbol name without delimiters. |
| [`BufferedWriter-write-rbrace`](#bufferedwriter-write-rbrace) | Write one ASCII closing brace. |
| [`BufferedWriter-write-rbracket`](#bufferedwriter-write-rbracket) | Write one ASCII closing square bracket. |
| [`BufferedWriter-write-rparen`](#bufferedwriter-write-rparen) | Write one ASCII closing parenthesis. |
| [`BufferedWriter-write-sharp`](#bufferedwriter-write-sharp) | Write one ASCII number sign. |
| [`BufferedWriter-write-slash`](#bufferedwriter-write-slash) | Write one ASCII forward slash. |
| [`BufferedWriter-write-space`](#bufferedwriter-write-space) | Write one ASCII space. |
| [`BufferedWriter-write-spaces`](#bufferedwriter-write-spaces) | Pad the output with the requested number of spaces. |
| [`BufferedWriter-write-squote`](#bufferedwriter-write-squote) | Write one ASCII double quote. |
| [`BufferedWriter-write-string/escape`](#bufferedwriter-write-stringescape) | Ask `escape` to handle each ASCII code. |
| [`BufferedWriter-write-string/quote`](#bufferedwriter-write-stringquote) | Surround the string with double quotes and escape special characters inside it. |
| [`BufferedWriter-write-symbol/quote`](#bufferedwriter-write-symbolquote) | Write the symbol name, quoting it when required by the reader. |
| [`BufferedWriter-write-symbol/raw`](#bufferedwriter-write-symbolraw) | Write the symbol name as UTF-8 without quoting. |
| [`BufferedWriter-write-symbol/string`](#bufferedwriter-write-symbolstring) | Write the symbol name with special characters escaped and no surrounding delimiters. |
| [`BufferedWriter-write-zero`](#bufferedwriter-write-zero) | Write one ASCII digit zero. |
| [`BufferedWriter-write-zeros`](#bufferedwriter-write-zeros) | Pad the output with the requested number of zero digits. |
| [`contains-special-chars?`](#contains-special-chars) | Return the first match from `special-char?`, or `#f`. |
| [`string-ends-with?`](#string-ends-with) | Test whether the last character matches the supplied character. |

See also [Formatting](../format.md).

## Reference

### Macros

#### @char->int

```scheme def
(@char->int char)
(@char->int int)
```

Convert a literal character to its code or use an integer code directly.

#### @maybe-char->int

```scheme def
(@maybe-char->int #f)
(@maybe-char->int char)
```

Convert an optional character to its code, preserving `#f`.

#### @maybe-symbol->string

```scheme def
(@maybe-symbol->string #f)
(@maybe-symbol->string sym)
```

Extract the name of a symbol, preserving `#f` for an absent symbol.

#### @string->utf8

```scheme def
(@string->utf8 str)
```

Encode a string literal as a UTF-8 byte vector during expansion.

#### @symbol->string

```scheme def
(@symbol->string sym)
```

Extract the string name of a literal symbol during expansion.

#### defascii-writer

```scheme def
(defascii-writer (writef char))
```

Define a buffered writer operation for one ASCII character.

#### defascii-writers

```scheme def
(defascii-writers ascii-writer ...)
```

Generate a family of single-character ASCII writer operations.

#### do-write-integer

```scheme def
(do-write-integer writer int flags width precision prefix-char base upper-case?)
```

Emit the digits of an integer in the selected radix and accumulate the byte count.

### Procedures

#### BufferedWriter-write-ampersand

```scheme def
(def (BufferedWriter-write-ampersand (writer : BufferedWriter)) => :fixnum)
```

Write one ASCII ampersand and return the byte count.

#### BufferedWriter-write-backslash

```scheme def
(def (BufferedWriter-write-backslash (writer : BufferedWriter)) => :fixnum)
```

Write one ASCII backslash and return the byte count.

#### BufferedWriter-write-bang

```scheme def
(def (BufferedWriter-write-bang (writer : BufferedWriter)) => :fixnum)
```

Write one ASCII exclamation mark and return the byte count.

#### BufferedWriter-write-colon

```scheme def
(def (BufferedWriter-write-colon (writer : BufferedWriter)) => :fixnum)
```

Write one ASCII colon and return the byte count.

#### BufferedWriter-write-coma

```scheme def
(def (BufferedWriter-write-coma (writer : BufferedWriter)) => :fixnum)
```

Write one ASCII comma and return the byte count.

#### BufferedWriter-write-dot

```scheme def
(def (BufferedWriter-write-dot (writer : BufferedWriter)) => :fixnum)
```

Write one ASCII period and return the byte count.

#### BufferedWriter-write-equal

```scheme def
(def (BufferedWriter-write-equal (writer : BufferedWriter)) => :fixnum)
```

Write one ASCII equals sign and return the byte count.

#### BufferedWriter-write-fixnum-binary

```scheme def
(def (BufferedWriter-write-fixnum-binary (writer : BufferedWriter) (int : :fixnum)) => :fixnum)
```

Write the integer in binary notation.

#### BufferedWriter-write-fixnum-decimal

```scheme def
(def (BufferedWriter-write-fixnum-decimal (writer : BufferedWriter) (int : :fixnum)) => :fixnum)
```

Write the integer in decimal notation.

#### BufferedWriter-write-fixnum-HEX

```scheme def
(def (BufferedWriter-write-fixnum-HEX (writer : BufferedWriter) (int : :fixnum)) => :fixnum)
```

Write the integer in hexadecimal with uppercase letters notation.

#### BufferedWriter-write-fixnum-hex {#bufferedwriter-write-fixnum-hex-binding}

```scheme def
(def (BufferedWriter-write-fixnum-hex (writer : BufferedWriter) (int : :fixnum)) => :fixnum)
```

Write the integer in hexadecimal with lowercase letters notation.

#### BufferedWriter-write-fixnum-octal

```scheme def
(def (BufferedWriter-write-fixnum-octal (writer : BufferedWriter) (int : :fixnum)) => :fixnum)
```

Write the integer in octal notation.

#### BufferedWriter-write-interned-keyword

```scheme def
(def (BufferedWriter-write-interned-keyword (writer : BufferedWriter) (key : :keyword)) => :fixnum)
```

Write the keyword name as UTF-8 without quoting. Reuse the cached spelling for
this interned name.

#### BufferedWriter-write-interned-keyword/quote

```scheme def
(def (BufferedWriter-write-interned-keyword/quote (writer : BufferedWriter) (key : :keyword)) => :fixnum)
```

Write the keyword name, quoting it when required by the reader and appending a
colon. Reuse the cached spelling for this interned name.

#### BufferedWriter-write-interned-symbol

```scheme def
(def (BufferedWriter-write-interned-symbol (writer : BufferedWriter) (sym : :symbol)) => :fixnum)
```

Write the symbol name as UTF-8 without quoting. Reuse the cached spelling for this
interned name.

#### BufferedWriter-write-interned-symbol/quote

```scheme def
(def (BufferedWriter-write-interned-symbol/quote (writer : BufferedWriter) (sym : :symbol)) => :fixnum)
```

Write the symbol name, quoting it when required by the reader. Reuse the cached
spelling for this interned name.

#### BufferedWriter-write-interned-symbol/string

```scheme def
(def (BufferedWriter-write-interned-symbol/string (writer : BufferedWriter) (sym : :symbol)) => :fixnum)
```

Write the symbol name with special characters escaped and no surrounding
delimiters. Reuse the cached spelling for this interned name.

#### BufferedWriter-write-keyword/quote

```scheme def
(def (BufferedWriter-write-keyword/quote (writer : BufferedWriter) (key : :keyword)) => :fixnum)
```

Write the keyword name, quoting it when required by the reader and appending a
colon. Interned names use the representation cache.

#### BufferedWriter-write-keyword/raw

```scheme def
(def (BufferedWriter-write-keyword/raw (writer : BufferedWriter) (key : :keyword)) => :fixnum)
```

Write the keyword name as UTF-8 without quoting. Interned names use the
representation cache.

#### BufferedWriter-write-lbrace

```scheme def
(def (BufferedWriter-write-lbrace (writer : BufferedWriter)) => :fixnum)
```

Write one ASCII opening brace and return the byte count.

#### BufferedWriter-write-lbracket

```scheme def
(def (BufferedWriter-write-lbracket (writer : BufferedWriter)) => :fixnum)
```

Write one ASCII opening square bracket and return the byte count.

#### BufferedWriter-write-lparen

```scheme def
(def (BufferedWriter-write-lparen (writer : BufferedWriter)) => :fixnum)
```

Write one ASCII opening parenthesis and return the byte count.

#### BufferedWriter-write-minus

```scheme def
(def (BufferedWriter-write-minus (writer : BufferedWriter)) => :fixnum)
```

Write one ASCII minus sign and return the byte count.

#### BufferedWriter-write-newline

```scheme def
(def (BufferedWriter-write-newline (writer : BufferedWriter)) => :fixnum)
```

Write one ASCII newline and return the byte count.

#### BufferedWriter-write-pipe

```scheme def
(def (BufferedWriter-write-pipe (writer : BufferedWriter)) => :fixnum)
```

Write one ASCII vertical bar and return the byte count.

#### BufferedWriter-write-plus

```scheme def
(def (BufferedWriter-write-plus (writer : BufferedWriter)) => :fixnum)
```

Write one ASCII plus sign and return the byte count.

#### BufferedWriter-write-quote

```scheme def
(def (BufferedWriter-write-quote (writer : BufferedWriter)) => :fixnum)
```

Write one ASCII single quote and return the byte count.

#### BufferedWriter-write-raw-keyword

```scheme def
(def (BufferedWriter-write-raw-keyword (writer : BufferedWriter) (key : :keyword)) => :fixnum)
```

Write the keyword name as UTF-8 without quoting directly from the name string.

#### BufferedWriter-write-raw-keyword/quote

```scheme def
(def (BufferedWriter-write-raw-keyword/quote (writer : BufferedWriter) (key : :keyword)) => :fixnum)
```

Write the keyword name, quoting it when required by the reader and appending a
colon directly from the name string.

#### BufferedWriter-write-raw-symbol

```scheme def
(def (BufferedWriter-write-raw-symbol (writer : BufferedWriter) (sym : :symbol)) => :fixnum)
```

Write the symbol name as UTF-8 without quoting directly from the name string.

#### BufferedWriter-write-raw-symbol/quote

```scheme def
(def (BufferedWriter-write-raw-symbol/quote (writer : BufferedWriter) (sym : :symbol)) => :fixnum)
```

Write the symbol name, quoting it when required by the reader directly from the
name string.

#### BufferedWriter-write-raw-symbol/string

```scheme def
(def (BufferedWriter-write-raw-symbol/string (writer : BufferedWriter) (sym : :symbol)) => :fixnum)
```

Write the symbol name with special characters escaped and no surrounding
delimiters directly from the name string.

#### BufferedWriter-write-rbrace

```scheme def
(def (BufferedWriter-write-rbrace (writer : BufferedWriter)) => :fixnum)
```

Write one ASCII closing brace and return the byte count.

#### BufferedWriter-write-rbracket

```scheme def
(def (BufferedWriter-write-rbracket (writer : BufferedWriter)) => :fixnum)
```

Write one ASCII closing square bracket and return the byte count.

#### BufferedWriter-write-rparen

```scheme def
(def (BufferedWriter-write-rparen (writer : BufferedWriter)) => :fixnum)
```

Write one ASCII closing parenthesis and return the byte count.

#### BufferedWriter-write-sharp

```scheme def
(def (BufferedWriter-write-sharp (writer : BufferedWriter)) => :fixnum)
```

Write one ASCII number sign and return the byte count.

#### BufferedWriter-write-slash

```scheme def
(def (BufferedWriter-write-slash (writer : BufferedWriter)) => :fixnum)
```

Write one ASCII forward slash and return the byte count.

#### BufferedWriter-write-space

```scheme def
(def (BufferedWriter-write-space (writer : BufferedWriter)) => :fixnum)
```

Write one ASCII space and return the byte count.

#### BufferedWriter-write-spaces

```scheme def
(def (BufferedWriter-write-spaces (writer : BufferedWriter) (count : :fixnum)) => :fixnum)
```

Pad the output with the requested number of spaces.

#### BufferedWriter-write-squote

```scheme def
(def (BufferedWriter-write-squote (writer : BufferedWriter)) => :fixnum)
```

Write one ASCII double quote and return the byte count.

#### BufferedWriter-write-string/escape

```scheme def
(def (BufferedWriter-write-string/escape (writer : BufferedWriter) (str : :string) (escape : :procedure)) => :fixnum)
```

Ask `escape` to handle each ASCII code. A false result writes the character
directly. Otherwise the procedure writes the escape and returns its byte count.
Non-ASCII characters are encoded as UTF-8.

#### BufferedWriter-write-string/quote

```scheme def
(def (BufferedWriter-write-string/quote (writer : BufferedWriter) (str : :string)) => :fixnum)
```

Surround the string with double quotes and escape special characters inside it.

#### BufferedWriter-write-symbol/quote

```scheme def
(def (BufferedWriter-write-symbol/quote (writer : BufferedWriter) (sym : :symbol)) => :fixnum)
```

Write the symbol name, quoting it when required by the reader. Interned names use
the representation cache.

#### BufferedWriter-write-symbol/raw

```scheme def
(def (BufferedWriter-write-symbol/raw (writer : BufferedWriter) (sym : :symbol)) => :fixnum)
```

Write the symbol name as UTF-8 without quoting. Interned names use the
representation cache.

#### BufferedWriter-write-symbol/string

```scheme def
(def (BufferedWriter-write-symbol/string (writer : BufferedWriter) (sym : :symbol)) => :fixnum)
```

Write the symbol name with special characters escaped and no surrounding
delimiters. Interned names use the representation cache.

#### BufferedWriter-write-zero

```scheme def
(def (BufferedWriter-write-zero (writer : BufferedWriter)) => :fixnum)
```

Write one ASCII digit zero and return the byte count.

#### BufferedWriter-write-zeros

```scheme def
(def (BufferedWriter-write-zeros (writer : BufferedWriter) (count : :fixnum)) => :fixnum)
```

Pad the output with the requested number of zero digits.

#### contains-special-chars?

```scheme def
(def (contains-special-chars? (str : :string) (special-char? : :procedure)))
```

Test characters from left to right and return the first true result from
`special-char?`, or `#f` if none match.

#### string-ends-with?

```scheme def
(def (string-ends-with? (str : :string) (char : :char)))
```

Test whether the last character matches the supplied character. An empty string
has no match.
