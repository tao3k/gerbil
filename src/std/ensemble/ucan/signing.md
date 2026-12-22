# Canonical token signature input

## Overview

`:std/ensemble/ucan/signing` defines the language-independent bytes signed by
Ensemble capability tokens. Transport encodings are independent: serde, JSON, or
another representation can carry the same fields and signature. This is an Ensemble
signature profile for its UCAN-style tokens, not a JWT or DAG-CBOR UCAN encoding.

An implementation in another language can reconstruct the signature input from
the token fields. Its wire format can therefore differ from the format Gerbil
uses to persist the token.

```scheme
(import :std/ensemble/ucan/signing)
```

### Version 2 binary layout

The input starts with the 7 ASCII bytes `ucan/v2`. There is no extra version byte,
terminator, byte-order mark, alignment, or padding.
This header provides domain separation and is part of the signed bytes.

All integers are **big endian**. `u32` is an unsigned 32-bit integer. `u64` is an
unsigned 64-bit integer. Values outside these ranges are rejected,
never truncated. Strings are `u32 byte-length || UTF-8 bytes`; the length counts
encoded bytes rather than characters. No case folding, Unicode normalization,
path normalization, or DID rewriting takes place. Empty strings and embedded NUL
characters remain ordinary length-delimited string content.

After the header, emit the leaf record followed by its immediate parent, then that
parent's parent, until the root. Each record has these fields in this exact order:

| Field | Encoding |
| --- | --- |
| `type` | One byte: DELEGATE `00`, INVOKE `01`, BROADCAST `02`, REVOKE `03` |
| `issuer` | String |
| `audience` | String, including literal `*` for the wildcard |
| `subject` | String, canonical server DID or literal `*` |
| `protocol` | String |
| `group` | String encoding, with zero length for absence |
| `args` | `u32 argument-count`, followed by that many strings, in list order |
| `expire` | `u64` Unix seconds |
| `nonce` | `u32 length || bytes`, with zero length for absence |
| `signature` | `u32 length || bytes`, with the special leaf rule below |
| `chain` | `00` if absent; otherwise `01` followed immediately by the parent record |

The leaf's `signature` is **always encoded with zero length (`00000000`)**, regardless of the
value in the supplied token. Every ancestor signature is encoded as stored. There
is only one header, before the leaf; parent records do not repeat it. There are no
object IDs or backreferences. Chain cycles are invalid. Shared string identity has
no effect on the output.

Absent and empty bytevectors both encode as zero length. The Token class contract
rejects an explicitly empty group: zero length represents absence, and the capability layer distinguishes
an empty-string group from an absent group. A zero argument count differs from a
list containing one empty string. The bytevector encoding
can represent unsigned or malformed parent records; this does not make them valid
credentials. Signing generates a fresh 16-byte nonce and an Ed25519 signature.
Verification still checks identity, signature, expiration, delegation, and trust
at their respective layers. The signature covers the argument strings. The
capability's protocol defines how to interpret them.

### Signing and transport

Compute a plain Ed25519 signature over the complete version-2 byte sequence.
There is no additional prehash or transport serialization step. Store the resulting
64 signature bytes in the token's `signature` field. Verification reconstructs the
same bytes from the received fields and verifies with the issuer's public key.

For a chain, sign ancestors first. Changing any ancestor field or signature changes
the descendant's signature input. The encoder does not modify any supplied field.

`marshal-token` and `unmarshal-token` continue to use serde. No wire codec, database
codec, or signature slot is replaced. Version 2 is the current signing profile;
the version appears in the signed input, not as an extra field in the serde object.
A future profile must define how its version is selected; the verifier does not
guess versions or fall back to legacy signatures.

**Version 1 tokens omitted the subject. Reissue them under version 2.**
Retaining the serde transport format does not preserve their cryptographic validity.

### Interoperability vectors

[signing-v2.json](signing-v2.json) contains a root and child token, their canonical
input as hex, fixed Ed25519 test seeds, and expected signatures. The fields include
non-ASCII text, an empty argument, embedded NUL, a wildcard subject, post-2038
expiration, and a signed parent chain. Hex is only a JSON representation of binary
nonce/signature fields; the encoder writes their decoded bytes.

These fixed seeds are public test data and must not be used as operational keys.

## Exports

| Binding | Purpose |
| --- | --- |
| [`token-signing-version`](#token-signing-version) | Identify the canonical signing format. |
| [`token-signing-bytes`](#token-signing-bytes) | Encode the bytes covered by a token's signature. |

## Reference

### Constants

#### token-signing-version

```scheme def
(def token-signing-version 2)
```

Integer `2`, the current canonical signing profile. Its decimal representation
forms the version component of the ASCII domain prefix `ucan/v2`.

### Procedures

#### token-signing-bytes

```scheme def
(def (token-signing-bytes (token : Token))
  => (:- :u8vector))
```

`token-signing-bytes` returns a fresh canonical signature input.
It ignores the leaf signature and includes all ancestor signatures. It rejects
chain cycles and lengths/counts outside unsigned 32-bit range. Token field contracts
require recognized token kinds, string arguments, a nonempty group or absence, and
expiration in unsigned 64-bit range. The encoder does not repeat those checks.
Other resource and encoding failures propagate.

The procedure is an encoder, not an authorization check or an exchange-format
decoder. It accepts the token's field values without rewriting signed text.
Callers must not mutate the token graph while it is being encoded. Traversal is
iterative; memory use is proportional to output size plus chain length.
