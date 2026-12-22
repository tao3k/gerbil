# Actor Host Interface

## Overview

An `ActorHost` registers named actors, looks them up and routes
[envelopes](message.md#envelope). The [actor state](state.md) selects
the host for a thread. For a concrete implementation, see the
[ensemble Host](../ensemble/host.md).

The [actor API](api.md) also exports this interface.

Naming separates the address a client uses from the thread that implements the
service. When tracing a named send, check which host the sender selected and
where the receiving actor registered.

```scheme
(import :std/actor/host)
```

### Host Selection

The [state helpers](state.md#host-selection) provide required and optional host
access with different caching behavior. Changing `current-actor-host` does not
override an already cached host for the current thread.

[register-actor!](state.md#register-actor) permits canonical-only or batched alias
registration in code that also runs without a host. Direct `ActorHost.register!` still requires a host.

### Authorization Boundary

Actor code can supply opaque hints in `Auth.auth` and `Continue.auth`; it does not
mint or verify UCAN credentials. For remote delivery, the Host must fill outbound
credentials and verify inbound authorization, nonces, and signatures before
delivery. A protocol string or a deserialized `Auth` record is not proof of
authority. Direct in-process delivery may omit `Auth`.

Reply construction uses the advertised continuation's protocol and auth hint,
not the request's opposite-direction credentials. See
[reply construction](interaction.md#reply-construction) for the exact field flow.

### Send Ownership

Calling `send!` moves the envelope to the Host. The caller must not mutate or
resend it afterward, including through another reference. The same contract applies
to `send-message!` and direct `LocalActor` delivery: passing the object through
`thread-send` does not make a copy.

Mutable `Auth` and `Continue` descriptors move with the envelope. Host may rewrite
source and authorization metadata in place before delivery. Local delivery moves
ownership onward to the recipient; remote delivery leaves Host responsible for
the queued envelope through serialization or rejection. Return, rejection, dropping
an expired message, and exceptions do not restore ownership or promise untouched
fields. A retry requires a fresh envelope and fresh mutable metadata wrappers.

Payloads may share immutable data, but the sender and other aliases must not mutate
payload data concurrently with delivery or serialization. Existing signed tokens,
shared configuration and other immutable objects remain immutable: Host may replace
references to them, not mutate them. This is an ownership contract, not runtime
alias detection, freezing, or a deep-copy guarantee.

## Exports

| Binding | Purpose |
| --- | --- |
| [`ActorHost`](#actorhost) | Interface for host identity, registration, lookup, and envelope delivery. |
| [`current-actor-host`](#current-actor-host) | Dynamic parameter selecting the actor host. |

Generated interface bindings are documented with `ActorHost`.

## Reference

### Types and templates

<a id="actorhost"></a>

#### ActorHost {#methods}

```scheme def
(interface ActorHost
  (name)
  => :string

  (register! . names)
  => Handle

  (lookup (name : :string))
  => (Maybe Peer)

  (actors)
  => List

  (send! (e : Envelope))
  => :void)
```

Interface for ensemble-wide host interaction. The signatures below omit the
interface receiver; all generated interface constituents belong to this entry.

| Method | Contract and behavior |
| --- | --- |
| `name()` | Returns the host name as a string. |
| `register!(name ...)` | Registers the current actor's canonical UUID plus zero or more string aliases; always returns the canonical `Handle`. The whole batch is validated before changing registrations. Duplicate names and already-owned aliases are idempotent. |
| `lookup(name)` | Takes a string actor name; returns a locally known `Peer`, or `#f` (`Maybe Peer`). It is not restricted to returning handles. |
| `actors()` | Returns a list of locally known `Peer` values, not names. |
| `send!(e)` | Consumes a caller-constructed `Envelope` and attempts routing, including replies and group messages, without waiting for network IO. Normal return guarantees neither admission nor delivery. The host handles routing and cross-host credentials from its auth hint. |

`send!` is the unified send boundary, not separate request, reply, and broadcast
APIs. The interface does not specify discovery, list ordering, deep copying,
delivery acknowledgements, or group-reply collection. This module defines the
interface, not an implementation of those operations.

`send!` must not wait for discovery, connection establishment, socket writes or queue
space. Ordinary operational failures, including unavailable routes or capacity
exhaustion, return normally with a best-effort `!Error` through `Continue`, or drop
the message. Expired messages are discarded without a late error reply. Closed hosts
raise `Closed`; programmer and argument errors remain visible. Outbound queue budgets
belong to the implementation, not to a promise that every normal return admits work.

This outbound admission contract does not bound inbound actor mailboxes. In particular,
direct `LocalActor` sends bypass the Host. Inbound admission bounds are separate work;
a response-worker limit alone is not an end-to-end rate limit.

### Procedures

#### current-actor-host

```scheme def
(def current-actor-host
  (make-parameter #f))
```

Dynamic parameter, initially `#f`, holding the actor host in the current dynamic
extent. `(current-actor-host)` reads it; parameter binding supplies a host to
state helpers that have not cached one. The parameter has no validator in this
module; required host access through [actor-local-host](state.md#actor-local-host)
checks the value as an `ActorHost` before caching it.
