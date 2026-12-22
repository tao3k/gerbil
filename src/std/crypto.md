# Cryptography

Import the module that provides the operation you need. The native
implementation uses libcrypto. The [public key reference](crypto/pkey.md)
describes the key types, byte representations and signature operations.

Start with the representation you have. For example, the digest API takes a
complete byte vector or accepts chunks through a context, so a file and an
in-memory value can use the same algorithm.

## Modules

| Import | Use it to |
| --- | --- |
| [`:std/crypto/digest`](crypto/digest.md) | Compute a digest incrementally or over a byte vector. |
| [`:std/crypto/cipher`](crypto/cipher.md) | Work with cipher contexts and byte buffers. |
| [`:std/crypto/hmac`](crypto/hmac.md) | Compute a message authentication code with a shared key. |
| [`:std/crypto/kdf`](crypto/kdf.md) | Derive bytes from a passphrase and salt with scrypt. |
| [`:std/crypto/pkey`](crypto/pkey.md) | Import and export keys and sign or verify messages. |
| [`:std/crypto/random`](crypto/random.md) | Obtain random bytes. |
| [`:std/crypto/error`](crypto/error.md) | Handle errors raised by the crypto bindings. |

## Digesting a byte vector

```scheme
(import :std/crypto/digest :std/encoding/hex)
(hex-encode (sha256 (string->utf8 "Hello Gerbil")))  ; => "b202f46d2ef4fc97f3628d6619b50911bc09c29550102b2c0d3976b8ad33f204"
```

`sha256` returns bytes. Here `hex-encode` converts those bytes to text
for display. For input already available through a reader, the digest
module also provides `digest-update-from-reader!`.
