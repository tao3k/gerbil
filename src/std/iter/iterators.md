# Standard iterators

The implementations here turn collections and ranges into iterators. Choose
a constructor suited to the underlying collection to avoid first
materializing a list.

A numeric range is particularly useful as the second sequence in a loop. Pair
it with a sequence of records to number the records as you read them, without
allocating a list of positions.

```scheme
(import :std/iter/iterators)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`coroutine-iterator`](#coroutine-iterator) | Saves a suspended producer and its continuation so each step can resume at the previous yield. |
| [`fixnum-range`](#fixnum-range) | Tracks a bounded fixnum progression with a cursor, end, step and comparison. |
| [`list-iterator`](#list-iterator) | Holds the unconsumed list tail, advancing by one pair per element. |
| [`number-range`](#number-range) | Tracks a bounded numeric progression with the comparison appropriate to the step and endpoint. |
| [`number-series`](#number-series) | Advances from the current number with a successor procedure until the stop test succeeds. |
| [`raw-table-iterator`](#raw-table-iterator) | Track traversal of occupied entries in a raw table. |
| [`vector-iterator`](#vector-iterator) | Keeps the vector and the index of the next element to yield. |
| [`hash-iter`](#hash-iter) | Apply `iter-e` to each key and value and yield the results in the table's traversal order. |
| [`hash-iter-e`](#hash-iter-e) | Combine the key and value into one association pair for entry iteration. |
| [`hash-iter-key-e`](#hash-iter-key-e) | Select just the key of a table entry. |
| [`hash-iter-value-e`](#hash-iter-value-e) | Select just the value of a table entry. |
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
| [`iter-in-range<`](#iter-in-range) | Yield successive values starting at `start` while the cursor is strictly below `end`. |
| [`iter-in-range<=`](#iter-in-range-binding) | Yield successive values while the cursor is at most `end`, including the endpoint if reached. |
| [`iter-in-range>`](#iter-in-range-binding-1) | Yield successive values while the cursor is strictly above `end`. |
| [`iter-in-range>=`](#iter-in-range-binding-1-1) | Yield successive values while the cursor is at least `end`, including the endpoint if reached. |
| [`list-iter`](#list-iter) | Create a forward iterator over the list starting at the supplied tail. |
| [`raw-table-iter`](#raw-table-iter) | Iterate over occupied entries of the raw table, passing each key and value to the supplied projection. |

See also [Iteration](../iter.md).

## Reference

### Types and templates

#### coroutine-iterator

```scheme def
(defstruct coroutine-iterator
  ((proc     :- :procedure)
   (continue :- :procedure)
   (done?    :- :boolean))
  final: #t)
```

Saves a suspended producer and its continuation so each step can resume at the
previous yield.

#### fixnum-range

```scheme def
(defstruct fixnum-range
  ((cursor :- :fixnum)
   (end    :- :fixnum)
   (step   :- :fixnum)
   (cmp    :- :procedure))
  final: #t)
```

Tracks a bounded fixnum progression with a cursor, end, step and comparison.

#### list-iterator

```scheme def
(defstruct list-iterator (cursor)
  final: #t)
```

Holds the unconsumed list tail, advancing by one pair per element.

#### number-range

```scheme def
(defstruct number-range
  ((cursor :- :number)
   (end    :- :number)
   (step   :- :number)
   (cmp    :- :procedure))
  final: #t)
```

Tracks a bounded numeric progression with the comparison appropriate to the step
and endpoint.

#### number-series

```scheme def
(defstruct number-series
  ((cursor :- :number)
   (succ   :- :procedure)
   (stop?  :- :procedure))
  final: #t)
```

Advances from the current number with a successor procedure until the stop test
succeeds.

#### raw-table-iterator

```scheme def
(defstruct raw-table-iterator
  ((tab    :- :vector)
   (value  :- :procedure)
   (cursor :- :fixnum))
  constructor: :init!
  final: #t)
```

Tracks a position in the table's storage vector and a procedure for selecting what
to yield from each occupied entry.

#### vector-iterator

```scheme def
(defstruct vector-iterator
  ((vector :- :vector)
   (cursor :- :fixnum))
  final: #t)
```

Keeps the vector and the index of the next element to yield.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `:null` | [`Iterable`](interface.md#iterable) |
| `:pair` | [`Iterable`](interface.md#iterable) |
| `:procedure` | [`Iterable`](interface.md#iterable) |
| `:vector` | [`Iterable`](interface.md#iterable) |
| [`coroutine-iterator`](#coroutine-iterator) | [`Iterator`](interface.md#iterator) |
| [`fixnum-range`](#fixnum-range) | [`Iterator`](interface.md#iterator) |
| [`list-iterator`](#list-iterator) | [`Iterator`](interface.md#iterator) |
| [`number-range`](#number-range) | [`Iterator`](interface.md#iterator) |
| [`number-series`](#number-series) | [`Iterator`](interface.md#iterator) |
| [`raw-table-iterator`](#raw-table-iterator) | [`Iterator`](interface.md#iterator) |
| `Table::template` | [`Iterable`](interface.md#iterable) |
| [`vector-iterator`](#vector-iterator) | [`Iterator`](interface.md#iterator) |

### Procedures

#### hash-iter

```scheme def
(def {K V} (hash-iter (ht     : (Table K V))
                      (iter-e : (Fn (K V) :t)))
  => Iterator)
```

Apply `iter-e` to each key and value and yield the results in the table's
traversal order.

#### hash-iter-e

```scheme def
(def (hash-iter-e k v))
```

Combine the key and value into one association pair for entry iteration.

#### hash-iter-key-e

```scheme def
(def (hash-iter-key-e k v))
```

Select just the key of a table entry.

#### hash-iter-value-e

```scheme def
(def (hash-iter-value-e k v))
```

Select just the value of a table entry.

#### in-coroutine

```scheme def
(def (in-coroutine (proc : :procedure))
  => Iterator)
```

See [`in-coroutine`](../iter.md#in-coroutine) in the Iteration reference.

#### in-hash

```scheme def
(def (in-hash (ht : Table::template))
  => Iterator)
```

See [`in-hash`](../iter.md#in-hash) in the Iteration reference.

#### in-hash-keys

```scheme def
(def (in-hash-keys (ht : Table::template))
  => Iterator)
```

See [`in-hash-keys`](../iter.md#in-hash-keys) in the Iteration reference.

#### in-hash-values

```scheme def
(def (in-hash-values (ht : Table::template))
  => Iterator)
```

See [`in-hash-values`](../iter.md#in-hash-values) in the Iteration reference.

#### in-integers

```scheme def
(def (in-integers (start : :integer := 0) (step : :integer := 1))
  => Iterator)
```

See [`in-integers`](../iter.md#in-integers) in the Iteration reference.

#### in-list

```scheme def
(def (in-list (lst : List))
  => Iterator)
```

See [`in-list`](../iter.md#in-list) in the Iteration reference.

#### in-number-series

```scheme def
(def (in-number-series (start : :number) (succ : :procedure) (stop? : :procedure)))
```

See [`in-number-series`](../iter.md#in-number-series) in the Iteration reference.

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

See [`in-range`](../iter.md#in-range) in the Iteration reference.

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

See [`in-range-inclusive`](../iter.md#in-range-inclusive) in the Iteration reference.

#### in-vector

```scheme def
(def (in-vector (vec : :vector))
  => Iterator)
```

See [`in-vector`](../iter.md#in-vector) in the Iteration reference.

#### iter

```scheme def
(def (iter obj)
  => Iterator)
```

See [`iter`](../iter.md#iter) in the Iteration reference.

#### iter-in-range<

```scheme def
(def (iter-in-range< (start : :number) (end : :number) (step : :number))
  => Iterator)
```

Yield successive values starting at `start` while the cursor is strictly below
`end`.

#### iter-in-range<= {#iter-in-range-binding}

```scheme def
(def (iter-in-range<= (start : :number) (end : :number) (step : :number))
  => Iterator)
```

Yield successive values while the cursor is at most `end`, including the endpoint
if reached.

#### iter-in-range> {#iter-in-range-binding-1}

```scheme def
(def (iter-in-range> (start : :number) (end : :number) (step : :number))
  => Iterator)
```

Yield successive values while the cursor is strictly above `end`. Use a negative
step for descending ranges.

#### iter-in-range>= {#iter-in-range-binding-1-1}

```scheme def
(def (iter-in-range>= (start : :number) (end : :number) (step : :number))
  => Iterator)
```

Yield successive values while the cursor is at least `end`, including the endpoint
if reached.

#### list-iter

```scheme def
(def (list-iter (cursor : (U :pair :null)))
  => Iterator)
```

Create a forward iterator over the list starting at the supplied tail.

#### raw-table-iter

```scheme def
(def (raw-table-iter tab iter-e)
  => Iterator)
```

Iterate over occupied entries of the raw table, passing each key and value to the
supplied projection.
