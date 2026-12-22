# Parser input streams

A stream supplies a cursor, the next item and its location. The cursor lets
the parser retain earlier input positions for alternatives.

The same parsing strategy can work on characters or on tokens from a lexer.
The stream supplies the position to report when an expected item fails to
match.

```scheme
(import :std/text/parsec/stream)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`Stream`](#stream) | Supply a token stream. |
| [`input-advance`](#input-advance) | Return the input state after one item, preserving the original state for backtracking. |
| [`input-location`](#input-location) | Return the current source location for diagnostics. |
| [`input-peek`](#input-peek) | Inspect the next input item without advancing the parser. |
| [`input-xoff`](#input-xoff) | Return the absolute offset used to compare progress between parser states. |
| [`open-stream`](#open-stream) | Prepare parser input. |

See also [Parser Combinators](../parsec.md).

## Reference

### Types and templates

#### Stream

```scheme def
(interface Stream
  (peek) => :t
  (advance) => Stream
  (xoff) => :fixnum
  (location) => location)
```

See [`Stream`](../parsec.md#stream) in the Parser Combinators reference.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `self` | [`Stream`](#stream) |

### Procedures

#### input-advance

```scheme def
(input-advance input)
```

Return the input state after one item, preserving the original state for
backtracking.

#### input-location

```scheme def
(input-location input)
```

Return the current source location for diagnostics.

#### input-peek

```scheme def
(input-peek input)
```

Inspect the next input item without advancing the parser.

#### input-xoff

```scheme def
(input-xoff input)
```

Return the absolute offset used to compare progress between parser states.

#### open-stream

```scheme def
(def (open-stream input))
```

See [`open-stream`](../parsec.md#open-stream) in the Parser Combinators reference.
