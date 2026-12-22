# The parser transformer

The transformer combines parser state with an inner monad. It records
progress and expected input so that alternatives can report the relevant
failure.

A grammar may need to keep track of declarations it has already seen. The
inner monad determines which additional operations are available while the
parser advances through its input.

```scheme
(import :std/text/parsec/transformer)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`failed`](#failed) | Record a parse failure, input consumption and explicit failure status. |
| [`ParsecError`](#parsecerror) | Inspect a parse failure. |
| [`parsecT`](#parsect) | Select an inner monad. |
| [`parstate`](#parstate) | Pairs the current input position with user state. |
| [`reply`](#reply) | Carry a parsed value, remaining state and diagnostic hints. |
| [`error-at`](#error-at) | Build a parse error at the given location with the supplied message, irritants and expectations. |
| [`expected-note`](#expected-note) | Record the expected items at the current parser position. |
| [`note->error`](#note-error) | Convert a diagnostic note to the parse error reported to the caller. |
| [`parser-fold`](#parser-fold) | Repeat `p`, passing each value and the accumulator to `f`. |
| [`parser-sep-end`](#parser-sep-end) | Collect zero or more results separated by `sep`, allowing a final separator. |
| [`parser-until`](#parser-until) | Try `end` before each item and collect the values of `p` until it succeeds. |

See also [Parser Combinators](../parsec.md).

## Reference

### Types and templates

#### failed

```scheme def
(defstruct failed ((reason : note)
                   consumed?
                   thrown?)
  final: #t)
```

Carries the reason for failure, whether input was consumed and whether the failure
was explicitly thrown. These flags determine whether an alternative can run.

#### ParsecError

```scheme def
(deferror-class (ParsecError ParseError) (location expected))
```

See [`ParsecError`](../parsec.md#parsecerror) in the Parser Combinators reference.

#### parsecT

```scheme def
(defstruct (parsecT transformer) ((monad : Monad))
  constructor: :init!)
```

See [`parsecT`](../parsec.md#parsect) in the Parser Combinators reference.

#### parstate

```scheme def
(defstruct parstate (input
                     user)
  final: #t)
```

Pairs the current input position with user state. Restoring an earlier state
restores both.

#### reply

```scheme def
(defstruct reply (value
                  (state : parstate)
                  consumed?
                  hint)
  final: #t)
```

Carries a successful value, the remaining parser state and any diagnostic hint
retained for subsequent failures.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `self` | [`ErrorHandler`](../../monad/interface.md#errorhandler), [`Fail`](../../monad/interface.md#fail), [`Monad`](../../monad/interface.md#monad), [`MonadState`](../../monad/interface.md#monadstate), [`Or`](../../monad/interface.md#or), [`Parsec`](interface.md#parsec), [`Plus`](../../monad/interface.md#plus), [`Runnable`](../../monad/interface.md#runnable), [`State`](../../monad/interface.md#state), [`Transformer`](../../monad/interface.md#transformer), [`Zero`](../../monad/interface.md#zero) |

### Procedures

#### error-at

```scheme def
(def (error-at (loc : location) (message : :string) (irritants []) (expected [])))
```

Build a parse error at the given location with the supplied message, irritants and
expectations.

#### expected-note

```scheme def
(def (expected-note (s : parstate) . expected)
  => note)
```

Record the expected items at the current parser position.

#### note->error

```scheme def
(def (note->error (n : note)))
```

Convert a diagnostic note to the parse error reported to the caller.

#### parser-fold

```scheme def
(def (parser-fold (self   : parsecT)
                  (p      : :procedure)
                  (f      : :procedure)
                  init
                  (finish : :procedure)))
```

Repeat `p`, passing each value and the accumulator to `f`. Apply `finish` to the
last accumulator without building an intermediate list.

#### parser-sep-end

```scheme def
(def (parser-sep-end (self : parsecT)
                     (p    : :procedure)
                     (sep  : :procedure)))
```

Collect zero or more results separated by `sep`, allowing a final separator.

#### parser-until

```scheme def
(def (parser-until (self : parsecT)
                   (p    : :procedure)
                   (end  : :procedure)))
```

Try `end` before each item and collect the values of `p` until it succeeds. The
terminator contributes no list element.
