# Iteration API

The public `:std/iter` import combines the iteration protocol, built-in
iterators and loop syntax from this module.

Import [:std/iter](../iter.md) to use `for` with existing collections. When
adding a collection of your own, start with the iterator interfaces to decide
what state a traversal needs and what happens if a loop stops early.

```scheme
(import :std/iter/api)
```

## Exports

| Module | Re-exported bindings |
| --- | --- |
| [`:std/iter/interface`](interface.md) | [`Iterable`](interface.md#iterable), [`Iterator`](interface.md#iterator) |
| [`:std/iter/iterators`](iterators.md) | [`in-coroutine`](iterators.md#in-coroutine), [`in-hash`](iterators.md#in-hash), [`in-hash-keys`](iterators.md#in-hash-keys), [`in-hash-values`](iterators.md#in-hash-values), [`in-integers`](iterators.md#in-integers), [`in-list`](iterators.md#in-list), [`in-number-series`](iterators.md#in-number-series), [`in-range`](iterators.md#in-range), [`in-range-inclusive`](iterators.md#in-range-inclusive) |
| [`:std/iter/iterators`](iterators.md) | [`in-vector`](iterators.md#in-vector), [`iter`](iterators.md#iter) |
| [`:std/iter/macros`](macros.md) | [`for`](macros.md#for), [`for*`](macros.md#for-binding), [`for/collect`](macros.md#forcollect), [`for/fold`](macros.md#forfold) |

See also [Iteration](../iter.md).
