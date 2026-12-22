# Thread Barriers

Wait for a fixed number of completion signals from other threads.
Each worker posts to the barrier when it finishes. If a worker reports
an error, the waiting threads wake up and raise it.

A coordinator can start several independent loads and publish the combined
index once all of them finish. The barrier counts signals. Keep the results
themselves in the slots or tables where each worker writes them.

```scheme
(import :std/sync/barrier)
```

## Migration notes

In v0.19 this module moved from `:std/misc/barrier`; the predicate is now `Barrier?`.

## Exports

| Binding | Purpose |
| --- | --- |
| [`Barrier`](#barrier), [`Barrier?`](#barrier-1), [`make-barrier`](#make-barrier) | Construct and recognize a barrier. |
| [`with-barrier-error`](#with-barrier-error) | Propagate an error to waiters. |
| [`barrier-error!`](#barrier-error) | Signal a failure. |
| [`barrier-post!`](#barrier-post) | Signal completion. |
| [`barrier-wait!`](#barrier-wait) | Wait for completion. |

## Reference

### Types and templates

#### Barrier
```scheme def
(defstruct Barrier ((mx    :- :mutex)
                    (cv    :- :condvar)
                    (count :- :fixnum)
                    (limit :- :fixnum)
                    exn)
  constructor: :init! final: #t )
```

The barrier struct type, for destructuring and type annotations.

::: tip Examples:
```scheme
> (with ((Barrier mx cv count limit exn) (make-barrier 3))
    (displayln "count: " count "/" limit))
count: 0/3
```
:::

##### Barrier?
```scheme def
(Barrier? b)
```

Returns `#t` if *b* is a barrier, `#f` otherwise.

::: tip Examples:
```scheme
> (Barrier? (make-barrier 3))
#t
> (Barrier? (make-mutex 'barrier))
#f
```
:::

##### make-barrier
```scheme def
(def (make-barrier (limit :~ nonnegative-fixnum? :- :fixnum)) => Barrier)
```

Create a barrier that releases waiting threads after `limit` posts. A zero
limit permits immediate passage. A negative limit raises a contract violation.

::: tip Examples:
```scheme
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

### Macros

#### with-barrier-error

```scheme def
(with-barrier-error b body rest ...)
```

Wraps *body ...* with an exception handler that notifies *b* via
`barrier-error!` if any type of error is raised within the body expressions.
The error is then raised again, so it propagates upwards and needs to be handled,
terminating the thread otherwise.
In the example below the task thread dies, and its unhandled exception and
backtrace are also printed on the error port.

::: tip Examples:
```scheme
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

### Procedures

#### barrier-error!

```scheme def
(def (barrier-error! (b : Barrier) exn)
  => :void)
```

Signals an error to *b*, with *obj* being the exception argument that's raised,
notifying all waiting threads that a problem occurred.
Only the first error is kept; later calls don't replace it.

::: tip Examples:
```scheme
> (let* ((b (make-barrier 3))
         (t (spawn barrier-error! b 'failure)))
    (try (barrier-wait! b)    ; failure is raised in all waiting threads
      (catch (ex) (displayln "caught: " ex))))
caught: failure
```
:::

#### barrier-post!

```scheme def
(def (barrier-post! (b : Barrier))
  => :void)
```

Signals *b* that the current thread's computation is complete. All other waiting
threads will be notified once *b*'s post limit (as specified on barrier creation)
is reached.

::: tip Examples:
```scheme
> (let* ((b (make-barrier 2))
         (t1 (spawn barrier-post! b))
         (t2 (spawn barrier-post! b)))
    (barrier-wait! b)    ; signaled twice, good to go
    'OK)
OK
```
:::

#### barrier-wait!

```scheme def
(def (barrier-wait! (b : Barrier))
  => :void)
```

Waits on *b* until it has been posted *n* times (as specified on barrier
creation) with `barrier-post!` or an error has been signaled with
`barrier-error!`. Errors will propagate upwards and need to be handled.

::: tip Examples:
```scheme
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
