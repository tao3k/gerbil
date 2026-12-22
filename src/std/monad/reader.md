# Reading an environment

The reader transformer supplies a shared environment to a computation. A
local change affects the nested computation and leaves the outer environment
intact.

A name resolver can consult a symbol table at any depth in the traversal.
Entering a new scope can extend the environment for just the subtree that sees
the new names.

```scheme
(import :std/monad/reader)
```

## Exports

| Binding | Description |
| --- | --- |
| [`readerT`](#readert) | Combine effects. |
| [`reader`](#reader) | Select an effect. |

See also [Monads](../monad.md).

## Reference

### Types and templates

#### readerT

```scheme def
(defstruct (readerT applied-transformer) ())
```

See [`readerT`](../monad.md#the-transformers) in the Monads reference.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| [`readerT`](#readert) | [`Runnable`](interface.md#runnable), [`Transformer`](interface.md#transformer) |
| `self` | [`Monad`](interface.md#monad), [`MonadReader`](interface.md#monadreader), [`MonadWriter`](interface.md#monadwriter) |

### Constants

#### reader

See [`reader`](../monad.md#reader) in the Monads reference.
