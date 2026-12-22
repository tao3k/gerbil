# Defining parsers

A parser combines terminal tokens and named productions. A successful
production constructs a value and the parser associates it with the input
location.

Give each production the result the next one needs. A production for
parentheses can return the enclosed expression directly, while a binary
operation can construct a node with two children.

```scheme
(import :std/text/parser/ebnf/defparser)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`$-`](#-) | The parser’s placeholder token. |
| [`!`](#cut) | Commit to the current alternative during parser descent. |
| [`%`](#terminal) | Match a lexeme token in a grammar. |
| [`@eq`](#eq) | Compare the value carried by a token. |
| [`defparser`](#defparser) | Define productions and compute their values. |
| [`parser-fail`](#parser-fail) | Restore consumed tokens and report a parse error, distinguishing premature end of input. |
| [`parser-input-stream`](#parser-input-stream) | Adapt the input to a token stream using the supplied lexer when necessary. |
| [`parser-parse`](#parser-parse) | Run a grammar's entry parser and raise on failure. |
| [`parser-rewind`](#parser-rewind) | Restore the input consumed since a saved position. |

See also [Lexer and parser generators](../ebnf.md).

## Reference

### Constants

#### $-

```scheme def
(def $- (make-token '$ #f #f))
```

The parser’s placeholder token.

### Macros

#### ! {#cut}

```scheme def
!
```

Commit to the current alternative during parser descent.

#### % {#terminal}

```scheme def
(% token)
```

Match a lexeme token in a grammar.

#### @eq

```scheme def
(@eq value)
```

Compare the value carried by a token.

#### defparser

See [`defparser`](../ebnf.md#defparser) in the Lexer and parser generators reference.

### Procedures

#### parser-fail

```scheme def
(def (parser-fail where ts toks))
```

Restore consumed tokens and report a parse error, distinguishing premature end of
input.

#### parser-input-stream

```scheme def
(def (parser-input-stream input lexer))
```

Adapt the input to a token stream using the supplied lexer when necessary.

#### parser-parse

```scheme def
(def (parser-parse where ts parse-e wrap-e))
```

Run the grammar's entry parser with the selected result wrapper and turn an
unsuccessful parse into an exception.

#### parser-rewind

```scheme def
(def (parser-rewind ts xtoks toks))
```

Push back just the tokens consumed since the saved position so an alternative can
try the same input.
