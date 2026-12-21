# Spin Locks
::: tip To use the bindings from this module:
``` scheme
(import :std/sync/spinlock)
```
:::

A spin lock is a lock for very short critical sections: instead of
blocking, a thread trying to take a held lock spins with a compare-and-swap,
yielding to other threads between attempts. Spin locks are not reentrant:
taking a lock the current thread already holds is reported as a deadlock.

## SpinLock
``` scheme
(SpinLock [max-spin = 10]) -> SpinLock
(SpinLock? obj) -> boolean
```

Makes a spin lock. *max-spin* is how many times to retry before checking
whether the holder has deadlocked or died.

## spin-lock!
``` scheme
(spin-lock! lock) -> unspecified
```

Takes *lock*, spinning until it is free.

## spin-unlock!
``` scheme
(spin-unlock! lock) -> unspecified
```

Releases *lock*.

## do-with-spin-lock
``` scheme
(do-with-spin-lock lock body ...) -> any
```

Takes *lock*, evaluates *body ...*, releases the lock and returns the value
of the body. The lock is *not* released if the body raises, so keep the body
simple.

::: tip Examples:
``` scheme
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
