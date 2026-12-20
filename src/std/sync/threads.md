# Thread utilities

`:std/sync/threads` provides worker joining, per-processor execution and recursive
thread-group operations.

## Exports

| Export | Description |
| --- | --- |
| [on-all-processors](#on-all-processors) | Start one worker per VM processor. |
| [thread-join!/error](#thread-joinerror) | Join a worker and propagate its original exception. |
| [make-detached-thread-group](#make-detached-thread-group) | Create a thread group without a parent. |
| [thread-group->thread-list*](#thread-group-thread-list) | List threads recursively through child groups. |
| [thread-group-kill!](#thread-group-kill) | Terminate and join a group's active threads recursively. |

## Reference

### on-all-processors

`(on-all-processors thunk)` starts one worker per current VM processor and returns
the threads in processor-index order. Each worker is pinned and yields before
calling the zero-argument procedure, ensuring it executes on its designated
processor. A non-SMP build starts one worker.

The procedure returns without joining the workers. The caller owns their lifetime
and can collect results with `(map thread-join!/error workers)`. A worker failure
is reported when that worker is joined.

### thread-join!/error

`(thread-join!/error thread [timeout [timeout-value]])` preserves native join
arguments and successful results. It unwraps an uncaught worker exception and
raises the original exception. A join timeout raises `Timeout` unless an explicit
timeout value was supplied. Worker failures and terminated-thread exceptions
retain their identity.

### make-detached-thread-group

`(make-detached-thread-group [name])` creates a thread group whose parent is `#f`.
The default name is the void value.

### thread-group->thread-list*

`(thread-group->thread-list* group)` returns the threads in the group and all its
descendant groups. The result has no specified ordering and is not an atomic
snapshot of concurrent group changes.

### thread-group-kill!

`(thread-group-kill! group)` repeatedly terminates and joins active threads in
the group hierarchy, excluding the caller. This is forced termination; owners
requiring cooperative resource cleanup should use their shutdown protocol.
