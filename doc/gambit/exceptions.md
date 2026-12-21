## How Gerbil differs

Gerbil has its own exception classes, and its own versions of some procedures of the host:

- An exception that a primitive raises reaches a handler inside an object of the class `RuntimeException`. The predicates
  and accessors below, such as `type-exception?` and `type-exception-arguments`, take such an object too.
- `error` raises an instance of the class `Error`, and not an error-exception. Use `error?`, `error-message` and
  `error-irritants` for it, which are in [Exception Objects](/reference/gerbil/runtime/exception-objects.md).
- `with-exception-catcher` is another name of `with-catch`.

<!-- manual -->

## Exceptions of R7RS

### r7rs-with-exception-handler r7rs-raise r7rs-raise-continuable

```scheme def
(r7rs-with-exception-handler handler thunk)
(r7rs-raise obj)
(r7rs-raise-continuable obj)
```

The procedures that R7RS calls `with-exception-handler`, `raise` and `raise-continuable`. R7RS calls the handler in the
dynamic environment of the `raise`, but with the handler outside of this one. When the handler returns, `r7rs-raise` raises
another exception, and `r7rs-raise-continuable` returns what the handler did.

```scheme
> (r7rs-with-exception-handler (lambda (e) 10) (lambda () (+ 1 (r7rs-raise-continuable 'oops))))
11
```

### error-object? error-object-message error-object-irritants

```scheme def
(error-object? obj)
(error-object-message exc)
(error-object-irritants exc)
```

`error-object?` tells whether *obj* is an exception such as `error` raises. The others return the message and the list of
the other arguments of an error-exception of the host only. They raise an exception for the errors of Gerbil: use
`error-message` and `error-irritants`, which take both.

```scheme
> (with-catch error-object? (lambda () (error "Bad thing" 1 2)))
#t
> (with-catch error-message (lambda () (error "Bad thing" 1 2)))
"Bad thing"
> (with-catch error-irritants (lambda () (error "Bad thing" 1 2)))
(1 2)
```

### file-error? read-error?

```scheme def
(file-error? obj)
(read-error? obj)
```

Whether *obj* is an exception of the host raised because a file can't be opened, or by `read` because of the syntax of its
input. They return `#f` for the `RuntimeException` that a handler gets. Use the predicates that see through it:

```scheme
> (with-catch no-such-file-or-directory-exception? (lambda () (open-input-file "/no/such/file")))
#t
> (with-catch datum-parsing-exception? (lambda () (call-with-input-string ")" read)))
#t
```

## Other exceptions

The procedures that end with `-procedure` and `-arguments` return the procedure whose call raised the exception, and the
list of the arguments of the call.

### module-not-found-exception?

```scheme def
(module-not-found-exception? obj)
(module-not-found-exception-procedure exc)
(module-not-found-exception-arguments exc)
```

Raised when the module system of the host can't find a module. The modules of Gerbil don't use it.

### invalid-utf8-encoding-exception?

```scheme def
(invalid-utf8-encoding-exception? obj)
(invalid-utf8-encoding-exception-procedure exc)
(invalid-utf8-encoding-exception-arguments exc)
```

Raised when bytes that should be UTF-8 aren't.

### invalid-hash-number-exception?

```scheme def
(invalid-hash-number-exception? obj)
(invalid-hash-number-exception-procedure exc)
(invalid-hash-number-exception-arguments exc)
```

Raised by `serial-number->object` when no object has that serial number.

### nonempty-input-port-character-buffer-exception?

```scheme def
(nonempty-input-port-character-buffer-exception? obj)
(nonempty-input-port-character-buffer-exception-procedure exc)
(nonempty-input-port-character-buffer-exception-arguments exc)
```

Raised when bytes are read from a port, or its settings are changed, while there are still characters in its character buffer.

### rpc-remote-error-exception?

```scheme def
(rpc-remote-error-exception? obj)
(rpc-remote-error-exception-procedure exc)
(rpc-remote-error-exception-arguments exc)
(rpc-remote-error-exception-message exc)
```

Raised for an error at the other end of a remote procedure call of the host. The message says what it was. Gerbil doesn't
use these calls: see [Actors](/reference/std/actor.md).

### err-code->string

```scheme def
(err-code->string code)
```

Returns the message for an error code of the operating system or of the host, such as the one that `os-exception-code` returns.

### primordial-exception-handler

```scheme def
(primordial-exception-handler exc)
```

The exception handler that a thread starts with, when no other is there. It ends the thread with the exception.
