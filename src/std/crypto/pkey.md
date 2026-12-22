# Public Key Signatures

## Overview

Import `:std/crypto/pkey` for raw public/private keys and one-shot signatures backed
by libcrypto. These signing operations use the key's intrinsic digest (Ed25519 or
Ed448); they do not select a digest for RSA/ECDSA.

For a message inside a larger byte vector, the range operations let the caller
identify the bytes to sign without building another vector. The offsets refer
to the encoded bytes.

```scheme
(import :std/crypto/pkey)
```

### Range Operations And Ownership

Range operations borrow keys and vectors for the call. Do not release keys or
mutate input ranges concurrently. Bounds are half-open and checked before entering
C, with `0 <= start <= end <= vector-length`. Empty data ranges are valid. Native
shims also check range bounds before pointer arithmetic. Signature output must not
overlap the input data being signed.

Signing returns the signature's used length and does not shrink the output vector.
This supports reusable/cache-backed buffers: pass that length as the verification
signature end, not the buffer's potentially larger capacity. For Ed25519, the
signature length is 64 bytes. Insufficient output capacity raises a libcrypto error;
output contents are unspecified on failure. No operation owns or returns the
caller's vector to a cache. Each range operation releases its temporary native
digest context on success or exception; native crypto internals may still allocate.

These are ordinary one-shot EdDSA operations over a slice, not Ed25519ph, not an
incremental signing API and not an application authorization policy. Invalid
signatures return false; initialization failures raise. Existing whole-vector APIs
retain their behavior.

## Exports

