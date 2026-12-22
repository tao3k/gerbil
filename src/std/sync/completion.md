# Completions

`:std/sync/completion` provides a shared result that wakes all waiting threads
when a producer supplies a value or exception.

For example, several requests may be waiting for the same index to load. Have
each request call `completion-wait!` on the same completion. The loader calls
`completion-post!` once, and later requests can retrieve the same result.

```scheme
(import :std/sync/completion)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`Completion`](#completion), [`Completion?`](#completion), [`make-completion`](#completion) | Create or recognize a completion shared by waiting threads. |
| [`completion-reset!`](#completion-reset) | Clear a result for reuse under exclusive access. |
| [`with-completion-error`](#with-completion-error) | Publish a raised exception and re-raise it. |
| [`completion-error!`](#completion-error) | Publish a failure and wake waiters. |
| [`completion-post!`](#completion-post) | Publish a value and wake waiters. |
| [`completion-ready?`](#completion-ready) | Test whether a result is available. |
| [`completion-try-error!`](#completion-try-error) | Publish an exception only if the result is still pending. |
| [`completion-try-post!`](#completion-try-post) | Publish a value only if the result is still pending. |
| [`completion-wait!`](#completion-wait) | Wait for the result and return its value or raise its exception. |

## Reference

### Types and templates

#### Completion

```scheme def
(defstruct Completion ((mx :- :mutex)
                       (cv :- :condvar)
                       ready? val exn)
  final: #t
  constructor: :init!
  print: (ready?))
```

`(make-completion (name 'completion))` creates an initially pending completion.
The name labels its mutex and condition variable for debugging.

### Macros

#### completion-reset!

```scheme def
(completion-reset! c)
```

`(completion-reset! completion)` clears the result without synchronization. The
caller must arrange exclusive access; do not reset while producers or waiters
may still refer to the previous operation.

#### with-completion-error

```scheme def
(with-completion-error compl expr rest ...)
```

`(with-completion-error completion body ...)` evaluates the body. A raised exception
is posted to the completion and re-raised. Intended for a single producer with a
still-pending completion.

### Procedures

#### completion-error!

```scheme def
(def (completion-error! (compl : Completion) exn))
```

`(completion-error! completion exception)` publishes an exception. Raises if
already ready; returns void on success. The existing exception slot uses false
as its empty sentinel; wrap a raised false value in a contextual error if needed.

#### completion-post!

```scheme def
(def (completion-post! (compl : Completion) val))
```

`(completion-post! completion value)` publishes a value and wakes waiters. Raises
if already ready; returns void on success.

#### completion-ready?

```scheme def
(completion-ready? completion)
```

`(completion-ready? completion)` reports whether it has a result. This observation
does not reserve the right to post; use the try operations for competing producers.

#### completion-try-error!

```scheme def
(def (completion-try-error! (compl : Completion)
                            (exn   : :t))
  => :boolean)
```

`completion-try-error!` is the corresponding
nonthrowing attempt to publish an exception, with the same exception-slot semantics
as `completion-error!`. "Nonthrowing" concerns duplicate completion only.

#### completion-try-post!

```scheme def
(def (completion-try-post! (compl : Completion)
                           (val   : :t))
  => :boolean)
```

`(completion-try-post! completion value) => boolean` atomically publishes the value
only if still pending. Returns true for the winning producer, false otherwise.
It never replaces an existing outcome.

#### completion-wait!

```scheme def
(def (completion-wait! (c : Completion)))
```

`(completion-wait! completion)` blocks until ready, then returns its value or raises
its exception. Waiting does not consume the result.
