# SQL databases

## Overview

Import `:std/db` for the common interfaces, connection wrappers, statement
cache, schema helper and connection pool. Choose a driver separately.

A useful way to try the API is to create an in-memory SQLite database,
initialize it with `exec-schema!` and run a query. The same database interface
lets a service work with a PostgreSQL connection.

```scheme
(import :std/db)
```

### From a driver to rows

[SQLite](db/sqlite.md) opens a database file or a private in-memory database.
[PostgreSQL](db/postgresql.md) connects to a server. Both produce a `Driver`.
The following example needs a build with SQLite support.

```scheme
(import :std/db/sqlite)

(def (sample)
  (let (db (new-db (sqlite-open ":memory:")))
    (try
      (db.exec! "CREATE TABLE books (title TEXT)" [])
      (db.exec! "INSERT INTO books VALUES (?)" ["The Little Schemer"])
      (db.query "SELECT title FROM books" [])
      (finally (db.close)))))
(sample)   ; => ("The Little Schemer")
```

`DB.query` collects the entire result. For a large result, prepare a
statement and [iterate over its query](db/interface.md#streaming-a-result)
while the statement is open. Driver authors can adapt a query with
[`new-query-iterator`](db/query.md).

### Key-value stores

[LevelDB](https://git.cons.io/mighty-gerbils/gerbil-leveldb) and
[LMDB](https://git.cons.io/mighty-gerbils/gerbil-lmdb) are separate
packages with their own APIs.

## Exports

| Bindings | Purpose |
| --- | --- |
| [`Driver`](db/interface.md#driver), [`DB`](db/interface.md#db), [`Statement`](db/interface.md#statement), [`Query`](db/interface.md#query) | Prepare SQL, bind parameters, execute commands and read rows. |
| [`SQLError`, `sql-error?`](db/interface.md#sqlerror), [`raise-sql-error`](db/interface.md#raise-sql-error) | Identify and report SQL errors. |
| [`new-db`](db/db.md#new-db), [`new-cached-db`](db/db.md#new-cached-db) | Wrap a driver with optional statement reuse. |
| [`StatementCache`](db/cache.md#statementcache), [`statement-cache-get`](db/cache.md#statement-cache-get), [`statement-cache-put`](db/cache.md#statement-cache-put), [`statement-cache-close`](db/cache.md#statement-cache-close) | Manage prepared statements for one connection. |
| [`exec-schema!`](db/schema.md#exec-schema) | Execute simple schema scripts. |
| [`ConnectionPool`, `make-connection-pool`](db/connpool.md#connectionpool), [`connection-pool-get`](db/connpool.md#connection-pool-get), [`connection-pool-put`](db/connpool.md#connection-pool-put), [`connection-pool-release`](db/connpool.md#connection-pool-release), [`connection-pool-close`](db/connpool.md#connection-pool-close) | Lease connections across threads. |
