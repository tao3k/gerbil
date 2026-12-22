# Exception objects

Gerbil can raise any value. The runtime supplies classes for exceptions
that carry context and stack information. See [standard error classes](../../std/error.md)
for additional library conventions.

Match the most specific condition you know how to handle. For example,
`contract-violation-error?` identifies a failed contract without requiring a
handler to match the wording of an error message.

## Types

```scheme def
(defclass Exception ())
(defclass StackTrace (continuation)
  transparent: #t)
(defclass (Error StackTrace Exception) (message irritants where)
  constructor: :init!
  transparent: #t)
(defclass (ContractViolation Error) ())
(defclass (RuntimeException StackTrace Exception) (exception)
  transparent: #t)
```

| Type | Meaning |
| --- | --- |
| `Exception` | Common base of Gerbil exceptions. `exception?` is an alias of `Exception?` |
| `StackTrace` | Provides a continuation field for stack inspection |
| `Error` | An exception with a stack trace, message, irritants and origin. `error?` aliases `Error?` |
| `ContractViolation` | An error reporting a failed contract. Test with `contract-violation-error?` |
| `RuntimeException` | A wrapper retaining an underlying runtime exception and its continuation |

Gerbil's handlers wrap ordinary Gambit exceptions to preserve their
origin. Stack and heap overflow exceptions can pass through directly to
avoid allocations during resource exhaustion. A symbol or other
application value passed to `raise` remains that value.

## Raising

```scheme def
(def (raise exn))
(def (raise-continuable exn))
(def (error message . irritants))
```

`(raise obj)` raises a noncontinuable exception. For an exception with
an empty stack trace it captures the continuation. If the handler
returns to the raise, the runtime ends the thread with the uncaught
exception. Use `(raise-continuable obj)` when the handler can supply a
replacement value. See [handlers and catchers](control-flow.md).

`(error message irritant ...)` constructs and raises an error.
`(raise-contract-violation-error message context: where contract: expr value: x)`
reports a failed precondition together with the value and context.
Users of a declarative contract normally get that diagnostic automatically.

```scheme
(try
  (error "unknown unit" 'parsec)
  (catch (error? e)
    (list (error-message e) (error-irritants e))))
;; ("unknown unit" (parsec))
```

## Inspection and display

```scheme def
(def (error-object? obj))
(def (error-message obj))
(def (error-irritants obj))
(def (error-trace obj))
(def (display-exception e (port (current-error-port))))
```

`error-object?` accepts Gerbil errors and Gambit error exceptions.
`error-message` and `error-irritants` retrieve their message and
associated data when available. `error-trace` returns the recorded
`where` of a Gerbil error. It is distinct from the captured continuation.

`(display-exception e port)` prints an exception. The optional port
defaults to the current error port. Parameterize `dump-stack-trace?`
to request stack information. For a reader error,
`datum-parsing-exception-filepos` retrieves the input position from
the exception's read environment. Macro authors should report
[syntax errors](../expander/syntax-errors.md) with the original form.
