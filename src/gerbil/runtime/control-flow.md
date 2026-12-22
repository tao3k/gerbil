# Control flow

These procedures underlie the prelude's [control forms](../core/control.md)
and [promise syntax](../core/data.md).

A procedure that takes a thunk can decide when to run it and what to do if it
raises. A promise adds another choice. It can retain the result so that later
callers share the first computation.

## Promises

`(make-promise thunk)` creates a delayed computation. `(force p)`
requests the result and reuses a computed value. `(promise? x)` tests
the representation. `force` also accepts ordinary values. A literal
used with `delay` can therefore avoid allocation.

`(make-atomic-promise thunk)` serializes access to the underlying
promise with a mutex. Use it for shared initialization. Entering the
protected computation again through a captured continuation is an error.

```scheme
(def p (make-atomic-promise (lambda () (vector 42))))
(eq? (force p) (force p))            ; #t
```

## call-with-parameters

`(call-with-parameters thunk parameter value ...)` installs the
parameter and value pairs for the dynamic extent of `thunk`. It returns
the result of the thunk. With no pairs it simply calls the thunk.
`call/parameters` is an alias. Use `parameterize` when supplying the
body as source rather than a procedure.

## with-catch and with-exception-handler

`(with-catch handler thunk)` returns the thunk's result on success.
When a raise transfers control to the catcher, the handler runs in the
continuation of the call and its result becomes the result of the
whole operation. `with-exception-catcher` is an alias.

`(with-exception-handler handler thunk)` installs a handler in the
dynamic extent of the thunk. A continuable raise may use the handler's
return value to resume execution. An ordinary `raise` must escape.
See [exception objects](exception-objects.md).

```scheme def
(with-catch (lambda (exn) 'failed)
  (lambda () (raise 'bad-input)))   ; failed
(with-exception-handler (lambda (exn) 4)
  (lambda () (+ 1 (raise-continuable 'missing)))) ; 5
```

## with-unwind-protect

`(with-unwind-protect thunk cleanup)` uses `dynamic-wind` to invoke
`cleanup` on normal return, an exception or an escape via a continuation.
It rejects reentry into the protected extent.
`(with-unwind-protect! thunk cleanup)` handles returns and exceptions,
with cleanup at most once. It omits protection against continuation
escapes. In the latter form, an exception from cleanup supersedes the
original exception.
