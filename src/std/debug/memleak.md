# Heap growth summaries

`:std/debug/memleak` produces aggregate heap snapshots and differences without
retaining the object graphs inspected by [heap](heap.md).

Warm up the application, take a snapshot, then repeat a fixed workload before
taking another. Compare successive differences to distinguish one-time
initialization from a group of objects that keeps growing.

```scheme
(import :std/debug/memleak)
```

Growing counts identify candidates for investigation; they do not establish that
an object is leaked. Sampling itself allocates. Repeated remote observations are
available through the [REPL frontend](../ensemble/client/repl.md).

## Exports

| Binding | Purpose |
| --- | --- |
| [`HeapSummary`](#heapsummary) | Typed aggregate counters and count tables. |
| [`dump-heap-summary!`](#dump-heap-summary) | Print nonzero counters. |
| [`heap-summary`](#heap-summary) | Collect GC and aggregate memory/object/frame counts. |
| [`heap-summary-delta`](#heap-summary-delta) | Difference between two summaries. |
| [`watch-heap!`](#watch-heap) | Repeated local sampling with configurable waits. |

## Reference

### Types and templates

#### HeapSummary

```scheme def
(defstruct HeapSummary
  ((memory     : List)
   (objects    : :fixnum)
   (still      : :fixnum)
   (refcounted : :fixnum)
   (heap       : HashTable)
   (frames     : HashTable))
  final: #t)
```

`(HeapSummary memory objects still refcounted heap frames)` constructs a summary.
The named fields are `memory` (the GC byte-counter alist), `objects`, `still`, and
`refcounted` (fixnum counts), and `heap` and `frames` (identity hash tables of
class identifiers and frame creator names to counts). Deltas use the same type
and may contain negative counts. The struct supports serde serialization and
validates its field contracts on deserialization.

### Procedures

#### dump-heap-summary!

```scheme def
(def (dump-heap-summary! (summary : HeapSummary)
                         (port : :port := (current-error-port)))
  => :void)
```

Takes a summary and an optional borrowed port (default current error). Prints
nonzero counters, sorting heap and frame counts by descending signed count.

#### heap-summary

```scheme def
(def (heap-summary)
  => HeapSummary)
```

Returns a `HeapSummary` containing aggregate counters and count tables. Forces
GC before inspecting the heap.

#### heap-summary-delta

```scheme def
(def (heap-summary-delta (old : HeapSummary)
                         (new : HeapSummary))
  => HeapSummary)
```

Takes old and new summaries and returns a summary-shaped difference. Includes
negative counts for classes and frame creators absent from the new snapshot.

#### watch-heap!

```scheme def
(def (watch-heap! (port : :port := (current-error-port))
                  delay: (initial-delay : :real := 60)
                  period: (period : :real := (* 60 15))
                  dump: (dump! : :procedure := dump-heap-summary!)
                  stop?: (stop? : :procedure := (lambda () #f))
                  wait: (wait : :procedure := thread-sleep!))
  => :void)
```

Takes an optional borrowed port and keywords `delay:` (60 seconds), `period:`
(900 seconds), and `dump:` (the default formatter). Prints the initial summary
and then deltas. `stop?:` is a predicate checked before each sample; `wait:` can
replace `thread-sleep!` with a cooperatively cancellable wait. Retains only the
previous aggregate summary. A sample in progress completes before stopping.
