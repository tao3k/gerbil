# Simple Queues

In v0.19 this moved from `:std/misc/queue`; `make-queue`, `queue?` and the
`queue` struct are replaced by the `Queue` type.

::: tip To use the bindings from this module:
``` scheme
(import :std/struct/queue)
```
:::

## Queue
``` scheme
(Queue) -> Queue
(make-Queue) -> Queue
(Queue? obj) -> boolean
(Queue-length q) -> fixnum
(QueueOf T)  ; type template; Queue is (QueueOf :t)
```

`(Queue)` and `(make-Queue)` create a new empty queue, a First-In-First-Out
(FIFO) data structure similar to a list. Compared to an ordinary list, queues
allow appending elements without having to walk all to the end first.
`Queue?` returns `#t` if *obj* is a queue, `#f` otherwise. `Queue-length` is
the field accessor for the length, the same value as `queue-length`. `QueueOf`
is the type template for annotations of queues whose elements have type `T`.

A queue is `Iterable`: iterating over it directly dequeues its elements, so
the queue is empty afterwards. Use `in-queue` to iterate without consuming.

::: tip Examples:
``` scheme
> (import :std/test)
> (let (q (make-Queue))
    (check (queue-empty? q) => #t)
    (enqueue! q 1)
    (enqueue! q 2)
    (enqueue! q 3)
    (check (queue-length q) => 3)
    (queue->list q))
(1 2 3)

> (let (q (Queue))
    (enqueue! q (Queue))
    (and (Queue? q)
         (Queue? (queue-peek q))
         (Queue? (make-Queue))))
#t

> (Queue? (list 1 2 3))
#f
```
:::

## queue-length
``` scheme
(queue-length q) -> fixnum

  q := queue to check
```

Returns the number of elements enqueued in *q*.

Similar to retrieving the length of a vector, this operation is `O(1)`, since
queues always keep track of their length.

::: tip Examples:
``` scheme
> (let (q (make-Queue))
    (enqueue! q #\a)
    (enqueue! q #\b)
    (enqueue! q #\c)
    (queue-length q))
3

> (queue-length (make-Queue))
0
```
:::

## queue-empty?
``` scheme
(queue-empty? q) -> boolean

  q := queue to check
```

Returns `#t` if *q* has no elements enqueued, `#f` otherwise.

::: tip Examples:
``` scheme
> (queue-empty? (make-Queue))
#t

> (let (q (make-Queue))
    (enqueue! q (make-Queue))
    (and (queue-empty? (queue-peek q))
         (queue-empty? q)))
#f
```
:::

## non-empty-queue?
``` scheme
(non-empty-queue? q) -> boolean

  q := queue to check
```

Returns `#t` if *q* is not empty, i.e., it has at least one element enqueued.

Equivalent to `(not (queue-empty? q))`.

::: tip Examples:
``` scheme
> (non-empty-queue? (make-Queue))
#f

> (let (q (make-Queue))
    (enqueue! q [])
    (non-empty-queue? q))
#t
```
:::

## enqueue!
``` scheme
(enqueue! q elem) -> unspecified

  q    := queue to push onto
  elem := element to append to q
```

Enqueues (pushes) *elem* to the end of *q*. Similar to `set!`, it's unspecified
what `enqueue!` returns afterwards.

This operation is faster than simply appending to the end of a regular list,
because queues needn't be walked first.

::: tip Examples:
``` scheme
> (let (q (make-Queue))
    (enqueue! q 10)
    (enqueue! q 20)
    (enqueue! q 30)
    (queue->list q))
(10 20 30)

> (import :std/test)
> (let ((q (make-Queue))
        (lst (iota 10)))
    (for-each (cut enqueue! q <>) lst)
    (check-equal? (queue-length q) (length lst))
    (check-equal? (queue->list q) lst))
```
:::

## enqueue-front!
``` scheme
(enqueue-front! q elem) -> unspecified

  q    := queue to push onto
  elem := element to enqueue to q
```

`enqueue-front!` is similar to `enqueue!`, but pushes *elem* to the front of *q*
instead of the end. It's unspecified what will be returned.

