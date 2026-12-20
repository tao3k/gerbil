# Actor Envelope Serialization

Source: [serde.ss](serde.ss). Import `:std/actor/serde` explicitly; it is not
re-exported by the [actor API facade](api.ss). Related: [message records](message.md),
[Host](host.md), [state](state.md), and [interactions](interaction.md).

## Exports

Compiler-generated procedure wrappers are covered by their source procedure.
Generated class-method bindings are grouped under their interface implementation.

| Export / declaration group | Purpose |
| --- | --- |
| [`marshal-envelope`](#marshal-envelope) | Encode an envelope as bytes. |
| [`unmarshal-envelope`](#unmarshal-envelope) | Decode an envelope from bytes. |
| [`deserialize-envelope`](#deserialize-envelope) | Decode an envelope from a buffered reader. |
| [`ObjectDeserializer` implementations](#object-deserializer-implementations) | Generated `untaint!` methods for the registered message types. |

## Current Format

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

## Reference

<a id="marshal-envelope"></a>
### `marshal-envelope`

`(marshal-envelope envelope)` takes an `Envelope` and returns a byte vector.
Each call uses a fresh DAG-enabled marshal context. Serialization errors,
including unsupported payload or auth-hint values, propagate to the caller.

<a id="unmarshal-envelope"></a>
### `unmarshal-envelope`

`(unmarshal-envelope bytes)` takes a byte vector and returns an `Envelope`.
Uses a fresh DAG-enabled unmarshal environment and checks the resulting type.
Decoder and result-contract errors propagate. Decoding does not authenticate
the envelope or authorize delivery.

<a id="deserialize-envelope"></a>
### `deserialize-envelope`

`(deserialize-envelope reader)` takes a `BufferedReader` and returns an
`Envelope`, using a fresh DAG-enabled unmarshal environment. The caller owns
the reader; this procedure neither opens nor closes it. Read, decoder, and
result-contract errors propagate. As with `unmarshal-envelope`, the Host must
still enforce authorization and delivery policy.

<a id="object-deserializer-implementations"></a>
### `ObjectDeserializer` Implementations

The module generates and registers `untaint!` implementations for
[`Handle`](message.md#handle), [`ActorGroup`](message.md#actorgroup),
[`Continue`](message.md#continue), [`Auth`](message.md#auth),
[`Envelope`](message.md#envelope), and the standard `!OK`, `!Error`, `!Shutdown`,
`!Ping`, and `!Status` messages from [proto.ss](proto.ss). The generated method bindings
have the form `Type::std/serde/interface::ObjectDeserializer::untaint!` for each
of these ten types. The classes and interface themselves are not re-exported
by this module.

These methods validate reconstructed objects according to their slot contracts
through the generic [object deserialization machinery](../serde/interface.ss).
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
