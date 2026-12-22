# Ensemble Host Interfaces

## Overview

`:std/ensemble/host/interface` defines the application-facing Host hierarchy.
Host owns its Network, internal address book, resolver, optional publisher and supplied context, while
exposing borrowed ActorHost, NetworkControl, Resolver and CapabilityContext facades
and aggregate close. Registered StreamHandlers accept incoming application streams.

Use the narrowest view a component needs. Code that only looks up peers can
work with the resolver, while a stream handler operates on the stream accepted
for that interaction.

```scheme
(import :std/ensemble/host/interface)
```

### Ownership and Scope

The local implementation caches separate concrete facades. Each implements only
its public interface and declared bases. None is a recast owning object, and the
borrowed facades cannot be cast to `Closer` or to their owning backend interfaces.
Full owning component interfaces remain private.

These are API and ownership boundaries, not an in-process sandbox or protection
against reflection. Returned metadata, strings, addresses, public keys, result
records, and collection snapshots are borrowed and immutable by convention;
callers must not mutate or destroy them. A snapshot does not promise that its
connections remain live. `List` signatures specify the collection shape;
element contracts are documented below.

`Host` owns aggregate shutdown through `Closer`; it does not inherit `ActorHost`.
Borrowing a component view grants no component shutdown authority. `Stream`
is the exception for application-owned resources: it permits closing only the
application's own stream, not the shared connection or network. Its reader and
writer likewise operate only on that stream.

Public interfaces use the component names directly. A module using both the Host
facades and their owning backend interfaces should prefix the low-level imports:

```scheme
(import :std/ensemble/host
        (prefix-in :std/ensemble/network/interface network/)
        (prefix-in :std/ensemble/ucan/interface ucan/)
        (prefix-in :std/ensemble/host/resolver/interface resolver/))
```

When both interfaces define a method with the same name, use the prefixed
procedure, such as `network/Network-peers`, to select the intended interface
explicitly. The address book is internal storage and has no public facade.

Outgoing streams follow the connection lease. Explicit peer keepalive returns an
independent `Closer` handle.

## Exports

