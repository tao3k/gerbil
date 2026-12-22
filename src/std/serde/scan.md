# Scanning a graph

## Overview

A scan records object identities before writing a graph. Repeated encounters
let the writer distinguish references from first occurrences.

Suppose two lists have a common tail. A scan encounters the head of that tail
twice. The writer can give it an anchor on the first visit and emit a
reference on the second.

```scheme
(import :std/serde/scan)
```

### Tracking identity

```scheme
(import :std/serde/scanner)
(def ctx (ScanContext #t #t #f))
(def item (vector 42))
(scan-object! item ctx)   ; => 0
(scan-object! item ctx)   ; => 0
(reset-scan-ctx! ctx)
```

The constructor takes `allow-cycles?`, `compress?` and `all-slots?`
in that order. The scan assigns identifiers starting at zero. A second
visit to the same object can mark it for an anchor. Two separately
allocated vectors with equal contents have distinct identities.

A scan skips immediate values and returns `-1` for them. With compression
disabled it can also skip objects of a class declared acyclic.
`reset-scan-ctx!` clears all three identity tables and restarts the
counter, preserving the traversal options.

## Exports

| Binding | Description |
| --- | --- |
| [`ObjectIds`](#objectids) | Associate objects with numeric identifiers. |
| [`ObjectScanner`](#objectscanner) | Visit the children of a value. |
| [`ScanContext`](#scancontext) | Track first visits, anchors and values already written. |
| [`acyclic-object?`](#acyclic-object) | Test for an immediate value or a class marked acyclic. |
| [`apply-object-scanner`](#apply-object-scanner) | Invoke the scanner for the current value. |
| [`reset-scan-ctx!`](#reset-scan-ctx) | Clear the traversal state while keeping the options. |
| [`scan-object!`](#scan-object) | Visit an object and return its identifier or `-1`. |

See also [Serialization](../serde.md).

## Reference

### Types and templates

#### ObjectIds

```scheme def
(definstance ObjectIds (Table :t :fixnum))
```

Associates objects with traversal identifiers so the writer can recognize repeated
visits.

#### ObjectScanner

```scheme def
(interface ObjectScanner
  (scan! (ctx  :  ScanContext)
         (path :^ List))
  => :void)
```

Tracks an object graph before writing so that shared values can be represented by
references.

#### ScanContext

```scheme def
(defstruct ScanContext
  ((written       :- ObjectIds)
   (scanned       :- ObjectIds)
   (anchors       :- ObjectIds)
   (next          :- :fixnum)
   (allow-cycles? :- :boolean)
   (compress?     :- :boolean)
   (all-slots?    :- :boolean))
  constructor: :init!
  final: #t)
```

All three indexes use object identity. Cycles need anchors, as do repeated
objects when compression is enabled.

### Procedures

#### acyclic-object?

```scheme def
(def (acyclic-object? obj))
```

Test whether the value is immediate or its class declares it acyclic. This test
does not walk the graph.

#### apply-object-scanner

```scheme def
(def (apply-object-scanner obj
                           (ctx  :  ScanContext)
                           (path :^ List))
  => :void)
```

Run the scanner for the object in the current traversal context.

#### reset-scan-ctx!

```scheme def
(def (reset-scan-ctx! (ctx : ScanContext)))
```

Clear per-traversal state before scanning a new root.

#### scan-object!

```scheme def
(def (scan-object! obj
                   (ctx     :  ScanContext)
                   (path [] :^ List))
  => :fixnum)
```

Visit an object and record the information needed to emit anchors and references.
