# Heap growth summaries

`:std/debug/memleak` produces aggregate heap snapshots and differences without
retaining the object graphs inspected by [heap](heap.md).

## Exports

| Export | Description |
| --- | --- |
| [HeapSummary](#heapsummary) | Typed aggregate counters and count tables. |
| [heap-summary](#heap-summary) | Collect GC and aggregate memory/object/frame counts. |
| [heap-summary-delta](#heap-summary-delta) | Difference between two summaries. |
| [dump-heap-summary!](#dump-heap-summary) | Print nonzero counters. |
| [watch-heap!](#watch-heap) | Repeated local sampling with configurable waits. |

Growing counts identify candidates for investigation; they do not establish that
an object is leaked. Sampling itself allocates. Repeated remote observations are
available through the [REPL frontend](../ensemble/client/repl.md).

## Reference

### HeapSummary

`(HeapSummary memory objects still refcounted heap frames)` constructs a summary.
The named fields are `memory` (the GC byte-counter alist), `objects`, `still`, and
`refcounted` (fixnum counts), and `heap` and `frames` (identity hash tables of
class identifiers and frame creator names to counts). Deltas use the same type
and may contain negative counts. The struct supports serde serialization and
validates its field contracts on deserialization.

### heap-summary

Returns a `HeapSummary` containing aggregate counters and count tables. Forces
GC before inspecting the heap.

### heap-summary-delta

Takes old and new summaries and returns a summary-shaped difference. Includes
negative counts for classes and frame creators absent from the new snapshot.

### dump-heap-summary!

Takes a summary and an optional borrowed port (default current error). Prints
nonzero counters, sorting heap and frame counts by descending signed count.

### watch-heap!

Takes an optional borrowed port and keywords `delay:` (60 seconds), `period:`
(900 seconds), and `dump:` (the default formatter). Prints the initial summary
and then deltas. `stop?:` is a predicate checked before each sample; `wait:` can
replace `thread-sleep!` with a cooperatively cancellable wait. Retains only the
previous aggregate summary. A sample in progress completes before stopping.
