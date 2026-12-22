# Stateful computations

The state transformer passes the updated state from one step to the next.
Running the computation supplies an initial state.

A tree traversal can number nodes by carrying the next available index as
state. Each visit produces a labeled node and leaves the next index for its
successor.

```scheme
(import :std/monad/state)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`state-monad`](#state-monad) | Pair each result with the state passed to the next computation. |
| [`stateT`](#statet) | Combine effects. |
| [`state`](#state) | Select an effect. |

See also [Monads](../monad.md).

## Reference

### Types and templates

#### state-monad

```scheme def
(defstruct (state-monad monad) ())
```

Implements computations that take a state and return a pair containing the result
and the next state.

#### stateT

```scheme def
(defstruct (stateT applied-transformer) ())
```

See [`stateT`](../monad.md#the-transformers) in the Monads reference.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `self` | [`Monad`](interface.md#monad), [`MonadState`](interface.md#monadstate), [`MonadWriter`](interface.md#monadwriter), [`Runnable`](interface.md#runnable), [`State`](interface.md#state), [`Transformer`](interface.md#transformer) |
| [`state-monad`](#state-monad) | [`Monad`](interface.md#monad), [`State`](interface.md#state) |
| [`stateT`](#statet) | [`Runnable`](interface.md#runnable) |

### Constants

#### state

See [`state`](../monad.md#the-monads) in the Monads reference.
