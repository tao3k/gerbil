# Thread synchronization

Choose a channel to move data between threads, a completion to signal
a single outcome, or a work group to distribute jobs. For state that must
remain shared, choose a lock according to the work done inside it.

For example, a pool of workers can take requests from a channel. Each request
can carry a completion that returns its result to the submitting thread. The
two directions have different delivery requirements.

## Modules

| Import | Use it to |
| --- | --- |
| [`:std/sync/channel`](sync/channel.md) | Send values between producers and consumers with optional capacity limits. |
| [`:std/sync/completion`](sync/completion.md) | Wait for a result or an exception. |
| [`:std/sync/wg`](sync/wg.md) | Run jobs on a group of workers. |
| [`:std/sync/threads`](sync/threads.md) | Join workers and operate on processors and thread groups. |
| [`:std/sync/barrier`](sync/barrier.md) | Wait until a group of participants reaches a common point. |
| [`:std/sync/atom`](sync/atom.md) | Coordinate updates to a shared value. |
| [`:std/sync/rwlock`](sync/rwlock.md) | Allow concurrent readers and exclusive writers. |
| [`:std/sync/spinlock`](sync/spinlock.md) | Protect short critical sections with a spin lock. |

## Queue or channel?

A [queue](struct/queue.md) stores elements and reports an empty state
immediately. A channel can suspend a receiver until a message arrives.
A capacity limit also lets a slow receiver exert back pressure on a producer.
Use [timeouts](time/timeout.md) when a wait must have a deadline.
