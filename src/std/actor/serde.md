# Actor Envelope Serialization

## Overview

Encode a message [envelope](message.md#envelope) as bytes or decode
one from a byte vector or buffered reader. Import this module explicitly
when implementing a transport. The [actor API](api.md) leaves serialization
to the transport.

A transport deals in bytes, while a receiver matches an envelope. Keeping the
routing information together with the payload lets the receiver identify the
sender and correlate a reply after decoding.

```scheme
(import :std/actor/serde)
```

### Current Format

The serialized envelope has the [flat fields](message.md#flat-envelope), including
nullable `Continue`, expiration, and nullable `Auth`. The generic machinery
accepts the new records; there are no legacy option records, old-envelope
decoders, or backward-compatibility shims. No shipped Host format requires such
compatibility.

It uses the generic marshal machinery, not a separate actor-specific field codec.
Payloads and opaque auth hints must also be marshalable. A Scheme thread's local
identity is not a portable remote address.

Decoding records does not verify authorization or make a message safe to deliver.
The Host must still validate remote credentials, nonce, signature, and applicable
delivery policy. A successful round trip of `Auth` or `Continue.auth` only
preserves data, not proof of validity.

Self-contained serialization example; it performs no network send and requires
no Host. The advertised reply protocol is illustrative, not a grant or a running
reply collector. The result is the symbol `request`.

```scheme
(import :std/actor/message :std/actor/serde)

(let (envelope
      (Envelope source: (Handle "origin" "client")
                dest: (ActorGroup "workers")
                message: 'request
                protocol: "/example/request/v0"
                continue: (Continue protocol: "/example/reply/0")))
  (Envelope-message (unmarshal-envelope (marshal-envelope envelope))))
```

## Exports

Compiler-generated procedure wrappers are covered by their source procedure.
Generated class-method bindings are grouped under their interface implementation.

| Export / declaration group | Purpose |
| --- | --- |
| [`ObjectDeserializer` implementations](#object-deserializer-implementations) | Generated `untaint!` methods for the registered message types. |
| [`deserialize-envelope`](#deserialize-envelope) | Decode an envelope from a buffered reader. |
| [`marshal-envelope`](#marshal-envelope) | Encode an envelope as bytes. |
| [`unmarshal-envelope`](#unmarshal-envelope) | Decode an envelope from bytes. |

## Reference

### Implemented interfaces

#### ObjectDeserializer Implementations {#object-deserializer-implementations}

The module generates and registers `untaint!` implementations for
[`Handle`](message.md#handle), [`ActorGroup`](message.md#actorgroup),
[`Continue`](message.md#continue), [`Auth`](message.md#auth),
[`Envelope`](message.md#envelope), and the standard `!OK`, `!Error`, `!Shutdown`,
`!Ping`, and `!Status` messages from [standard protocols](proto.md). The generated method bindings
have the form `Type::std/serde/interface::ObjectDeserializer::untaint!` for each
of these ten types. The classes and interface themselves are not re-exported
by this module.

These methods validate reconstructed objects according to their slot contracts
through the generic [object deserialization machinery](../serde/interface.md).
For `!Error`, this includes a string message, nullable integer code and nullable
string protocol; both envelope decoders preserve these fields and reject invalid
code or protocol types. Adding slots
changes the serialized object shape; constructor and pattern compatibility do not
imply mixed-version wire compatibility.
They do not verify remote credentials. `LocalActor` is not in this registration
set. Use the envelope decode procedures rather than calling generated methods
directly.

`!Status` is the shared request on `/actor/control/v0`. Each actor that supports
inspection replies with `!OK` carrying its own status object. Generic status does
not prescribe a shared payload schema or add a separate service protocol.

### Procedures

#### deserialize-envelope

```scheme def
(def (deserialize-envelope (reader : BufferedReader))
  => Envelope)
```

`deserialize-envelope` takes a `BufferedReader` and returns an
`Envelope`, using a fresh DAG-enabled unmarshal environment. The caller owns
the reader; this procedure neither opens nor closes it. Read, decoder, and
result-contract errors propagate. As with `unmarshal-envelope`, the Host must
still enforce authorization and delivery policy.

#### marshal-envelope

```scheme def
(def (marshal-envelope (e : Envelope))
  => :u8vector)
```

`marshal-envelope` takes an `Envelope` and returns a byte vector.
Each call uses a fresh DAG-enabled marshal context. Serialization errors,
including unsupported payload or auth-hint values, propagate to the caller.

#### unmarshal-envelope

```scheme def
(def (unmarshal-envelope (bytes : :u8vector))
  => Envelope)
```

`unmarshal-envelope` takes a byte vector and returns an `Envelope`.
Uses a fresh DAG-enabled unmarshal environment and checks the resulting type.
Decoder and result-contract errors propagate. Decoding does not authenticate
the envelope or authorize delivery.
