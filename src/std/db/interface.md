# SQL interfaces

## Overview

A driver prepares statements. A database adds transactions and convenience
operations for complete result sets. A statement can produce a query that
yields rows incrementally.

The lifetime of a result matters when choosing an API. A collected result can
outlive the connection. When fetching rows incrementally, keep the query and
its statement open until the consumer finishes.

```scheme
(import :std/db/interface)
```

### Streaming a result

With [SQLite](sqlite.md) enabled, the example prepares one statement and
binds a parameter. The query stays inside the lifetime of the statement.

```scheme
(import :std/db/sqlite :std/iter)
(def (read-rows (driver : Driver))
  (let (stmt (driver.prepare "SELECT ? AS n UNION ALL SELECT 7 ORDER BY n"))
    (try
      (stmt.bind! [2])
      (for/collect (row (stmt.query)) row)
      (finally (stmt.close)))))
(def (sample)
  (let (driver (sqlite-open ":memory:"))
    (try (read-rows driver)
         (finally (driver.close)))))
(sample)    ; => (2 7)
```

An explicit `prepare` hands ownership of the statement to the caller.
Close outstanding queries before closing their statement, and close
statements before closing the driver. If a loop can exit early, bind the
query to a local name and close it in a `finally` clause.

## Exports

| Binding | Purpose |
| --- | --- |
| [`DB`](#db) | Execute statements and manage transactions. |
| [`Driver`](#driver) | Prepare a statement. |
| [`Query`](#query) | Fetch rows and column metadata. |
| [`SQLError`](#sqlerror), [`SQLError?`](#sqlerror), [`sql-error?`](#sqlerror) | Identify a database error. |
| [`Statement`](#statement) | Bind and execute prepared SQL. |
| [`raise-sql-error`](#raise-sql-error) | Report a database error. |

## Reference

### Types and templates

#### DB

```scheme def
(interface (DB Driver)
  (exec! (sql : :string) (args : List)) => :void
  (query (sql : :string) (args : List)) => List
  (begin!) => :void
  (commit!) => :void
  (abort!) => :void)
```

[Wrap a driver](db.md) to use these methods. Pass `[]` when there are no
parameters. `exec!` discards the result and `query` collects all rows into
a list. For a large result use `prepare` and iterate over a `Query`.
`begin!` starts a transaction on this connection. End it with `commit!` on
success or `abort!` to roll back. The connection remains open.

#### Driver

```scheme def
(interface (Driver Closer)
  (prepare (sql : :string)) => Statement)
```

The driver owns the open connection. `prepare` compiles SQL and returns a fresh [Statement](#statement). The inherited `close` releases the connection.

#### Query

```scheme def
(interface (Query Iterable Closer)
  (start!) => :void
  (fetch!) => :t
  (row) => :t
  (columns) => :t)
```

Iteration starts the query. For manual traversal call `start!` once,
then `fetch!` until it returns `#!eof`. Read `row` after each successful
fetch. One column yields a scalar, multiple columns yield a vector and
zero columns yield `#!void`. `columns` provides the corresponding metadata.
A scalar `#f` can be a valid row.

#### SQLError

```scheme def
(deferror-class SQLError () sql-error?)
```

Use `sql-error?` to recognize this error in an exception handler. Argument and resource errors can also propagate independently.

#### Statement

```scheme def
(interface (Statement Closer)
  (bind! (args : List)) => :void
  (exec!) => :void
  (query) => Query
  (reset!) => :void
  (clear!) => :void)
```

`bind!` takes a list in parameter order. Use `exec!` for a command or
`query` for a result cursor. `reset!` resets execution and `clear!` clears
parameter bindings. Close the statement when finished. Parameter syntax
and conversions are driver-specific.

### Macros

#### raise-sql-error

```scheme def
(raise-sql-error where what irritants ...)
```

Raise an `SQLError` with a source, message and any additional diagnostic values.
