# Spin Locks

A spin lock is a lock for very short critical sections: instead of
blocking, a thread trying to take a held lock spins with a compare-and-swap,
yielding to other threads between attempts. Spin locks are not reentrant:
taking a lock the current thread already holds is reported as a deadlock.

```scheme
(import :std/sync/spinlock)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`SpinLock`](#spinlock), [`SpinLock?`](#spinlock) | Construct and recognize a spin lock. |
| [`do-with-spin-lock`](#do-with-spin-lock) | Evaluate an expression with the lock held. |
| [`spin-lock!`](#spin-lock) | Acquire the lock. |
| [`spin-unlock!`](#spin-unlock) | Release the lock. |

## Reference

### Types and templates

#### SpinLock

```scheme def
(defstruct SpinLock ((lk :- :vector) (max :- :fixnum))
  constructor: :init!
  final: #t)
```

```scheme def
(SpinLock (max-spin : :fixnum := 10))
(SpinLock? obj)
```

Makes a spin lock. *max-spin* is how many times to retry before checking
whether the holder has deadlocked or died.

### Macros

#### do-with-spin-lock

```scheme def
(do-with-spin-lock lock body rest ...)
(do-with-spin-lock lock ~ klass body rest ...)
```

Takes *lock*, evaluates *body ...*, releases the lock and returns the value
of the body. The lock is *not* released if the body raises, so keep the body
simple.

::: tip Examples:
```scheme
> (import :std/iter)
> (def lock (SpinLock))
> (def count 0)
> (def threads
    (for/collect (i (in-range 10))
      (spawn (lambda ()
               (for (_ (in-range 1000))
                 (do-with-spin-lock lock (set! count (1+ count))))))))
> (for-each thread-join! threads)
> count
10000
> (do-with-spin-lock lock (+ 1 2))
3
```
:::

### Procedures

#### spin-lock!

```scheme def
(definline (spin-lock! (lock : SpinLock)))
```

Takes *lock*, spinning until it is free.

#### spin-unlock!

```scheme def
(definline (spin-unlock! (lock : SpinLock)))
```

Releases *lock*.
