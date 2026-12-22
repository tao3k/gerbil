# DID Utilities

## Overview

Import `:std/ensemble/ucan/did` for conversion between Ed25519 keys and
`did:key` identifiers. The identifier contains the public key only; deriving
a DID from a private key does not disclose its private bytes.

A Host can name a peer before it knows which endpoint to dial. Keep that
identity separate from the peer's current addresses, which can change as the
peer moves between networks.

```scheme
(import :std/ensemble/ucan/did)
```

### Encoding

The encoded payload is the two codec bytes followed by the 32 public-key
bytes. Output always uses unpadded Base64url multibase encoding (`u`). Pass
`DID-KEY-ED25519-code`, not the numeric constant, to `public-key-bytes->did`.

For example, the public key with hexadecimal representation
`b4c1edaa41b7147b312782e3c090334237194f107f9c2d15d654261da24b9e2c` has the following DID.

```text
did:key:u7QG0we2qQbcUezEnguPAkDNCNxlPEH-cLRXWVCYdokueLA
```

`did->public-key` and `normalize-did` require the exact `did:key:` prefix,
canonical Ed25519 codec and 32-byte key. The accepted encodings are:

| Prefix | Encoding |
| --- | --- |
| `z` | Base58btc |
| `u` | Unpadded Base64url |

Padding, ignored characters, whitespace, nonzero unused Base64 bits and other
multibase encodings are rejected. Generic multibase decoder permissiveness does
not apply to DIDs.

`normalize-did` returns canonical `u` input unchanged after a lexical scan, without
allocating a substring, decoded bytevector or native key. It checks the codec from
the leading sextets. Base58 input is length-bounded before conversion, decoded once,
validated and re-encoded as `u`, without importing a native public key.

`canonical-did?` recognizes only the canonical 55-character `did:key:u` form.
It is a lexical admission check, including the codec, alphabet, length and zero
unused Base64 bits; it neither decodes nor imports a key. It returns exactly
`#t` or `#f` for arbitrary values, including nonstrings.

`normalize-did` and generic `did->public-key` remain explicit utilities for
unsigned external input, including Base58 aliases. Normalize such input once
before passing identities to the [capability context](context.md). Internal
identity comparisons use exact canonical strings, not normalized projections.
Signed tokens with noncanonical issuer or audience references are rejected, not
rewritten; old alias-bearing signed tokens must be reissued. The wildcard token
audience `"*"` is not a DID and is handled separately.

For `normalize-did` and `did->public-key`, unsupported DID methods, codecs,
incorrect lengths and malformed encodings raise contract violations. The returned
`PubKey` is a new native key object; callers may retain or cache it according
to their ownership policy.

Only Ed25519 is supported. The key-to-DID procedures reject other key types.
`public-key-bytes->did` requires the Ed25519 codec bytes and exactly 32 public
key bytes. It encodes those bytes; it does not prove possession of a private key.

## Exports

| Binding | Purpose |
| --- | --- |
| [`DID-KEY-ED25519`](#did-key-ed25519) | Identify the Ed25519 multicodec by number. |
| [`DID-KEY-ED25519-code`](#did-key-ed25519-code) | Give the canonical Ed25519 codec bytes. |
| [`did-key-prefix`](#did-key-prefix) | Identify the `did:key:` prefix. |
| [`canonical-did?`](#canonical-did) | Test whether a value is a canonical Ed25519 DID. |
| [`did->public-key`](#did-public-key) | Import the public key in a DID as a new `PubKey`. |
| [`normalize-did`](#normalize-did) | Validate a DID and return its canonical string. |
| [`private-key->did`](#private-key-did) | Return the canonical DID for the public part of a `PrivKey`. |
| [`public-key->did`](#public-key-did) | Return the canonical DID for a `PubKey`. |
| [`public-key-bytes->did`](#public-key-bytes-did) | Encode codec bytes and raw public key bytes as a canonical DID. |

## Reference

### Constants

#### DID-KEY-ED25519

```scheme def
(def DID-KEY-ED25519 #xed)
```

The Ed25519 multicodec number, `#xed`.

#### DID-KEY-ED25519-code

```scheme def
(def DID-KEY-ED25519-code #u8(#xed #x01))
```

The canonical multicodec varint bytes, `#u8(#xed #x01)`. Treat this shared value as immutable.

#### did-key-prefix

```scheme def
(def did-key-prefix "did:key:")
```

The method prefix `"did:key:"`. Treat this shared string as immutable.

### Procedures

#### canonical-did?

```scheme def
(def (canonical-did? (did : :t))
  => :boolean)
```

Returns `#t` only for a canonical 55-character unpadded Base64url Ed25519
`did:key:u` string; returns `#f` for all other values. Checks the exact prefix,
Ed25519 codec, payload length, URL-safe alphabet and zero unused pad bits without
allocating a decoded key or importing a native key. Base58 aliases, padding,
whitespace and unsupported codecs are not canonical. This is a lexical predicate,
not proof of possession or token verification.

#### did->public-key

```scheme def
(def (did->public-key (did : :string))
  => PubKey)
```

Validates a strict Ed25519 DID and imports a new native public key. The caller owns
the returned key. This generic unsigned-boundary utility accepts canonical
Base64url DIDs and valid Base58 aliases. Invalid DID encodings raise a contract
violation. Alias support here does not admit aliases in signed tokens or internal
context arguments.

#### normalize-did

```scheme def
(def (normalize-did (did : :string))
  => :string)
```

Returns the canonical `did:key:u` spelling of a valid Ed25519 DID. Canonical input
is returned as the same string object and is borrowed, not defensively copied.
Malformed representations raise a contract violation rather than being repaired.
Use it only at an explicit unsigned external boundary. Do not replace signed
token fields with the result or use it to make a noncanonical signed token
acceptable. Treat input and returned identity strings as immutable while retained.

#### private-key->did

```scheme def
(def (private-key->did (privk : PrivKey))
  => :string)
```

Returns the canonical DID for an Ed25519 private key's public component. Rejects
unsupported key types; does not disclose private key bytes.

#### public-key->did

```scheme def
(def (public-key->did (pubk : PubKey))
  => :string)
```

Returns the canonical DID for an Ed25519 public key. Rejects unsupported key types.

#### public-key-bytes->did

```scheme def
(def (public-key-bytes->did (code  : :u8vector)
                            (bytes : :u8vector))
  => :string)
```

Accepts the canonical codec bytevector and exactly 32 public-key bytes, returning
their `did:key:u` encoding. Does not establish possession of the private key.
