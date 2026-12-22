# Executing SQL schemas

## Overview

Execute a simple script of table and index definitions on an open database.
This operation is also available through [`:std/db`](../db.md).

A test fixture can open a fresh in-memory SQLite database and run
`exec-schema!` before loading test data. Create tables before the indexes that
refer to them, since the script runs in order.

```scheme
(import :std/db/schema)
```

### Initializing a database

```scheme
(import :std/db/db :std/db/interface :std/db/sqlite)
(def (initialize)
  (let (db (new-db (sqlite-open ":memory:")))
    (try
      (exec-schema! db "CREATE TABLE tags (name TEXT); CREATE INDEX ix ON tags(name);")
      (db.query "SELECT count(*) FROM tags" [])
      (finally (db.close)))))
(initialize)   ; => (0)
```

For longer scripts, [`include-text`](../text/include.md) can embed a file
at expansion time. Keep application values in bound parameters.

## Exports

| Binding | Purpose |
| --- | --- |
| [`exec-schema!`](#exec-schema) | Execute statements in order. |

## Reference

### Procedures

#### exec-schema!

```scheme def
(def (exec-schema! (db : DB)
                   (schema : :string))
  => :void)
```

Split on semicolons, strip full-line `--` comments from each fragment,
trim whitespace and skip empty fragments. Each remaining statement runs
with no parameters. A semicolon inside a literal, a comment or a compound
statement such as a trigger will also split the input. Block comments are
left in place.

The caller owns synchronization and transaction boundaries. The first
exception stops execution. For atomic setup, begin a transaction before
the call, commit on success and roll back on failure.