::: tip Examples:
``` scheme
> (let (q (make-Queue))
    (enqueue-front! q 10)
    (enqueue-front! q 20)
    (enqueue-front! q 30)
    (queue->list q))
(30 20 10)
```
:::

## dequeue!
``` scheme
(dequeue! q [default]) -> any | default | error

  q       := queue to pop from
  default := optional element returned when q is empty
```

Pops the front of *q* and returns that value. If *q* is empty and a default
value is supplied, then *default* is returned. Otherwise an error is raised.

::: tip Examples:
``` scheme
> (let (q (make-Queue))
    (for-each (cut enqueue! q <>) [1 2 3])
    (displayln (dequeue! q))
    (displayln (dequeue! q))
    (displayln (queue->list q))
    (displayln (dequeue! q 100))
    ;; would signal error without default value:
    (displayln (dequeue! q 100)))
1
2
(3)
3
100
```
:::

## queue-peek
``` scheme
(queue-peek q [default]) -> any | default | error

  q       := queue to peek front
  default := optional element returned when q is empty
```

Returns the front value of *q* without popping it from the queue like `dequeue!`
does. If *q* is empty and a default value is supplied, then *default* is
returned. Otherwise an error is raised.

::: tip Examples:
``` scheme
> (def q (make-Queue))
> (enqueue! q #\a)
#<Queue #6 front: #0=(#\a) back: #0# length: 1>    ; unspecified
> (enqueue! q #\b)
#<Queue #6 front: (#\a #\b) back: #0=(#\b) length: 2>    ; unspecified
> (queue-peek q)
#\a
> (dequeue! q)
#\a
> (queue-peek q)
#\b
> (dequeue! q)
#\b
> (queue-peek q 10)
10
> (queue-peek q)
*** ERROR IN "struct/queue.ss"@93.29-93.39 [ContextError]: cannot peek; empty queue
```
:::

## queue-remove!
``` scheme
(queue-remove! q pred) -> boolean

  q    := queue to remove from
  pred := predicate called on elements
```

Searches *q* in FIFO order and unlinks the first element for which *pred*
returns true. Returns `#t` on removal and `#f` on a miss. The predicate must
leave the queue intact. If it raises, the queue is unchanged.

## queue-remove-all!
``` scheme
(queue-remove-all! q pred) -> fixnum

  q    := queue to remove from
  pred := predicate called on elements
```

Visits the elements of *q* in FIFO order, unlinks every element for which
*pred* returns true, and returns the number removed. The predicate must leave
the queue intact. If it raises, earlier removals remain in effect. Both
procedures preserve the order of retained elements and use constant extra space.

::: tip Examples:
``` scheme
> (let (q (make-Queue))
    (for-each (cut enqueue! q <>) [1 2 3 4 5])
    (displayln (queue-remove! q even?) " " (queue->list q))
    (displayln (queue-remove-all! q odd?) " " (queue->list q))
    (queue-remove! q odd?))
#t (1 3 4 5)
3 (4)
#f
```
:::

## queue->list
``` scheme
(queue->list q) -> list

  q := queue to transform into list
```

Returns a new list of the elements queued in *q*, in order.

::: tip Examples:
``` scheme
> (let (q (make-Queue))
    (for-each (cut enqueue! q <>) (iota 100))
    (take (queue->list q) 5))
(0 1 2 3 4)
```
:::

## in-queue
``` scheme
(in-queue q) -> Iterator

  q := queue to iterate over
```

Returns an iterator over the elements of *q* in FIFO order, without copying
or consuming the queue. It is not a snapshot: don't mutate *q* during the
iteration. The iterator state type `QueueIterator`, used when iterating over a
queue directly, is also exported.

::: tip Examples:
``` scheme
> (import :std/iter)
> (let (q (make-Queue))
    (for-each (cut enqueue! q <>) [1 2 3])
    (displayln (for/collect (x (in-queue q)) (* x 10)))
    (displayln (for/collect (x q) x))
    (queue-length q))
(10 20 30)
(1 2 3)
0
```
:::
