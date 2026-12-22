# Debugging libraries

Use `DBG` to observe values at a particular expression, a heap walk to
inspect a live object graph, or a pair of summaries to measure growth.
For time spent in procedures see the [sampling profiler](../tools/gxprof.md).

Start with the smallest observation that answers the question. A trace can
show which value a function returned. A heap walk can explain why a large
value is still reachable much later.

## Modules

| Import | Use it to |
| --- | --- |
| [`:std/debug/DBG`](debug/DBG.md) | Trace expressions with the runtime's `DBG` macro. Importing the module sets `DBG-printer` to `write`. |
| [`:std/debug/heap`](debug/heap.md) | Count live objects by type, read memory counters or traverse a graph. |
| [`:std/debug/memleak`](debug/memleak.md) | Compare aggregate heap snapshots without retaining the objects being measured. |
| [`:std/debug/threads`](debug/threads.md) | Inspect thread stacks and count pending messages without consuming them. |

When investigating growth, take a baseline after initialization, repeat
the operation under investigation and compare summaries. Keeping the
identity table returned by a full heap walk can itself keep objects alive.
