# Directed acyclic graphs

## Overview

Traverse a directed graph depth first and compute one result per reachable
node. Supply a function describing the outgoing edges. The graph can stay in
its original representation.

In a build graph, two targets may depend on the same library. With `walk-dag`
the library contributes to both results, but the traversal computes its result
only once. The same pattern works for shared subexpressions in a syntax tree.

```scheme
(import :std/struct/dag)
```

### Computing dependency depth

Both targets depend on `core`. Its result is computed once, even though
two edges lead to it. A leaf has depth zero.

```scheme def
(def (dependencies node)
  (case node
    ((app) ['cli 'db])
    ((cli db) ['core])
    (else [])))

(def (depth node edges depths)
  (if (null? depths) 0 (1+ (apply max depths))))

(def (build-depth targets)
  (walk-dag (lambda (visit) (map visit targets))
            arrows: dependencies
            synthetic-attribute: depth))

(build-depth ['app 'db])  ; => (2 1)
```

The memo table belongs to a single call. Nodes compare by `equal?`.
Small identifiers keep hashing cheap even for a graph with large subtrees.

## Exports

| Binding | Purpose |
| --- | --- |
| [`walk-dag`](#walk-dag) | Visit nodes and combine results. |

## Reference

### Procedures

#### walk-dag

```scheme def
(def (walk-dag (walk : :procedure)
               arrows: (arrows : :procedure)
               arrow-target: (arrow-target : :procedure := identity)
               synthetic-attribute: (synthetic-attribute : :procedure := true)
               register-arrow: (register-arrow : :procedure := void)))
```

`walk-dag` calls `(walk visit)` and returns its result. Call `visit` on
one root or on several roots to share the memo table. For each new node
the traversal proceeds as follows.

1. `(arrows node)` supplies a list of outgoing edges.
2. For each edge, `(register-arrow node edge)` runs before visiting
   `(arrow-target edge)`. By default an edge is the target itself.
   Registration runs even when the target already has a cached result.
3. `(synthetic-attribute node edges results)` combines the node, its edges
   and their corresponding results in order. The default yields `#t`.
   Subsequent visits return this value directly.

An edge to a node on the current path raises a `ContractViolation` with
the node and path. A shared descendant outside that path is valid.
