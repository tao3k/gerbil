# Thread Barriers
::: tip To use the bindings from this module:
``` scheme
(import :std/sync/barrier)
```
:::

In v0.19 this module moved from `:std/misc/barrier`; the predicate is now `Barrier?`.

## make-barrier
``` scheme
(make-barrier n) -> Barrier | error

  n := thread wait limit, nonnegative fixnum
```

Creates a thread barrier, a synchronization construct that blocks
threads in `barrier-wait!` until it has been posted *n* times.
*n* needs to be a non-negative fixnum, otherwise a contract violation is signaled.

::: tip Examples:
``` scheme
> (import :std/iter)
> (def (thread-task b i)
    (thread-sleep! (* 0.1 i))
    (displayln i " completed its task. Waiting for others.")
    (barrier-post! b)
    (barrier-wait! b)
    (displayln i " runs again."))
> (let* ((b (make-barrier 3))
         (threads (for/collect (i (in-range 5))
                    (spawn thread-task b i))))
    (for-each thread-join! threads)
    (displayln "All threads are done."))
0 completed its task. Waiting for others.
1 completed its task. Waiting for others.
2 completed its task. Waiting for others.
0 runs again.    ; barrier limit reached, notifying waiting threads
1 runs again.
2 runs again.
3 completed its task. Waiting for others.
3 runs again.    ; limit already reached, no need to wait
4 completed its task. Waiting for others.
4 runs again.
All threads are done.
```
:::

## Barrier?
``` scheme
(Barrier? b) -> boolean

  b := object to check
```

Returns `#t` if *b* is a barrier, `#f` otherwise.

::: tip Examples:
``` scheme
> (Barrier? (make-barrier 3))
#t
> (Barrier? (make-mutex 'barrier))
#f
```
:::

## barrier-wait!
``` scheme
(barrier-wait! b) -> void | error

  b := barrier to wait on
```

Waits on *b* until it has been posted *n* times (as specified on barrier
creation) with `barrier-post!` or an error has been signaled with
`barrier-error!`. Errors will propagate upwards and need to be handled.

::: tip Examples:
``` scheme
> (import :std/iter)
> (def (log msg)
    (displayln (thread-name (current-thread)) ": " msg))
> (def (task b i)
    (log "working")
    (thread-sleep! (* 0.1 i))
    (barrier-post! b)
    (log "waiting for other threads")
    (barrier-wait! b)
    (log "done"))
> (let (b (make-barrier 3))
    (for-each thread-join!
              (for/collect (i (in-range 3)) (spawn/name i task b i)))
    (barrier-wait! b)     ; barrier thread limit already reached, not waiting
    (barrier-error! b 'failure)
    (barrier-wait! b))    ; raises failure
0: working
0: waiting for other threads
1: working
2: working
1: waiting for other threads
0: done
1: done
2: waiting for other threads
2: done
*** ERROR IN raise -- This object was raised: failure
```
:::

## barrier-post!
``` scheme
(barrier-post! b) -> void

  b := barrier to signal to
```

Signals *b* that the current thread's computation is complete. All other waiting
threads will be notified once *b*'s post limit (as specified on barrier creation)
is reached.

::: tip Examples:
``` scheme
> (let* ((b (make-barrier 2))
         (t1 (spawn barrier-post! b))
         (t2 (spawn barrier-post! b)))
    (barrier-wait! b)    ; signaled twice, good to go
    'OK)
OK
```
:::

## barrier-error!
``` scheme
(barrier-error! b obj) -> void

  b   := barrier to signal error on
  obj := exception object to raise
```

Signals an error to *b*, with *obj* being the exception argument that's raised,
notifying all waiting threads that a problem occurred.
Only the first error is kept; later calls don't replace it.

::: tip Examples:
``` scheme
> (let* ((b (make-barrier 3))
         (t (spawn barrier-error! b 'failure)))
    (try (barrier-wait! b)    ; failure is raised in all waiting threads
      (catch (ex) (displayln "caught: " ex))))
caught: failure
```
:::

## with-barrier-error
``` scheme
(with-barrier-error b body ...) -> any | error

  b        := barrier to notify when error occurs
  body ... := expressions to evaluate
```

Wraps *body ...* with an exception handler that notifies *b* via
`barrier-error!` if any type of error is raised within the body expressions.
The error is then raised again, so it propagates upwards and needs to be handled,
terminating the thread otherwise.
In the example below the task thread dies, and its unhandled exception and
backtrace are also printed on the error port.

::: tip Examples:
``` scheme
> (def (task b)
    (with-barrier-error b
      (displayln (/ 7 0))    ; calls barrier-error!, then the thread dies
      (barrier-post! b)))
> (let* ((b (make-barrier 2))
         (t (spawn task b)))
    (try
      (barrier-wait! b)
      (displayln "All done!")
      (catch (divide-by-zero-exception? ex)
        (displayln "a task failed: division by zero"))))
a task failed: division by zero
```
:::

## Barrier
``` scheme
(defstruct Barrier (mx cv count limit exn))
```

The barrier struct type, for destructuring and type annotations.

::: tip Examples:
``` scheme
> (with ((Barrier mx cv count limit exn) (make-barrier 3))
    (displayln "count: " count "/" limit))
count: 0/3
```
:::
