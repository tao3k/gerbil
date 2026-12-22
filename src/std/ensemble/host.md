# Ensemble Host

## Overview

`:std/ensemble/host` provides a closable actor Host owning its Network, capability
context and address book. It supports local routing, registration, completion
cleanup, authenticated inbound actor streams and bounded outbound actor delivery
with best-effort error replies, bounded recovery, cooldown retention and activity-based
idle retirement. It also owns registration publication and exposes borrowed Resolver
and CapabilityContext facades. The Resolver combines simple address/name lookup,
static host configuration and upstream administration. The address book is internal
Host storage. NetworkControl exposes inspection, outgoing application streams and
incoming handler registration, and independently closeable peer keepalive. A lazy
Supervisor owns explicitly configured actors, readiness publication, name reservations
and bounded one-for-one recovery.
The [Server runtime](server.md) composes this Host with the services described
in the [Ensemble architecture reference](../ensemble.md).

Implementation layout: the owning `host.ss` carries admission, routing,
lifecycle and the monitor; the private `base` module holds the shared types and
utilities ([base.md](host/base.md)); the private `sender` module implements the
per-peer outbound workers ([sender.md](host/sender.md)); the private
[publisher](host/publisher/publisher.md) owns registration announcements and control.

```scheme
(import :std/ensemble/host)
```

The module re-exports the public component interfaces documented in
[`host/interface.md`](host/interface.md). Host caches borrowed NetworkControl, Resolver
and CapabilityContext facades alongside ActorHost.
The Resolver remains available when discovery is disabled. Capability grants bind the
issuer to this Host's DID without saving tokens or installing trust. Network and stream
facades expose application stream I/O and borrowed metadata.

[Host configuration](host/config.md) determines the Network's aggregate and
directional capacities, including pending work. The constructor creates the
Network internally; it accepts no supplied Network or monitor.

### Outgoing Application Streams

