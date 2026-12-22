# Prepared statement cache

## Overview

A statement cache belongs to one database connection. Use
[`new-cached-db`](db.md#new-cached-db) for automatic management. The
operations below give explicit control over borrowing and returning.

Keep the SQL text stable across executions and pass changing values as bound
parameters. A loop inserting a thousand rows can then reuse one prepared
statement on that connection.

```scheme
(import :std/db/cache)
```

### Borrowing a statement

```scheme
(import :std/db/interface :std/db/db :std/db/sqlite)
(def (prepare-once)
  (let* ((db (new-db (sqlite-open ":memory:")))
         (cache (StatementCache db))
         (sql "SELECT 1"))
    (try
      (let (stmt (statement-cache-get cache sql))
        (statement-cache-put cache sql stmt)
        (let (again (statement-cache-get cache sql))
          (begin0 (eq? stmt again)
            (statement-cache-put cache sql again))))
      (finally (statement-cache-close cache) (db.close)))))
(prepare-once)   ; => #t
```

Serialize access to the cache and its connection. A borrowed statement
is absent from the table until it is returned.

## Exports

| Binding | Purpose |
| --- | --- |
| [`StatementCache`](#statementcache) | Create a per-connection cache. |
| [`statement-cache-close`](#statement-cache-close) | Close idle statements. |
| [`statement-cache-get`](#statement-cache-get) | Borrow a statement. |
| [`statement-cache-put`](#statement-cache-put) | Return a statement. |

## Reference

### Types and templates

#### StatementCache

```scheme def
(defstruct StatementCache
  ((db    : DB)
   (table : StatementTable))
  constructor: :init!
  final: #t)
```

```scheme def
(StatementCache db)
```

The cache indexes idle statements by SQL text. It holds at most one idle statement per distinct SQL string.

### Procedures

#### statement-cache-close

```scheme def
(def (statement-cache-close (self : StatementCache))
  => :void)
```

Return borrowed statements first. This operation closes the entries and clears the table. The caller still owns the database.

#### statement-cache-get

```scheme def
(def (statement-cache-get (self : StatementCache)
                          (sql  : :string))
  => Statement)
```

Remove the cached statement for this text, or prepare a fresh one on the associated database.

#### statement-cache-put

```scheme def
(def (statement-cache-put (self : StatementCache)
                          (sql  : :string)
                          (stmt : Statement))
  => :void)
```

Reset execution, clear bindings and put the statement back under its original SQL text. Close a displaced idle statement.
