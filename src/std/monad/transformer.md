# Stacking monads

A transformer layers one effect over an inner monad. The order of the layers
determines how effects interact, particularly when a computation aborts.

The order of the layers matters. For example, when combining failure and
state, decide whether the caller should still see the updated state after a
failure.

```scheme
(import :std/monad/transformer)
```

## Exports

| Binding | Description |
| --- | --- |
| [`applied-transformer`](#applied-transformer) | Define a transformer. |
| [`direct-transformer`](#direct-transformer) | Define a transformer. |
| [`transformer`](#transformer) | Define a transformer. |

See also [Monads](../monad.md).

## Reference

### Types and templates

#### applied-transformer

```scheme def
(defstruct (applied-transformer transformer) ())
```

See [`applied-transformer`](../monad.md#transformer-direct-transformer-applied-transformer) in the Monads reference.

#### direct-transformer

```scheme def
(defstruct (direct-transformer transformer) ())
```

For a transformer whose values are values of the inner monad.

See [`direct-transformer`](../monad.md#transformer-direct-transformer-applied-transformer) in the Monads reference.

#### transformer

```scheme def
(defstruct (transformer monad) (inner))
```

See [`transformer`](../monad.md#transformer-direct-transformer-applied-transformer) in the Monads reference.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `self` | [`ErrorHandler`](interface.md#errorhandler), [`Fail`](interface.md#fail), [`MonadReader`](interface.md#monadreader), [`MonadState`](interface.md#monadstate), [`MonadWriter`](interface.md#monadwriter), [`Or`](interface.md#or), [`Plus`](interface.md#plus), [`Runnable`](interface.md#runnable), [`State`](interface.md#state), [`Zero`](interface.md#zero) |
