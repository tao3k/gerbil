# List computations

Importing this module installs the monad operations for lists. Each
alternative can yield several results. Sequencing collects the results of
continuing from every alternative.

A first choice between two colors followed by a choice between three sizes
gives six results. A branch that produces the empty list contributes no
results to the remaining computation.

```scheme
(import :std/monad/list)
```

## Exports

This module installs methods when imported. It exports no bindings.

See also [Monads](../monad.md).
