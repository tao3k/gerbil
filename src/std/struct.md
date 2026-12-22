# Data structures

Choose a collection by the operation that determines its order. A work
queue gives you the next job in arrival order, a priority queue chooses by
a key, and an LRU cache changes order even on a successful read.

Import individual modules under `:std/struct`. For example, a scheduler
can use a FIFO for ready jobs and a heap for deferred jobs.

```scheme
(import :std/struct/queue :std/struct/pqueue)

(definstance Ready (QueueOf :symbol))
(definstance Timers (PQueueOf (Pair :fixnum :symbol) :fixnum))
(def ready (Ready))
(def timers (Timers car))
(pqueue-push! timers (cons 12 'report))
(pqueue-push! timers (cons 8 'poll))
(enqueue! ready (cdr (pqueue-pop! timers)))
(dequeue! ready)       ; => poll
(pqueue-peek timers)   ; => (12 . report)
```

## Choosing a module

| Module | Use it for | Cost or constraint |
| --- | --- | --- |
| [`:std/struct/queue`](struct/queue.md) | FIFO queues and stacks | Constant-time insertion at either end and removal at the front. |
| [`:std/struct/deque`](struct/deque.md) | Work at both ends | Constant-time insertion and removal at either end. |
| [`:std/struct/pqueue`](struct/pqueue.md) | Scheduling by priority | Compute the priority on insertion. Pop in logarithmic time. |
| [`:std/struct/lru`](struct/lru.md) | Bounded caches | Lookup promotes an entry. Eviction removes the least recently used entry. |
| [`:std/struct/rbtree`](struct/rbtree.md) | Ordered maps with multiple versions | Copy in constant time and update in logarithmic time. |
| [`:std/struct/option`](struct/option.md) | Distinguishing absence from a present `#f` | Wrap a present value in `Some`. |
| [`:std/struct/dag`](struct/dag.md) | Traversing dependencies shared by several roots | Compute a result once per distinct node. Cycles raise an error. |

## Types and iteration

The default instances work without declarations. For example, `(Queue)`
accepts arbitrary elements. Declare a named instance such as `Ready` when
an element contract matters. The same `enqueue!` and `dequeue!` procedures
work with both queues. See [type templates](../guide/type-system.md) for
the relationship between a template and its instances.

Direct [iteration](iter.md) over any of the three queues **removes**
each element as it is fetched. Choose the iterator explicitly to keep the
contents.

| Collection | Direct iteration | Non-consuming alternative |
| --- | --- | --- |
| Queue | Front first | `in-queue` follows live links. `queue->list` takes a snapshot. |
| Deque | Front first | `in-deque-front` and `in-deque-back` traverse a copy. |
| Priority queue | Highest precedence first | `in-pqueue` traverses a copy. `pqueue->list` returns heap order. |

For a queue shared between producers and consumers, see
[channels](sync/channel.md). They provide synchronization and a way to
signal that no more elements will arrive.
