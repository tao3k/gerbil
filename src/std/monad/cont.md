# Continuations

The continuation transformer represents a computation by the way it passes a
result to the next step. The continuation monad specializes this
representation for direct use.

A search can use the current continuation to return a match from deep inside a
traversal. The code at the point of discovery can decide whether to resume the
rest of the search.

```scheme
(import :std/monad/cont)
```

## Exports

| Binding | Description |
| --- | --- |
| [`contT`](#contt) | Combine effects. |
| [`cont`](#cont) | Select an effect. |

See also [Monads](../monad.md).

## Reference

### Types and templates

#### contT

```scheme def
(defstruct (contT transformer) ())
```

See [`contT`](../monad.md#the-transformers) in the Monads reference.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| [`contT`](#contt) | [`Monad`](interface.md#monad), [`MonadCont`](interface.md#monadcont) |
| `self` | [`MonadReader`](interface.md#monadreader), [`Runnable`](interface.md#runnable), [`Transformer`](interface.md#transformer) |

### Constants

#### cont

See [`cont`](../monad.md#cont) in the Monads reference.
