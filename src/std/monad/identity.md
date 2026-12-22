# The identity monad

Identity returns the value of a computation directly. It also provides an
inner monad for transformers that require no additional effects.

Run a computation with the identity monad to see what the sequencing itself
contributes. A bind simply passes its value to the next step, making this a
small example for studying `du`.

```scheme
(import :std/monad/identity)
```

## Exports

| Binding | Description |
| --- | --- |
| [`monad`](#monad) | Define a monad. |
| [`Identity`](#identity) | Compute an ordinary value. |

See also [Monads](../monad.md).

## Reference

### Types and templates

#### monad

```scheme def
(defstruct monad ())
```

See [`monad`](../monad.md#the-monad-struct) in the Monads reference.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `self` | [`Monad`](interface.md#monad) |

### Constants

#### Identity

See [`Identity`](../monad.md#identity) in the Monads reference.