`host.network-control` provides network metadata and `open-stream!(peer, protocol, auth)`.
The result owns its stream I/O and close, with borrowed Connection and Network metadata
that cannot expose the owning backend. A separate read-only Network facade on return
paths prevents a stream from granting network control. See the
[public contract](host/interface.md#networkcontrol) and [facade implementation](host/network.md).

Connection reuse avoids address lookup; a miss uses the existing Resolver facade.
Network supplies bounded setup, authorization, connection coalescing and resource limits.
The call is synchronous and uses renewable connection leases with connection-linked
stream authorization. The optional credential is for stream authorization. The actor
transport protocol is reserved for Host's sender machinery.

Host protects a connection during stream setup and while an application stream remains
live. Backend close notifications release interest regardless of how the stream ends.
A retained closed wrapper does not pin anything, and actor-stream idle retirement remains
independent. Releasing the last interest preserves the existing activity timestamp;
there is no new idle grace period or automatic application-stream replay/reconnect.

### Incoming Application Streams

Register an exact protocol with `network-control.add-stream-handler!(protocol, handler,
expire: deadline)`. The optional deadline is an absolute Unix timestamp; by default
registration lasts until removal or Host shutdown. A live duplicate is an error, and
the actor transport protocol is reserved. Registration does not install authorization.

Host dispatches authenticated incoming streams to `StreamHandler.handle-stream!` in
fresh owned actor threads, using the public Stream facade. Normal return permits stream
handoff; a failing handler's stream is closed. `remove-stream-handler!` and expiration
stop new admissions without closing accepted streams. The corresponding notification
runs once, independently of active handlers. The existing scheduler expires registrations
and reaps completed callback workers. Host close joins them after closing Network.
See [StreamHandler](host/interface.md#streamhandler) for concurrency and shutdown contracts.

### Actor Supervision

`host.supervisor` returns a cached Supervisor whose owner starts on first access.
`start!(ActorParams ...)` reserves the service name before spawning, passes a fresh
Completion to the run procedure, and publishes the actor only after readiness. The
reservation prevents ordinary register-actor! or another service from stealing the name.
Stopped children retain their specification and hold; remove! releases them after join.

The existing Host lifetime shadows report child exits. Restart creates a fresh actor
identity after cleanup, according to temporary/transient/permanent policy and a shared
restart-intensity bound. Initialization and cleanup run outside the supervisor mailbox.
See the [supervision API](host/supervisor/interface.md) for readiness, timeout, inspection
and name ownership contracts. `ActorParams.dependencies` lists prerequisites with separate
`ignore`, `stop`, or `restart` loss policies. Waiting reserves the name without spawning and
shares the startup deadline with initialization. `SupervisorConfig.shutdown-order` selects
parallel or dependency-ordered shutdown; timeout retains prerequisites for explicit retry.
`new-host` accepts `supervisor-config: (SupervisorConfig)`.

`start-supervisor!(SupervisorParams ...)` starts a nested supervisor and returns its
borrowed facade after the initializer returns successfully. The initializer receives
that facade in an owned actor and can synchronously start descendants. `supervisor(name)`
retrieves the current live subtree facade; restart creates a fresh facade and reruns setup.
`ChildStatus.kind` distinguishes actors and supervisors. Dependencies stay between siblings,
names remain Host-wide, and each supervisor has its own restart budget. Recursive shutdown
propagates an absolute deadline and joins the entire subtree before replacement or resource
release. Initializers and descendants cannot synchronously join an ancestor subtree.

### Registration Publication

Explicit `announced-addresses:`, `aliases:` and `registries:` configure the Host-owned
publisher. Announced addresses are separate from listening addresses; registry Handles
use the internal address book's static bootstrap routes and are independent of resolver
upstreams. The default refresh interval is ten minutes with ±10% jitter, and registration
TTL is one hour. Supplying announced addresses enables the default publisher; an explicit
`publisher-config:` can start it dormant for later configuration. See the
[publisher control reference](host/publisher/interface.md) for message slots and limits.

Mailbox messages update desired announcements, registry membership and registry
addresses in the shared book. Configuration acknowledgement does not promise remote
acceptance. Publication uses the existing resolver registration protocol and validated
receipts, with bounded attempts and jittered retries of the same finite snapshot.
Removing an announcement or shutting down sends no withdrawal. Standard `!Shutdown`
on `proto:/actor/control` stops the publisher; Host joins it during aggregate shutdown.

### Diagnostics

The shared `/ensemble/host` logger emits routing, attempt/exhaustion, retry,
cooldown entry/expiry/reset, pressure eviction and idle-retirement metadata at debug
level, with peer, stage, attempt and bounded reason fields where applicable.
Verbose records include complete Envelope objects for outbound sends,
accepted inbound messages and decoded message drops. Uncertain publication is named
separately: it does not prove the peer did or did not receive the message. A sent record
reports local publication, not application delivery or acknowledgement.

Envelope objects are passed directly as structured `envelope:` fields (or an
`envelopes:` list for shutdown batches); the logging backend owns rendering. Exceptions
use `exception->string` inside the logging macro. Source-level filtering skips argument
evaluation when verbose logging is disabled. Sink-only filtering is not that guarantee.

Verbose output can expose application payloads and delegable credentials. Enable it
only for explicit diagnostics and protect the resulting logs accordingly. Malformed or
unverified frames are not decoded merely for logging; their diagnostics may contain
only metadata and an exception rather than an Envelope.

### Local Routing

The first hosted send implicitly registers the executing actor under its stable UUID.
`ActorHost.register!` accepts zero or more string aliases, implicitly registers the
canonical UUID, and always returns the canonical Handle. The entire batch is
validated under the Host mutex before creating an entry/shadow, attaching aliases
or detaching dead owners' names. Validation failure leaves registrations unchanged.
Duplicate names and already-owned aliases are idempotent; registered strings must
remain immutable. UUID-shaped names are reserved for canonical identities; an actor
may explicitly register only its own exact UUID. `/ensemble/host/root` is also
reserved. Live alias collisions raise a contract error; aliases from completed
actors may be reused.

A Handle with an empty host or this Host's canonical DID routes locally without wire
encoding. Direct `LocalActor` delivery remains ordinary in-process communication.
Unavailable remote routes and unsupported groups return normally and, when the unexpired envelope
has a continuation, attempt a `!Error` reply. Return means the attempt was handled,
not that a recipient admitted or processed the message.

Each registered actor has one lightweight shadow thread that waits for completion and
removes bindings by entry identity. Host close joins pending shadows without terminating
or waiting indefinitely for application actors. Concurrent closers await the same
pending workers. A shadow retired before close has completed all Host cleanup and may
only be returning from its thread procedure; close need not retain and join that handle.

### Remote Admission Preparation

The private remote-source preparation helper rewrites an owned envelope's source
without changing the original source wrapper. A current-thread LocalActor can
initialize and register its canonical identity normally. Every non-current
LocalActor must already be registered in this Host; even an initialized peer is
insufficient without registration. Dead actors are rejected. Explicit Handle sources
keep their actor name, replacing only the host with this Host's DID; they do not
require alias lookup or registration. Only the Host can send remote envelopes from its reserved root actor.

No other thread's ActorState or thread-local storage is inspected. LocalActor still
contains only its thread reference. Remote `send!` now calls the helper on its admission
thread. Admission canonicalizes the destination Host DID while retaining its actor name,
preserves an explicit expiration or assigns admission time plus `message-ttl` once, and
then normalizes the source and performs bounded enqueueing into the destination
peer's FIFO. Local delivery behavior remains unchanged.

### Remote Outbound Delivery

Admission is short, local and nonblocking: no AddressBook access, dialing, key
lookup, signing, serialization or waiting for queue space under the Host mutex. At
most `outbound-queue-limit` envelopes may be pending per canonical peer (default
256, maximum 65536), plus one worker-owned current envelope; arriving tails are
rejected, never evicting admitted work.
Each peer's FIFO is a bounded `:std/sync/channel`: tail rejection is a
nonblocking `channel-try-put`, a sender parked with reusable output waits on the channel itself,
and close/stream notifications wake it with a limit-bypassing control
message. State validation and nonblocking dequeue share the Host mutex; an item
obtained by a blocking wait is revalidated before processing. Peer records are
bounded by the normalized `outbound-connections` ceiling before any
worker or buffer is created. Active workers, queued peers and empty cooldown history
share that bound; cleanup remains charged through worker join, not merely until a
Network stream closes. A rejected or operational failure
returns normally and attempts a best-effort `!Error` through the envelope's
Continue to the local reply target captured at admission, which may differ from
the sending thread; expired work is dropped without late errors.

One sender worker per canonical peer owns FIFO processing and its cached
[ActorOutput](host/output.md); the sender is the sole user of that output.
Workers are actor-backed threads spawned through the Host's private helper, with
thread locals in actor slots; they never register as application actors. A
delivery cycle has at most `recovery-attempts` establishment attempts (default three),
each including Network's own address/credential fallback. A canonical-peer hash table maintained by connection
callbacks provides expected O(1) reuse lookup, including inbound connections without
a sender record. Because an open callback precedes Network ready publication, the
sender still calls empty-address `connect!` outside the Host mutex to await readiness
and attach lease policy, without AddressBook access. Close callbacks remove only the
exact indexed Connection; late callbacks cannot erase replacements. Genuinely new
establishment uses current usable `HostRegistration` addresses, with bounded local
resolver discovery only when those addresses are absent. Connection reuse and local
address hits do not issue resolver RPCs.
Stream-close notification similarly looks up its peer's sender directly and checks
exact Stream identity rather than scanning every sender.
The sender uses a renewable connection and a connection-linked actor stream.
Network negotiates and renews stream authority even when the actor grant
expires before the connection. Each message has its own expiration and
invocation proof. Before each publication the
worker rechecks expiration, borrows the signing key, prepares credentials and
publishes through `actor-output-send!`, handling its explicit `sent`,
`expired`, `failed` and `uncertain` statuses rather than failure truthiness.
Credential, signature, delegation-edge and coverage failures discovered in the
worker are settled asynchronously for that envelope, never thrown back to an
already-returned send caller.

A preparation failure with reusable output affects only its envelope. Uncertain
publication settles the current envelope once, without replay; untouched successors
can recover within the remaining budget. `sent` means local publication completion,
not delivery acknowledgement.

#### Resolver Discovery

Host starts a private resolver by default. `resolver-config: #f` disables discovery,
while the public Resolver facade still supports local lookup and static configuration.
`upstreams:` defaults to an empty list; direct address delivery requires no registry.
Upstreams must have static, nonempty bootstrap registrations retained while their
memberships are active. For initial upstreams, these routes must already exist in the
configured persistent book. Otherwise start without upstreams, install routes through
`host.resolver.add-host!`, then add membership through `add-upstream!`.

The existing per-peer sender is the establishment owner and an actor context suitable
for a blocking local resolver RPC. The resolver owner dispatches independent request
subactors; their ordinary Host sends reuse the same bounded authenticated transport.
Static bootstrap keeps upstream delivery on the local-address path. Same-Host upstreams
route locally. Full peer/queue capacity is an ordinary refusal, not permission for an
extra sender, reserved slot or bypass queue. Missing bootstrap is skipped by the resolver;
stale endpoints get existing bounded transport treatment. No capacity-success guarantee
is made under saturation, and no recursive bootstrap repair policy is added.

Each delivery cycle may query once, within its current establishment attempt. Its
precise absolute deadline is selected once as the minimum of the initiating envelope's
expiration and current time plus `maximum-query-duration`; internal RPC construction
preserves that deadline rather than rebasing a relative timeout. Upstream attempts also
obey ResolverConfig's RPC, hop and work bounds. New arrivals do not renew those bounds.
Network connect/open retain their separate existing setup budgets and renewable leases.

Found answers use the resolver's existing validation, cache acceptance and decoded
registrations. After lookup, the sender rechecks the selected deadline, live work, Host
state and exact record/worker/resolver ownership before dialing. Late work may have
committed cache writes, but cannot restart a retired sender or refresh message lifetime.
Subsequent transport retries use the book/cache, not another discovery operation in the
same cycle. Prepared authorization and uncertain-publication rules are unchanged.

Not-found, exhausted, RPC timeout, invalid results and resolver/storage errors terminate
the cycle with the existing remote-unavailable error and cooldown, not transport retries.
Debug records retain result status or the formatted exception; payloads are not logged.
The resolver itself maps correlated upstream errors, including denied requests, to an
incomplete search; Host does not reconstruct distinctions the resolver does not return.
Expired or shutdown work receives no late delivery error.

#### Recovery And Retention

Retry requires [Network establishment provenance](network/error.md#establishment-provenance).
Local setup timeout is retryable. A `connect` failure is retryable only for
ECONNREFUSED, ECONNRESET, ECONNABORTED, EHOSTUNREACH, ENETUNREACH, ENETDOWN or
ETIMEDOUT. Authorization, admission and resource-limit failures end the cycle;
resolver/TLS negotiation codes, unknown exceptions, raw Timeout/IOError and raised
`#f` are not presumed transient. An exact stream/connection close notification can
instead establish that an operated-on cached resource is stale. Replacing that
resource remains budgeted; generic I/O failure without that observation is terminal.
Late callbacks cannot invalidate a replacement object.

The retry base starts at `retry-delay-initial`, doubles up to `retry-delay-maximum`,
and selects uniform jitter in `[base/2, base]`. New arrivals do not reset attempts
or deadlines. Retry waits remove expired current/queued messages. Connect/open may
finish under Network's existing budget after a message expires; live work is checked
before the next setup stage, output allocation, preparation and publication. No
per-message asynchronous cancellation or credential-refresh policy is added.

On exhaustion or terminal failure, one locked transition detaches the failed batch,
installs a fresh bounded channel and fixes the cooldown deadline. Notifications and
output cleanup happen outside the lock. New arrivals neither join that batch nor
move its deadline. One shared Host scheduler joins the finishing worker and, after
cooldown, starts a new cycle only for live work. There is no per-peer cooldown thread.

Cooldown defaults to 5/10/20/40/60 seconds without jitter. Empty queues retain failure
history. Cooldown expiry resets the attempt budget, but not the retry base or cooldown
progression. Successful publication or five continuous minutes of confirmed keepalive
readiness resets all backoff. Under pressure, an empty inactive record with no owned
resources or keepalive interests can be evicted after its cooldown deadline.
Otherwise history remains, and a new peer is refused when no slot is reclaimable.
History-free empty records can be removed after their worker is joined.

#### Peer Keepalive

`NetworkControl.ensure-connection!(peer)` synchronously establishes/reuses a renewable
connection and returns a standard Closer. Each handle retains independent peer interest;
closing it is idempotent and does not directly close the shared connection. Pending
callers share the peer's existing recovery cycle and cooldown. Initial failure removes
the pending request; successful handles survive disconnects and drive bounded reconnect
cycles until released. Keepalive consumes the existing bounded peer slot, opens no actor
stream, and uses the same sender/scheduler rather than a separate timer or recovery loop.

Only completed Network setup confirms readiness. Short-lived connections retain backoff
history; five continuous minutes of readiness resets it. Last release restores idle
retirement using the existing activity timestamp and wakes retry waits. Host shutdown
fails pending callers, invalidates handles, closes Network and joins recovery workers.
See [NetworkControl](host/interface.md#networkcontrol) for the full contract.

#### Activity Retirement

Connections and individual actor streams have separate activity timestamps,
initialized at establishment and refreshed only by successful actor-message handling.
Renewal/control traffic and rejected input do not refresh them. Five minutes of idle
time makes a stream independently eligible even if another stream keeps the connection
active. Connections with no pending actor work, pending application open or live application
stream or explicit keepalive interest are retired on the same threshold.

Pending output protects its resources. Input pins its stream and connection only
after `ActorInput` returns an authenticated, authorized, unexpired envelope, through
Host dispatch completion. Reading headers, decoding, authorization still in progress
and draining rejected bytes do not pin transport. Idle retirement may close those
streams; their readers retain cleanup/buffer ownership until they return and are
joined. Application mailbox processing after dispatch is not transport interest.

Idle selection claims exact resources under the Host mutex; close happens outside it.
Network's sticky renewable interest is ended by explicit connection close. Idle
retirement alone never reconnects. Peer closure, authorization expiry and transport
failure remain Network-owned and override idle protection. Timing uses absolute Unix
wall time, not a monotonic clock; wall-clock changes can shorten or lengthen waits.

For an authenticated inbound request to a missing or dead local actor, the Host
replaces the inbound-only drop with a fresh remote `!Error` from
`/ensemble/host/root` through bounded outbound admission, using the advertised
continuation protocol and grant and the original expiration. Errors carry no
continuation, so failed error delivery cannot recurse; invalid traffic gets no
reply.

### Inbound Actor Streams

The private monitor admits `/ensemble/actor/v0` streams while Host is live, in
both directions, alongside application streams governed by NetworkControl. Inbound
actor streams reserve a reader record; outbound actor streams belong to
this Host's pending senders and are registered by exact stream identity in the prompt
open callback so a close notification arriving before `open-stream!` returns is not
lost. The reader open callback reserves a reader record under the Host mutex before
spawning a joinable worker; it performs no input construction, verification or join
inline. Host shadows, readers and senders use `spawn-actor` through a private
debug-logging wrapper. Their thread locals live in actor slots, not the global plain-
thread locals table.
This runtime representation does not register them as application actors or give them
application lifecycle ownership. Reader failure records and owned cleanup precede
the outer exception logger; unexpected reader construction/cleanup diagnostics use debug.
The normalized `inbound-streams` ceiling bounds these records together with application
callback tasks, in addition to Network's
own pending/live limits. Capacity is retained through input construction, cleanup and join,
even after Network has closed the stream. Records use exact Stream identity, not a
connection-local numeric stream ID. Close notifications neither free buffers nor join;
for an outbound actor stream they mark and wake the exact owning sender without
closing its ActorOutput or freeing sender ownership.

Each worker owns one [ActorInput](host/input.md). Only its `received` envelopes reach
the existing local actor/alias registry, after authenticated-peer signature, canonical
endpoint, application authority and expiration verification. Transport permission alone
is insufficient. Incoming identities are not normalized or rewritten, and readers never
register as actors or call `host-send!`. Registry resolution checks closure under the
Host mutex; expiration is checked again immediately before mailbox enqueue, after any
lock wait. Admission before shutdown may finish while close waits for its reader.
Actor death after the liveness check remains the ordinary mailbox race.

Frame-local rejection continues on the same stream; EOF or terminal failure retires
that reader. Diagnostics are fixed text without message payloads or credentials.
Verified messages for unknown/dead local destinations now receive an authorized
remote `!Error` reply instead of being dropped; see
[Remote Outbound Delivery](#remote-outbound-delivery). A signed invocation with
no trusted anchor can also receive a Host error. The reader verifies the
continuation grant and replies to the authenticated peer before looking up the
destination actor. One-way requests, expired envelopes and invalid proofs are
dropped. Host errors carry no continuation.

### Ownership And Shutdown

Host creates and owns its address book. Successful construction also transfers
ownership of the supplied capability context. Constructor failure closes the internal
book and other created resources while leaving the supplied context open. The context's underlying keystore remains borrowed and is never closed
by Host. Network borrows the context and the Host's private monitor.

Close first marks supervised admission stopped and asks the supervisor to stop and join
its children under one aggregate deadline. Shared dependencies remain usable during this
phase. Timeout retains ownership and reservations, leaves Host open, and permits another
close attempt; it does not authorize teardown while a supervised actor remains alive.
Unsupervised application actors remain tracked rather than owned.

Once supervised shutdown succeeds, one closer stops routing/admission and wakes the scheduler, retry waits and parked
senders and claims remaining handler notifications under the Host mutex, then performs
cleanup outside it: publisher shutdown/join,
Network shutdown to
unblock setup/output/input, resolver owner close/join and detached-handler quiescence,
scheduler join, application callback joins, owned sender and reader joins, owned shadow joins, address-book close,
then context close. Readers and senders retain their context until their cleanup
completes; Network closure alone does not prove that a worker has finished verification.
Completed readers and senders publish completion as their final Host operation.
The scheduler joins and reaps exact handles without an unbounded completed-thread list;
cooldown-only peer records retain no worker or live output buffers. Work still queued
at shutdown, including fresh cooldown arrivals, is explicitly abandoned before
dependencies close, without late error replies. Ordinary transport delivery failure
is not a Host cleanup failure.
It attempts every cleanup step even if an earlier one fails. Concurrent callers
wait for the same completion barrier; subsequent calls do not repeat cleanup.
The first cleanup exception is rethrown to every closer.
Same-thread reentrant close raises a context error rather than waiting on itself.
Resolver shutdown runs in a fresh owned lifecycle actor, not the closing caller's actor
context. Its LocalActor shutdown and acknowledgement bypass Host admission. The
owning backend `Resolver.close` still joins only the owner; Host additionally joins all retained response
handlers, including book work and reply paths. Already-started synchronous book/context
work must finish cooperatively; there is no forced cancellation or timeout-based resource
release. No resolver handler can touch borrowed dependencies after Host close completes.
Closing Host from a supervised child, supervisor/readiness worker, publisher-owned,
resolver-owned, lifecycle, Network-owned or Host input/sender/scheduler/handler worker raises
`ContractViolation` before changing Host state, even if it is already closed. The
worker marker is not inherited by application children. Dispatch shutdown to an
application thread instead.
Host workers share one [`host-thread-key`](host/thread.md#host-thread-key), whose value
identifies their role; Network retains its own marker.

Construction initializes callback-visible ownership state and publishes the resolver's
tagged ready result before binding any `listen:` address. All binds finish before optional
publisher startup and return. An enabled publisher can initiate registration traffic;
early listener traffic can also create owned work. No Network accessor
is exposed. The default address list is empty. If a later bind fails, Host
marks the partial instance closed, shuts down/joins any publisher, closes Network, wakes and joins the scheduler,
the resolver owner/handlers, admitted readers, senders and tracked shadows before
clearing its borrowed references. It closes the internally opened book, leaves the caller-owned context open and
preserves the original constructor error.

## Exports

| Export | Description |
| --- | --- |
| [`!GetPublication`](host/publisher/interface.md#getpublication) | Inspect publication configuration. |
| [`!GetRegistryAddresses`](host/publisher/interface.md#getregistryaddresses) | Inspect static registry routes. |
| [`!PublicationState`](host/publisher/interface.md#publicationstate) | Desired announcement and targets. |
| [`!RegistryAddressesResult`](host/publisher/interface.md#registryaddressesresult) | Configured registry address blobs. |
| [`!SetAnnouncement`](host/publisher/interface.md#setannouncement) | Replace announced addresses and aliases. |
| [`!SetRegistries`](host/publisher/interface.md#setregistries) | Replace registry target Handles. |
| [`!SetRegistryAddresses`](host/publisher/interface.md#setregistryaddresses) | Update shared static registry routes. |
| [`ActorParams`](host/supervisor/interface.md#actorparams) | Child startup procedure, name and lifecycle policy. |
| [`ChildStatus`](host/supervisor/interface.md#childstatus) | Public child lifecycle snapshot. |
| [`Host`](host/interface.md#host) | Closable aggregate exposing an `ActorHost` facade. |
| [`HostConfig`](host/config.md#hostconfig) | Network settings, message size, budget and derived capacities. |
| [`PublisherConfig`](host/publisher/interface.md#publisherconfig) | Announcement refresh, TTL, jitter, retry and target limits. |
| [`Supervisor`](host/supervisor/interface.md#supervisor) | Borrowed local actor supervision facade. |
| [`SupervisorConfig`](host/supervisor/interface.md#supervisorconfig) | Restart intensity and aggregate shutdown budget. |
| [`SupervisorParams`](host/supervisor/interface.md#supervisorparams) | Subtree initializer and parent/nested lifecycle policies. |
| [`actor:/ensemble/publisher`](host/publisher/interface.md#actorensemblepublisher) | Publisher service alias. |
| [`actor:/ensemble/host/root`](#actorensemblehostroot) | Reserved Host service actor name. |
| [`host-error-remote-unavailable`](#host-error-codes) | Unavailable remote route code. |
| [`host-error-unknown-actor`](#host-error-codes) | Unknown local actor code. |
| [`host-error-unsupported-group`](#host-error-codes) | Unsupported group route code. |
| [`proto:/ensemble/actor`](#protoensembleactor) | Actor transport protocol identifier. |
| [`proto:/ensemble/host`](#protoensemblehost) | Host delivery-error namespace. |
| [`call-with-host`](#call-with-host) | Bind Host and actor facade around a procedure call. |
| [`current-host`](host/interface.md#current-host) | Ambient Host parameter. |
| [`new-host`](#new-host) | Construct a Host from its DID and capability context. |
| [`normalize-host-config`](host/config.md#normalize-host-config) | Resolve and size a Host configuration. |
| [`normalize-publisher-config`](host/publisher/interface.md#normalize-publisher-config) | Validate publisher settings against book limits. |
| [`proto:/ensemble/publisher/control`](host/publisher/interface.md#protoensemblepublishercontrol) | Publication configuration protocol. |

## Reference

### Constants

#### actor:/ensemble/host/root

```scheme def
(def actor:/ensemble/host/root "/ensemble/host/root")
```

The reserved actor name `/ensemble/host/root`. Host-generated delivery errors use
`Handle(host-did, actor:/ensemble/host/root)` as their source. No backing service
actor or request protocol is promised yet; one can be added behind the same external
identity later. The name conveys no administrative or UCAN authority.

#### host-error-codes

| Constant | Value | Meaning |
| --- | --- | --- |
| `host-error-unknown-actor` | `0` | No live local recipient: text is `dead actor` when a terminated actor is observed, otherwise `unknown actor`. |
| `host-error-remote-unavailable` | `1` | Remote operational failure, including capacity, establishment, preparation or uncertain publication; bounded text distinguishes the outcome. |
| `host-error-unsupported-group` | `2` | Group delivery is not implemented. |
| `actor-error-auth-required` | `-1` | The actor protocol's common authorization code. The local transport can report it before publication. The destination Host can report it after verifying the request and its return grant and before delivering the request to the actor. |

The Host does not retain tombstones. Once an actor's entry has been reaped, its former
name is unknown rather than distinguishable as dead.

#### proto:/ensemble/actor

```scheme def
(def proto:/ensemble/actor "/ensemble/actor/v0")
```

The actor transport protocol identifier `/ensemble/actor/v0`. It is exported for
provisioning transport authority and is distinct from delivery-error protocols.
Host accepts it in both directions: inbound streams belong to reader workers and
outbound streams belong to per-peer sender workers.

#### proto:/ensemble/host

```scheme def
(def proto:/ensemble/host "/ensemble/host/v0")
```

The protocol namespace `/ensemble/host/v0`, used in the `protocol` field of Host
delivery `!Error` values. The reply envelope itself uses the request continuation's
protocol.

### Procedures

#### call-with-host

```scheme def
(def (call-with-host (host  : Host)
                     (thunk : :procedure))
  => :t)
```

Calls `thunk` with `current-host` bound to `host` and `current-actor-host` bound to
the Host's cached actor facade. Dynamic exit restores both parameters. The procedure
does not close the Host or clear an actor's previously cached host.

#### new-host

```scheme def
(def (new-host (host-did : :string)
               (context  : CapabilityContext)
               contact-fallback: (fallback :? :string := #f)
               config: (config : HostConfig := (normalize-host-config (HostConfig)))
               supervisor-config: (supervisor-config : SupervisorConfig
                                    := (using (config config : HostConfig) config.supervisor-config))
               listen: (addresses : (List Address) := [])
               resolver-config: (resolver-config :? ResolverConfig
                                  := (using (config config : HostConfig) config.resolver-config))
               upstreams: (upstreams : (List Handle) := [])
               announced-addresses: (announced-addresses : (List Address) := [])
               aliases: (aliases : (List :string) := [])
               registries: (registries : (List Handle) := [])
               publisher-config: (publisher-config :? PublisherConfig
                                   := (and (pair? announced-addresses)
                                           (using (config config : HostConfig) config.publisher-config))))
  => Host)
```

`host-did` must be an Ed25519 `did:key`; Base58 input is normalized to canonical
Base64URL. `context` is an owning UCAN `CapabilityContext` holding the corresponding private
principal, which Network loads to construct its TLS context. Prefix low-level imports
when using them alongside the public Host interfaces with the same names. Host opens
its internal address book at `config.address-book-path`, defaulting to `":memory:"`.
Set a filesystem path for persistence; cleanup runs at
`config.address-book-cleanup-interval` seconds (default 60).

`config:` defaults to a freshly normalized `HostConfig`. An explicit argument must
carry a resolved budget and useful aggregate capacities, normally obtained from
`normalize-host-config`. Construction revalidates its settings into a fresh snapshot
using those capacities as ceilings, rather than resetting custom ceilings to the
defaults. Nested settings retain identity and must remain immutable while in use. `listen:`
is a list of `Address` values, defaulting to `[]`; all binds must complete before
ownership transfer and successful return. Actual port-zero results remain private.

`supervisor-config:` defaults to `config.supervisor-config`, validated and copied at
construction. It controls restart intensity, shutdown ordering and the aggregate child-shutdown deadline;
the supervisor actor starts only when `host.supervisor` is first called.

`resolver-config:` defaults to `config.resolver-config`. Its address-book limits govern
the internally opened book; disabling discovery uses default AddressBookLimits.
The configured actor alias is registered by the fresh resolver owner on this Host.
`#f` disables startup/discovery and requires empty `upstreams:`. The constructor
and close caller are not registered, and their cached actor Host and ambient parameters
are unchanged. Resolver workers register their service/reply identities. The public
Resolver exposes lookup, static configuration and upstream changes, with no owning
backend, local actor handle or shutdown method.

`announced-addresses:`, `aliases:` and `registries:` default to `[]`. Nonempty announced
addresses enable `config.publisher-config`; otherwise `publisher-config:` defaults
to `#f`. An explicit enabled config permits an initially empty announcement for later
mailbox updates. Disabling the publisher requires all three lists to be empty. Initial
registry Handles must have nonempty static bootstrap addresses in the configured book.
With the default memory book, start without targets, install their static routes via the
Resolver facade, then configure the publisher through its existing control messages.
Publisher startup follows successful listener binds, and readiness means configuration
accepted and actor started, not remote acknowledgement. No owning Publisher accessor is
added to Host; its service alias is reachable through the ordinary actor facade.

The owning Host/sender/API build entries now share the resolver's existing SQLite
build-spec boundary. There is no new source `cond-expand` or non-SQLite resolver shim.
The interface/config/codec components remain separately buildable.

Network receives a private `NetworkLimits` copy. Each of its six aggregate/directional
caps is the minimum of the Host cap and the corresponding supplied Network cap;
pending-connection, election-history and nested per-connection settings are retained.
Neither the supplied config nor its nested limits is mutated. Native resource or
principal lookup failures propagate, without transferring component ownership.
