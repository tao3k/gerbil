# Random bytes

## Overview

Allocate a byte vector or fill mutable storage supplied by the caller.
The C implementation uses libcrypto. The JavaScript implementation uses
`getRandomValues` in chunks.

Use `random-bytes` when the result should have its own lifetime. If the
destination already has space for the result, the filling operation can write
directly into that storage.

```scheme
(import :std/crypto/random)
```

### Reusing storage

```scheme
(def buffer (make-u8vector 32))
(random-bytes! buffer)
(u8vector-length buffer)    ; => 32
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`random-bytes`](#random-bytes-1) | Allocate and fill a vector. |
| [`random-bytes!`](#random-bytes-destructive) | Fill a vector in place. |

## Reference

### Procedures

#### random-bytes

```scheme def
(def (random-bytes (len : :fixnum) (strength 0 : :fixnum))
  => :u8vector)
```

Return a new vector containing `len` bytes. The optional argument is forwarded to `random-bytes!`.

#### random-bytes! (destructive)

```scheme def
(def (random-bytes! (bytes : :u8vector) (strength 0 : :fixnum))
  => :void)
```

Write the entire vector. On C it uses the private generator, `RAND_priv_bytes_ex`, with `strength` as the requested security strength in bits; 0 asks for the default. It raises a `LibCryptoError` if OpenSSL cannot supply that strength. The JavaScript implementation ignores this argument.
