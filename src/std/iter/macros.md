# Iteration forms

The `for` family binds elements as a traversal advances. Use a collecting
form to build a list or a fold to carry an accumulator.

To pair names with corresponding values, put both sequences in the same `for`.
To try every combination of name and value, switch to `for*`. The latter
starts the inner traversal again for each outer element.

```scheme
(import :std/iter/macros)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`for`](#for) | Traverse one or more sequences. |
| [`for*`](#for-binding) | Nest traversals. |
| [`for/collect`](#forcollect) | Collect results in a list. |
| [`for/fold`](#forfold) | Carry an accumulator. |
| [`for1`](#for1) | Expand a loop over one iterator. |
| [`for1-dispatch`](#for1-dispatch) | Select the loop expansion for a recognized sequence form or use the general iterator protocol. |
| [`for1-generic`](#for1-generic) | Expand a loop over an arbitrary iterator, advancing it once per iteration. |
| [`for1-in-integers`](#for1-in-integers) | Generate the loop that visits consecutive integers. |
| [`for1-in-numbers`](#for1-in-numbers) | Generate a numeric series loop with the given successor and stopping condition. |
| [`for1-in-range`](#for1-in-range) | Generate a numeric loop that stops before the range endpoint. |
| [`for1-in-range-generic`](#for1-in-range-generic) | Generate a range loop for the selected direction and endpoint policy. |
| [`for1-in-range-inclusive`](#for1-in-range-inclusive) | Generate a numeric loop that visits the endpoint when reached exactly. |
| [`forN`](#forn) | Expand a loop over multiple iterators. |

See also [Iteration](../iter.md).

## Reference

### Macros

#### for

```scheme def
(for bind body rest ...)
(for (bind ...) body rest ...)
```

See [`for`](../iter.md#for) in the Iteration reference.

#### for* {#for-binding}

```scheme def
(for* (bind) body rest ...)
(for* (bind bind-rest ...) body rest ...)
```

See [`for*`](../iter.md#for-1) in the Iteration reference.

#### for/collect

```scheme def
(for/collect bindings body rest ...)
```

See [`for/collect`](../iter.md#forcollect) in the Iteration reference.

#### for/fold

```scheme def
(for/fold  (r iv) bindings body rest ...)
```

See [`for/fold`](../iter.md#forfold) in the Iteration reference.

#### for1

```scheme def
(for1 bind body)
```

Expand a loop over one iterator.

#### for1-dispatch

```scheme def
(for1-dispatch dispatch (in-range . range))
(for1-dispatch dispatch (in-range-inclusive . range))
(for1-dispatch dispatch (in-integers . range))
(for1-dispatch dispatch (in-numbers . range))
(for1-dispatch dispatch (in-list lst))
(for1-dispatch dispatch (in-vector vec))
(for1-dispatch dispatch (in-hash hash))
(for1-dispatch dispatch (in-hash-keys hash))
(for1-dispatch dispatch (in-hash-values hash))
(for1-dispatch dispatch iter-expr)
```

Select the loop expansion for a recognized sequence form or use the general
iterator protocol.

#### for1-generic

```scheme def
(for1-generic dispatch iter-expr)
```

Expand a loop over an arbitrary iterator, advancing it once per iteration.

#### for1-in-integers

```scheme def
(for1-in-integers dispatch (start step))
(for1-in-integers dispatch (start))
(for1-in-integers dispatch ())
```

Generate the loop that visits consecutive integers.

#### for1-in-numbers

```scheme def
(for1-in-numbers dispatch (start succ stop?))
```

Generate a numeric series loop with the given successor and stopping condition.

#### for1-in-range

```scheme def
(for1-in-range dispatch range)
```

Generate a numeric loop that stops before the range endpoint.

#### for1-in-range-generic

```scheme def
(for1-in-range-generic dispatch (start end step) <? >?)
(for1-in-range-generic dispatch (start end) ops ...)
(for1-in-range-generic dispatch (end) ops ...)
```

Generate the shared range loop using the appropriate comparison for the direction
and endpoint policy.

#### for1-in-range-inclusive

```scheme def
(for1-in-range-inclusive dispatch range)
```

Generate a numeric loop that visits the endpoint when reached exactly.

#### forN

```scheme def
(forN (bind ...) body)
```

Expand a loop over multiple iterators.
