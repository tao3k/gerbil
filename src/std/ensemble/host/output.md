# Actor Stream Output

## Overview

`:std/ensemble/host/output` is a private synchronous outbound publication component.
It is not exported by the Host facade and does not implement remote Host routing.

Once a sender has selected an outbound stream, the remaining task is to
publish the envelope on it. Start here for that write and at the Host for the
earlier routing decision.

```scheme
(import :std/ensemble/host/output)
```

### Ownership And Publication

Construction transfers one dedicated outbound Network Stream, including on failure.
The output owns one persistent deflater and MessageWriter. It never closes the parent
Connection or Network. Calls on an output must be serialized by its owner; there are
no workers or locks here. The owner may abort the underlying Stream externally to
unblock I/O, but must wait for the active call before releasing wrappers.

Send consumes a prepared Envelope and borrows an Ed25519 private key. Handles,
expiration, invocation credentials and any continuation grant must already be prepared.
The output does not normalize, authorize, refresh expiration, or release the key.
The codec prepares an unpublished frame in existing controller storage. Expiration
is checked before and after preparation. One absolute Unix-time deadline, the earlier
of expiration and current time plus the configured duration, covers both message
publication and the explicit compression flush. Fractional durations are retained;
wall-clock adjustments retain the underlying timeout API's limitations.

Once MessageWriter publication starts, any failure makes this stream unusable.
Cleanup aborts the Stream before releasing wrappers that can attempt finalization.
No uncertain envelope may be replayed. Successful output is not a delivery acknowledgment.
Serialization callbacks must not escape or reenter their calling continuation.
Ordinary exceptions are permitted; failed preparation discards unpublished bytes.
I/O methods likewise follow the nonescaping interface contract.

## Exports

| Binding | Purpose |
| --- | --- |
| [`ActorOutput`](#actoroutput) | Own an outbound actor stream and its encoding state. |
| [`actor-output-close!`](#actor-output-close) | Close the stream and discard unpublished output. |
| [`actor-output-send!`](#actor-output-send) | Send an envelope and report the publication outcome. |
| [`open-actor-output`](#open-actor-output) | Take ownership of an outbound actor stream. |

## Reference

### Types and templates

#### ActorOutput

```scheme def
(defstruct ActorOutput
  ((stream   :- Stream)
   (messages :? MessageWriter)
   (deflater :? DeflateWriter)
   (timeout  :- :flonum)
   (closed?  :- :boolean))
  final: #t)
```

Private concrete state owning a Stream and its output wrappers. Its storage is not a
caller workspace. Use the procedures below rather than constructing or mutating it.

### Procedures

#### actor-output-close!

```scheme def
(def (actor-output-close! (self : ActorOutput))
  => :void)
```

Idempotently retires the output, aborting the Stream before closing wrappers and
discarding unpublished data. Attempts all owned cleanup and raises its first cleanup
failure, even `#f`. This is not graceful finishing: a compressor finishing against an
aborted Stream can report `Closed`. Repeated close does not retry cleanup. During send
or construction failure, secondary cleanup errors never replace the primary failure.

#### actor-output-send!

```scheme def
(def (actor-output-send! (self     : ActorOutput)
                        (envelope : Envelope)
                        (key      : PrivKey))
  => (Values :symbol :t))
```

| Status | Failure value | Meaning |
| --- | --- | --- |
| `sent` | `#f` | Message publication and compression flush completed. |
| `expired` | `#f` | Expired before publication; pending bytes discarded. |
| `failed` | Original raised value | No publication began. |
| `uncertain` | Original raised value | Publication began; output retired, never replay. |

Inspect the status, not failure truthiness: `#f` can itself be raised. Use after
retirement raises directly. Callers must satisfy the prepared-envelope contract;
this internal procedure does not duplicate its validation. Preparation failures
can leave the output reusable after successful discard, but do not establish stream
liveness. The timeout setter checks live state before subsequent publication. An
observed `Closed` or failed prepublication timeout check retires output and remains
`failed`, not `uncertain`.
No result returns ownership of the envelope. A later caller must supply a new envelope.

#### open-actor-output

```scheme def
(def (open-actor-output (stream         : Stream)
                       (limit          : :fixnum)
                       (output-timeout : :real))
  => ActorOutput)
```

Transfers an already-open outbound Stream. `limit` is the signature-inclusive payload
limit accepted by MessageWriter, excluding its four-byte prefix. `output-timeout` is
a positive finite duration in seconds. Construction failure aborts the transferred
Stream and releases any created wrapper, preserving the original exception.
