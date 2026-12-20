# Completions

`:std/sync/completion` provides a shared result that wakes all waiting threads
when a producer supplies a value or exception.

## Exports

| Export | Reference |
| --- | --- |
| `Completion`, `Completion?`, `make-completion` | [Construction](#completion) |
| `completion-ready?` | [Readiness](#completion-ready) |
| `completion-wait!` | [Waiting](#completion-wait) |
| `completion-post!` | [Success](#completion-post) |
| `completion-error!` | [Failure](#completion-error) |
| `completion-try-post!` | [Competing success](#completion-try-post) |
| `completion-try-error!` | [Competing failure](#completion-try-error) |
| `completion-reset!` | [Reset](#completion-reset) |
| `with-completion-error` | [Error forwarding](#with-completion-error) |

## Reference

### Completion

`(make-completion (name 'completion))` creates an initially pending completion.
The name labels its mutex and condition variable for debugging.

### completion-ready?

`(completion-ready? completion)` reports whether it has a result. This observation
does not reserve the right to post; use the try operations for competing producers.

### completion-wait!

`(completion-wait! completion)` blocks until ready, then returns its value or raises
its exception. Waiting does not consume the result.

### completion-post!

`(completion-post! completion value)` publishes a value and wakes waiters. Raises
if already ready; returns void on success.

### completion-error!

`(completion-error! completion exception)` publishes an exception. Raises if
already ready; returns void on success. The existing exception slot uses false
as its empty sentinel; wrap a raised false value in a contextual error if needed.

### completion-try-post!

`(completion-try-post! completion value) => boolean` atomically publishes the value
only if still pending. Returns true for the winning producer, false otherwise.
It never replaces an existing outcome.

### completion-try-error!

`(completion-try-error! completion exception) => boolean` is the corresponding
nonthrowing attempt to publish an exception, with the same exception-slot semantics
as `completion-error!`. "Nonthrowing" concerns duplicate completion only.

### completion-reset!

`(completion-reset! completion)` clears the result without synchronization. The
caller must arrange exclusive access; do not reset while producers or waiters
may still refer to the previous operation.

### with-completion-error

`(with-completion-error completion body ...)` evaluates the body. A raised exception
is posted to the completion and re-raised. Intended for a single producer with a
still-pending completion.
