# Host Envelope Codec

## Overview

Import `:std/ensemble/host/codec` for the internal actor-frame codec. It is not
re-exported by the public Host facade. The caller supplies reusable MessageWriter
and MessageReader controllers; the codec neither constructs nor closes them.

The same controllers can handle a sequence of envelopes. The caller manages
the stream lifetime and invokes the codec once per message, so a connection
can outlive any individual exchange.

```scheme
(import :std/ensemble/host/codec)
```

### Wire Representation And Scratch Space

```text
[u32 big-endian payload length][64-byte detached signature][marshaled envelope B]
```

The payload length counts the signature and B, not the four-byte prefix. The
controller constructors validate the configured limit and portable ceiling; the
codec does not accept or revalidate a second limit. Limits include the 64-byte
signature overhead. See [Message I/O](../../io/msg.md).

B is the actor envelope marshaled once with a fresh DAG context. Auth contains
credentials and a fresh 16-byte nonce, not a signature field. Nested UCAN token
signatures remain included. Sign the ASCII bytes `gerbil/ensemble/actor-envelope/v0`,
one NUL byte, then B, using Ed25519. The domain is implicit, not transmitted.

The domain fits inside the 64-byte signature slot. Encoding writes one preallocated
64-byte prefix (NUL padding followed by the domain), then serializes B directly into
the borrowed message buffer. It signs the contiguous domain/B range and replaces
the slot with the detached signature. There is no placeholder signature copy or
second domain write. No payload is copied and no separate transcript or intermediate
frame buffer is allocated.

On input, MessageReader fills its existing frame buffer without advancing the
payload cursor. The codec saves the 64-byte signature, temporarily places the
domain at the end of that slot, verifies the original B bytes, and restores the
signature slot on success or failure. It then skips the signature through the
existing borrowed reader and deserializes B there, checking message-local EOF.
There is no remarshal for verification and no copied payload reader.

Signature temporaries come from the buffer cache with a 64-byte request, already a
power of two. Range crypto does not shrink the buffer; verification uses exactly
64 signature bytes even if returned capacity is larger. The buffer is returned on
all exits and is never attached to a decoded object. Encoding borrows it only after
serialization and interface calls complete. Signature-buffer cleanup uses
`unwind-protect!` around audited nonescaping crypto/bytevector operations, not around
custom serialization callbacks. Nonces, serde contexts, decoded
objects and native crypto state may still allocate. This avoids redundant framing
buffers and full-payload copies, not all allocation or arbitrary graph heap growth.

### Ownership And Publication

Each caller must exclusively serialize operations on its controllers and borrowed
storage. The encoder requires an empty MessageWriter. Source resolution,
registration, expiration selection, credentials and reply grants must already be
prepared. Source and destination Handle host identities must already be canonical;
normalize unsigned external inputs before preparing the envelope, not during
encoding. Encoding consumes mutable envelope metadata and generates a fresh nonce;
failure does not restore ownership. Payloads and tokens must not be mutated through
aliases during serialization. Keys are borrowed and never released by the codec.

Encoding does **not** flush or publish. On success the complete signed payload is
pending. Recheck expiration, establish the operation deadline, then call
`MessageWriter.flush` and the compressor's flush. The caller owns publication,
compression and close. On preparation failure the codec discards unpublished bytes
before propagating the original exception. An already nonempty writer is rejected
without discarding someone else's pending payload.

Decode advances one message and returns EOF on clean stream end. On a rejected
frame, the caller may use `skip-message` before attempting the next frame. Skipping
is unnecessary if already fully consumed, but remains harmless. Oversized frames
within the portable ceiling remain skippable; hard-ceiling violations, truncation
and underlying input failures invalidate the MessageReader and require retirement.
The codec does not close streams, send errors, refresh idle activity or deduplicate.

### Verification Boundary

