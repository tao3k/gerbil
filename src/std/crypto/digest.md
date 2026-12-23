# Message digests

## Overview

Use an algorithm procedure for a complete byte vector, or keep a
digest context to process several regions or a reader incrementally.

A file need never fit in memory. Read a block, feed its occupied range to the
digest context and reuse the buffer. Finish the context after the last block
to obtain the digest for the entire file.

```scheme
(import :std/crypto/digest)
```

### Hashing chunks

```scheme
(def d (Digest::sha256))
(digest-update! d (string->utf8 "Hello "))
(digest-update! d (string->utf8 "Gerbil"))
(equal? (digest-final! d) (sha256 (string->utf8 "Hello Gerbil")))  ; => #t
```

Each generated family provides a procedure, a context type and an
availability predicate. For example, `sha256`, `Digest::sha256` and
`Digest::sha256-available?` belong together. Availability depends on
the target and backend. The module defines these names.

| Family | Procedures |
| --- | --- |
| SHA | `sha1`, `sha224`, `sha256`, `sha384`, `sha512` |
| SHA-3 | `sha3_224`, `sha3_256`, `sha3_384`, `sha3_512` |
| SHAKE | `shake128`, `shake256` |
| BLAKE2 | `blake2s256`, `blake2b512` |
| Other bindings | `md5`, `ripemd160`, `whirlpool`, `keccak256` |

Only `digest-final!` and `digest-from-reader!` finish an incremental
digest. To compute another digest from a common prefix, copy the active
context before finalizing either branch.

## Exports

