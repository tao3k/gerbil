# Character streams

A character stream keeps track of the port, the current source location and
the characters returned by lookahead. Closing it closes its input port.

A lexer may read ahead to distinguish two tokens with a common prefix. The
stream keeps the position associated with the input so the lexer can still
report where a token began.

```scheme
(import :std/text/parser/ebnf/stream)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`char-stream-close`](#char-stream-close) | Close the input port underlying the character stream. |
| [`char-stream-getc`](#char-stream-getc) | Consume the next character, taking pushed-back input first. |
| [`char-stream-peek`](#char-stream-peek) | Look ahead one character without advancing the stream. |
| [`char-stream-ungetc`](#char-stream-ungetc) | Put a character back so it is returned by the next read. |
| [`port-location`](#port-location) | Capture the current port position as a parser location. |

See also [Lexer and parser generators](../ebnf.md).

## Reference

### Procedures

#### char-stream-close

```scheme def
(def (char-stream-close cs))
```

Close the input port underlying the character stream.

#### char-stream-getc

```scheme def
(def (char-stream-getc cs))
```

Consume the next character, taking pushed-back input first.

#### char-stream-peek

```scheme def
(def (char-stream-peek cs))
```

Look ahead one character without advancing the stream.

#### char-stream-ungetc

```scheme def
(def (char-stream-ungetc cs char))
```

Put a character back so it is returned by the next read.

#### port-location

```scheme def
(def (port-location port))
```

Capture the current port position as a parser location.
