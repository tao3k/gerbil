## Priority Queues

In v0.19 this moved from `:std/misc/pqueue`; `make-pqueue`, `pqueue?` and the
`pqueue` struct are replaced by the `PQueue` type, and `pqueue-contents` is now
`pqueue->list`.

::: tip To use the bindings from this module:
``` scheme
(import :std/struct/pqueue)
```
:::

### PQueue
``` scheme
(PQueue prio [cmp = <] [capacity = 15]) -> PQueue
(make-PQueue prio [cmp = <] [capacity = 15]) -> PQueue
(PQueue? obj) -> boolean
(PQueueOf T P)  ; type template; PQueue is (PQueueOf :t :real)

  prio     := function returning priority of elements
  cmp      := optional heap comparison function, min-heap by default
  capacity := optional positive initial size
```

Creates a new empty priority queue, a data structure similar to a simple queue,
but extended to take the associated priority value of an element into account
when pushing, popping and peeking elements.

- *prio* is a function returning the priority of an element. It is called
  once whenever an element is pushed onto the priority queue.
- *cmp*, a comparison function, is used to order the elements based on their
  priority, defaulting to `<`.
- *capacity* is the number of elements the pqueue can hold before it needs to
  resize itself.

`PQueue?` returns `#t` if *obj* is a priority queue, `#f` otherwise.
`PQueueOf` is the type template for annotations of priority queues with
elements of type `T` and priorities of type `P`.

A priority queue is `Iterable`: iterating over it directly pops its elements
in priority order, as `in-pqueue!` does.

::: tip Examples:
For example, let's assume we always want to retrieve the longest string
currently within our queue. This could be achieved with `string-length` as our
priority function and ordering these lengths via `>`:
``` scheme
> (def pq (make-PQueue string-length >))
> (pqueue-push! pq "shortest")
> (pqueue-push! pq "very, very, long")
> (pqueue-push! pq "medium length")
> (pqueue-peek pq)
"very, very, long"
> (pqueue-pop! pq)
"very, very, long"
> (pqueue-peek pq)
"medium length"

> (let (pq (PQueue identity))
    (when (PQueue? pq)
      (pqueue-push! pq 1000)
      (pqueue-push! pq 100)
      (pqueue-push! pq 10)
      (pqueue-peek pq)))
10

> (import :std/struct/queue)
> (PQueue? (make-Queue))
#f
```
:::

### pqueue-size
``` scheme
(pqueue-size pq) -> fixnum

  pq := priority queue to inspect
```

Returns the number of elements queued in *pq*.

This operation is `O(1)`, since priority queues always keep track of their size.

::: tip Examples:
``` scheme
> (let (pq (make-PQueue char->integer))
    (string-for-each (cut pqueue-push! pq <>) "ABCDEF")
    (pqueue-size pq))
6
```
:::

### pqueue-empty?
``` scheme
(pqueue-empty? pq) -> boolean

  pq := priority queue to check
```

Returns `#t` if *pq* has no elements queued, `#f` otherwise.

::: tip Examples:
``` scheme
> (pqueue-empty? (make-PQueue identity < 1000))
#t

> (def pq (make-PQueue identity))
> (pqueue-push! pq 1)
> (pqueue-push! pq 3)
> (pqueue-push! pq 5)
> (pqueue-empty? pq)
#f
```
:::

### pqueue-push!
``` scheme
(pqueue-push! pq elem) -> unspecified

  pq   := priority queue to push onto
  elem := element to push to pq
```

Enqueues *elem* in *pq*. The insert position depends on the priority and
comparison functions given to `make-PQueue`. Similar to `set!`, it's
unspecified what `pqueue-push!` returns afterwards.

::: tip Examples:
``` scheme
> (defstruct city (name population))
> (def cities [(make-city "Salto" 104028)
               (make-city "Санкт-Петербург" 4879566)
               (make-city "Qaqortoq" 3089)
               (make-city "አዲስ ፡ አበባ" 3352000)
               (make-city "Jayapura" 315872)
               (make-city "香港" 7448900)])
> (let (pq (make-PQueue city-population))
    (for-each (cut pqueue-push! pq <>) cities)
    (city-name (pqueue-peek pq)))
"Qaqortoq"
```
:::

### pqueue-pop!
``` scheme
(pqueue-pop! pq [default]) -> any | default | error

  pq      := priority queue to pop from
  default := optional element returned when pq is empty
```

Pops the next value in *pq* and returns it. Which element gets popped depends on
the priority and comparison function given to `make-PQueue`. If *pq* is
empty and a default value is supplied, then *default* is returned. Otherwise an
error is raised.

::: tip Examples:
``` scheme
> (let (pq (make-PQueue values))
    (for-each (cut pqueue-push! pq <>) [10 1 20 2 30 3])
    (until (pqueue-empty? pq)
      (displayln (pqueue-pop! pq)))
    ;; would signal error without default value:
    (pqueue-pop! pq 100))
1
2
3
10
20
30
100
```
:::

### pqueue-peek
``` scheme
(pqueue-peek pq [default]) -> any | default | error

  pq      := priority queue to peek
  default := optional element returned when pq is empty
```

Returns the next value in *pq* without popping it from the priority queue like
`pqueue-pop!` does. If *pq* is empty and a default value is supplied, then
*default* is returned. Otherwise an error is raised.

::: tip Examples:
``` scheme
> (def pq (make-PQueue length))
> (pqueue-peek pq #f)
#f
> (pqueue-push! pq (iota 8))
> (pqueue-peek pq)
(0 1 2 3 4 5 6 7)
> (pqueue-push! pq [13 21 34 55])
> (pqueue-peek pq)
(13 21 34 55)
```
:::

### pqueue->list
``` scheme
(pqueue->list pq) -> list

  pq := priority queue of which to extract the contents
```

Returns the contents of the priority queue as a list, without modifying the
priority queue. The list follows heap-array order, not priority order. Use
`in-pqueue` to traverse in priority order.

::: tip Examples:
``` scheme
> (def pq (make-PQueue identity))
> (for-each (cut pqueue-push! pq <>) [8 2 3 4 1 9 7])
> (pqueue->list pq)
(1 2 3 8 4 9 7)
```
:::

### pqueue-copy
``` scheme
(pqueue-copy pq) -> PQueue

  pq := priority queue to copy
```

Returns a new priority queue with the same elements, priority and comparison
functions as *pq*. Changes to one don't affect the other.

### in-pqueue, in-pqueue!
``` scheme
(in-pqueue pq)  -> Iterator
(in-pqueue! pq) -> Iterator

  pq := priority queue to iterate over
```

Iterators over the elements of *pq* in priority order. `in-pqueue` pops from a
copy and leaves *pq* unchanged; `in-pqueue!` pops from *pq* itself, so it is
empty when iteration finishes. The iterator state type `PQueueIterator` is also
exported.

::: tip Examples:
``` scheme
> (import :std/iter)
> (def pq (make-PQueue identity))
> (for-each (cut pqueue-push! pq <>) [8 2 3 4 1 9 7])
> (for/collect (x (in-pqueue pq)) x)
(1 2 3 4 7 8 9)
> (pqueue-size pq)
7
> (for/collect (x (in-pqueue! pq)) x)
(1 2 3 4 7 8 9)
> (pqueue-empty? pq)
#t
```
:::
