# TLS error test fixtures

These native fixtures let the TLS tests exercise error conversion under
controlled conditions. The application error types are in the sibling error
module.

A test can set up a particular native error and examine the exception that
crosses into Gerbil. Applications can handle the [public error
types](error.md) without importing the fixtures.

```scheme
(import :std/net/ssl/error-test-support)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [Native constants](#native-constants) | Identify TLS failures in the error fixtures. |
| [`ssl-test-clear-errors!`](#ssl-test-clear-errors) | Clear the current thread's error queue before setting up a test. |
| [`ssl-test-disable-protocols!`](#ssl-test-disable-protocols) | Disable protocol negotiation on the test connection to exercise handshake failures. |
| [`ssl-test-first-error`](#ssl-test-first-error) | Inspect the oldest error in the test queue. |
| [`ssl-test-last-error`](#ssl-test-last-error) | Inspect the most recent error in the test queue. |
| [`ssl-test-push-error!`](#ssl-test-push-error) | Insert an error with the requested reason into the test queue. |

See also [SSL/TLS Sockets](../ssl.md).

## Reference

### Constants

#### Native constants

`TEST_SSL_ERROR_SSL`, `TEST_SSL_ERROR_SYSCALL`, `TEST_SSL_INTERNAL`,
`TEST_SSL_MALLOC`, `TEST_SSL_NEGOTIATION`.

### Procedures

#### ssl-test-clear-errors!

```scheme def
(def-C-lambda (ssl-test-clear-errors!)
  => void)
```

Clear the current thread's error queue before setting up a test.

#### ssl-test-disable-protocols!

```scheme def
(def-C-lambda (ssl-test-disable-protocols! (ssl : SSL*))
  => bool)
```

Disable protocol negotiation on the test connection to exercise handshake
failures.

#### ssl-test-first-error

```scheme def
(def-C-lambda (ssl-test-first-error)
  => unsigned-long)
```

Inspect the oldest error in the test queue.

#### ssl-test-last-error

```scheme def
(def-C-lambda (ssl-test-last-error)
  => unsigned-long)
```

Inspect the most recent error in the test queue.

#### ssl-test-push-error!

```scheme def
(def-C-lambda (ssl-test-push-error! (reason : int))
  => void)
```

Insert an error with the requested reason into the test queue.
