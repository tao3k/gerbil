# Actor-Local State

## Overview

Each thread has an actor identity, a local peer and a sequence counter
for [interactions](interaction.md). Use these operations to obtain that
state or register a name with the current [host](host.md).

The [actor API](api.md) also exports these bindings.

A worker can issue several requests before any reply arrives. Its identity
tells other actors where to answer, while the interaction sequence helps
distinguish the replies that return to the same mailbox.

```scheme
(import :std/actor/state)
```

### Identity

Display names and registration aliases do not determine or replace the state's
UUID. Identity is local to the Scheme thread's state; transferring actor identity
across threads is not promised. An interaction protocol identifies an interaction
within that actor incarnation, but grants no authority by itself. Authorization
belongs to the [Host](host.md#authorization-boundary).

### Host Selection

Both host accessors prefer a cached host to
[current-actor-host](host.md#current-actor-host). Only the required accessor
[actor-local-host](#actor-local-host) populates the cache. An uncached optional
lookup therefore follows the current dynamic parameter, while a cached host wins
even inside a later parameterization. This is not automatic host rebinding.

## Exports

| Binding | Purpose |
| --- | --- |
| [`ActorState`](#actorstate) | Per-thread host, identity, peer, and sequence state. |
| [`actor-local-host`](#actor-local-host) | Requires and caches a host. |
| [`actor-local-host?`](#actor-local-host-p) | Looks up an optional host without caching it. |
| [`actor-local-name`](#actor-local-name) | Returns the current state's stable UUID name. |
| [`actor-local-peer`](#actor-local-peer) | Returns the current state's local peer. |
| [`actor-local-state`](#actor-local-state) | Lazily obtains the current thread's state. |
| [`actor-next-interaction-protocol!`](#actor-next-interaction-protocol) | Allocates an interaction protocol name. |
| [`actor-next-seqno!`](#actor-next-seqno) | Returns and advances the sequence counter. |
| [`register-actor!`](#register-actor) | Registers canonical identity and zero or more aliases when a host is available. |

Generated struct bindings are grouped with `ActorState`; compiler-generated
procedure wrappers are grouped with their source procedures.

## Reference

### Types and templates

#### ActorState

```scheme def
(defstruct ActorState
  ((host  :- (Maybe ActorHost))
   (name  :  :string)
   (peer  :- LocalActor)
   (seqno :- :integer))
  final: #t
  constructor: :init!)
```

Final struct with a no-argument constructor, `(ActorState)`, and a custom
initializer. Its generated constructor, predicate, and field accessors belong to
this entry.

| Field | Type | Initial value |
| --- | --- | --- |
| `host` | Nullable `ActorHost` | `#f`; construction does not capture the dynamic host. |
| `name` | String | A freshly generated random UUID string. |
| `peer` | `LocalActor` | A wrapper around the constructing thread. |
| `seqno` | Integer | `0`. |

Constructing a state does not install it as the thread's actor state; that is
handled by `actor-local-state`.

### Procedures

#### actor-local-host

```scheme def
(def (actor-local-host)
  => ActorHost)
```

Returns the state's cached host when present.
Otherwise it obtains `current-actor-host`, checks it as an `ActorHost`, caches it
in the state, and returns it. If neither host is present, raises a contract
violation with the message `actor host not set`.

#### actor-local-host? {#actor-local-host-p}

```scheme def
(def (actor-local-host?)
  => (Maybe ActorHost))
```

Returns the state's cached host,
otherwise `current-actor-host`, otherwise `#f`. It may lazily create the actor
state, but does not populate its host cache. Despite the question mark, the
result is a host or `#f`, not just a boolean.

#### actor-local-name

```scheme def
(def (actor-local-name)
  => :string)
```

Returns the UUID name stored in the current
thread's lazily obtained state. Registration aliases do not replace this stable
identity.

#### actor-local-peer

```scheme def
(def (actor-local-peer)
  => LocalActor)
```

Returns the `peer` stored in the current
thread's lazily obtained state. Repeated calls return the same local peer object,
which wraps the thread that constructed the state.

#### actor-local-state

```scheme def
(def (actor-local-state)
  => ActorState)
```

Returns the current Scheme thread's existing
state, creating and storing one if absent. Actor threads use their actor-state
slot; ordinary threads use thread-local storage under the key `actor-state`.
Repeated calls in the same thread return that stored state.

#### actor-next-interaction-protocol!

```scheme def
(def (actor-next-interaction-protocol!)
  => :string)
```

Combines `actor-local-name` and
the next sequence number into `/interaction/<UUID>/<sequence>`, advancing the
counter once. These names are unique within the actor incarnation under normal
state use; the string itself carries no authorization grant.

#### actor-next-seqno!

```scheme def
(def (actor-next-seqno!)
  => :integer)
```

Returns the current state's counter and
increments it by one. The first result for a fresh state is `0`. This is the
same counter consumed by `actor-next-interaction-protocol!`.

<a id="register-actor"></a>

#### register-actor! {#registration}

```scheme def
(def (register-actor! . names)
  => (Maybe Handle))
```

`(register-actor! name ...) => (Maybe Handle)`, with zero or more string aliases.
Uses `actor-local-host?` and forwards the entire batch to the available host's
`register!` method. With no names, it registers only the current actor's canonical
UUID. Every successful call returns the canonical Handle, not an alias Handle;
construct an alias Handle explicitly from the returned host DID and the alias.

The Host validates the whole batch before changing registrations. Duplicate names
and aliases already owned by this actor are idempotent. Validation failure does not
create a new canonical registration or install any aliases. Registered name strings
must remain immutable. Without a host the helper returns `#f` and does not arrange
registration for later. A present host's errors propagate unchanged.

The helper does not change the UUID, local peer, or interaction counter, and does
not itself populate the host cache. The same actor code can therefore register a
public alias in a hosted deployment and run without registration in an in-process
deployment.
