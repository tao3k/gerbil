# Thread utilities
::: tip To use the bindings from this module:
``` scheme
(import :std/sync/threads)
```
:::

In v0.19 this module moved from `:std/misc/threads`. The thread primitives
(`spawn`, `thread-dead?` and the like) are in the prelude;
`primordial-thread-group`, `all-threads`, `thread-raise!`, `thread-abort!`,
`thread-abort?`, `thread-async!` and `on-all-processors` were removed.

## make-detached-thread-group
``` scheme
(make-detached-thread-group [name = (void)]) -> thread-group
```

Makes a thread group with no parent, so it is not reachable from the
primordial thread group.

::: tip Examples:
``` scheme
> (def g (make-detached-thread-group 'workers))
> g
#<thread-group #6 workers>
> (thread-group-parent g)
#f
```
:::

## thread-group->thread-list*
``` scheme
(thread-group->thread-list* tg) -> list

  tg := thread-group to transform
```

Similar to `thread-group->thread-list`, but also collects the threads in all
subgroups of *tg*. Returns a flat list of threads.

::: tip Examples:
``` scheme
> (let* ((g1 (make-thread-group 'G1))
         (g2 (make-thread-group 'G2 g1))
         (g3 (make-thread-group 'G3 g2))
         (t1 (make-thread (cut 1) 'T1 g1))
         (t2 (make-thread (cut 2) 'T2 g1))
         (t3 (make-thread (cut 3) 'T3 g2))
         (t4 (make-thread (cut 4) 'T4 g3)))
    (displayln (thread-group->thread-list  g1))
    (displayln (thread-group->thread-list  g2))
    (displayln (thread-group->thread-list  g3))
    (displayln (thread-group->thread-list* g1)))
(#<thread #6 T1> #<thread #7 T2>)
(#<thread #8 T3>)
(#<thread #9 T4>)
(#<thread #9 T4> #<thread #8 T3> #<thread #7 T2> #<thread #6 T1>)
```
:::

## thread-group-kill!
``` scheme
(thread-group-kill! tg) -> void

  tg := thread-group to kill
```

Terminates and joins every active thread in *tg* and its subgroups,
except the current thread, which is skipped. It repeats until no active
threads are left, so threads started meanwhile are killed too.

::: tip Examples:
``` scheme
> (def g (make-detached-thread-group 'workers))
> (def threads
    (map (lambda (i) (thread-start! (make-thread (cut thread-sleep! 100) i g)))
         '(1 2 3)))
> (length (thread-group->thread-list* g))
3
> (thread-group-kill! g)
> (map thread-dead? threads)
(#t #t #t)
```
:::

## thread-join!/error
``` scheme
(thread-join!/error th [timeout] [timeout-value]) -> any | error

  th            := thread to join
  timeout       := optional, how long to wait
  timeout-value := optional, value to return on timeout
```

Like `thread-join!`, but if *th* died from an exception, raises that exception
itself instead of the `uncaught-exception` that wraps it. If the join times out
and no *timeout-value* is given, raises a `Timeout` error.

::: tip Examples:
``` scheme
> (thread-join!/error (spawn (lambda () 42)))
42
> (try (thread-join!/error (spawn (lambda () (error "boom"))))
    (catch (e) (error-message e)))
"boom"
> (thread-join!/error (spawn thread-sleep! 10) 0.1 'late)
late
> (thread-join!/error (spawn thread-sleep! 10) 0.1)
*** ERROR IN raise --
*** ERROR IN "sync/threads.ss"@25.23-25.41 [Timeout]: Thread join timed out
--- irritants: thread-join!/error #<thread #7> .1
```
:::
