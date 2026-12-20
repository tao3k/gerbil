# Heap diagnostics

`:std/debug/heap` ports the Gambit heap and still-object diagnostics to v0.19.

## Exports

| Export | Description |
| --- | --- |
| [memory-usage](#memory-usage) | Process GC byte counters. |
| [heap-type-stats](#heap-type-stats) | Reachable-object counts by class identifier. |
| [dump-heap-stats!](#dump-heap-stats) | Collect GC and print a report. |
| [walk-heap!](#walk-heap) | Visit a graph and return its identity set. |
| [count-still](#count-still) | Still/refcounted object counts. |
| [still-objects, still-objects/refcount](#still-objects) | Vectors of still objects. |

Heap inspection allocates and observes a changing process. It is a debugging
operation, not an atomic heap snapshot. A returned identity set or object vector
retains its objects: discard it after inspection. Use aggregate summaries from
[memleak](memleak.md) for repeated leak observations.

## Reference

### memory-usage

Returns an alist of exact byte counts: `gc-heap-size`, cumulative `gc-alloc`,
`gc-live`, `gc-movable`, and `gc-still`. Live counts reflect the last collection.

### heap-type-stats

Returns two values: the number of reachable heap objects and a hash table mapping
class identifiers to counts. It does not retain the visited object set.

### dump-heap-stats!

Takes an optional output port (default current error), runs GC, then prints memory,
still-object and class-count summaries. The port is borrowed.

### walk-heap!

`walk:` accepts an optional visitor `(container index object)`. Returning `#f`
continues, `absent-obj` skips recursion into that object, and another true value
stops the current traversal. `root:` restricts traversal to a supplied object;
the default traverses interned symbols, global values, keywords and refcounted
still objects. Returns an identity hash table of visited heap objects. Cycles are
visited once; the traversal's own identity table is excluded.

### count-still

Returns two values: all still objects and those with a positive native reference
count. On SMP builds, workers sample each processor's local list using
[`on-all-processors`](../sync/threads.md#on-all-processors).

### still-objects

`still-objects` returns a vector of still objects; `still-objects/refcount` restricts
it to native-refcounted objects. These vectors retain the objects they contain.
