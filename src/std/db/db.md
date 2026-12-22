# Database connections

## Overview

Wrap an open [driver](interface.md#driver) in a `DB` to execute commands,
collect query results and manage transactions. Closing the wrapper also
closes its driver.

For a command-line tool that executes a handful of statements, wrap the driver
with `new-db`. For a service that repeats the same parameterized queries,
`new-cached-db` keeps prepared statements available between requests.

```scheme
(import :std/db/db)
```

### Reusing a statement

```scheme
(import :std/db/sqlite :std/db/interface)
(def (squares)
  (let (db (new-cached-db (sqlite-open ":memory:")))
    (try
      (db.exec! "CREATE TABLE t (x INTEGER)" [])
      (for-each (lambda (x) (db.exec! "INSERT INTO t VALUES (?)" [x])) [2 3])
      (db.query "SELECT x*x FROM t ORDER BY x" [])
      (finally (db.close)))))
(squares)   ; => (4 9)
```

The SQL string stays constant across the two insertions. Changing a
parameter reuses the same cache entry. Generating new SQL text for every
call would populate a separate entry for each distinct string.

## Exports

| Binding | Purpose |
| --- | --- |
| [`new-cached-db`](#new-cached-db) | Cache prepared statements by SQL text. |
| [`new-db`](#new-db) | Wrap an open driver. |

## Reference

### Implemented interfaces

Both constructors return a [`DB`](interface.md#db). Through
[`Driver`](interface.md#driver) it supports `prepare`, and through
[`Closer`](../io.md#closer) it owns the lifetime of the connection.

### Procedures

#### new-cached-db

```scheme def
(def (new-cached-db (driver : Driver))
  => DB)
```

On successful completion of `exec!` or `query`, reset the statement and return it to the [cache](cache.md). A failed operation closes the borrowed statement. Explicit `prepare` still returns a caller-owned statement. Serialize access to this connection.

#### new-db

```scheme def
(def (new-db (driver : Driver))
  => DB)
```

`exec!` and `query` prepare a statement for each call and close it afterwards. Transaction control statements are retained on the connection.