Endpoint canonicality is enforced by the codec's structural admission check on
both encoding and decoding. This validates identity strings without rewriting
any signed field; token-chain canonicality belongs to credential verification.

The public key must come from the authenticated connection, not the untrusted
source field. Signature verification happens before application payload decoding.
The decoded object must be exactly one Envelope with:

- Handle source and destination, each with a canonical Ed25519 `Handle.host` DID
  accepted by [`canonical-did?`](../ucan/did.md#canonical-did).
- Explicit expiration strictly later than `now`.
- Auth containing a 16-byte nonce and a proper, nonempty INVOKE token list.
- A DELEGATE token in any present continuation.

**Successful decoding is not authorization to dispatch.** The caller must still
check source Host against the authenticated peer, destination Host against this
Host, invocation trust/capability/lifetime coverage and continuation grant validity.
Malformed or noncanonical endpoint identities, including Base58 aliases and `"*"`,
must be codec rejections (`IOError`) on both encode and decode paths, not deferred
context failures. The codec must not normalize or rewrite endpoints covered by a
detached signature. Protocol and group strings are not DIDs. Wildcard audiences
remain valid in UCAN tokens where their capability semantics permit them.

Nested token signatures are not trusted merely because the enclosing frame verifies.
Raw decoded Tokens remain unadmitted until UCAN verification or storage admission
checks their identities; storage admission alone does not verify signatures or trust.
Treat admitted token graphs and canonical identity strings as immutable even though
the underlying objects are mutable.
The internal [authorization module](auth.md) supplies the separate preparation and
receiving-policy operations, integrated by the Host's input and sender workers.
Actor/UCAN serde supplies field contracts and acyclic decoding. The existing serde
element/integer limits remain in effect. There is no replay cache or exactly-once
guarantee; the same valid unexpired frame can be decoded repeatedly.

`now` is a Unix-time snapshot, not an ongoing deadline. Recheck expiration before
publication/dispatch. Neither the configured frame size nor this codec bounds the
decoded graph's total heap footprint or serialization traversal work.

## Exports

| Export | Description |
| --- | --- |
| [`decode-envelope-frame`](#decode-envelope-frame) | Advance a MessageReader, verify its original buffered bytes, then decode. |
| [`encode-envelope-frame!`](#encode-envelope-frame) | Prepare and sign one unpublished envelope in an empty MessageWriter. |

## Reference

### Procedures

#### decode-envelope-frame

```scheme def
(def (decode-envelope-frame (messages : MessageReader)
                           (key      : PubKey)
                           (now      : :integer := (current-time-seconds)))
  => :t)
```

`messages` is a MessageReader ready to advance, `key` the authenticated peer's
Ed25519 PubKey, and `now` an optional integer Unix timestamp. Returns a decoded,
structurally checked Envelope or EOF. Auth has no signature field; the restored
detached signature remains only in the current wire frame.

A wrong key algorithm raises `ContractViolation`. Controller size/truncation errors
propagate. Invalid signatures, short actor payloads, trailing bytes and invalid
wire envelope structure raise `IOError`; deserialization/type-contract and crypto
failures propagate unchanged. The caller retains skip/recovery and close ownership.

#### encode-envelope-frame!

```scheme def
(def (encode-envelope-frame! (messages : MessageWriter)
                            (envelope : Envelope)
                            (key      : PrivKey)
                            (now      : :integer := (current-time-seconds)))
  => :void)
```

`messages` is an empty MessageWriter, `envelope` a prepared Envelope, and `key` an
Ed25519 PrivKey. Optional `now` is an integer Unix timestamp, defaulting to current
Unix seconds. Prepares the frame in caller-owned storage without publishing.

Nonempty output or a wrong key algorithm raises `ContractViolation`. Invalid
prepared fields or expired envelopes raise `IOError`; writes exceeding the
controller limit raise `MessageSizeError`. Serialization, randomness and crypto
exceptions propagate. Controller construction/size checks are not repeated here.
