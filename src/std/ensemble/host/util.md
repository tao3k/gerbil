<!-- © Gerbil contributors -->
# Host Implementation Utilities

Host components share these helpers for validating inputs, forwarding
methods and collecting errors during cleanup. Application code normally
imports the [Host](../host.md) instead.

A shutdown may need to release several resources even if the first close
reports an error. The cleanup helpers let a component finish the remaining
operations and retain the errors for its caller.

```scheme
(import :std/ensemble/host/util)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`defdelegate`](#defdelegate) | Define typed forwarding procedures for interface methods. |
| [`defer-reaction`](#defer-reaction) | Delay a reaction until after the receive operation returns. |
| [`positive-finite-real?`](#positive-finite-real) | Test for a finite, strictly positive real number. |
| [`with-first-error`](#with-first-error) | Run cleanup actions and retain the first failure. |
| [`check-host-text!`](#check-host-text) | Validate nonempty text and return its UTF-8 byte length. |

## Reference

### Macros

#### defdelegate

```scheme def
(defdelegate (self : facade-class) self.backend prefix
  (method ((argument : Type) ...) ResultType) ...)
```

Defines typed `prefix-method` procedures using dotted dispatch to the receiver.
Their generated unchecked bindings can be registered with `implement`. It does
not register interfaces or wrap return values; ownership-changing methods and
separate inherited-interface implementations remain explicit.

#### defer-reaction

```scheme def
(defer-reaction pattern body ...)
```

`(defer-reaction pattern body ...)` splices a receive clause that returns a thunk.
Invoke that thunk outside the receive-only timeout handler. Its lexical envelope
bindings remain available, and reaction failures cannot be confused with mailbox
expiration. The caller owns error handling and actor lifecycle decisions.

#### positive-finite-real?

```scheme def
(positive-finite-real? expr)
```

`(positive-finite-real? value)` is a predicate macro testing whether its argument
is a finite, strictly positive real number. It evaluates its argument once.

#### with-first-error

```scheme def
(with-first-error (attempt failed? failure) body ...)
```

`(with-first-error (attempt failed? failure) body ...)` binds an `attempt` procedure
that calls a cleanup thunk, catches its exception, and retains the first failure.
Subsequent attempts still run. `failed?` records whether any attempt failed;
`failure` holds the original exception. The body decides when to raise it, allowing
completion state to be published before reporting failure. Cleanup thunks must not
escape their continuation.

### Procedures

#### check-host-text!

```scheme def
(def (check-host-text! (value   : :string)
                       (maximum : :fixnum)
                       (where   : :t)
                       (label   : :string))
  => :fixnum)
```

`check-host-text!` checks that a string is nonempty
and within the UTF-8 byte limit. It returns the encoded byte length or raises a
contextual argument error.
