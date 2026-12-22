# Priority queues

A binary heap stores each element with a priority computed on insertion.
The default comparison `<` puts the smallest priority first. Pass `>` for a
max-heap or supply an ordering for your own priority type.

For a timer queue, use the deadline as the priority. An alarm scheduled last
can then be the first to fire. Direct iteration drains the heap in priority
order, so use `in-pqueue` for a preview of the schedule.

```scheme
(import :std/struct/pqueue)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`PQueueOf`](#pqueueof) | Choose the element and priority types. |
| [`PQueue`](#pqueue), [`PQueue?`](#pqueue), [`make-PQueue`](#pqueue) | Create a queue with real-valued priorities. |
| [`PQueueIterator`](#pqueueiterator), [`PQueueIterator?`](#pqueueiterator) | Identify the priority iterator. |
| [`in-pqueue`](#in-pqueue) | Visit in priority order. |
| [`in-pqueue!`](#in-pqueue-destructive) | Drain in priority order. |
| [`pqueue->list`](#pqueue-list) | Read the heap in array order. |
| [`pqueue-copy`](#pqueue-copy) | Duplicate the heap. |
| [`pqueue-empty?`](#pqueue-empty) | Test for an empty heap. |
| [`pqueue-peek`](#pqueue-peek) | Inspect the top. |
| [`pqueue-pop!`](#pqueue-pop) | Take the top. |
| [`pqueue-push!`](#pqueue-push) | Insert an element. |
| [`pqueue-size`](#pqueue-size) | Count pending elements. |

## Reference

### Types and templates

#### PQueueOf

```scheme def
(deftemplate {T P} PQueueOf
  (struct ()
    ((e    : :vector)
     (cmp  : (Fn (P P) :t))
     (prio : (Fn (T) P)))
    constructor: :init!
    final: #t))
```

In `(PQueueOf T P)`, the priority procedure maps an element of type `T`
to a priority of type `P`. The comparison `(cmp a b)` should return true
when priority `a` belongs before `b`. Here `Words` orders strings by
length, longest first.

```scheme
(definstance Words (PQueueOf :string :fixnum))
(def words (Words string-length >))
```

#### PQueue

```scheme def
(definstance PQueue (PQueueOf :t :real))
```

`(PQueue prio)` or `(make-PQueue prio)` builds an empty heap. Two optional
positional arguments follow `prio`, the comparison procedure (default `<`)
and the initial capacity (default 15, a positive fixnum below the greatest
fixnum). The heap grows on demand. `PQueue?` recognizes the default instance.

#### PQueueIterator

```scheme def
(defstruct PQueueIterator ((pq :- PQueueOf::template))
  final: #t)
```

The implementation behind both iterator constructors pops its heap until empty.

### Implemented interfaces

Every instance of [`PQueueOf`](#pqueueof) implements [`Iterable`](../iter.md#iterable).
Direct iteration and `in-pqueue!` consume the queue in priority order.
[`PQueueIterator`](#pqueueiterator) implements [`Iterator`](../iter.md#iterator)
by popping one element per step. [`in-pqueue`](#in-pqueue) pops from a copy.

#### Taking the longest string first

```scheme
(import :std/iter)

(for-each (lambda (w) (pqueue-push! words w)) ["a" "abcd" "xy"])
(pqueue-peek words)                       ; => "abcd"
(for/collect (w (in-pqueue words)) w)     ; => ("abcd" "xy" "a")
(pqueue-size words)                       ; => 3
(for/collect (w words) w)                 ; => ("abcd" "xy" "a")
(pqueue-empty? words)                     ; => #t
```

Direct iteration pops the heap. `in-pqueue` pops a copy. Both enumerate in
priority order and take O(n log n) time for a complete traversal. If order
doesn't matter, `pqueue->list` takes O(n). Tied priorities have no guaranteed
order.

### Procedures

#### in-pqueue

```scheme def
(def {T P} (in-pqueue (pq : (PQueueOf T P)))
  => Iterator)
```

Construct an iterator over a copy made immediately. This uses space proportional to the heap capacity.

#### in-pqueue! (destructive)

```scheme def
(def (in-pqueue! (pq : PQueueOf::template))
  => Iterator)
```

Each step removes the current top of the original heap. Direct iteration has this behavior.

#### pqueue->list

```scheme def
(def {T P} (pqueue->list (pq : (PQueueOf T P)))
  => (:- (List T)))
```

Copy the elements in heap layout order. Only the first position is guaranteed to contain a top element.

#### pqueue-copy

```scheme def
(def {Q} (pqueue-copy (pq :~ PQueueOf::instance? : Q))
  => (:- Q))
```

Copy the storage vector, preserving the concrete type, elements, priorities and procedures. Popping either queue leaves the other intact.

#### pqueue-empty?

```scheme def
(def {T P} (pqueue-empty? (pq : (PQueueOf T P)))
  => :boolean)
```

Return `#t` if there is no element to pop.

#### pqueue-peek

```scheme def
(def* {T P D} pqueue-peek
  (((pq : (PQueueOf T P)))
   => (:- T))
  (((pq : (PQueueOf T P)) (default : D))
   => (:- (U T D))))
```

Read the top in constant time without removing it. An empty heap yields `default` or raises a `ContextError` if omitted.

#### pqueue-pop!

```scheme def
(def* {T P D} pqueue-pop!
  (((pq : (PQueueOf T P)))
   => (:- T))
  (((pq : (PQueueOf T P)) (default : D))
   => (:- (U T D))))
```

Remove and return the top, restoring heap order in O(log n) comparisons. An empty heap yields `default` or raises a `ContextError` if omitted.

#### pqueue-push!

```scheme def
(def {T P} (pqueue-push! (pq  : (PQueueOf T P))
                         (obj : T))
  => :void)
```

Compute `(prio obj)` once, then restore heap order. Subsequent mutation of `obj` does not recompute the priority. Insertion takes O(log n) comparisons, with an occasional linear resize.

#### pqueue-size

```scheme def
(def {T P} (pqueue-size (pq : (PQueueOf T P)))
  => :fixnum)
```

Read the count in constant time.
