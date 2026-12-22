# Actor Stream Input

## Overview

`:std/ensemble/host/input` is the private synchronous receiver for one dedicated
inbound actor Stream. It is not re-exported by the Host facade and does not route
messages or create receiver workers.

Start here when a complete inbound frame has arrived but the destination actor
has yet to receive an envelope. The input worker handles the stream side of
that handoff.

```scheme
(import :std/ensemble/host/input)
```

### Identity, Authorization And Ownership

Construction transfers the dedicated Stream, even on failure. The component owns
one persistent inflater and MessageReader. It borrows the receiving CapabilityContext,
receiving Host DID and cached public key. It captures the already-normalized authenticated
peer from `Stream.connection` / `Connection.peer`, then obtains that peer's key from
the context. Decoded source or credential issuers never select the frame verification
key. Closing input never closes its parent Connection, Network, context or key.

The existing codec verifies the detached v0 signature before deserialization. The
existing authorization helper then checks receiving Host, authenticated peer, trusted
INVOKE scope/lifetime and any continuation grant. Signed fields and trust policy are
not rewritten. Transport permission alone is not application invocation authority.
Expiration is rechecked immediately before returning an accepted envelope, without
refreshing its lifetime. The eventual dispatcher must recheck it at mailbox delivery.
No replay cache or exactly-once guarantee is provided.

One caller exclusively receives and releases wrappers. A separate owner may close the
underlying Stream to unblock input, but must wait for the active receive to return
before closing the component or freeing buffers. There is no internal thread or lock.
I/O methods, unmarshal/untaint and context callbacks must not escape or reenter
their calling continuation. Ordinary exceptions are supported; cleanup uses
`unwind-protect!` under this nonescaping contract.

### Frame Rejection Versus Terminal Failure

A receive handles exactly one frame, including any necessary skip. It does not loop
past rejected frames looking for a valid envelope.

After any decode exception, call `skip-message` directly. If it succeeds, return
the original exception as `rejected`. This also applies to crypto or custom decoding
callback exceptions. Any skip failure becomes the terminal cause, replacing the
decode exception. In particular, an already-failed controller reports `Closed`
from skip rather than preserving its earlier framing or transport error. There is
no separate state probe, exception-type/origin discrimination or private-state
inspection.

An above-configured frame up to the portable ceiling **268435452** is drained using
existing reusable storage without deserializing it. Above-ceiling lengths retire
without a huge drain. Short headers/payloads and ordinary underlying input errors
are terminal, not clean EOF. The inherited inflater's tolerant EOF behavior remains
unchanged; this component does not impose a new strict zlib-trailer contract.

Authorization is caught separately: explicit `AuthorizationFailure` and expiration
before return are rejection outcomes. Exceptions propagated by context normalization,
verification or key access are processing failures. The codec now rejects malformed
or noncanonical endpoint DIDs before the context stage, while token verification
rejects noncanonical issuer/audience references as malformed credentials. A genuine
context `ContractViolation` remains terminal, not a skippable authority denial.

Payload limits bound framing storage, not decoded graph heap, callback CPU or future
mailbox capacity. Bounded-memory draining is not a hard bound on drain duration.
Returned errors can contain sensitive diagnostics; they are not safe public replies.
After successful decoding, authorization/context failures log the full Envelope and
formatted exception at verbose level through the shared `/ensemble/host` logger.
Unverified frames are never decoded just for diagnostics. The caller logs accepted
messages and frame outcomes, and owns activity policy, replies and dispatch. See the
[Host diagnostics policy](../host.md#diagnostics) before enabling verbose output.

## Exports

| Binding | Purpose |
| --- | --- |
| [`ActorInput`](#actorinput) | Own an inbound actor stream and its decoding state. |
| [`actor-input-close!`](#actor-input-close) | Close the stream and release its input wrappers. |
| [`actor-input-receive!`](#actor-input-receive) | Read and validate the next incoming envelope. |
| [`open-actor-input`](#open-actor-input) | Take ownership of an inbound actor stream. |

## Reference

### Types and templates

#### ActorInput

```scheme def
(defstruct ActorInput
  ((stream   :- Stream)
   (messages :? MessageReader)
   (inflater :? Reader)
   (context  :- CapabilityContext)
   (host     :- :string)
   (peer     :? :string)
   (key      :? PubKey)
   (closed?  :- :boolean))
  final: #t)
```

Concrete private state binding the captured peer/key to its Stream and persistent
input wrappers. Do not construct or mutate its fields directly.

### Procedures

#### actor-input-close!

```scheme def
(def (actor-input-close! (self : ActorInput))
  => :void)
```

Idempotently retires input, aborting the Stream before closing wrappers. Attempts
all owned cleanup and reports its first ordinary failure. Repeated close performs
no additional Stream close or wrapper cleanup. Do not call concurrently with receive;
external cancellation closes only the Stream until the active call has finished.

#### actor-input-receive!

```scheme def
(def (actor-input-receive! (self : ActorInput))
  => (Values :symbol :t))
```

| Status | Value | Meaning |
| --- | --- | --- |
| `received` | Envelope | Signature, structure, authorization and final expiration check succeeded. |
| `unauthorized` | Envelope | The invocation lacks a trusted anchor. The authenticated sender supplied a valid continuation grant for a pre-dispatch error. |
| `rejected` | Rejection error | One recognized bad frame has been completely consumed/skipped; another call may proceed. |
| `eof` | `#f` | Clean between-frame EOF and successful owned cleanup; input retired. |
| `failed` | Original failure | Terminal framing, transport, processing, skip or EOF-cleanup failure; input retired. |

Use the status to distinguish delivery, rejection, EOF and failure. Cleanup after
an existing failure cannot replace it with a secondary error. Use after retirement
raises `Closed` directly. `received` is not an application delivery acknowledgment.

#### open-actor-input

```scheme def
(def (open-actor-input (stream  : Stream)
                      (limit   : :fixnum)
                      (context : CapabilityContext)
                      (host    : :string))
  => ActorInput)
```

Takes ownership of an already-open inbound actor Stream; `limit` is the positional
signature-inclusive payload limit accepted by MessageReader. Borrows the receiving
context and already-normalized Host DID; the internal caller supplies its canonical
form. Construction failure aborts the transferred Stream and
releases every successfully created wrapper, preserving the original exception.
Context failures do not transfer ownership of the context or its key.
