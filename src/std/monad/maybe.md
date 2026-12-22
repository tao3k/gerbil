# Optional computations

A successful computation holds a `Some` value. Absence stops the sequence.
Wrapping `#f` in `Some` keeps it distinct from absence.

Consider looking up a user, then an address, then a postal code. Each lookup
can report absence, and the next lookup only runs when the preceding one has
supplied a value.

```scheme
(import :std/monad/maybe)
```

## Exports

| Binding | Description |
| --- | --- |
| [`maybeT`](#maybet) | Combine effects. |
| [`MaybeMonad`](#maybemonad) | Represent an optional result. |

See also [Monads](../monad.md).

## Reference

### Types and templates

#### maybeT

```scheme def
(defstruct (maybeT direct-transformer) ())
```

See [`maybeT`](../monad.md#the-transformers) in the Monads reference.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `self` | [`Fail`](interface.md#fail), [`Monad`](interface.md#monad), [`MonadWriter`](interface.md#monadwriter), [`Or`](interface.md#or), [`Plus`](interface.md#plus), [`Transformer`](interface.md#transformer), [`Zero`](interface.md#zero) |

### Constants

#### MaybeMonad

See [`MaybeMonad`](../monad.md#maybemonad) in the Monads reference.
