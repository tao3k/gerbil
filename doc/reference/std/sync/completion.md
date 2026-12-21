# Asynchronous Completions
::: tip To use the bindings from this module:
``` scheme
(import :std/sync/completion)
```
:::

In v0.19 this module moved from `:std/misc/completion`; the predicate is now `Completion?`.

## make-completion
``` scheme
(make-completion) -> Completion
(make-completion name) -> Completion
```

Creates a new asynchronous completion, a synchronization construct which blocks
until a thread signals that its task either succeeded or failed via
`completion-post!` or `completion-error!`, respectively, notifying all waiting
threads about the result.

An optional `name` may be provided for debugging purposes:
it names the completion's mutex and condition variable, so if you deadlock,
you'll be able to more easily identify which completion went wrong.

::: tip Examples:
``` scheme
> (import :std/iter)
> (def (task i c)
    (displayln i ": waiting")
    (try (displayln i ": " (completion-wait! c))
      (catch (ex) (displayln i ": " ex))
      (finally (displayln i ": exiting"))))
> (let* ((c (make-completion))
         (threads (for/collect (i (in-range 3))
                    (spawn task i c))))
    (spawn
      (lambda ()
        (displayln "error in computation, notifying all")
        (completion-error! c 'did-not-finish)))
    (for-each thread-join! threads))
0: waiting
1: waiting
2: waiting
error in computation, notifying all
0: did-not-finish
0: exiting
1: did-not-finish
1: exiting
2: did-not-finish
2: exiting
```
:::

## Completion?
``` scheme
(Completion? c) -> boolean

  c := object to check
```

Returns `#t` if *c* is a completion, `#f` otherwise.

::: tip Examples:
``` scheme
> (Completion? (make-completion))
#t
> (Completion? (make-condition-variable))
#f
```
:::

## completion-ready?
``` scheme
(completion-ready? c) -> boolean

  c := completion to check
```

Returns `#t` if the completion is ready, `#f` otherwise. This operation is
non-blocking.

::: tip Examples:
``` scheme
> (def c (make-completion))
> (completion-ready? c)
#f
> (completion-post! c 'DONE)
> (completion-ready? c)
#t
> c
#<Completion #6 ready?: #t>
```
:::

## completion-wait!
``` scheme
(completion-wait! c) -> any | error

  c := completion to wait on
```

Waits on *c* until it has been posted with `completion-post!` or an error has
been signaled with `completion-error!`. If the completion was posted, the posted
value is returned. If an error was signalled, then it is raised as an exception.

::: tip Examples:
``` scheme
> (import :std/iter)
> (def c (make-completion))
> (def waiters (for/collect (i (in-range 3)) (spawn completion-wait! c)))
> (completion-post! c 'done)    ; all waiting threads will be notified
> (map thread-join! waiters)
(done done done)
> (completion-wait! c)          ; already completed, not waiting
done

> (def c (make-completion))
> (spawn completion-error! c 'failure)
#<thread #6>
> (completion-wait! c)
*** ERROR IN raise -- This object was raised: failure
```
:::

## completion-post!
``` scheme
(completion-post! c val) ->  void | error

  c   := completion to post
  val := result value
```

Signals to *c* that the current thread's computation is complete. All other
waiting threads will be notified and receive *val* as the result.

Calling `completion-post!` on an already completed *c* raises a `ContextError`.

::: tip Examples:
``` scheme
> (import :std/iter)
> (def (task i c)
    (displayln i ": waiting")
    (displayln i ": " (completion-wait! c)))
> (let* ((c (make-completion))
         (threads (for/collect (i (in-range 3))
                    (spawn task i c))))
    (thread-sleep! 1)
    (displayln "main: done")
    (completion-post! c 'ok)
    (for-each thread-join! threads))
0: waiting
1: waiting
2: waiting
main: done
0: ok
1: ok
2: ok

;; Completions are expected to be posted once:
> (let (c (make-completion))
    (completion-post! c 'done)
    (completion-post! c 'again))
*** ERROR IN raise --
*** ERROR IN std/sync/completion [ContextError]: Completion has already been posted
--- irritants: completion-post! #<Completion #6 ready?: #t>
```
:::

## completion-error!
``` scheme
(completion-error! c obj) -> void | error

  c   := completion to notify
  obj := exception object to raise
```

Signals an error to *c*, with *obj* being the exception argument that's raised,
notifying all waiting threads that a problem occurred.

Calling `completion-error!` on an already completed *c* raises a `ContextError`.

::: tip Examples:
``` scheme
> (let (c (make-completion))
    (spawn completion-error! c 'failure)
    (try (completion-wait! c)    ; failure is raised in all waiting threads
      (catch (ex) (displayln "caught: " ex))))
caught: failure
```
:::

## completion-reset!
``` scheme
(completion-reset! c) -> unspecified

  c := completion to reset
```

A macro that clears *c*'s ready flag, value and error, so that it can be posted again.
It does not take the completion's lock, so only reset a completion that no
other thread is using.

::: tip Examples:
``` scheme
> (def c (make-completion))
> (completion-post! c 'done)
> (void (completion-reset! c))
> (completion-ready? c)
#f
> (completion-post! c 'again)
> (completion-wait! c)
again
```
:::

## with-completion-error
``` scheme
(with-completion-error c body ...) -> any | error

  c        := completion to notify when error occurs
  body ... := expressions to evaluate
```

Wraps *body ...* with an exception handler that notifies *c* via
`completion-error!` if any type of error is raised within the body expressions.
The error is then raised again, so it propagates upwards and needs to be handled,
terminating the thread otherwise.
In the example below the task thread dies, and its unhandled exception and
backtrace are also printed on the error port.

::: tip Examples:
``` scheme
> (def (task c)
    (with-completion-error c
      (displayln (/ 7 0))    ; calls completion-error!, then the thread dies
      (completion-post! c 'ok)))
> (let (c (make-completion))
    (spawn task c)
    (try
      (completion-wait! c)
      (displayln "All done!")
      (catch (divide-by-zero-exception? ex)
        (displayln "task failed: division by zero"))))
task failed: division by zero
```
:::

## Completion
``` scheme
(defstruct Completion (mx cv ready? val exn))
```

The completion struct type, for destructuring and type annotations.

::: tip Examples:
``` scheme
> (def c (make-completion))
> (completion-post! c 'done)
> (with ((Completion mx cv ready? val exn) c)
    (displayln "value: " (if ready? val "not ready")))
value: done
```
:::
