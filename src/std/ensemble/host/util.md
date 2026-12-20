<!-- © Gerbil contributors -->
# Host Implementation Utilities

`:std/ensemble/host/util` contains small shared implementation helpers. It is not
re-exported by the public Host facade.

## Exports

| Export | Reference |
| --- | --- |
| `defer-reaction` | [Deferred reactions](#defer-reaction) |
| `with-first-error` | [Cleanup collection](#with-first-error) |
| `defdelegate` | [Typed forwarding](#defdelegate) |
| `positive-finite-real?` | [Duration validation](#positive-finite-real) |
| `check-host-text!` | [Text validation](#check-host-text) |

## Reference

### defer-reaction

`(defer-reaction pattern body ...)` splices a receive clause that returns a thunk.
Invoke that thunk outside the receive-only timeout handler. Its lexical envelope
bindings remain available, and reaction failures cannot be confused with mailbox
expiration. The caller owns error handling and actor lifecycle decisions.

### with-first-error

`(with-first-error (attempt failed? failure) body ...)` binds an `attempt` procedure
that calls a cleanup thunk, catches its exception, and retains the first failure.
Subsequent attempts still run. `failed?` records whether any attempt failed;
`failure` holds the original exception. The body decides when to raise it, allowing
completion state to be published before reporting failure. Cleanup thunks must not
escape their continuation.

### defdelegate

```scheme
(defdelegate (self : facade-class) self.backend prefix
  (method ((argument : Type) ...) ResultType) ...)
```

Defines typed `prefix-method` procedures using dotted dispatch to the receiver.
Their generated unchecked bindings can be registered with `implement`. It does
not register interfaces or wrap return values; ownership-changing methods and
separate inherited-interface implementations remain explicit.

### positive-finite-real?

`(positive-finite-real? value)` is a predicate macro testing whether its argument
is a finite, strictly positive real number. It evaluates its argument once.

### check-host-text!

`(check-host-text! value maximum where label)` checks that a string is nonempty
and within the UTF-8 byte limit. It returns the encoded byte length or raises a
contextual argument error.
