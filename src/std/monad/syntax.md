# Sequencing monadic operations

The `du` form expresses a sequence of binds. The `<-` form names an
intermediate result for subsequent steps.

Read a `du` block from top to bottom. A binding gives a name to the result of
a step. The monad determines whether the following forms run once, several
times or at all.

```scheme
(import :std/monad/syntax)
```

## Exports

| Binding | Description |
| --- | --- |
| [`<-`](#-) | Bind an action result. |
| [`du`](#du) | Sequence actions. |

See also [Monads](../monad.md).

## Reference

### Macros

#### <-

See [`<-`](../monad.md#-) in the Monads reference.

#### du

See [`du`](../monad.md#du) in the Monads reference.
