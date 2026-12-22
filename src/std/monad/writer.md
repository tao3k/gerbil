# Accumulating output

The writer transformer combines output from successive steps while carrying
the value of the computation separately.

A traversal can produce a rewritten tree and collect warnings along the way.
Each visit contributes its own warnings, and the caller receives the combined
output alongside the final tree.

```scheme
(import :std/monad/writer)
```

## Exports

| Binding | Description |
| --- | --- |
| [`writerT`](#writert) | Combine effects. |
| [`writer`](#writer) | Select an effect. |

See also [Monads](../monad.md).

## Reference

### Types and templates

#### writerT

```scheme def
(defstruct (writerT direct-transformer) (empty append)
  constructor: :init!)
```

See [`writerT`](../monad.md#the-transformers) in the Monads reference.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `self` | [`Monad`](interface.md#monad), [`MonadWriter`](interface.md#monadwriter), [`Transformer`](interface.md#transformer) |

### Constants

#### writer

See [`writer`](../monad.md#writer) in the Monads reference.
