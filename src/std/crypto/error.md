# Crypto backend errors

## Overview

The crypto bindings report backend failures with `LibCryptoError`.
Argument errors and contract violations can be raised separately.

Catch `LibCryptoError` at the boundary where the application knows which
operation it attempted. A diagnostic can then identify the input or
destination alongside the backend's account of the failure.

```scheme
(import :std/crypto/error)
```

### Handling a backend failure

```scheme
(def (run-operation thunk)
  (try (thunk)
       (catch (libcrypto-error? e) (exception->string e))))
(run-operation (lambda () 42))   ; => 42
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`LibCryptoError`](#libcryptoerror), [`LibCryptoError?`](#libcryptoerror), [`libcrypto-error?`](#libcryptoerror) | Identify a backend exception. |
| [`raise-libcrypto-error`](#raise-libcrypto-error) | Raise the current error. |
| [`with-libcrypto-error`](#with-libcrypto-error) | Check a backend result. |

## Reference

### Types and templates

#### LibCryptoError

```scheme def
(deferror-class LibCryptoError () libcrypto-error?
  (lambda (self ctx errno . irritants) ...))
```

The error carries a reason string, context, backend information, numeric code and additional irritants.

### Macros

#### raise-libcrypto-error

```scheme def
(raise-libcrypto-error where irritants ...)
```

Read the next error code from the backend and raise a `LibCryptoError`.

#### with-libcrypto-error

```scheme def
(with-libcrypto-error where (primitive arg ...) success?)
```

Evaluate the arguments, call the primitive and test its result. The success predicate defaults to `positive?`. On failure report the operation and arguments.
