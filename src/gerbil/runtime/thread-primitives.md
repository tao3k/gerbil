# Threads and locks

Gerbil's spawning procedures start the new thread before returning it.
Use `thread-join!` to wait for its result. For scheduling, timeouts and
synchronization primitives, see [Gambit threads](../../gambit-doc/threads.md).

Prepare shared inputs before spawning a worker. It may read them before the
caller has even received the thread object. Joining the thread gives the
caller a point at which the work has finished.

```scheme
(def worker (spawn/name 'sum + 20 22))
(thread-join! worker)                 ; 42
```

## Starting a thread

```scheme def
(def (spawn (f : :procedure) . args)
  => :thread)
(def (spawn/name name (f : :procedure) . args)
  => :thread)
(def (spawn/group name (f : :procedure) . args)
  => :thread)
(def (spawn-actor (f      : :procedure)
                  (args   : List)
                  (name   : :t)
                  (tgroup :? :thread-group))
  => :thread)
(def (spawn-thread thunk (name absent-obj) (tgroup absent-obj)))
```

`spawn` applies `f` to `args` in an actor thread. `spawn/name` also
sets the thread name. `spawn/group` creates a new thread group with
the supplied name and starts the actor in it. `spawn-actor` takes the
arguments as a list and accepts a group explicitly. A false group
selects `(current-thread-group)`.

`spawn-thread` runs a zero-argument procedure in a plain thread.
`actor-thread?` distinguishes actor threads. `thread-dead?` reports
whether a thread has terminated.

`make-system-thread` takes a thunk and a symbolic name and constructs
a thread in `(system-thread-group)`. `system-thread!` also starts it.
`system-actor!` starts an actor in that group.

## Thread-local bindings

```scheme def
(def (thread-local-ref key (default absent-obj)))
(def (thread-local-get key))
(def (thread-local-set! key value))
(def (thread-local-delete! key))
(def (thread-local-table))
```

Each thread has its own table, allocated on demand. `thread-local-ref`
looks up a key and raises an error if the key is missing and the caller
omitted the default. `thread-local-get` supplies `#f` as the default.
Set and delete affect only the current thread. `thread-local-table`
returns the live table. Import `:gerbil/runtime/hash` to use `HashTable`
as a type in your own declarations.

```scheme
(thread-local-set! 'request 17)
(thread-local-ref 'request)           ; 17
(thread-local-delete! 'request)
(thread-local-ref 'request 'idle)     ; idle
```

## Locking

```scheme def
(def {R} (with-lock (mx   : :mutex)
                    (proc : (Fn () R)))
  => R)
(def {R} (with-dynamic-lock (mx   : :mutex)
                            (proc : (Fn () R)))
  => R)
```

Both procedures acquire `mx`, run `proc` and return its result.
`with-lock` releases the mutex on normal return and on an exception.
Use `with-dynamic-lock` if a continuation can leave or re-enter the
critical section. It uses `dynamic-wind` to release and reacquire the
mutex on those transfers.

```scheme
(def mx (make-mutex))
(with-lock mx (lambda () (+ 20 22))) ; 42
```

## Unhandled exceptions

Both kinds of spawned thread unwind the stack on an unhandled exception
so that cleanup forms run. `(unhandled-actor-exception-hook)` returns the
current diagnostic hook. `unhandled-actor-exception-hook-set!` accepts
a procedure of two arguments, the continuation and the exception, or
`#f` to disable it. The hook runs before unwinding. `dump-stack-trace!`
can serve as the hook.