| Binding | Purpose |
| --- | --- |
| [`Digest`](#digest), [`Digest?`](#digest), [`make-Digest`](#digest) | Represent a digest context. |
| [`defdigest`](#defdigest) | Generate an algorithm family. |
| [`blake2b512`](#one-shot-digests), [`blake2s256`](#one-shot-digests), [`keccak256`](#one-shot-digests), [`md5`](#one-shot-digests), [`ripemd160`](#one-shot-digests), [`sha1`](#one-shot-digests), [`sha224`](#one-shot-digests), [`sha256`](#one-shot-digests), [`sha384`](#one-shot-digests), [`sha3_224`](#one-shot-digests), [`sha3_256`](#one-shot-digests), [`sha3_384`](#one-shot-digests), [`sha3_512`](#one-shot-digests), [`sha512`](#one-shot-digests), [`shake128`](#one-shot-digests), [`shake256`](#one-shot-digests), [`whirlpool`](#one-shot-digests) | Hash a whole byte vector. |
| [`digest-context`](#digest-context) | Borrow the backend handle. |
| [`digest-copy`](#digest-copy) | Fork a computation. |
| [`digest-final!`](#digest-final) | Obtain the digest. |
| [`digest-from-reader!`](#digest-from-reader) | Consume and finalize. |
| [`digest-name`](#digest-name) | Identify the algorithm. |
| [`digest-size`](#digest-size) | Compute the result size. |
| [`digest-update!`](#digest-update) | Add a byte range. |
| [`digest-update-from-reader!`](#digest-update-from-reader) | Consume a reader. |
| [`xof-default-size`](#xof-default-size) | Default output size of an XOF. |

## Reference

### Types and templates

#### Digest

```scheme def
(defstruct Digest
  ((type :- :foreign)  ; EVP_MD?
   (ctx  :- :foreign)) ; EVP_MD_CTX?
  constructor: :init!
  transparent: #f)
```

```scheme def
(Digest type)
(Digest::sha256)
(def (sha256 (bytes : :u8vector)) => :u8vector)
```

The base constructor takes a backend digest descriptor. Use a generated zero-argument constructor such as `(Digest::sha256)` for a named algorithm. Each one-shot procedure creates its own context.

### Macros

#### defdigest

```scheme def
(defdigest name)
```

The binding generator derives the backend procedure, availability predicate, context type and byte-vector procedure from the algorithm name.

### Procedures

#### One-shot digests

```scheme def
(def (blake2b512 (bytes : :u8vector)) => :u8vector)
(def (blake2s256 (bytes : :u8vector)) => :u8vector)
(def (keccak256 (bytes : :u8vector)) => :u8vector)
(def (md5 (bytes : :u8vector)) => :u8vector)
(def (ripemd160 (bytes : :u8vector)) => :u8vector)
(def (sha1 (bytes : :u8vector)) => :u8vector)
(def (sha224 (bytes : :u8vector)) => :u8vector)
(def (sha256 (bytes : :u8vector)) => :u8vector)
(def (sha384 (bytes : :u8vector)) => :u8vector)
(def (sha3_224 (bytes : :u8vector)) => :u8vector)
(def (sha3_256 (bytes : :u8vector)) => :u8vector)
(def (sha3_384 (bytes : :u8vector)) => :u8vector)
(def (sha3_512 (bytes : :u8vector)) => :u8vector)
(def (sha512 (bytes : :u8vector)) => :u8vector)
(def (shake128 (bytes : :u8vector) (size 16 :~ fxpositive? :- :fixnum)) => :u8vector)
(def (shake256 (bytes : :u8vector) (size 32 :~ fxpositive? :- :fixnum)) => :u8vector)
(def (whirlpool (bytes : :u8vector)) => :u8vector)
```

Each procedure hashes all of `bytes` with the named algorithm and returns a
new byte vector of the algorithm's output size. It creates a context with the
matching `Digest::` constructor, updates it once and finalizes it, so the
context is released before the call returns. The input is not modified.

```scheme
(import :std/encoding/hex)
(hex-encode (md5 (string->utf8 "abc")))
; => "900150983cd24fb0d6963f7d28e17f72"
(hex-encode (sha1 (string->utf8 "abc")))
; => "a9993e364706816aba3e25717850c26c9cd0d89d"
```

When the backend has no descriptor for the algorithm, the call raises a
contract violation, "digest is not available in this configuration".
`keccak256` always does so, because the binding has no native descriptor.
With OpenSSL 3 or later, a digest that only the legacy provider implements,
such as `whirlpool`, has a descriptor but fails in `EVP_DigestInit` with a
`LibCryptoError` unless the application loads that provider. The availability
predicate, `Digest::NAME-available?`, tests that the digest initializes under
the current provider configuration, so it is false in both cases. The probe
leaves OpenSSL's error queue as it was.

`shake128` and `shake256` are extendable-output functions (XOFs): they make
`size` bytes, by default 16 for SHAKE128 and 32 for SHAKE256, the security
strength of each. They finish with `EVP_DigestFinalXOF`, so the length is
always explicit; OpenSSL 3.4 dropped the implicit default lengths.

```scheme
(hex-encode (shake128 (string->utf8 "abc")))     ; => "5881092dd818bf5cf8a3ddb793fbcba7"
(u8vector-length (shake256 (string->utf8 "abc") 64)) ; => 64
```

#### digest-context

```scheme def
(def (digest-context (digest : Digest))
  => :foreign)
```

Return the handle of a live context. A finalized digest raises a contract violation.

#### digest-copy

```scheme def
(def (digest-copy (digest : Digest))
  => Digest)
```

Use on an active named context. The new instance has its own state initialized from the original.

#### digest-final!

```scheme def
(def (digest-final! (digest : Digest)
                    (bytes  :? :u8vector := #f))
  => :u8vector)
```

Return a new byte vector or fill and return the supplied vector, which must be exactly `digest-size` bytes long. Success releases the context.

For an XOF context, such as `(Digest::shake128)`, the output has no fixed
size: `digest-final!` fills the whole supplied vector, of any length, or
returns a new one of the default size, 16 bytes for SHAKE128 and 32 for
SHAKE256.

#### digest-from-reader!

```scheme def
(def (digest-from-reader! (digest : Digest)
                          (reader : Reader)))
```

Update the current context from the reader and return the result of `digest-final!`.

#### digest-name

```scheme def
(def (digest-name digest)
  => :string)
```

Return the backend name of a context or digest descriptor.

#### digest-size

```scheme def
(def (digest-size digest)
  => :fixnum)
```

Return the output size in bytes for a context or descriptor.

#### digest-update!

```scheme def
(def (digest-update! (digest : Digest)
                     (bytes  : :u8vector)
                     (start  :~ (in-range? 0 (fxmax (u8vector-length bytes) 1))
                             :- :fixnum :=  0)
                     (end    :~ (in-range-inclusive? start (u8vector-length bytes))
                             :- :fixnum := (u8vector-length bytes)))
  => :void)
```

Process bytes from `start` up to but excluding `end`. Repeated calls concatenate their input in order.

#### digest-update-from-reader!

```scheme def
(def (digest-update-from-reader! (digest : Digest)
                                 (reader : Reader))
  => :integer)
```

Read until a zero-byte read and return the input byte count. The caller retains the reader and can continue updating the digest.

#### xof-default-size

```scheme def
(def (xof-default-size (digest : Digest))
  => :fixnum)
```

Return the size in bytes of the output that [`digest-final!`](#digest-final)
makes for an XOF context when it isn't given a vector: the security strength
of the digest, 16 for SHAKE128 and 32 for SHAKE256. OpenSSL has no implicit
default since 3.4, so Gerbil keeps its own. Any other digest raises a
`ContractViolation`.

```scheme
> (xof-default-size (Digest::shake256))
32
```
