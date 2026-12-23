# SQLite

## Overview

Open an SQLite database file or a private in-memory database.
The native build must include SQLite support.

The filename `":memory:"` is useful for a test or a scratch index. Keep that
connection open for as long as you need the data. A second connection using
the same special name starts with an empty database of its own.

```scheme
(import :std/db/sqlite)
```

### An in-memory query

```scheme
(import :std/db/db :std/db/interface)
(def (lookup name)
  (let (db (new-db (sqlite-open ":memory:")))
    (try (db.query "SELECT length(?)" [name])
         (finally (db.close)))))
(lookup "Gerbil")   ; => (6)
```

### Value conversions

Supply one value per parameter to `Statement.bind!`. The driver checks
the count. Use `?` for positional parameters.

| Gerbil value | SQLite storage |
| --- | --- |
| `#f` | NULL |
| Exact integer | INTEGER |
| Other real number | FLOAT |
| String | TEXT |
| `u8vector` | BLOB |

A result column containing SQL NULL becomes `#f`. Blob results are copied
into fresh byte vectors.

## Exports

| Binding | Purpose |
| --- | --- |
| [`sqlite-open`](#sqlite-open) | Open a driver. |

## Reference

### Implemented interfaces

`sqlite-open` returns a [`Driver`](interface.md#driver). Preparing SQL
produces a [`Statement`](interface.md#statement), and the statement's `query`
method returns a [`Query`](interface.md#query). All three implement
[`Closer`](../io.md#closer). A query also implements [`Iterable`](../iter.md#iterable)
so it can supply rows directly to a `for` loop.

### Procedures

#### sqlite-open

```scheme def
(def (sqlite-open (file  : :string)
                  (flags : :fixnum
                         := (fxior SQLITE_OPEN_READWRITE
                                   SQLITE_OPEN_CREATE)))
  => Driver)
```

By default SQLite opens the file for reading and writing and creates it if missing. The optional argument supplies SQLite open flags. Each `":memory:"` connection has a separate lifetime. Close the returned `Driver` directly or through its [DB wrapper](db.md).

When the open fails, it raises an `SQLError` with SQLite's message for the
failed handle, such as `unable to open database file` or `no such access mode:
bogus`, and with the file and the result code as irritants. It closes the failed
handle first.
