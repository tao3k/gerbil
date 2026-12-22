# Read/Write Locks

The `:std/sync/rwlock` module provides an implementation of read/write locks.
The implementation queues additional readers when there are writers
waiting, so that no new readers will acquire the lock until all
writers are done.  This ensures that writers cannot be starved, which
is a very important property for read/write locks.

An `RWLock` implements the `Locker` interface, so it can be passed as the
`lock:` argument of `make-hash-table` to make a hash table that
readers can share.

For a shared index, hold a read lock while looking up an entry and a write
lock while replacing it. Several lookups can proceed together. Keep expensive
preparation outside the write lock so readers can continue using the old
index.

```scheme
(import :std/sync/rwlock)
```

## Migration notes

In v0.19 it moved from `:std/misc/rwlock`; the predicate is now `RWLock?`.

## Exports

| Binding | Purpose |
| --- | --- |
| [`RWLock`](#rwlock), [`RWLock?`](#rwlock-1), [`make-rwlock`](#make-rwlock) | Construct and recognize a reader/writer lock. |
| [`do-with-read-lock`](#do-with-read-lock-do-with-write-lock), [`do-with-write-lock`](#do-with-read-lock-do-with-write-lock) | Protect an expression. |
| [`do-with-rwlock`](#do-with-rwlock) | Pair lock and unlock operations. |
| [`rwlock-read-lock!`](#rwlock-read-lock) | Acquire a shared lock. |
| [`rwlock-read-unlock!`](#rwlock-read-unlock) | Release a shared lock. |
| [`rwlock-write-lock!`](#rwlock-write-lock) | Acquire an exclusive lock. |
| [`rwlock-write-unlock!`](#rwlock-write-unlock) | Release an exclusive lock. |
| [`with-read-lock`](#with-read-lock) | Run a thunk with shared access. |
| [`with-write-lock`](#with-write-lock) | Run a thunk with exclusive access. |

## Reference

### Types and templates

#### RWLock

```scheme def
(defstruct RWLock ((mx              :- :mutex)
                   (rcv             :- :condvar)
                   (wcv             :- :condvar)
                   (readers         :- :fixnum)
                   (writer          :- :thread)
                   (writers-waiting :- :fixnum))
  final: #t
  constructor: :init!)
```

A reader/writer lock permits concurrent readers or one exclusive writer.

##### make-rwlock
```scheme def
(def (make-rwlock (name 'rwlock)) => RWLock)
```

Creates a (named) read-write lock.

::: tip Examples:
```scheme
> (def h (make-hash-table lock: (make-rwlock)))
> (hash-put! h 'a 1)
> (hash-ref h 'a)
1
```
:::

##### RWLock?
```scheme def
(RWLock? obj)
```

Type predicate for rwlocks.

::: tip Examples:
```scheme
> (RWLock? (make-rwlock))
#t
> (RWLock? (make-mutex))
#f
```
:::

### Implemented interfaces

`RWLock` implements `Locker`. The read and write operations below let a caller
choose between shared and exclusive access.

### Macros

#### do-with-read-lock, do-with-write-lock
```scheme def
(do-with-read-lock rwlock expr)
(do-with-write-lock rwlock expr)
```

Macro versions of `with-read-lock` and `with-write-lock`: evaluate `expr`
while holding the lock, without allocating a thunk.

::: tip Examples:
```scheme
> (def rw (make-rwlock))
> (do-with-read-lock rw (+ 1 2))
3
> (try (do-with-write-lock rw (error "oops"))
    (catch (e) (displayln "caught")))
caught
> (do-with-write-lock rw 'unlocked-after-error)
unlocked-after-error
```
:::

#### do-with-rwlock
```scheme def
(do-with-rwlock rwlock expr lock! unlock!)
```

The macro behind `do-with-read-lock` and `do-with-write-lock`: calls `(lock! rwlock)`,
evaluates `expr`, then calls `(unlock! rwlock)`, also when `expr` raises.

### Procedures

#### rwlock-read-lock!

```scheme def
(def (rwlock-read-lock! (rw : RWLock)))
```

Acquires a read lock on `rwlock`; multiple readers can acquire the read lock simultaneously.

#### rwlock-read-unlock!

```scheme def
(def (rwlock-read-unlock! (rw : RWLock)))
```

Releases a read lock on `rwlock`.
Raises a `ContextError` if `rwlock` is not read locked.

#### rwlock-write-lock!

```scheme def
(def (rwlock-write-lock! (rw : RWLock)))
```

Acquires an exclusive write lock on `rwlock`.

::: tip Examples:
```scheme
> (def rw (make-rwlock 'db))
> (rwlock-write-lock! rw)
> (thread-join! (spawn (lambda () (rwlock-read-lock! rw) 'got-it))
                0.5 'blocked)
blocked
> (rwlock-write-unlock! rw)
```
:::

#### rwlock-write-unlock!

```scheme def
(def (rwlock-write-unlock! (rw : RWLock)))
```

Release an exclusive write lock on `rwlock`.
Raises a `ContextError` if `rwlock` is not write locked.

#### with-read-lock

```scheme def
(def {R} (with-read-lock (rw   : RWLock)
                         (proc : (Fn () R)))
  => R)
```

Calls the thunk `proc` while holding a read lock on `rwlock` and returns the result.
The lock is released if `proc` raises.

#### with-write-lock

```scheme def
(def {R} (with-write-lock (rw   : RWLock)
                          (proc : (Fn () R)))
  => R)
```

Calls the thunk `proc` while holding a write lock on `rwlock` and returns the result.
The lock is released if `proc` raises.

::: tip Examples:
```scheme
> (def rw (make-rwlock))
> (with-read-lock rw (lambda () 'reading))
reading
> (with-write-lock rw (lambda () 'writing))
writing
```
:::
