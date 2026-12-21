# Read/Write Locks

The `:std/sync/rwlock` module provides an implementation of read/write locks.
In v0.19 it moved from `:std/misc/rwlock`; the predicate is now `RWLock?`.

The implementation queues additional readers when there are writers
waiting, so that no new readers will acquire the lock until all
writers are done.  This ensures that writers cannot be starved, which
is a very important property for read/write locks.

An `RWLock` implements the `Locker` interface, so it can be passed as the
`lock:` argument of `make-hash-table` to make a hash table that
readers can share.

::: tip To use bindings from this module:
```scheme
(import :std/sync/rwlock)
```
:::

## make-rwlock
```scheme
(make-rwlock [name 'rwlock]) -> RWLock
```

Creates a (named) read-write lock.

::: tip Examples:
``` scheme
> (def h (make-hash-table lock: (make-rwlock)))
> (hash-put! h 'a 1)
> (hash-ref h 'a)
1
```
:::

## RWLock?
```scheme
(RWLock? obj) -> bool
```

Type predicate for rwlocks.

::: tip Examples:
``` scheme
> (RWLock? (make-rwlock))
#t
> (RWLock? (make-mutex))
#f
```
:::

## rwlock-read-lock!
```scheme
(rwlock-read-lock! rwlock)
```

Acquires a read lock on `rwlock`; multiple readers can acquire the read lock simultaneously.

## rwlock-read-unlock!
```scheme
(rwlock-read-unlock! rwlock)
```

Releases a read lock on `rwlock`.
Raises a `ContextError` if `rwlock` is not read locked.

## rwlock-write-lock!
```scheme
(rwlock-write-lock! rwlock)
```

Acquires an exclusive write lock on `rwlock`.

::: tip Examples:
``` scheme
> (def rw (make-rwlock 'db))
> (rwlock-write-lock! rw)
> (thread-join! (spawn (lambda () (rwlock-read-lock! rw) 'got-it))
                0.5 'blocked)
blocked
> (rwlock-write-unlock! rw)
```
:::

## rwlock-write-unlock!
```scheme
(rwlock-write-unlock! rwlock)
```

Release an exclusive write lock on `rwlock`.
Raises a `ContextError` if `rwlock` is not write locked.

## with-read-lock
```scheme
(with-read-lock rwlock proc)
```

Calls the thunk `proc` while holding a read lock on `rwlock` and returns the result.
The lock is released if `proc` raises.

## with-write-lock
```scheme
(with-write-lock rwlock proc)
```

Calls the thunk `proc` while holding a write lock on `rwlock` and returns the result.
The lock is released if `proc` raises.

::: tip Examples:
``` scheme
> (def rw (make-rwlock))
> (with-read-lock rw (lambda () 'reading))
reading
> (with-write-lock rw (lambda () 'writing))
writing
```
:::

## do-with-read-lock, do-with-write-lock
```scheme
(do-with-read-lock rwlock expr)
(do-with-write-lock rwlock expr)
```

Macro versions of `with-read-lock` and `with-write-lock`: evaluate `expr`
while holding the lock, without allocating a thunk.

::: tip Examples:
``` scheme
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

## do-with-rwlock
```scheme
(do-with-rwlock rwlock expr lock! unlock!)
```

The macro behind `do-with-read-lock` and `do-with-write-lock`: calls `(lock! rwlock)`,
evaluates `expr`, then calls `(unlock! rwlock)`, also when `expr` raises.

## RWLock
```scheme
(defstruct RWLock (mx rcv wcv readers writer writers-waiting))
```

The read/write lock struct type, for destructuring and type annotations.
