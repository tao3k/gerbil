# Iteration protocol

An Iterable supplies an Iterator. Each iterator tracks the state of one
traversal. An implementation decides whether traversal consumes the source.

A collection can support several simultaneous loops by allocating a cursor for
each one. An input stream, on the other hand, has a single read position. Two
loops over it will share whatever input remains.

```scheme
(import :std/iter/interface)
```

## Exports

| Binding | Description |
| --- | --- |
| [`Iterable`](#iterable) | Provide a traversal. |
| [`Iterator`](#iterator) | Advance a cursor. |

See also [Iteration](../iter.md).

## Reference

### Types and templates

#### Iterable

```scheme def
(interface Iterable
  (iter) => Iterator)
```

See [`Iterable`](../iter.md#iterable) in the Iteration reference.

#### Iterator

```scheme def
(interface Iterator
  (next!) => :t)
```

See [`Iterator`](../iter.md#iterator) in the Iteration reference.
