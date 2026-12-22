# Token Serialization

## Overview

Import `:std/ensemble/ucan/util` for the serialization boundary used by
[capability operations](cap.md) and the [database backend](db.md).

Use `marshal-token` for a binary field and `token->base64` for a text field.
Both carry the same serialized token. The matching readers reconstruct the
token for the caller to examine.

| Procedure | Argument | Result |
| --- | --- | --- |
| `marshal-token` | `Token` | Bytevector |
| `unmarshal-token` | Bytevector | `Token` |

```scheme
(import :std/ensemble/ucan/util)
```

### Scope

These procedures use Gerbil's native serialization format and inherit its
supported values and size/number limits. They are not a JWT, CBOR, or general
UCAN interchange codec, and they do not promise format compatibility across
arbitrary Gerbil versions.

The input is a bytevector containing a serialized object, not a framed network
stream. `unmarshal-token` decodes one root and does not add a trailing-byte
check; transports remain responsible for framing and message-size limits.

## Exports

| Binding | Purpose |
| --- | --- |
| [`base64->token`](#base64-token) | Decode Base64 and reconstruct the token. |
| [`marshal-token`](#marshal-token) | Encode a token as bytes. |
| [`token->base64`](#token-base64) | Encode the serialized token as Base64. |
| [`unmarshal-token`](#unmarshal-token) | Reconstruct a token from bytes. |

## Reference

### Procedures

#### base64->token

```scheme def
(def (base64->token (text : :string))
  => Token)
```

Decode Base64 and reconstruct the token.

#### marshal-token

```scheme def
(def (marshal-token (token : Token))
  => :u8vector)
```

Serializes the complete token with `:std/serde/marshal`, creating a fresh
marshal context with `dag: #t` for each call. Cyclic object graphs are
rejected, including cycles through `chain`. Argument lists contain only strings. Shared subobjects
without cycles are allowed.

The result includes the nonce and signature as stored on the supplied token.
This procedure does not sign, verify, clear fields, or change the token.
Signing uses [canonical signature bytes](signing.md), independently of this serde encoding.

Callers must not mutate the object graph while it is being serialized.
Fresh per-call contexts prevent references or scan state from leaking
between separate token messages.

#### token->base64

```scheme def
(def (token->base64 (token : Token))
  => :string)
```

Encode the serialized token as Base64.

#### unmarshal-token

```scheme def
(def (unmarshal-token (bytes : :u8vector))
  => Token)
```

Deserializes with `:std/serde/unmarshal`, creating a fresh unmarshal environment
with `dag: #t`. The deserializer resolves and untaints objects, applying the
token's field contracts. A final checked cast requires the decoded root to
be a `Token`.

Cycles and non-token roots are rejected. Shared DAG references are preserved,
without making object identity part of the signature input. Malformed
data and contract failures propagate from the underlying deserializer.

Use this procedure at network boundaries before passing received tokens to
in-process capability utilities. A decoded token is structurally validated,
not cryptographically verified: callers must still check signatures,
expiration, delegation, and trust as appropriate.
