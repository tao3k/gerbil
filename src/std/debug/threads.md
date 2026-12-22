# Thread diagnostics

Use `:std/debug/threads` to find workers with pending messages and inspect
where they are waiting. You can examine one thread, a group of workers or
the thread hierarchy rooted at the primordial thread's group.

```scheme
(import :std/debug/threads)
```

## Overview

### Inspect a worker

A worker can be waiting for a message, blocked on a mutex or busy processing
a request. The backtrace helps distinguish those cases. Here the worker
signals that it has started and then waits for a number.

```scheme
(import :std/debug/threads
        :std/sync/completion)

(let* ((ready (make-completion))
       (worker (spawn-thread
                (lambda ()
                  (completion-post! ready #t)
                  (+ 1 (thread-receive)))
                'counter)))
  (completion-wait! ready)
  (dump-thread! worker)
  (thread-send worker 41)
  (thread-join! worker))  ; 42
```

The header ends in `(0)` because the mailbox is empty. The worker resumes
after the runtime captures its continuation. The inspecting thread prints
the backtrace. Frame names and the amount of source information depend on
how the code was compiled.

All dump procedures return `:void` and write to the current error port
unless you pass an output port. They leave the port open. A filter is a
one-argument predicate on threads. It defaults to `true`.

Inspection does not stop the scheduler. Group membership, mailbox depth
and the stack can change between observations. Capturing a stack waits
for the target to service a runtime interrupt. A thread in a long foreign
call can delay the report.

## Exports

| Binding | Description |
| --- | --- |
| [`dump-all-threads!`](#dump-all-threads) | Dump threads in the primordial group and its descendants. |
| [`dump-all-threads/queue!`](#dump-all-threadsqueue) | Select threads with pending messages. |
| [`dump-thread!`](#dump-thread) | Print a thread, its mailbox depth and its stack. |
| [`dump-thread-group!`](#dump-thread-group) | Inspect the direct members of a group. |
| [`dump-thread-group!*`](#dump-thread-group-recursive) | Include child groups recursively. |
| [`dump-thread-stack-trace!`](#dump-thread-stack-trace) | Print just the backtrace. |
| [`thread-queue-empty?`](#thread-queue-empty) | Test whether a mailbox has any messages. |
| [`thread-queue-length`](#thread-queue-length) | Count the pending messages. |

## Reference

### Procedures

#### dump-all-threads!

```scheme def
(def (dump-all-threads! (port   :~ output-port? := (current-error-port))
                        (filter : (Fn (:thread) :t) := true))
  => :void)
```

Visits the primordial thread's group and its descendants. To select a
particular worker by name, pass a filter.

```scheme
(dump-all-threads! (current-output-port)
                   (lambda (thread) (eq? (thread-name thread) 'counter)))
```

[Detached groups](../sync/threads.md#make-detached-thread-group) have no
parent. Pass such a group directly to `dump-thread-group!*` to inspect it.

#### dump-all-threads/queue!

```scheme def
(def (dump-all-threads/queue! (port :~ output-port? := (current-error-port)))
  => :void)
```

Selects threads whose mailboxes are nonempty when the filter runs.
A receiver can consume the last message before the header is printed.

#### dump-thread!

```scheme def
(def (dump-thread! (thread : :thread)
                   (port   :~ output-port? := (current-error-port)))
  => :void)
```

Prints the thread and its pending message count, followed by its
backtrace. It skips the calling thread, as do the group and all-thread
dumps.

#### dump-thread-group!

```scheme def
(def (dump-thread-group! (group  : :thread-group := (current-thread-group))
                         (port   :~ output-port? := (current-error-port))
                         (filter : (Fn (:thread) :t) := true))
  => :void)
```

Inspects only the direct members of `group`, which defaults to the current
thread group.

#### dump-thread-group!* (recursive)

```scheme def
(def (dump-thread-group!* (group  : :thread-group := (current-thread-group))
                          (port   :~ output-port? := (current-error-port))
                          (filter : (Fn (:thread) :t) := true))
  => :void)
```

Inspects the threads in `group` and every descendant group. The traversal
order is unspecified.

#### dump-thread-stack-trace!

```scheme def
(def (dump-thread-stack-trace! (thread : :thread)
                               (port   :~ output-port? := (current-error-port)))
  => :void)
```

Prints a backtrace without the header. You can use this procedure on
`(current-thread)`. If the target has already exited when the runtime
tries to capture its stack, the procedure prints `thread inactive`.

#### thread-queue-empty?

```scheme def
(def (thread-queue-empty? (thread : :thread))
  => :boolean)
```

Returns `#t` if the mailbox is empty or has never been used. It takes
constant time once the mailbox lock is available.

#### thread-queue-length

```scheme def
(def (thread-queue-length (thread : :thread))
  => :fixnum)
```

Returns the number of pending messages as a fixnum. It traverses the
mailbox while holding its mutex. Both queries
include messages already examined by selective receive and leave the
cursor and messages in place.
