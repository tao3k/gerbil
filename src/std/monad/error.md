# Error propagation

The error transformer propagates failure through a sequence of computations.
Bind a handler where the computation can recover.

In a sequence that loads a file and parses its contents, a failed load skips
the parser. The error value can still tell the caller which file failed and
why.

```scheme
(import :std/monad/error)
```

## Exports

| Binding | Description |
| --- | --- |
| [`errorT`](#errort) | Combine effects. |

See also [Monads](../monad.md).

## Reference

### Types and templates

#### errorT

```scheme def
(defstruct (errorT direct-transformer) ())
```

See [`errorT`](../monad.md#errort) in the Monads reference.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| [`errorT`](#errort) | [`Transformer`](interface.md#transformer) |
| `self` | [`ErrorHandler`](interface.md#errorhandler), [`Monad`](interface.md#monad), [`MonadWriter`](interface.md#monadwriter) |
