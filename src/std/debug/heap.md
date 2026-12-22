# Heap diagnostics

Inspect the objects reachable from a root, count them by type or report
the garbage collector’s memory counters. Use the still-object queries to
investigate objects that the collector keeps at fixed addresses.

Start at an object you expect to live for a long time, such as a service
registry. Following its outgoing references can reveal why a completed request
is still reachable.

```scheme
(import :std/debug/heap)
```

Heap inspection allocates and observes a changing process. It is a debugging
operation, not an atomic heap snapshot. A returned identity set or object vector
retains its objects: discard it after inspection. Use aggregate summaries from
[memleak](memleak.md) for repeated leak observations.

## Exports

| Binding | Purpose |
| --- | --- |
| [`count-still`](#count-still) | Still/refcounted object counts. |
| [`dump-heap-stats!`](#dump-heap-stats) | Collect GC and print a report. |
| [`heap-type-stats`](#heap-type-stats) | Reachable-object counts by class identifier. |
| [`memory-usage`](#memory-usage) | Process GC byte counters. |
| [`still-objects`](#still-objects), [`still-objects/refcount`](#still-objects) | Vectors of still objects. |
| [`walk-heap!`](#walk-heap) | Visit a graph and return its identity set. |

## Reference

### Procedures

#### count-still

```scheme def
(def (count-still)
  => (Values :fixnum :fixnum))
```

Returns two values: all still objects and those with a positive native reference
count. On SMP builds, workers sample each processor's local list using
[`on-all-processors`](../sync/threads.md#on-all-processors).

#### dump-heap-stats!

```scheme def
(def (dump-heap-stats! (port : :port := (current-error-port)))
  => :void)
```

Takes an optional output port (default current error), runs GC, then prints memory,
still-object and class-count summaries. The port is borrowed.

#### heap-type-stats

```scheme def
(def (heap-type-stats)
  => (Values :fixnum HashTable))
```

Returns two values: the number of reachable heap objects and a hash table mapping
class identifiers to counts. It does not retain the visited object set.

#### memory-usage

```scheme def
(def (memory-usage)
  => List)
```

Returns an alist of exact byte counts: `gc-heap-size`, cumulative `gc-alloc`,
`gc-live`, `gc-movable`, and `gc-still`. Live counts reflect the last collection.

#### still-objects

```scheme def
(def (still-objects)
  => :vector)
(def (still-objects/refcount)
  => :vector)
```

`still-objects` returns a vector of still objects; `still-objects/refcount` restricts
it to native-refcounted objects. These vectors retain the objects they contain.

#### walk-heap!

```scheme def
(def (walk-heap! walk: (walk :? :procedure := #f)
                 root: (root : :t := #f))
  => HashTable)
```

`walk:` accepts an optional visitor `(container index object)`. Returning `#f`
continues, `absent-obj` skips recursion into that object, and another true value
stops the current traversal. `root:` restricts traversal to a supplied object;
the default traverses interned symbols, global values, keywords and refcounted
still objects. Returns an identity hash table of visited heap objects. Cycles are
visited once; the traversal's own identity table is excluded.
