# Connection pools

## Overview

Lease connections created by a common procedure. A pool limits concurrent
use and reuses idle connections. It does not reset transaction state.

Keep a lease for the entire transaction so all statements run on the same
connection. Return a healthy connection to the pool. Release a broken one to
discard it.

```scheme
(import :std/db/connpool)
```

### Leasing a connection

The connection factory runs on demand. A client must return or release
each lease exactly once. This example discards the connection on failure.

```scheme
(import :std/db/interface :std/db/sqlite)
(def (with-driver pool use)
  (let (conn (connection-pool-get pool))
    (try
      (begin0 (use conn) (connection-pool-put pool conn))
      (catch (e)
        (connection-pool-release pool conn)
        (raise e)))))
(def pool (make-connection-pool (lambda () (sqlite-open ":memory:")) 2))
(try (with-driver pool Driver?) (finally (connection-pool-close pool)))
```

Each SQLite in-memory connection has its own data. Use a shared database
file if the clients need to see the same tables.

## Exports

| Binding | Purpose |
| --- | --- |
| [`ConnectionPool`](#connectionpool), [`ConnectionPool?`](#connectionpool), [`make-connection-pool`](#connectionpool) | Create a pool. |
| [`connection-pool-close`](#connection-pool-close) | Shut down the pool. |
| [`connection-pool-get`](#connection-pool-get) | Acquire a connection. |
| [`connection-pool-put`](#connection-pool-put) | Return a healthy connection. |
| [`connection-pool-release`](#connection-pool-release) | Discard a connection. |

## Reference

### Types and templates

#### ConnectionPool

```scheme def
(defstruct ConnectionPool
  ((connect :- :procedure)
   (mx      :- :mutex)
   (cv      :- :condvar)
   (conns   :- List)
   (out     :- List)
   (closed? :- :boolean)
   (max     :? :fixnum))
  constructor: :init!
  final: #t)
```

```scheme def
(def (make-connection-pool (connect : :procedure) (max :? :fixnum := #f))
  => ConnectionPool)
```

`connect` is a zero-argument procedure returning a `Driver`. Supply a positive limit or leave `max` at `#f` for an unbounded pool. The constructor creates no connections.

### Procedures

#### connection-pool-close

```scheme def
(def (connection-pool-close (cp : ConnectionPool))
  => :void)
```

Close **both idle and checked-out connections** and wake all waiters. Stop clients before closing the pool. Repeated closes have no effect.

#### connection-pool-get

```scheme def
(def (connection-pool-get (cp : ConnectionPool)
                          (timeo : :t := !NoTimeout))
  => Driver)
```

Take an idle connection or create one while below the limit. Otherwise wait for a return or release. A [timeout](../time/timeout.md) limits the wait for capacity. A closed pool raises an I/O closed error.

#### connection-pool-put

```scheme def
(def (connection-pool-put (cp : ConnectionPool) (conn : Driver))
  => :void)
```

Return `conn` to the idle list and signal a waiter. Close it if the pool is already closed. End any transaction before returning the connection.

#### connection-pool-release

```scheme def
(def (connection-pool-release (cp : ConnectionPool) (conn : Driver))
  => :void)
```

Remove the lease, wake a waiter and close the connection. The next acquisition can create a replacement.