| Export | Description |
| --- | --- |
| [`PrivKey`](#privkey), [`PubKey`](#pubkey) | Key wrappers and generated struct bindings. |
| [`key->bytes`](#key-bytes) | Shared raw-key export macro. |
| [`bytes->ed25519-private-key`](#bytes-ed25519-private-key) | Import a raw Ed25519 private key. |
| [`bytes->ed25519-public-key`](#bytes-ed25519-public-key) | Import a raw Ed25519 public key. |
| [`bytes->private-key`](#bytes-private-key) | Import a raw private key by libcrypto type. |
| [`bytes->public-key`](#bytes-public-key) | Import a raw public key by libcrypto type. |
| [`digest-sign!`](#digest-sign) | Sign a whole bytevector, returning its signature. |
| [`digest-sign-range!`](#digest-sign-range) | Sign a data range into caller-owned storage without shrinking it. |
| [`digest-verify!`](#digest-verify) | Verify whole data/signature bytevectors. |
| [`digest-verify-range!`](#digest-verify-range) | Verify data/signature ranges without copying. |
| [`generate-ed25519-key`](#generate-ed25519-key) | Generate a private Ed25519 key. |
| [`private-key->private-bytes`](#private-key-private-bytes) | Export raw secret key bytes. |
| [`private-key->public-bytes`](#private-key-public-bytes) | Export a private key's public bytes. |
| [`public-key->bytes`](#public-key-bytes) | Export raw public key bytes. |

## Reference

### Types and templates

#### PrivKey

```scheme def
(defstruct PrivKey
  ((type : :fixnum)
   (key :- :foreign))
  transparent: #f)
```

`(PrivKey type key)` wraps a fixnum libcrypto algorithm type and native private key.
Generated struct bindings include `PrivKey-type` and `PrivKey-key`. Manage the
native pointer's ownership with the creating context or caller; do not release a
borrowed key supplied by another owner.

#### PubKey

```scheme def
(defstruct PubKey
  ((type : :fixnum)
   (key :- :foreign))
  transparent: #f)
```

`(PubKey type key)` is the corresponding public-key wrapper, with generated
`PubKey-type` and `PubKey-key` accessors.

### Macros

#### key->bytes

```scheme def
(key->bytes pkey get_raw)
```

`(key->bytes native-key raw-export-procedure)` is the shared macro that queries
output size, allocates a bytevector and invokes the raw export procedure.

### Procedures

#### bytes->ed25519-private-key

```scheme def
(def (bytes->ed25519-private-key (bytes : :u8vector))
  => PrivKey)
```

`(bytes->ed25519-private-key bytes) => PrivKey` imports raw secret Ed25519 bytes.

#### bytes->ed25519-public-key

```scheme def
(def (bytes->ed25519-public-key (bytes : :u8vector))
  => PubKey)
```

`(bytes->ed25519-public-key bytes) => PubKey` imports raw public Ed25519 bytes.

#### bytes->private-key

```scheme def
(def (bytes->private-key (type  : :fixnum)
                         (bytes : :u8vector))
  => PrivKey)
```

`(bytes->private-key type bytes) => PrivKey` imports a raw key with the supplied
fixnum libcrypto algorithm identifier. Libcrypto validates the encoding/length.

#### bytes->public-key

```scheme def
(def (bytes->public-key (type  : :fixnum)
                        (bytes : :u8vector))
  => PubKey)
```

`bytes->public-key` is the public-key equivalent.

#### digest-sign!

```scheme def
(def (digest-sign! (pk    : PrivKey)
                   (bytes : :u8vector)
                   (sig   : :u8vector := (make-u8vector 256)))
  => :u8vector)
```

`(digest-sign! key bytes [signature-buffer]) => u8vector` signs the entire data
vector. The default signature buffer is 256 bytes; this existing API shrinks it to
the signature length and returns it. Use the range variant to preserve capacity.

#### digest-sign-range!

```scheme def
(def (digest-sign-range! (pk    : PrivKey)
                        (bytes : :u8vector)
                        (start :~ (in-range-inclusive? 0 (u8vector-length bytes)) :- :fixnum)
                        (end   :~ (in-range-inclusive? start (u8vector-length bytes)) :- :fixnum)
                        (sig   : :u8vector))
  => (:- :fixnum))
```

`(digest-sign-range! key bytes start end signature-buffer) => fixnum` signs
`bytes[start,end)` into the beginning of the supplied vector and returns the used
signature length. There is no default allocation or output shrinking. Invalid
ranges raise `ContractViolation`; libcrypto failures raise its normal error.

#### digest-verify!

```scheme def
(def (digest-verify! (pk    : PubKey)
                     (bytes : :u8vector)
                     (sig   : :u8vector))
  => :boolean)
```

`(digest-verify! key bytes signature) => boolean` verifies the complete vectors.

#### digest-verify-range!

```scheme def
(def (digest-verify-range! (pk        : PubKey)
                          (bytes     : :u8vector)
                          (start     :~ (in-range-inclusive? 0 (u8vector-length bytes)) :- :fixnum)
                          (end       :~ (in-range-inclusive? start (u8vector-length bytes)) :- :fixnum)
                          (sig       : :u8vector)
                          (sig-start :~ (in-range-inclusive? 0 (u8vector-length sig)) :- :fixnum := 0)
                          (sig-end   :~ (in-range-inclusive? sig-start (u8vector-length sig)) :- :fixnum := (u8vector-length sig)))
  => :boolean)
```

`(digest-verify-range! key bytes start end signature [sig-start sig-end]) => boolean`
verifies the data range against the signature range. Signature bounds default to
zero and its vector length. It does not copy or mutate either vector. Invalid
ranges raise `ContractViolation`; signature mismatch returns false.

#### generate-ed25519-key

```scheme def
(def (generate-ed25519-key)
  => PrivKey)
```

`(generate-ed25519-key) => PrivKey` generates a fresh native key.

#### private-key->private-bytes

```scheme def
(def (private-key->private-bytes (pk : PrivKey))
  => :u8vector)
```

`(private-key->private-bytes key) => u8vector` exports raw private bytes. Treat the
result as secret material.

#### private-key->public-bytes

```scheme def
(def (private-key->public-bytes (pk : PrivKey))
  => :u8vector)
```

`(private-key->public-bytes key) => u8vector` exports its public bytes.

#### public-key->bytes

```scheme def
(def (public-key->bytes (pk : PubKey))
  => :u8vector)
```

`(public-key->bytes key) => u8vector` exports raw public bytes from a PubKey.
