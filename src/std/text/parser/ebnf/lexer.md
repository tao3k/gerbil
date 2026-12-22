# Token streams

A lexer reads characters and exposes tokens through a stream. The stream
supports lookahead, pushback and source location tracking.

To debug a grammar, look at the tokens for a small input before changing the
productions. A missing separator or two identifiers merged into one token
usually points to a lexer rule.

```scheme
(import :std/text/parser/ebnf/lexer)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`$`](#ignored-token) | Sentinel for input that the lexer ignores. |
| [`$$`](#end-token) | Construct the parser's end-of-input token at the supplied location. |
| [`$$?`](#end-token-p) | Recognize either an end-of-input token or the ordinary end-of-file object. |
| [`$?`](#ignored-token-p) | Test for the ignored token marker, used to discard whitespace or comments. |
| [`lex`](#lex) | Match input against lexer rules and emit the resulting tokens. |
| [`lex-chars`](#lex-chars) | Create a stream that returns one `Char` token per input character. |
| [`token-stream-close`](#token-stream-close) | Close the character stream and its input port. |
| [`token-stream-get`](#token-stream-get) | Consume a buffered token or scan a new one, returning the end-of-file object at exhaustion. |
| [`token-stream-loc`](#token-stream-loc) | Report the position of the next buffered token or the underlying character stream. |
| [`token-stream-next`](#token-stream-next) | Consume the next token, converting end of file to a reusable `$$` token with a source location. |
| [`token-stream-peek`](#token-stream-peek) | Inspect the next token while leaving it available for the following read. |
| [`token-stream-unget`](#token-stream-unget) | Push a token onto the front of the stream so it will be read again. |

See also [Lexer and parser generators](../ebnf.md).

## Reference

### Constants

#### $ {#ignored-token}

```scheme def
(def $ (make-token '$ #!void #f))
```

Sentinel for input that the lexer ignores.

### Procedures

#### $$ {#end-token}

```scheme def
(def ($$ loc))
```

Construct the parser's end-of-input token at the supplied location.

#### $$? {#end-token-p}

```scheme def
(def ($$? obj))
```

Recognize either an end-of-input token or the ordinary end-of-file object.

#### $? {#ignored-token-p}

```scheme def
(def ($? obj))
```

Test for the ignored token marker, used to discard whitespace or comments.

#### lex

```scheme def
(def (lex input Ls Rs))
```

Build a token stream from character input, matching each lexeme with its grammar
and applying its reduction.

#### lex-chars

```scheme def
(def (lex-chars input))
```

Create a stream that returns one `Char` token per input character.

#### token-stream-close

```scheme def
(def (token-stream-close ts))
```

Close the character stream and its input port.

#### token-stream-get

```scheme def
(def (token-stream-get ts))
```

Consume a buffered token or scan a new one, returning the end-of-file object at
exhaustion.

#### token-stream-loc

```scheme def
(def (token-stream-loc ts))
```

Report the position of the next buffered token or the underlying character stream.

#### token-stream-next

```scheme def
(def (token-stream-next ts))
```

Consume the next token, converting end of file to a reusable `$$` token with a
source location.

#### token-stream-peek

```scheme def
(def (token-stream-peek ts))
```

Inspect the next token while leaving it available for the following read.

#### token-stream-unget

```scheme def
(def (token-stream-unget ts tok))
```

Push a token onto the front of the stream so it will be read again.