| Binding | Purpose |
| --- | --- |
| [`ActorInfo`](#actorinfo) | Registered actor Handle and aliases without a thread reference. |
| [`CapabilityContext`](#capabilitycontext) | Capability inspection, verification and Host-bound grants. |
| [`Connection`](#connection) | Borrowed connection metadata. |
| [`Host`](#host) | Closable aggregate exposing cached borrowed component facades. |
| [`Network`](#network) | Read-only network metadata. |
| [`NetworkControl`](#networkcontrol) | Network inspection, peer keepalive, outgoing streams and incoming handler registration. |
| [`Resolver`](#resolver) | Address/name lookup, static configuration and upstream administration. |
| [`Stream`](#stream) | Application-owned stream I/O and cleanup. |
| [`StreamHandler`](#streamhandler) | Incoming stream and registration callbacks. |
| [`StreamInfo`](../network/snapshot.md#streaminfo) | Readable active stream metadata. |
| [`current-host`](#current-host) | Ambient Host parameter, defaulting to `#f`. |

Generated interface bindings are documented with their whole interface.

## Reference

### Types and templates

#### ActorInfo

```scheme def
(defclass ActorInfo
  ((handle  :  Handle)
   (aliases :  (List :string)))
  final: #t)
```

Readable snapshot with `handle : Handle` and `aliases : list-of-strings`. The
Handle uses the canonical actor identity; aliases include all currently registered
alternate names. Each live registered actor appears once, including unsupervised
actors. Reservations awaiting readiness and dead registrations are excluded.
Snapshots are immutable by convention and convey no capability or liveness guarantee.

#### CapabilityContext

```scheme def
(interface CapabilityContext
  (normalize-did (did : :string))
  => :string

  (principals)
  => List

  (public-key (did : :string))
  => PubKey

  (verify (token : ucan/Token))
  => ucan/VerificationResult

  (grant! (type     :~ (one-of ,ucan/DELEGATE ,ucan/INVOKE ,ucan/BROADCAST) :- :fixnum)
          (audience :  :string)
          (subject  :  :string)
          (protocol :  :string)
          (expire   :  :integer)
          (group    :? :string := #f))
  => ucan/Token

  (roots (implicit? : :boolean := #t))
  => List)
```

Independent interface preserving the corresponding
[CapabilityContext](../ucan/interface.md#capabilitycontext) inspection and
verification signatures.

| Method | Result | Meaning |
| --- | --- | --- |
| `normalize-did(did : :string)` | `:string` | Strictly normalize an Ed25519 DID. |
| `principals()` | `List` of strings | Principal DIDs, not private keys. |
| `public-key(did : :string)` | `PubKey` | Borrowed public key; do not mutate or destroy it. |
| `verify(token : Token)` | `VerificationResult` | Check signatures, lifetime, narrowing, and trust. |
| `roots([implicit?])` | `List` of strings | Effective root DIDs by default. Pass `#f` for explicit roots only. |
| `grant!(type, audience, subject, protocol, expire, group = #f)` | `Token` | Sign a root grant with this Host’s DID as issuer. Pass the target Server DID as subject, or `"*"` for any Server. |

`grant!` accepts `DELEGATE`, `INVOKE`, or `BROADCAST`, using the underlying
[UCAN grant operation](../ucan/ext.md#construction-methods) and its validation rules. Issuer is
fixed to the Host DID even when the context holds other principals. It returns
the signed token without saving it or installing trust. Signing an expired token
is allowed by the backend; verification rejects it. Audience DIDs must be canonical
(or `"*"` where permitted).

No private keys, arbitrary token signing, saved-token enumeration, input/output
anchor access, trust mutation, or component shutdown is exposed.

#### Connection

```scheme def
(interface Connection
  (network)
  => Network

  (address)
  => Address

  (peer)
  => :string

  (peer-address)
  => Address

  (direction)
  => :fixnum

  (expire)
  => :integer)
```

Independent borrowed metadata interface. It has no close, timeout setters, or
`open-stream!` method.

| Method | Result | Meaning |
| --- | --- | --- |
| `network()` | `Network` | Read-only network facade, not network control. |
| `address()` | `Address` | Local endpoint. |
| `peer()` | `:string` | Remote host DID. |
| `peer-address()` | `Address` | Remote endpoint. |
| `direction()` | `:fixnum` | Network `DIRECTION-IN` or `DIRECTION-OUT`. |
| `expire()` | `:integer` | Last installed negotiated expiration, absolute Unix seconds. |

Metadata remains observable after close. Expiration is a current observation,
not an immutable lease promise or the close time.

#### Host

```scheme def
(interface (Host Closer)
  (actor-host)
  => ActorHost

  (actors)
  => List

  (supervisor)
  => Supervisor

  (network-control)
  => NetworkControl

  (resolver)
  => Resolver

  (capability-context)
  => CapabilityContext)
```

`actors()` returns these `ActorInfo` snapshots under the Host registry lock. This
is distinct from `ActorHost.actors()`, whose local peers may contain thread references.

Extends `Closer` only. `close` first stops and joins supervised children, retaining
dependencies and permitting a later retry if their shutdown times out. It then stops
admission/routing, sends standard actor shutdown
to and joins the optional publisher, closes the owned Network,
closes/joins the resolver owner and separately drains its detached handlers, joins Host
workers/lifetime shadows, and closes the address book followed by the capability context. Unsupervised application actors and the borrowed keystore remain open. Exactly one
caller performs cleanup; concurrent callers share completion and any first failure,
with `#f` denoting no failure. Repeated close does not repeat component cleanup.
Network-owned workers cannot close Host; see [shutdown rules](../host.md#ownership-and-shutdown).

| Method | Result | Role |
| --- | --- | --- |
| `actor-host()` | `ActorHost` | Cached, separate local actor interaction facade. |
| `actors()` | List of `ActorInfo` | Canonical Handles and aliases for all live registered actors. |
| `supervisor()` | `Supervisor` | Cached, lazily started [local supervision facade](supervisor/interface.md). |
| `network-control()` | `NetworkControl` | Cached network inspection and application stream control facade. |
| `resolver()` | `Resolver` | Cached combined lookup/configuration facade, including when discovery is disabled. |
| `capability-context()` | `CapabilityContext` | Cached inspection and Host-bound grant facade. |

Already-created facades retain identity after Host close. A Supervisor that was never
created cannot be started once shutdown begins. Operations follow the underlying
component's closed-state contract; obtaining a facade does not keep its backend
alive. Active database/crypto work uses the backend's existing synchronization.
Resolver calls use its existing actor RPCs and require no ambient Host binding.

#### Network

```scheme def
(interface Network
  (host)
  => :string

  (peers)
  => List

  (connections)
  => List

  (streams)
  => List

  (listening)
  => List)
```

`streams()` returns [StreamInfo](../network/snapshot.md#streaminfo) records for
admitted application and actor-transport streams, excluding pending/closed streams.
Records carry no IO authority and do not retain resources.

Independent interface with no owning component base.

| Method | Result | Meaning |
| --- | --- | --- |
| `host()` | `:string` | Local host DID, retained after network close. |
| `peers()` | `List` of strings | Current peer DID snapshot. |
| `connections()` | `List` of `Connection` | Borrowed connection facade snapshot, never full connections. |
| `listening()` | `List` of `Address` | Bound listening address snapshot. |

Registry queries follow the underlying network's live-state requirements and
raise `Closed` after network shutdown. No close, listener mutation, or admission
operation is available here.

#### NetworkControl

```scheme def
(interface (NetworkControl Network)
  (ensure-connection! (peer : :string))
  => Closer

  (open-stream! (peer     :  :string)
                (protocol :  :string)
                (auth     :? ucan/Token := #f)
                expire: (expire :? :integer := #f))
  => Stream

  (add-stream-handler! (protocol : :string)
                       (handler  : StreamHandler)
                       expire: (expire :? :integer := #f)
                       one-shot: (one-shot? : :boolean := #f))
  => :void

  (remove-stream-handler! (protocol : :string))
  => :boolean)
```

Extends Network for inspection and application stream control. Host caches this
facade; it exposes no global close, listener changes or owning connection objects.

| Method | Result | Meaning |
| --- | --- | --- |
| `ensure-connection!(peer : :string)` | `Closer` | Establish/reuse a renewable connection and retain peer interest until this handle closes. |
| `open-stream!(peer : :string, protocol : :string, auth :? Token = #f, expire: :? :integer = #f)` | `Stream` | Reuse/connect to a peer and open an application-owned stream, optionally with a fixed expiration. |
| `add-stream-handler!(protocol : :string, handler : StreamHandler, expire: :? :integer = #f, one-shot: :boolean = #f)` | `:void` | Register an exact protocol, optionally consumed by its first admitted stream; reject a live duplicate or the reserved actor protocol. |
| `remove-stream-handler!(protocol : :string)` | `:boolean` | Remove a live registration; false if absent or expired. Accepted streams continue. |

`open-stream!` normalizes the DID, reuses an indexed connection without address lookup,
or uses the public Resolver's local/discovery path on a miss. Network still owns connection
coalescing, endpoint fallback, authentication, admission limits and setup deadlines.
Failure raises to the caller; Host creates no sender queue or background retry for
this call. Network's finite connection lease is renewable, and the stream follows
that lease with its own protocol authorization. `auth` is an optional DELEGATE parent
for stream authorization; connection authorization uses the Host capability context.
The reserved actor transport protocol is rejected before dialing.

Supplying `expire:` selects a finite stream lifetime, expressed as an absolute Unix
deadline, instead of linking the stream to connection renewal. Network validates
the deadline and requires stream authority covering it. This supports short-lived
grants, such as one-shot downloads, without requiring them to cover the longer
connection lease. Omitting it retains the connection-linked behavior.

A pending stream open and each live application stream protect their connection
from Host idle retirement. The backend's close notification releases a live interest,
including reader abort, remote closure and failure; retained closed wrappers do not
pin connections. Actor streams can retire independently. Releasing the last interest
uses the existing activity timestamp, without a new five-minute grace period.
Credential expiration, peer shutdown and transport failure still take precedence.
A scheduler retirement claim that wins before open admission causes the open to fail.

No Host lock is held during resolution, dialing or stream setup. Admission and interest
changes serialize with Host shutdown under its existing mutex. Host shutdown closes
Network, unblocking pending network work and invalidating stream I/O. Retained control
facades keep identity, and metadata follows the underlying closed-state contracts.

Registration expiration is an optional future exact Unix timestamp; omitted expiration
means until removal/shutdown. To replace a live handler, remove it explicitly before
adding another. Expired registrations may be replaced immediately even while their
notification is running. The existing scheduler handles expiration, and admission/removal
also check the deadline under the Host mutex. An advisory admission check reserves nothing:
the definitive open callback selects the current live registration under that mutex.
Removal that wins this lock prevents dispatch to the removed registration; a subsequent
registration may accept the pending open. A failed scheduler refuses new registrations and
incoming application streams.

`ensure-connection!` waits for Network readiness and renewable-policy attachment before
returning. Each call returns an independent, idempotent Closer; closing one releases only
that call's interest. It grants no authority to close the shared connection. Calls for a
peer share the existing bounded sender record, recovery worker, attempt budget, jitter
and cooldown. Initial failure raises to the caller and removes its pending interest;
already returned handles survive failures and drive later reconnect cycles. Calls made
during cooldown wait for that cycle. Peer capacity exhaustion refuses admission.

Keepalive alone opens no stream. While any handle remains, the peer's indexed connection
is exempt from Host idle retirement; actor streams still retire independently. Network
credential expiry, peer closure and transport failure can close it and trigger recovery.
Successful connection-only setup resets the cycle's attempts, but retains retry/cooldown
history. Successful actor publication or five continuous minutes of confirmed keepalive
readiness resets all backoff. A short-lived connection therefore does not erase failures.

Last release wakes retry waits and restores normal idle policy without changing the last
activity timestamp. It does not synchronously close the connection or cancel an in-flight
Network operation. Shutdown fails pending callers, invalidates returned handles, closes
Network and joins workers. Closing a retained handle after shutdown remains harmless.

#### Resolver

```scheme def
(interface Resolver
  (lookup-addresses (host : :string))
  => List

  (lookup-hosts (alias : :string)
                limit: (limit :? :fixnum := #f))
  => List

  (add-host! (host      :  :string)
             (addresses :  (List Address))
             aliases: (aliases : (List :string) := []))
  => :void

  (add-upstream! (upstream : Handle))
  => :boolean

  (remove-upstream! (upstream : Handle))
  => :boolean

  (upstreams)
  => List)
```

Combines internal address-book access with optional resolver discovery. Callers do
not construct or interpret `HostRegistration` or `ResolutionResult` values.

| Method | Result | Meaning |
| --- | --- | --- |
| `lookup-addresses(host : :string)` | `List` of `Address` | Local addresses, or remote discovery on a local miss. |
| `lookup-hosts(alias : :string, limit: :? :fixnum = #f)` | `List` of DID strings | Hosts with the effective alias, or remote discovery on a local miss. |
| `add-host!(host : :string, addresses : List, aliases: : List = [])` | `:void` | Replace a host's static addresses and aliases. An empty address list clears the static entry. |
| `add-upstream!(upstream : Handle)` | `:boolean` | Admit an upstream with an existing nonempty static bootstrap route; true for new membership. |
| `remove-upstream!(upstream : Handle)` | `:boolean` | Remove membership; true if present. Static routes remain. |
| `upstreams()` | `List` of `Handle` | Current upstream snapshot. |

Address results preserve dynamic-before-static order, removing duplicates. Alias
results contain unique DIDs and respect effective dynamic shadowing of static aliases.
`limit:` must be positive when supplied; omitted limits use resolver/book policy.
Static changes replace the whole entry atomically and do not alter dynamic registrations.
Adding an upstream checks bootstrap even when membership already exists. Configure
its addresses with `add-host!` first; adding membership does not discover a bootstrap route.

Discovery uses the resolver's configured deadline. Both an ordinary miss and exhausted
discovery return `[]`; backend failures still raise. No ambient Host binding is needed.
With `resolver-config: #f`, local lookup and static configuration remain available,
`upstreams` returns `[]`, removal returns `#f`, and addition raises `ContractViolation`.
All operations raise `Closed` after the underlying components close. No component
shutdown or local resolver actor identity is exposed.

#### Stream

```scheme def
(interface (Stream NetworkTimeout Closer)
  (connection)
  => Connection

  (id)
  => :integer

  (direction)
  => :fixnum

  (protocol)
  => :string

  (expire)
  => :integer

  (reader)
  => Reader

  (writer)
  => Writer)
```

Extends `NetworkTimeout` and `Closer`, independently of the backend `network/Stream` interface.
NetworkTimeout and Closer are implemented explicitly, so casts to either base work.
Inherited input/output timeout setters affect only this stream. Closing the
stream or reader aborts it; closing the writer drains output then sends FIN
under its write timeout. None closes the shared connection or network.

| Method | Result | Meaning |
| --- | --- | --- |
| `connection()` | `Connection` | Borrowed connection metadata facade. |
| `id()` | `:integer` | Logical identifier within the connection. |
| `direction()` | `:fixnum` | Network `DIRECTION-IN` or `DIRECTION-OUT`. |
| `protocol()` | `:string` | Protocol identifier. |
| `expire()` | `:integer` | Last installed stream credential expiration, absolute Unix seconds. |
| `reader()` | `Reader` | This stream's input handle. |
| `writer()` | `Writer` | This stream's output handle. |

Stable metadata and I/O handles survive close, not their usability. Timeout
setters require a live stream. Outgoing application streams follow the connection
lease, with protocol-specific reauthorization when the connection lease advances.

#### StreamHandler

```scheme def
(interface StreamHandler
  (handle-stream! (stream : Stream))
  => :void

  (on-expire)
  => :void

  (on-remove)
  => :void)
```

| Method | Result | Contract |
| --- | --- | --- |
| `handle-stream!(stream : Stream)` | `:void` | Handle an application-owned incoming stream and close it when finished. |
| `on-expire()` | `:void` | Notification of automatic handler expiration. |
| `on-remove()` | `:void` | Notification of explicit removal or Host shutdown for an unconsumed registration. |

Each invocation runs in a fresh Host-owned actor thread with `current-host` and
`current-actor-host` bound to the owner. It receives only the public Stream facade.
No application callback runs under Host locks or on Network workers. Callbacks may
use the Host facades and spawn application actors. Concurrent streams invoke the
same persistent handler concurrently; removal/expiration notifications may overlap these calls
and a later registration. Handlers must provide their own synchronization if needed.

Normal return leaves stream cleanup to the application, allowing handoff to another
actor. An exception aborts that stream and is logged; notification failures are logged
without failing Host shutdown. Live streams retain connection interest even after their
handler returns or registration is removed. Registration expiration is not a stream lease.

Each unconsumed registration gets exactly one `on-expire` or `on-remove` notification. Removal
returns after claiming the registration, without waiting for its callback or active
streams. Shutdown stops admissions, notifies remaining registrations (using `on-expire`
if already overdue), closes Network to unblock stream I/O, and joins all callback workers
before releasing storage/context. Callbacks must finish cooperatively; shutdown does not
terminate application code. Calling Host.close synchronously from a callback is rejected
before changing state to prevent self-join.

With `one-shot: #t`, the first authorized stream admission atomically removes the
registration under the Host mutex before its callback can run. Concurrent and later
opens are denied, including opens that passed the advisory check before consumption.
Authorization or capacity rejection does not consume the registration. Successful
consumption invokes only `handle-stream!`, with no `on-remove` or later `on-expire`
notification: the accepted stream owns the work and its cleanup. Its lifetime is
unaffected by removal of the registration. Callback failure still consumes the
one-shot registration; there is no automatic retry. The same protocol can be
registered again without the old callback's completion removing its replacement.

Executing and completed-but-unjoined callback tasks share Host's inbound worker capacity
with actor readers. Closing a stream does not free its executing handler's slot. Locally
requested removal/expiration notifications are always admitted, but count toward this
ceiling when considering new inbound streams. Registration is local administration and
does not grant protocol authority: Network authenticates each incoming stream first.

### Procedures

#### current-host

```scheme def
(def current-host
  (make-parameter #f))
```

A parameter containing the ambient `Host`, or `#f` when none is installed. Actors
can use it to discover their Host and obtain its component views. Bind it with
`parameterize` around hosted execution; changing the binding does not construct or
close a Host, and leaving the dynamic extent restores the preceding binding.

Host startup must also bind `current-actor-host` from `:std/actor/host` to the
Host's `actor-host` facade. The parameters are distinct: setting `current-host`
does not automatically change `current-actor-host` or an actor's cached host state.
Host establishes both bindings around internal resolver startup and lifecycle execution;
it does not change the construction or close caller's cached actor Host or ambient bindings.

This parameter exposes the full `Host`, including aggregate `close`, to hosted
code. It does not expose the underlying full component interfaces through the
component accessors or constitute an in-process security boundary.
