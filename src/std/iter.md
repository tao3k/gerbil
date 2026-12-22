# Iteration

## Overview

Use `for` to traverse inputs together and `for*` for nested loops.
`for/collect` constructs a list and `for/fold` reduces a sequence to a
single result. Each accepts user-defined collections through the same
two interfaces.

To number records, pair the input with an increasing range in one `for`. To
visit each record once for every selected field, nest the traversals with
`for*`.

```scheme
(import :std/iter)
```

### Bindings and filters

A binding pairs an identifier or a match pattern with an input. An
optional `when` or `unless` tests the bound value. An identifier can also
carry a contract, placed after the filter. Its type is visible in the
body, including for dotted access.

```scheme
(defstruct Job (name cost))
(def jobs [(Job 'compile 8) (Job 'link 2)])
(for/collect (job jobs : Job) job.name)                  ; => (compile link)
(for/fold (total 0) (job jobs : Job) (+ total job.cost)) ; => 10

(def times '((compile . 8) (link . 2)))
(for/collect ([name . n] times when (> n 3)) name)       ; => (compile)
(for/collect ((i (in-integers 1)) (x ['a 'b])) [i x])   ; => ((1 a) (2 b))
```

A failed match is an error. To skip elements, use a filter. A filter
on a parallel binding skips the whole tuple. For a nested traversal a
filter on an outer binding also skips its inner loop.

### Providing a sequence

The iterator owns the traversal state. An iterable can construct a fresh
iterator on every visit. This collection represents powers of two below
a limit.

```scheme
(import :std/interface)
(defstruct Powers (limit))
(implement Iterable Powers
  (iter (lambda (self)
          (in-number-series 1 (lambda (n) (* n 2))
                              (lambda (n) (>= n self.limit))))))

(for/collect (n (Powers 12)) n)   ; => (1 2 4 8)
(def cursor (iter (Powers 12)))
(Iterator-next! cursor)           ; => 1
(for/collect (n cursor) n)        ; => (2 4 8)
```

A producer can also yield its elements one at a time.

```scheme
(def (pairs yield)
  (for* ((i (in-range 3)) (j (in-range i)))
    (yield [i j])))
(for/collect (p (in-coroutine pairs)) p) ; => ((1 0) (2 0) (2 1))
```

### Ownership and order

