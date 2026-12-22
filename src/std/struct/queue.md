# Queues

A first-in, first-out queue with constant-time insertion at either end
and removal from the front. Use a [deque](deque.md) if you also need to
remove the last element.

A job runner can take work from the front with `dequeue!` and put a failed job
back there with `enqueue-front!` for an immediate retry. Iterating over the
queue drains it. Use `in-queue` to display the pending jobs without taking
them.

```scheme
(import :std/struct/queue)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`QueueOf`](#queueof) | Define a queue type with a particular element type. |
| [`Queue`](#queue), [`Queue?`](#queue), [`make-Queue`](#queue), [`Queue-length`](#queue) | Create and inspect a general-purpose queue. |
| [`QueueIterator`](#queueiterator), [`QueueIterator?`](#queueiterator) | Identify the consuming iterator implementation. |
| [`dequeue!`](#dequeue) | Take the front element. |
| [`enqueue!`](#enqueue) | Append a value. |
| [`enqueue-front!`](#enqueue-front) | Prepend a value. |
| [`in-queue`](#in-queue) | Visit elements without removing them. |
| [`non-empty-queue?`](#non-empty-queue) | Test for a pending element. |
| [`queue->list`](#queue-list) | Snapshot the queue in FIFO order. |
| [`queue-empty?`](#queue-empty) | Test for an empty queue. |
| [`queue-length`](#queue-length) | Count pending elements. |
| [`queue-peek`](#queue-peek) | Inspect the front element. |
| [`queue-remove!`](#queue-remove) | Remove the first match. |
| [`queue-remove-all!`](#queue-remove-all) | Remove all matches. |

## Reference

### Types and templates

#### QueueOf

```scheme def
(deftemplate {T} QueueOf
  (struct ()
    ((front  : (List T))
     (back   : (Maybe (Pair T (List T))))
     (length : :fixnum))
    constructor: :init!
    final: #t))
```

`QueueOf` is a [template](../../guide/type-system.md#templates-and-instances).
Its parameter `T` is the element type. Use `definstance` to define a
concrete queue type, then call its constructor to create a queue.

```scheme
(definstance Jobs (QueueOf :symbol))
(def jobs (Jobs))
(enqueue! jobs 'test)
(enqueue! jobs 'deploy)
(enqueue-front! jobs 'build)
(Jobs? jobs)              ; => #t
(queue-length jobs)       ; => 3
```

In the signature of [`enqueue!`](#enqueue), `(q : (QueueOf T))` and
`(v : T)` share the same element type. For `jobs`, `T` is `:symbol`,
so `(enqueue! jobs 42)` violates the contract.

#### Queue

```scheme def
(definstance Queue (QueueOf :t))
(def (make-Queue) => Queue)
(def (Queue? obj) => :boolean)
(def (Queue-length (q : Queue)) => :fixnum)
```

Use `(Queue)` or `(make-Queue)` to create an empty queue that accepts any value.

```scheme
(def pending (Queue))
(enqueue! pending 'build)
(enqueue! pending 42)
(Queue? pending)          ; => #t
(Queue? jobs)             ; => #f
(Queue-length pending)    ; => 2
```

`Queue` and `Jobs` are distinct concrete types. The predicate `Queue?`
and accessor `Queue-length` belong to `Queue`. Use
[`queue-length`](#queue-length) with any instance of `QueueOf`.

#### QueueIterator

```scheme def
(defstruct QueueIterator ((q :- QueueOf::template))
  final: #t)
```

`QueueIterator` is the cursor type for consuming a queue.
`QueueIterator?` recognizes the cursor inside the `Iterator` wrapper.

### Implemented interfaces

Every concrete queue implements [`Iterable`](../iter.md#iterable).
Its `iter` method returns a wrapped [`QueueIterator`](#queueiterator),
which implements [`Iterator`](../iter.md#iterator). Each `next!` removes
the front element or returns `#!eof` when the queue is empty.

#### Inspecting and draining a queue

Use [`in-queue`](#in-queue) to inspect the jobs without removing them.
Iterate over `jobs` directly to take each job as work begins.

```scheme
(import :std/iter)

(for/collect (job (in-queue jobs)) job)  ; => (build test deploy)
(queue-length jobs)                     ; => 3
(for/collect (job jobs) job)            ; => (build test deploy)
(dequeue! jobs 'idle)                   ; => idle
```

Direct iteration dequeues each job **before** the loop body runs.
If the body exits early, the remaining jobs are still in the queue.
`in-queue` follows live links. Use `queue->list` if the queue can change
while you process the list.

Use a [channel](../sync/channel.md) for a blocking handoff between threads.

### Procedures

#### dequeue!

```scheme def
(def* {T D} dequeue!
  (((q : (QueueOf T)))
   => (:- T))
  (((q : (QueueOf T)) (default : D))
   => (:- (U T D))))
```

Remove and return the first element. For an empty queue, return `default` if supplied, otherwise raise a `ContextError`.

#### enqueue!

```scheme def
(def {T} (enqueue! (q : (QueueOf T))
                   (v : T))
  => :void)
```

Insert `v` after the current back. The next dequeue returns `v` if the queue was empty.

#### enqueue-front!

```scheme def
(def {T} (enqueue-front! (q : (QueueOf T))
                         (v : T))
  => :void)
```

Make `v` the next value returned by `dequeue!`. Repeated front insertions give a stack.

#### in-queue

```scheme def
(def {T} (in-queue (q : (QueueOf T)))
  => Iterator)
```

Create a cursor at the front in constant time. Finish the traversal before modifying the queue.

#### non-empty-queue?

```scheme def
(def {T} (non-empty-queue? (q : (QueueOf T)))
  => :boolean)
```

Return `#t` if a call to `dequeue!` can take an element, even if that element is `#f`.

#### queue->list

```scheme def
(def {T} (queue->list (q : (QueueOf T)))
  => (:- (List T)))
```

Copy the list spine in linear time. The queue and list still share the elements.

#### queue-empty?

```scheme def
(def {T} (queue-empty? (q : (QueueOf T)))
  => :boolean)
```

Return `#t` when there is no front element.

#### queue-length

```scheme def
(def {T} (queue-length (q : (QueueOf T)))
  => :fixnum)
```

Return the stored count in constant time.

#### queue-peek

```scheme def
(def* {T D} queue-peek
  (((q : (QueueOf T)))
   => (:- T))
  (((q : (QueueOf T)) (default : D))
   => (:- (U T D))))
```

Return the first element without removing it. An empty queue yields `default` or raises a `ContextError` if the default was omitted.

#### queue-remove!

```scheme def
(def {T} (queue-remove! (q       : (QueueOf T))
                        (remove? : (Fn (T) :t)))
  => :boolean)
```

Test elements from front to back. Unlink the first for which `remove?` returns a true value and return `#t`. Return `#f` if none match. The predicate must leave the queue alone.

#### queue-remove-all!

```scheme def
(def {T} (queue-remove-all! (q       : (QueueOf T))
                            (remove? : (Fn (T) :t)))
  => :fixnum)
```

Unlink matching elements in a single forward pass and return the number removed. The survivors keep their order. The predicate must leave the queue alone. If it raises, earlier removals stand.
