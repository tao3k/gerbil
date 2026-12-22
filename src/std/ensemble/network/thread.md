# Internal Network Workers

## Overview

`thread.ss` is an implementation-only module. Neither the public network interface
nor its facade exports its helpers, marker or result wrapper.

Follow `spawn-network-thread` and `network-thread-join!` together when
investigating a worker failure. The first establishes the worker's context and
the second reports its outcome to the owner.

```scheme
(import :std/ensemble/network/thread)
```

### Worker lifetime

`spawn-network-thread(name, thunk)` starts a named actor with a non-inherited
thread-local marker. The marker remains set during cleanup. Application children
start with independent locals; `Network.close` alone uses the marker to reject
worker-side blocking shutdown before taking locks or changing state.

An outer `with-catch` aborts out of `thunk` before its handler runs. Consequently,
dynamic finalizers finish before the handler logs `Network worker failed` at debug
level through the existing `/ensemble/network` logger and returns a final
`NetworkThreadError` containing the original `exception : :t`, including raised
`#f`. No generic symbol represents failure. Normal results, including `#f` or
returned exception objects, are unchanged. The internal wrapper is reserved for
completed worker failures, not ordinary application data.

This prevents handled worker failures from reaching the actor's unhandled-error
stack-trace wrapper. It does not remove the runtime's abortive root handler, change
existing contextual logs inside workers, or introduce asynchronous cancellation.
Owners still cancel cooperatively, close sockets to unblock IO, finish callbacks,
and join before releasing borrowed resources.

`network-thread-join!(thread, [timeout, timeout-value])` delegates to
`thread-join!/error` and raises the exact exception from a completed wrapper.
It also accepts ordinary application threads: normal results and native worker
exceptions keep the shared join helper's semantics. Omitted, false, relative and
absolute timeouts behave as before. A private timeout sentinel preserves every
explicit timeout value, even a `NetworkThreadError` supplied as that value.
A worker-raised `Timeout` or native join-timeout exception is not translated into
a timeout of the caller's join.

Raw native joins now see a normal completion containing `NetworkThreadError` on
worker failure. The two connection aggregate barriers deliberately inspect this
result themselves: only a completed result or native uncaught-exception wrapper
proves termination. They retain the first failure while joining remaining workers,
without swallowing a join-operation failure or confusing a worker's `Timeout`
with an incomplete join. `connection-shutdown!` still suppresses only the exact
stored parent-close failure, retaining distinct cleanup failures including `#f`.
A normally terminated thread can therefore carry a worker failure.

## Exports

| Binding | Purpose |
| --- | --- |
| [`NetworkThreadError`](#networkthreaderror) | Preserve the exception raised by a worker. |
| [`network-thread-key`](#network-thread-key) | Mark a network-owned thread. |
| [`network-thread-join!`](#network-thread-join) | Wait for the worker result. |
| [`spawn-network-thread`](#spawn-network-thread) | Start a named network worker. |

## Reference

### Types and templates

#### NetworkThreadError

```scheme def
(defclass NetworkThreadError
  ((exception : :t))
  final: #t)
```

Preserve the exception raised by a worker.

### Constants

#### network-thread-key

```scheme def
(def network-thread-key (gensym 'network-worker))
```

Mark a network-owned thread.

### Procedures

#### network-thread-join!

```scheme def
(def (network-thread-join! (thread        : :thread)
                           (timeout       : :t := absent-obj)
                           (timeout-value : :t := absent-obj))
  => :t)
```

Wait for the worker result.

#### spawn-network-thread

```scheme def
(def (spawn-network-thread (name  : :symbol)
                           (thunk : (Fn () :t)))
  => :thread)
```

Start a named network worker.
