# Lexer and parser generators

## Overview

Use `deflexer` and `defparser` to embed a grammar in a Gerbil module.
For a grammar in its own file, the [grammar language](../parser.md#a-grammar-as-a-module)
offers `%%lexer` and `%%parser` sections.

A calculator can recognize a run of digits as one number token and leave
precedence and grouping to the parser. That division keeps the same lexer
useful as the expression grammar grows.

```scheme
(import :std/text/parser/ebnf)
```

### Parsing an integer

```scheme
(import :std/text/parser/base)

(deflexer lex-int
  (" +" $)
  ("[0-9]+" (Int (string->number @@))))

(defparser read-int
  lexer: lex-int
  (Start (@cat (Int $1) $$) => $1)
  (Int %))

(unwrap-ast (token-e (read-int " 42"))) ; => 42
```

The lexer skips spaces and converts each run of digits into an `Int`
token. The parser requires one such token followed by the end of input.
The returned token carries source information. The last line extracts
its value using the operations from `:std/text/parser/base`.

## Exports

| Binding | Purpose |
| --- | --- |
| [Character streams](#character-streams) | Track positions while consuming characters. |
| [Token streams](#token-streams) | Inspect and consume lexer output. |
| [`deflexer`](#deflexer) | Associate regular expressions with token actions. |
| [`defparser`](#defparser) | Define productions and compute their values. |
| [Regular language operators](#regular-language-operators) | Build and recognize token patterns. |
| [`lex`, `lex-chars`](#lex-lex-chars) | Create a token stream directly. |

## Reference

### Types and templates

#### Character streams

```scheme def
(defstruct char-stream (port buf loc lines)
  constructor: :init!
  final: #t)
```

`make-char-stream` wraps a character input port. Use `char-stream-getc`,
`char-stream-peek` and `char-stream-ungetc` to read, look ahead and put
back a character. `char-stream-loc` tracks the location.
`char-stream-close` closes the underlying port.

#### Token streams

```scheme def
(defstruct token-stream (cs buf Ls Rs $$)
  final: #t)
```

A lexer returns a token stream. `token-stream-peek` inspects a token
without consuming it. `token-stream-get` consumes a token and returns
the EOF object at the end. `token-stream-next` represents the end as
a token instead. `$$?` accepts either representation.
`token-stream-close` closes the character stream.

### Macros

#### deflexer

```scheme def
(deflexer id rule ...)
```

`(deflexer name rule ...)` defines a procedure that accepts a string,
a character input port or a character stream. A rule pairs a pattern
with an action. The longest match wins, with ties resolved in declaration
order. In an action, `@@` is the matched text and `$` discards a match.

#### defparser

```scheme def
(defparser id lexer: lexer rule ...)
```

`(defparser name lexer: lexer rule ...)` uses the first production as
the starting rule. In the example, `(Int %)` declares a terminal,
`@cat` sequences two patterns, and `(Int $1)` names the matched value
for use after `=>`. See the [grammar reader](ebnf/lang-reader.md)
for a larger example written with these macros.

#### Regular language operators

`@char` and `@charset` describe single characters. Build larger languages
with `@alt`, `@cat`, `@rep*`, `@rep+` and `@maybe`.
`(recognizes? language chars)` tests a list of characters. See
[the regular language module](ebnf/rlang.md) for the constructors
and the derivative operations `deriv` and `delta`.

### Procedures

#### lex, lex-chars

```scheme def
(def (lex input Ls Rs))
(def (lex-chars input))
```

`(lex input patterns actions)` pairs regular languages with actions that
receive the matched text and its location. `(lex-chars input)` produces
one `Char` token per character.
