# Exceptions and Errors

## Overview

Define an error class, raise an error with the operation and its arguments,
or recognize a particular failure in a handler. The hierarchy distinguishes
contract violations, invalid operation contexts and I/O failures.

Give a recoverable condition a class callers can recognize. For example, a
reader reaching a closed stream and a caller supplying an invalid argument
call for different responses, even if both occur during a read.

```scheme
(import :std/error)
```

### Raising and reporting errors

The Gerbil prelude provides `error` and `raise`. Use
[`deferror-class`](#deferror-class) to give callers a way to recognize
a specific failure without parsing its message.

Suppose a configuration setting can have the value `#f`. A lookup must
distinguish that value from a missing key. Here `require-setting` catches
the table’s [`UnboundKeyError`](#unboundkeyerror) and raises a more
specific error that carries the missing key.

```scheme
(deferror-class MissingSetting (key))

(def (require-setting settings key)
  (try (hash-ref settings key)
    (catch (UnboundKeyError? e)
      (raise (MissingSetting "missing setting" key: key)))))

(def settings (hash (verbose #f)))
(require-setting settings 'verbose)    ; => #f

(try (require-setting settings 'port)
  (catch (MissingSetting? e)
    (MissingSetting-key e)))           ; => port
```

The handler matches only `MissingSetting`. Other exceptions propagate
to the enclosing handler.

When `raise` receives a [`StackTrace`](#stacktrace) instance, it captures
the continuation unless the object already carries one. Reraising the same
error preserves the original failure site. For exceptions without that
mixin, run the computation under
[`with-exception-stack-trace`](#with-exception-stack-trace).

## Exports

| Binding | Purpose |
| --- | --- |
| [`Closed`](#closed), [`Closed?`](#closed) | Use of a closed resource. |
| [`ContextError`](#contexterror), [`ContextError?`](#contexterror) | Operation invalid in the current state. |
| [`ContractViolation`](#contractviolation), [`ContractViolation?`](#contractviolation) | Failure to satisfy a contract. |
| [`Error`](#error), [`Error?`](#error), [`Error-message`](#error), [`Error-where`](#error), [`Error-irritants`](#error), [`Error:::init!`](#error) | Represent a diagnostic with a message. |
| [`Exception`](#exception), [`Exception?`](#exception) | Root exception type. |
| [`IOError`](#ioerror), [`IOError?`](#ioerror) | Input or output failure. |
| [`PrematureEndOfInput`](#prematureendofinput), [`PrematureEndOfInput?`](#prematureendofinput) | Unexpected end of input. |
| [`RuntimeException`](#runtimeexception), [`RuntimeException?`](#runtimeexception) | Represent a runtime exception. |
| [`StackTrace`](#stacktrace), [`StackTrace?`](#stacktrace) | Represent a captured trace. |
| [`Timeout`](#timeout), [`Timeout?`](#timeout) | An operation ran out of time. |
| [`UnboundKeyError`](#unboundkeyerror), [`UnboundKeyError?`](#unboundkeyerror) | Lookup of an absent key. |
| [`UnsupportedMethod`](#unsupportedmethod), [`UnsupportedMethod?`](#unsupportedmethod) | Identify an unsupported operation. |
| [`BUG`](#bug) | Report an internal error. |
| [`check-argument`](#check-argument) | Enforce a precondition. |
| [`deferror-class`](#deferror-class) | Define an error subtype. |
| [`defraise/context`](#defraisecontext) | Define a macro for raising an error with source information. |
| [`exception-context`](#exception-context) | Obtain a source location at expansion time. |
| [`ignore-errors`](#ignore-errors) | Supply a fallback on failure. |
| [`raise-bad-argument`](#raise-bad-argument) | Report an invalid argument. |
| [`raise-context-error`](#raise-context-error) | Raise a context error. |
| [`raise-contract-violation`](#raise-contract-violation) | Raise a contract violation. |
| [`raise-io-closed`](#raise-io-closed) | Raise a closed-resource error. |
| [`raise-io-error`](#raise-io-error) | Raise an I/O error. |
| [`raise-premature-end-of-input`](#raise-premature-end-of-input) | Raise a premature end-of-input error. |
| [`raise-timeout`](#raise-timeout) | Raise a timeout. |
| [`raise-unbound-key`](#raise-unbound-key) | Raise a missing-key error. |
| [`raise-unsupported-method`](#raise-unsupported-method) | Report an unsupported method. |
| [`raise/context`](#raisecontext) | Set the origin of an error before raising it. |
| [`report-errors`](#report-errors) | Display a caught exception and return a fallback. |
| [`TODO`](#todo) | Signal an unimplemented operation. |
| [`with-exit-on-error`](#with-exit-on-error) | Set the exit policy for a body. |
| [`call-with-exit-on-error`](#call-with-exit-on-error) | Run a thunk with an exit policy. |
| [`context-error?`](#context-error) | Recognize an invalid operation for this context. |
| [`contract-violation-error?`](#contract-violation-error) | Recognize a failed contract. |
| [`dump-stack-trace!`](#dump-stack-trace) | Print a stack trace. |
| [`dump-stack-trace?`](#dump-stack-trace-1) | Control whether to show the stack. |
| [`exception->string`](#exception-string) | Render an exception. |
| [`exit-on-error?`](#exit-on-error) | Control exit on failure. |
| [`exit-with-error`](#exit-with-error) | Report failure and exit. |
| [`io-closed-error?`](#io-closed-error) | Recognize use of a closed resource. |
| [`io-error?`](#io-error) | Recognize an I/O failure. |
| [`is-it-bug?`](#is-it-bug) | Recognize an internal error. |
| [`is-it-todo?`](#is-it-todo) | Recognize an unimplemented operation. |
| [`premature-end-of-input-error?`](#premature-end-of-input-error) | Recognize premature end of input. |
| [`timeout-error?`](#timeout-error) | Recognize a timeout. |
| [`unbound-key-error?`](#unbound-key-error) | Recognize a missing key. |
| [`unsupported-method-error?`](#unsupported-method-error) | Recognize an unsupported method. |
| [`with-exception-stack-trace`](#with-exception-stack-trace) | Record an exception trace. |

## Reference

### Types and templates

#### Closed

```scheme def
(deferror-class (Closed IOError) () io-closed-error?)
```

An `IOError` raised when an operation requires an open resource.

#### ContextError

```scheme def
(deferror-class ContextError () context-error?)
```

An `Error` for an operation that is invalid in the current state.

#### ContractViolation

```scheme def
(defclass (ContractViolation Error) ())
```

An `Error` raised when a check fails. For example, `check-argument` records the argument and the failed expectation.

#### Error

```scheme def
(defclass (Error StackTrace Exception) (message irritants where)
  constructor: :init!
  transparent: #t)
(Error message where: origin irritants: objects)
(Error? obj)
(Error-message err)
(Error-where err)
(Error-irritants err)
(Error:::init! self message . rest)
```

`Error` extends `Exception` and mixes in `StackTrace`. Only `message` is
required. It is converted to a string for display. Pass `where:` to
identify the source of the error and `irritants:` for the associated values.

`Error-message`, `Error-where` and `Error-irritants` read those fields.
A subclass initializer can call `(Error:::init! self message where: origin
irritants: objects)` to initialize the inherited fields.

#### Exception

```scheme def
(defclass Exception ())
```

The base class of Gerbil exceptions. A subclass can represent a control transfer without carrying a diagnostic or capturing a stack.

#### IOError

```scheme def
(deferror-class IOError () io-error?)
```

The base class for I/O errors. Catch it to handle both `Closed` and `PrematureEndOfInput`.

#### PrematureEndOfInput

```scheme def
(deferror-class (PrematureEndOfInput IOError) () premature-end-of-input-error?)
```

An `IOError` raised when a read reaches the end of input before it has obtained the required data.

#### RuntimeException

```scheme def
(defclass (RuntimeException StackTrace Exception) (exception)
  transparent: #t)
```

A subclass of `Exception` that mixes in `StackTrace`. Its `exception` slot holds the original Gambit exception.

#### StackTrace

```scheme def
(defclass StackTrace (continuation)
  transparent: #t)
```

A mixin with a `continuation` slot. `raise` fills it on the first raise. A handler can inspect the original failure even after a reraise.

#### Timeout

```scheme def
(deferror-class Timeout () timeout-error?)
```

An `Error` raised when an operation exceeds its time limit.

#### UnboundKeyError

```scheme def
(defclass (UnboundKeyError Error) ()
  constructor: :init!)
```

An `Error` raised by a lookup that requires a key to be present.

#### UnsupportedMethod

```scheme def
(deferror-class UnsupportedMethod () unsupported-method-error?)
```

An `Error` for an unsupported operation. Both `UnsupportedMethod?` and `unsupported-method-error?` recognize its instances.

### Macros

The `raise-*` macros use the source location of `where` for the diagnostic.
The first irritant is the quoted `where` form, followed by any details the
macro records and the irritants supplied by the caller.

#### BUG

```scheme def
(BUG where message irritants ...)
```

Raise an internal error with a `BUG:` prefix on `message`. The exported
name is a raising macro. Use [`is-it-bug?`](#is-it-bug) in a handler.

#### check-argument

```scheme def
(check-argument expr expectation argument)
```

Evaluate `expr`. If it returns `#f`, raise a `ContractViolation` that
identifies the failed expression, describes the expected input with the
string `expectation`, and includes the value of `argument`.

#### deferror-class

```scheme def
(deferror-class Class slots)
(deferror-class Class slots predicate-alias)
(deferror-class Class slots predicate-alias constructor)
(deferror-class (Class Super ...) slots)
(deferror-class (Class Super ...) slots predicate-alias)
(deferror-class (Class Super ...) slots predicate-alias constructor)
```

A bare class name extends `Error`. The parenthesized form supplies
the superclasses explicitly. Both forms accept an alias for the class
predicate and an initializer, which defaults to `Error:::init!`. Pass
`#f` for the alias to supply an initializer without naming a predicate.

#### defraise/context

```scheme def
(defraise/context (rule where args ...)
  (Class message irritants: irritants))
```

Define a raising macro named `rule`. It uses the location of `where`
for the diagnostic and prepends the quoted `where` form to the irritants.

#### exception-context

```scheme def
(exception-context)
(exception-context form)
```

Expand to the source location of the call or the supplied form.
If no location is available, use the enclosing context identifier.

#### ignore-errors

```scheme def
(ignore-errors expr rest ...)
(ignore-errors => fallback expr rest ...)
```

Return the results of the body. If the body raises, return void in the
first form or evaluate and return `fallback` in the second.

#### raise-bad-argument

```scheme def
(raise-bad-argument where expectation irritants ...)
```

Raise a `ContractViolation` with the supplied `expectation` among its irritants.

#### raise-context-error

```scheme def
(raise-context-error where message irritants ...)
```

Raise a `ContextError` when the current state precludes the operation.

#### raise-contract-violation

```scheme def
(raise-contract-violation where contract irritants ...)
```

Raise a `ContractViolation` with the quoted `contract` form among its irritants.

#### raise-io-closed

```scheme def
(raise-io-closed where message irritants ...)
```

Raise a `Closed` error for an operation on a closed resource.

#### raise-io-error

```scheme def
(raise-io-error where message irritants ...)
```

Raise an `IOError` with the supplied message.

#### raise-premature-end-of-input

```scheme def
(raise-premature-end-of-input where irritants ...)
```

Raise a `PrematureEndOfInput` error when a read ends too soon.

#### raise-timeout

```scheme def
(raise-timeout where message irritants ...)
```

Raise a `Timeout` error for an operation that exceeded its time limit.

#### raise-unbound-key

```scheme def
(raise-unbound-key where irritants ...)
```

Raise an `UnboundKeyError` when a required key has no associated value.

#### raise-unsupported-method

```scheme def
(raise-unsupported-method where method irritants ...)
```

Raise an `UnsupportedMethod` error with the quoted method name among its irritants.

#### raise/context

```scheme def
(raise/context err)
(raise/context err where: form)
```

Set the `where` slot of `err` to the call site and raise it. Supply
`where:` to use the location of another source form.

#### report-errors

```scheme def
(report-errors expr rest ...)
(report-errors => fallback expr rest ...)
```

Return the results of the body. If the body raises, display the exception
on the current error port, then return void or evaluate `fallback`.

#### TODO

```scheme def
(TODO where irritants ...)
```

Raise an error identifying the operation that still needs an implementation.
Use an identifier for `where`. Its name appears in the message after `TODO:`.

#### with-exit-on-error

```scheme def
(with-exit-on-error body ...)
```

Evaluate `body ...` as a thunk passed to [`call-with-exit-on-error`](#call-with-exit-on-error).

### Procedures

#### call-with-exit-on-error

```scheme def
(def (call-with-exit-on-error thunk))
```

Run `thunk` and return its results. If it raises, call
[`exit-with-error`](#exit-with-error) when `(exit-on-error?)` is true.
Otherwise, reraise the exception.

#### context-error?

```scheme def
(def context-error? ContextError?)
```

Recognize an operation that is invalid in the current state.

#### contract-violation-error?

```scheme def
(def contract-violation-error? ContractViolation?)
```

Recognize a failed contract, including a failure of [`check-argument`](#check-argument).

#### dump-stack-trace!

```scheme def
(def (dump-stack-trace! cont exn (error-port (current-error-port))))
```

Print the current thread and `exn` to `error-port`. If `exn` does not mix
in `StackTrace`, also print the backtrace of the continuation `cont`.

#### dump-stack-trace?

```scheme def
(def dump-stack-trace? (make-parameter #f))
```

The runtime sets this parameter to `#t` at startup. Bind it to `#f`
to suppress stack traces for the dynamic extent of a diagnostic.

```scheme
(parameterize ((dump-stack-trace? #f))
  (display-exception (Error "invalid setting") (current-error-port)))
```

#### exception->string

```scheme def
(def (exception->string e) => :string)
```

Capture the output of `display-exception` as a string.

#### exit-on-error?

```scheme def
(def exit-on-error? (make-parameter #t))
```

Bind this parameter to `#f` to let an enclosing handler catch errors from
`call-with-exit-on-error` and `with-exit-on-error`. The default is to exit.

#### exit-with-error

```scheme def
(def (exit-with-error e))
```

Print the build manifest and exception `e` to the current error port,
then exit with status 2.

#### io-closed-error?

```scheme def
(def io-closed-error? Closed?)
```

Recognize an attempt to use a closed resource.

#### io-error?

```scheme def
(def io-error? IOError?)
```

Recognize an I/O failure, including a closed resource or premature end of input.

#### is-it-bug?

```scheme def
(def is-it-bug? BUG?)
```

Recognize the internal error raised by [`BUG`](#bug).

#### is-it-todo?

```scheme def
(def is-it-todo? TODO?)
```

Recognize an unimplemented operation reported by [`TODO`](#todo).

#### premature-end-of-input-error?

```scheme def
(def premature-end-of-input-error? PrematureEndOfInput?)
```

Recognize an incomplete read caused by reaching the end of input.

#### timeout-error?

```scheme def
(def timeout-error? Timeout?)
```

Recognize a failure caused by exceeding a time limit.

#### unbound-key-error?

```scheme def
(def unbound-key-error? UnboundKeyError?)
```

Recognize a failed lookup of a required key.

#### unsupported-method-error?

```scheme def
(def unsupported-method-error? UnsupportedMethod?)
```

Recognize a request for a method that the receiver does not support.

#### with-exception-stack-trace

```scheme def
(def (with-exception-stack-trace (thunk : :procedure)
                                 (error-port : :port := (current-error-port))))
```

Run `thunk` under a handler that calls [`dump-stack-trace!`](#dump-stack-trace)
when `(dump-stack-trace?)` is true. In either case the handler passes the
exception to the previous handler.