[Queues](struct.md#types-and-iteration) drain during direct iteration.
Hash iterators accept named `Table` instances and traverse the actual
table. Avoid changing its structure until the traversal finishes. If you
need stable input while updating the table, take a snapshot with
`hash-table->list`.

## Exports

| Binding | Purpose |
| --- | --- |
| [`Iterable`](#iterable) | Provide a traversal. |
| [`Iterator`](#iterator) | Advance a cursor. |
| [`for`](#for) | Traverse one or more sequences. |
| [`for*`](#for-1) | Nest traversals. |
| [`for/collect`](#forcollect) | Collect results in a list. |
| [`for/fold`](#forfold) | Carry an accumulator. |
| [`in-coroutine`](#in-coroutine) | Adapt a producer procedure. |
| [`in-hash`](#in-hash) | Visit table entries. |
| [`in-hash-keys`](#in-hash-keys) | Visit keys. |
| [`in-hash-values`](#in-hash-values) | Visit values. |
| [`in-integers`](#in-integers) | Generate an unbounded progression. |
| [`in-list`](#in-list) | Follow a list. |
| [`in-number-series`](#in-number-series) | Iterate a numeric recurrence. |
| [`in-range`](#in-range) | Stop before an endpoint. |
| [`in-range-inclusive`](#in-range-inclusive) | Include a reachable endpoint. |
| [`in-vector`](#in-vector) | Traverse a vector. |
| [`iter`](#iter) | Obtain a cursor. |

## Reference

### Types and templates

#### Iterable

```scheme def
(interface Iterable
  (iter) => Iterator)
```

Implement `iter` to choose the default traversal of a collection. The result can refer to live state, traverse a copy or consume the collection. Document this choice for callers.

#### Iterator

```scheme def
(interface Iterator
  (next!) => :t)
```

Call `next!` to retrieve one element. Return `#!eof` to signal exhaustion. A consumer cannot distinguish that marker from an element equal to it.

### Macros

#### for

```scheme def
(for binding body ...)
(for (binding ...) body ...)
```

Evaluate the body for each accepted binding or tuple. With several bindings the inputs advance together. Each attempted tuple fetches from all inputs before testing for end of iteration. A longer input can therefore lose one element when a shorter one ends.

#### for*

```scheme def
(for* (binding ...) body ...)
```

Evaluate each inner sequence anew for every accepted outer binding. Later expressions can use earlier bindings. To replay a sequence, construct a fresh iterator inside the loop.

#### for/collect

```scheme def
(for/collect bindings body ...)
```

Use the same bindings as `for`. Append the final value of each body to the result in traversal order. Skip `#!void` and retain `#f`.

#### for/fold

```scheme def
(for/fold (acc initial) bindings body ...)
```

Evaluate `initial` once. The last body value becomes the new accumulator unless it is `#!void`. Return the final accumulator, or the initial value if no iteration replaces it.

### Procedures

#### in-coroutine

```scheme def
(def (in-coroutine (proc : :procedure))
  => Iterator)
```

On first demand, call `proc` with a one-argument yield procedure. Each yield suspends the producer until the next step. A normal return ends iteration. Early exit by the consumer can leave the producer suspended, so arrange resource cleanup outside it.

#### in-hash

```scheme def
(def (in-hash (ht : Table::template))
  => Iterator)
```

Yield `(key . value)` pairs in the order provided by the table. Pattern bindings can destructure the pair.

#### in-hash-keys

```scheme def
(def (in-hash-keys (ht : Table::template))
  => Iterator)
```

Yield just the keys of `ht`. To modify the table while processing keys, make an explicit snapshot first, for example with `hash-keys`.

#### in-hash-values

```scheme def
(def (in-hash-values (ht : Table::template))
  => Iterator)
```

Yield each value once per binding. Different keys can yield the same value.

#### in-integers

```scheme def
(def (in-integers (start : :integer := 0) (step : :integer := 1))
  => Iterator)
```

Yield `start`, then add `step` repeatedly. Pair it with a finite input to number its elements.

#### in-list

```scheme def
(def (in-list (lst : List))
  => Iterator)
```

Return an iterator over a proper list in order. A list can also be used directly in a loop.

#### in-number-series

```scheme def
(def (in-number-series (start : :number) (succ : :procedure) (stop? : :procedure)))
```

Before yielding the current number, test `stop?`. On success stop immediately. Otherwise compute the next number with `succ` and yield the current one.

#### in-range

```scheme def
(def* in-range
  (((end : :number))
   => Iterator)
  (((start : :number) (end : :number))
   => Iterator)
  (((start : :number) (end : :number) (step : :number))
   => Iterator))
```

Start at zero when only the end is given. Two endpoints select a step of 1 or −1 toward the end. An explicit step must be nonzero. A step pointing away from the endpoint gives an empty range.

#### in-range-inclusive

```scheme def
(def* in-range-inclusive
  (((end : :number))
   => Iterator)
  (((start : :number) (end : :number))
   => Iterator)
  (((start : :number) (end : :number) (step : :number))
   => Iterator))
```

With two endpoints choose the direction automatically. With a step, stop once the next value would pass the bound. For example, `(in-range-inclusive 1 6 2)` produces 1, 3 and 5.

#### in-vector

```scheme def
(def (in-vector (vec : :vector))
  => Iterator)
```

Read elements from index zero in increasing order without copying the vector.

#### iter

```scheme def
(def (iter obj) => Iterator)
```

Return an existing iterator unchanged, adapt an implementation of `Iterator` or ask an `Iterable` for its iterator. Reusing an iterator continues where it left off. A procedure is treated as a coroutine.
