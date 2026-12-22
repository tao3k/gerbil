# Operating system errors

## Overview

The native bindings use negative error numbers for failed system calls. Use these forms to decide which errors can be handled locally and which should raise an exception.

A failed nonblocking read may simply mean that no bytes are ready. Inspect the
result before deciding whether to wait and retry or to raise an `OSError` for
the caller.

```scheme
(import :std/os/error)
```

### Recognize a pending operation

```scheme
(errno-case (fx- EAGAIN)
  ((EAGAIN EWOULDBLOCK) 'pending)
  (else 'other))
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`OSError`](#oserror), [`os-error?`](#oserror), [`OSError-errno`](#oserror) | Inspect an OS error. |
| [`EINTR`](#eintr), [`EAGAIN`](#eintr), [`EWOULDBLOCK`](#eintr) | Recognize interrupted and pending calls. |
| [`check-os-error`](#check-os-error) | Check a single call. |
| [`do-syscall`](#do-syscall), [`do-syscall64`](#do-syscall) | Retry interrupted calls. |
| [`do-try-syscall`](#do-try-syscall) | Customize the return convention. |
| [`errno-case`](#errno-case) | Dispatch on a negative result. |
| [`raise-os-error`](#raise-os-error) | Raise an OS error. |
| [`with-error`](#with-error) | Clean up after failure. |
| [`strerror`](#strerror) | Interpret error numbers. |

## Reference

### Types and templates

#### OSError

```scheme def
(deferror-class OSError (errno) os-error?)
```

`os-error?` recognizes an `OSError`. Exceptions raised by `raise-os-error` carry a positive error number in `OSError-errno`.

### Constants

#### EINTR

```scheme def
EINTR
EAGAIN
EWOULDBLOCK
```

`EINTR` indicates that a signal interrupted the call. A nonblocking
operation that cannot make progress can return `EAGAIN` or `EWOULDBLOCK`.
The two names can have the same value. Use the positive names in
`errno-case` clauses even when the primitive returns a negative number.

### Macros

#### check-os-error

```scheme def
(check-os-error (prim arg ...) [errno: get-errno])
```

Evaluates the arguments once and returns a nonnegative result. A negative result raises an OS error. The optional error extractor defaults to fixnum negation.

#### do-syscall

```scheme def
(do-syscall (prim arg ...) [raise: raise-error] errno ...)
(do-syscall64 (prim arg ...) errno ...)
```

Retry on `EINTR`. Return the original negative result for listed errors and raise on other errors. `do-syscall` expects a fixnum result and accepts a custom raiser. `do-syscall64` accepts integer results.

#### do-try-syscall

```scheme def
(do-try-syscall (prim arg ...) errno: get-errno result: result
                error: error? eqv: same? [raise: raise-error] errno ...)
```

This is the underlying retry form. The error predicate detects failure, the extractor yields the error number and the result procedure handles listed errors.

#### errno-case

```scheme def
(errno-case result ((errno ...) body ...) ... (else fallback ...))
```

Negates the result and compares it against each group of positive error numbers. Include an `else` clause.

#### raise-os-error

```scheme def
(raise-os-error where errno irritant ...)
```

Accepts either sign for `errno`. Records the primitive and irritants and uses `strerror` for the message.

#### with-error

```scheme def
(with-error cleanup body ...)
```

If the body raises, evaluate `cleanup` and re-raise the original exception. On success no cleanup runs.

### Procedures

#### strerror

```scheme def
(def-C-lambda (strerror (errno : int))
  => char-string)
```

`strerror` returns a message for an error number.
