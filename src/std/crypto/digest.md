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
| [`digest-context`](#digest-context) | Borrow the backend handle. |
| [`digest-copy`](#digest-copy) | Fork a computation. |
| [`digest-final!`](#digest-final) | Obtain the digest. |
| [`digest-from-reader!`](#digest-from-reader) | Consume and finalize. |
| [`digest-name`](#digest-name) | Identify the algorithm. |
| [`digest-size`](#digest-size) | Compute the result size. |
| [`digest-update!`](#digest-update) | Add a byte range. |
| [`digest-update-from-reader!`](#digest-update-from-reader) | Consume a reader. |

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
