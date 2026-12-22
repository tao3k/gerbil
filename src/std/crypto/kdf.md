# Key derivation

## Overview

The module derives keys with scrypt. Both the passphrase and salt
are byte vectors. Applications choose the encoding before the call.

On the native target, `scrypt-workers` controls how many derivations can run
concurrently in the shared pool. The setting affects scheduling across
requests. A single derivation still receives its own parameters and inputs.

```scheme
(import :std/crypto/kdf)
```

### Calling the binding

```scheme
(def (derive passphrase salt)
  (scrypt (string->utf8 passphrase) salt 32))
```

The result length is in bytes. Keep the parameters and salt associated
with a derived value for subsequent calls.

## Exports

| Binding | Purpose |
| --- | --- |
| [`scrypt`](#scrypt) | Derive a byte vector. |
| [`scrypt-workers`](#scrypt-workers) | Set the number of native workers. |

## Reference

### Procedures

#### scrypt

```scheme def
(def (scrypt (pass : :u8vector)
             (salt : :u8vector)
             (size :~ nonnegative-fixnum?)
             (N    :~ nonnegative-fixnum? := 131072)
             (r    :~ nonnegative-fixnum? := 8)
             (p    :~ nonnegative-fixnum? := 1)
             maxmem: (maxmem :~ (? (or not u64?)) := #f))
  => :u8vector)
```

Return a new vector of `size` bytes. The optional arguments control the
cost (`N`), block size (`r`) and parallelization factor (`p`) of the derivation.
The keyword `maxmem:` limits memory in bytes per call. With `#f` the native
binding leaves the limit to libcrypto. Backend failure raises a
[LibCryptoError](error.md).

On the native backend a worker performs the derivation by default. The
calling Gerbil thread waits for the result while other threads can run.
JavaScript always runs the derivation on the calling thread.

#### scrypt-workers

```scheme def
(scrypt-workers)
(scrypt-workers n)
```

This parameter defaults to `1`. Each native call to [scrypt](#scrypt) with
a positive setting sets the target size of the process-wide worker pool.
The parameter is dynamically scoped, but the pool is shared. A later call
can change the target for everyone. Excess workers finish their current
jobs before exiting. Zero runs the call synchronously and leaves the pool
unchanged. The parameter has no effect in JavaScript.

```scheme
;; Allow up to four concurrent derivations.
(scrypt-workers 4)

;; Run this derivation on the calling thread.
(parameterize ((scrypt-workers 0))
  (scrypt pass salt 32))
```

The worker count limits concurrent derivations. Each queued job still
holds a pipe and copies of the input bytes. Limit outstanding requests
in the application to bound those resources. Terminating a waiting Gerbil
thread does not cancel its native job. After the pool starts, a forked
child must `exec` before using the pool.
