# Work Groups
::: tip To use the bindings from this module:
``` scheme
(import :std/sync/wg)
```
:::

A work group is a fixed pool of worker threads that run thunks from a shared
channel. It is meant to be transient: add work, wait for it, and throw the
group away.

## make-wg
``` scheme
(make-wg cores) -> WG

  cores := number of worker threads
```

Makes a work group and starts *cores* worker threads.

## WG?
``` scheme
(WG? obj) -> boolean
```

Returns `#t` if *obj* is a work group, `#f` otherwise.

## wg-add!
``` scheme
(wg-add! wg thunk) -> any

  wg    := work group, or #f
  thunk := procedure of no arguments
```

Queues *thunk* to be run by one of the workers. If *wg* is not a work group,
for example `#f`, calls *thunk* right away in the current thread instead,
so code can run with or without parallelism.

## wg-wait!
``` scheme
(wg-wait! wg) -> void | error

  wg := work group, or #f
```

Closes the work group to new work and waits for the workers to finish
the queued thunks. If a thunk raised an exception, the worker that ran it dies,
and `wg-wait!` raises that exception. With anything but a work group,
does nothing.

::: tip Examples:
``` scheme
> (import :std/iter)
> (def results (make-hash-table lock: (make-mutex)))
> (def wg (make-wg 4))
> (for (i (in-range 10))
    (wg-add! wg (lambda () (hash-put! results i (* i i)))))
> (wg-wait! wg)
> (hash-ref results 9)
81
> (hash-length results)
10
> (wg-add! #f (lambda () (displayln "runs inline")))
runs inline
```
:::
