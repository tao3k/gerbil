# Query iterators

## Overview

Adapt a database [query](interface.md#query) to the iteration protocol.
Application code can normally iterate over the query directly.

Iteration starts the query and fetches one row per step. Reaching the end
closes the query. If the consumer may stop after the first match, arrange to
close it on the early return as well.

```scheme
(import :std/db/query)
```

### Collecting a column

```scheme
(import :std/db/sqlite :std/db/interface :std/iter)
(def (one (driver : Driver))
  (let (stmt (driver.prepare "SELECT 1"))
    (try (for/collect (row (new-query-iterator (stmt.query))) row)
         (finally (stmt.close)))))
(def driver (sqlite-open ":memory:"))
(def rows (try (one driver) (finally (Driver-close driver))))
rows   ; => (1)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`new-query-iterator`](#new-query-iterator) | Start a query and iterate over its rows. |

## Reference

### Implemented interfaces

The cursor returned by `new-query-iterator` implements
[`Iterator`](../iter.md#iterator). It closes the query when it reaches
end of input. Close the query explicitly if you leave the loop early.

### Procedures

#### new-query-iterator

```scheme def
(def (new-query-iterator (query : Query))
  => Iterator)
```

Call `start!` immediately. Each step calls `fetch!` and returns the current row. On `#!eof` the iterator closes the query. Arrange explicit cleanup if the consumer can stop early.
