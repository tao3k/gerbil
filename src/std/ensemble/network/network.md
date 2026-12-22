# Network Orchestration

## Overview

`network.ss` implements the public `Network` interface and manages the
connection registry and election. Applications use the
[`:std/ensemble/network` facade](../network.md).
The implementation owns Unix and mutual-TLS establishment, shared-connection reuse, renewable policy
attachment and delegation of explicit renewal requests to the connection engine.
Renewal does not establish another physical connection or repeat admission callbacks.
The [renewal runtime](renewal.md#current-implementation) describes the authenticated
transactions.

```scheme
(import :std/ensemble/network/network)
```

### Diagnostics

The shared `/ensemble/network` logger emits debug listener open/close, connection
attempt/admission/readiness/close, and stream opening/admission/open/close records.
Lifecycle records identify the local Host and, when known, the peer and direction;
stream records also identify the stream and protocol. Ready/open records include the
expiration. Admission means the open callback returned normally, not that later
publication succeeded. Close records follow notification eligibility.

Failure records include the operation phase where available and an `exception:` string
formatted inside the logging macro. These diagnostics do not add retries, change
notification ownership or acknowledge application delivery. Source-level filtering
avoids evaluating disabled log arguments.

### Constructor

`new-network(host, context, monitor, limits: (NetworkLimits), config: (NetworkConfig))`
returns a `Network`. The three positional arguments are the host DID,
`CapabilityContext` and `NetworkMonitor`, in that order.

Construction canonicalizes the DID, obtains the host's private principal from the
context, creates an owned mutual-TLS context and starts its owner supervisor. A
missing principal fails construction. The capability context, its cached private
key, the monitor and immutable configuration are borrowed; only the TLS context and
network resources are released by shutdown. Construction neither listens nor dials.

### Public Operations

- `listen!(address)` registers a joinable listener-construction job before binding.
  It returns the actual bound address after publication, including an assigned TCP
  port. Accepted sockets transfer to separately reserved setup workers; no TLS,
  credential work or application callback blocks the accept loop. Unix path handling
  uses the existing [cooperative sidecar-lock contract](listener.md), including stale
  socket recovery under that lock, not a new path-removal policy.
- `connect!(peer, addresses, [auth], ttl:, expire:, lease:)` canonicalizes the peer and rejects
  self-connections. New outgoing work retains the first caller's addresses, original
  operation deadline and resolved authorization requirement. The existing connector
  performs only its documented Unix-first address and credential fallback; arbitrary
  callback, authentication or cleanup exceptions never request an orchestration retry.
- Concurrent callers join a peer session. Empty addresses only reuse or join; they
  never discover, dial or reconnect using old metadata. Explicit joined parents can
  contribute to the existing credential queue while it remains open. Each caller
  retains its own required expiration. Internal waiter withdrawal does not cancel
  shared network work. No early public waiter-cancel API is added; public callers
  use existing deadlines and global close. No waiter list or new waiter-limit API
  is added.
- A valid live connection is reused for omitted or covered requirements. An uncovered
  finite requirement waits for authenticated renewal covering it in full, on the same
  `Connection`. That wait runs outside the Network mutex. Default reuse does not
  initiate renewal, and covered callers do not wait for a longer unrelated round.
  No request shortens a lease or returns success with inadequate installed coverage.
  Expired/closed connections are never returned as reusable.
- `connections`, `peers` and `listening` are snapshots of live published objects.
  They, `listen!` and `connect!` raise `Closed` after network closure. `host` and the
  connection/stream metadata retain their normal post-close interface behavior.

### Renewable Policy

`lease:` accepts only `#f` (the default) or `'renewable`. Reject a nonfalse policy
combined with a nonfalse `ttl:` or `expire:` before any work reservation or policy
mutation. Both lifetime arguments retain their contracts; fixed calls can supply
both, with `expire:` taking precedence. False lifetime values still mean omitted,
not infinite authority. An explicit positional `auth` remains a nullable DELEGATE
parent, not transport identity or a separate per-caller provenance requirement.

A new renewable outgoing attempt uses adaptive establishment: its immutable
`min-auth-expire` is zero and the connector receives `adaptive?: #t`. This means no
explicit finite lower bound, not an infinite lease. HELLO version 1 carries the
adaptive mode; validated current finite credentials still determine the negotiated
expiration. A new default/fixed attempt retains the existing strict finite target.
A renewable joiner does not rewrite a pending driver's target, mode or deadline.

`NetworkSession` holds sticky `renewable?`, at most one nullable `seed`, and a
nullable concrete `policy-owner`. Policy attachment is accepted under the Network
mutex. Before a parent exists, `renewal-check-capacity!` verifies that configured
control limits can protect four frames and `control-payload + 13 + 3 * 38` bytes.
This is validation, not reservation of an imaginary parent. Before activation,
the winner enables protection and transfers the session's current policy/seed,
then becomes its attachment owner under the same Network lock. This cutover happens
even for a session that has no renewable interest yet. It does not publish ready.

Subsequent pending or ready renewable callers invoke `connection-enable-renewable!`
on that owner without already holding its parent mutex. The helper acquires it,
admits the actual protected capacity, and attaches sticky interest/seed. Only after
success does Network update its session copy, in the same serialized acceptance
transition. A nonfalse seed replaces the previous one; omitted auth leaves it alone.
Accepted interest survives waiter timeout or detachment, even if that caller never
receives the connection. Default/fixed calls cannot disable it. The connection engine
owns automatic scheduling and fresh context lookup; enabling live policy returns
reuse without a gratuitous immediate round, unless its normal timer is already due.

Cleanup clears a failed candidate's attachment owner under the Network mutex before
retiring its reservation. The session copy remains available for an allowed precommit
fallback. Committed failure instead seals the session; its policy and callers cannot
move into another election. There is no persistent policy entry after failed
establishment, nor any transfer across closure to a newly dialed connection.

An already-ready uncovered call derives its renewal deadline from its original call
start plus `NetworkConfig.renewal-timeout`, including time spent acquiring Network
and parent locks. A caller joining establishment retains the earlier of its own
handshake budget and the session's original deadline. After publication, any needed
renewal is capped by that deadline and a renewal-timeout budget for the remaining
phase. It never restarts the whole `connect!` budget. Expiration and liveness use
the synchronized installed `ConnectionParent.expire`, not the historical handshake
expiration. The candidate is used only for pre-attachment metadata.

### Publication And Cleanup

`NetworkSetup` explicitly implements both `ConnectorMonitor` and its base
`HandshakeMonitor`. Implementing the derived interface alone does not install the
base interface's dispatch bindings.
Incoming identity registration happens only after TLS certificate verification or
the Unix signed proof. UCAN validation and advisory admission precede election. The
existing smaller-DID preference, larger-DID post-ACCEPT claim and committed cohort
tombstones remain authoritative. Identity registration broadcasts the public CV
immediately: proving one peer can prune another peer's retained commitment, and its
waiters must wake before subsequent credential processing or callbacks stall.
Retirement also wakes election waiters; waiting for an old committed cohort never
introduces a synthetic retry error or resets a deadline.

The elected candidate constructs a dormant `NetworkConnection`. Its metadata is
available to `on-open-connection`, but it has no framed admission before activation.
This notification is not a ready-to-open-stream event. An application worker uses
public `connect!` reuse/join to await readiness; it must not block the callback.
The callback runs outside both owner locks. Only a normal return records close
notification eligibility before subsequent fallible work, even if the callback
itself closed the connection. A later synchronous failure or cooperative cancellation
cannot erase the obligation to pair the returned callback. Any
callback exception is terminal for that session and retains its identity, including
raised `#f`; waiters receive it after the affected object's cleanup finishes.

Any failed committed candidate also seals its still-pending session before reservation
retirement can expose a new election. Commitment is recognized from the handshake's
flag or the owner's committed opening reservation, including commitment recorded
before socket output.
Only the sealing worker completes that session's terminal error after cleanup;
earlier/nonselected failures cannot replace it or release waiters early. A duplicate
loser's failure does not seal an already published winner. New incoming elections
get a fresh session rather than inheriting waiters from an aborting/failed session,
even during the gap between cutoff retirement and final worker bookkeeping.

After successful CONFIRM, `complete!` relinquishes setup's attached socket ownership,
performs the policy-owner cutover, calls `connection-activate!`, rechecks
network/parent liveness, and publishes one
concrete connection to the session. The job already owns the concrete parent during
handoff, so shutdown cannot miss an activation in progress. Activation failure is
cleaned up by the same job and never publishes a placeholder or dormant object.
The original handshake deadline and authoritative expiration are checked at both
serialized boundaries: immediately before detaching setup ownership, and after the
final owner/parent lock acquisitions immediately before publishing `ready`. Successful
retirement and publication hold all three locks in public, election, parent order;
the already-locked retirement helper does not acquire the election mutex again.
Failed publication retains its pending reservation until connection shutdown and
the eligible close notification finish. Its session is sealed under the public
mutex before another candidate can identify into it. CONFIRM does not
extend the budget. A caller can receive an already published result later; this is
not permission to publish a new result after its operation deadline.

A successful setup job remains the lifetime reaper. It waits for the parent to
terminate, then calls `connection-shutdown!` to finish stream admissions, transport
workers and eligible stream-close notifications before `on-close-connection`.
Normal parent-close failure is recognized only by identity with the stored parent
failure; unrelated errors are not suppressed as ordinary closure. Connection close
callback exceptions are logged, count as completed notifications, and do not prevent
other cleanup. Neither stream callbacks nor framed IO are implemented again here.
The cleanup finalizers require `connection-shutdown!` to finish all owned joins
and eligible callbacks before returning or rethrowing a cleanup failure. Constructor
failures and failures after normal callback return retain these cleanup obligations.
Network cleanup must not replay a completed shutdown operation. This is not a
requirement to recover from an externally injected thread exception at a join.

The network supervisor continuously joins completed job handles rather than keeping
an unbounded worker history. `Network.close` marks admission closed and wakes callers;
the supervisor closes pending sockets, listeners and concrete parents before waiting
for shutdown completion. Late listener/connection constructors remain tracked and
clean themselves up when they observe closure. TLS is released only after every job
has finished, including notifications and listener cleanup. Concurrent/repeated close
application callers join the same supervisor and observe its result. Before any
lock, state mutation or join, `Network.close` rejects a marked network worker with
contextual `ContractViolation`, even for another or already closing/closed network.

The internal `spawn-network-thread(name, thunk)` uses `spawn/name` and marks the
actual worker at entry with a non-inherited thread local. Actor-thread slots avoid
the global plain-thread local-table mutex. An outer `with-catch` unwinds the worker
body before debug logging through `/ensemble/network` and returning an internal
`NetworkThreadError`. `network-thread-join!` delegates timeout handling to
`thread-join!/error` and reraises the exact original exception, including `#f`.
Normal results are unchanged; expected worker failures no longer reach the actor's
unhandled-error trace wrapper. Its root abortive safety remains in place. Named
handles, publication gates and cleanup/join ownership are unchanged. The wrapper
and helpers are not public facade exports; see [thread.md](thread.md).
This covers supervisor and setup jobs, listener accept, temporary handshake output,
connection service/reader/writer, incoming and outgoing openings, renewal, and all
their finalizers. Connector and handshake drivers run inside marked setup jobs;
outgoing stream-opening workers mark themselves even when started by an application.
No callback callsite guards or per-network worker registry are added.

Callbacks and IO run outside network, election and parent locks. The public mutex
precedes the election or parent mutex. CV cancellation cleanup releases only a mutex
actually owned by that caller. Close/abort and pending cancellation publish state
under the associated mutex and notify its CVs while holding that mutex; waiters
recheck state and existing deadlines. Production shutdown cancels socket IO by
closing its owner structurally before joins; it does not invoke exception-raising
`thread-interrupt!`. Credential/admission workers finish the current context,
encoder or callback call without unsafe preemption, then observe cancellation.
Quotas, staged controls and ownership remain held until work, cleanup and eligible
notifications finish, not merely until a cancelled waiter returns.
`Network.close` rejects inline callback shutdown: dispatch it to an application
thread, which does not inherit the marker, and let the callback return rather than
waiting for that thread. `Connection.close` and `Stream.close` are
callback-safe and do not wait for their invoking callback.

Shutdown relies on cooperative cancellation. An external call that stalls
can delay shutdown indefinitely. Avoid forcibly interrupting or terminating
network workers.

### Internal Owner Registry

### Ownership

`make-network-owner(host, limits)` normalizes the local DID and borrows immutable
`NetworkLimits`. All registry and record mutations occur under one owner mutex.
Records and their fields are implementation-private despite their inter-module
exports: callers must not modify them, mix owners, or use a reservation with a
different work item. Supplied deadlines and expiration values are integer Unix
seconds. No transition resets a budget or computes fresh headroom.

`NetworkOutgoing` represents one logical connector invocation across all address
and credential retries. `NetworkReservation` represents one physical setup or
handshake. Only physical reservations consume `pending-connections`; an incoming
transport consumes capacity even before its identity can be registered.

The owner also holds separate aggregate connection and shared stream pools. A
logical outgoing attempt takes one outbound connection charge, retained across
retries; each incoming reservation takes an inbound charge. Publication transfers
the winner's charge to `NetworkSetup` lifetime, while retiring only its physical
pending slot. `network-setup-cleanup!` releases lifetime capacity after connection
and stream cleanup and the eligible close callback. A losing outgoing driver's
finish cannot release its charge while any physical reservation still owns cleanup.
See [capacity.md](capacity.md) for innermost-lock ordering and counter contracts.

Incoming admission explicitly claims listener socket ownership after reserving
capacity and before job construction/spawn. If setup fails before the worker takes
over, Network detaches the reservation's socket pointer under its locks so shutdown
cannot also close it. It then closes the socket outside the public mutex and retires
the reservation after cleanup. The listener's claim marker prevents a second close
when the original failure, including `#f`, propagates out of `accept!`.

### Transitions

| Procedure | Contract |
| --- | --- |
| `network-outgoing!(owner, peer, deadline, min-auth-expire)` | Return existing logical work unchanged, or reserve aggregate outbound capacity and create it. Exhaustion raises [`ResourceLimitExceeded`](error.md) without retaining new work. Return `#f` if an opening/committed election already exists without outgoing work; the eventual caller joins that election instead of dialing. |
| `network-reserve!(owner, work-or-false, deadline)` | Reserve physical capacity, returning a reservation or `#f` at capacity. Outgoing reservations inherit the work's charge, original deadline and expected DID; false work additionally reserves aggregate inbound capacity for unidentified incoming setup. |
| `network-identify!(owner, reservation, peer)` | Register identity after TLS or Unix proof, rejecting self/mismatched identity. This is not credential verification. |
| `network-attach!(owner, reservation, socket)` | Atomically attach raw/upgraded transport or reject shutdown/retirement. Rejected sockets close outside the mutex and the call raises `Closed`. |
| `network-ready!(owner, reservation, expire)` | Mark an identified, authorized/admitted candidate ready, retaining its verified lease expiration. No election wait or exclusive claim occurs here. |
| `network-claim-opening!(owner, reservation, now)` | Return `opening`, `wait`, or `duplicate`. Check owner/candidate liveness, deadline, and authorization expiration. |
| `network-commit!(owner, reservation, now)` | Check exclusive ownership and liveness, then irreversibly mark election commitment before ACCEPT can be sent. |
| `network-retire!(owner, reservation)` | Release physical capacity exactly once, only after associated work/resource cleanup has actually finished. Does not finish logical outgoing work. |
| `network-finish-outgoing!(owner, work)` | Retire logical work after the complete connector driver terminates, including its cleanup. Idempotent. |
| `network-shutdown!(owner)` | Mark closed and close every captured transport outside the mutex. Preserve reservations for worker retirement. Continue closing after errors, then propagate the first error. |

Setup owns cleanup until candidate handoff. The connector monitor's `attach!`
adapter calls `network-attach!` immediately after connect and again after TLS.
Shutdown may capture the old raw view while upgrade finishes. SSL closure now
releases native SSL ownership even if that raw view already closed the shared
device. No network code accesses a native pointer or duplicates socket I/O.

`network-shutdown!` is a state-and-socket-close transition, **not** blocking `Network.close`.
It does not join workers, wait for another shutdown caller, close listeners, or
retire pending capacity prematurely. The public owner orchestration must wait
for all work and eligible notifications after closing transports.

### Election

The smaller canonical DID coordinates. It prefers a started, still-viable logical
outgoing work item over an incoming fallback. A failed physical reservation does
not release that preference while the connector can still retry. Work that never
acquired its first reservation, exhausted/finished work, or work whose original
deadline/finite required expiration has elapsed does not cause preference waits.
Adaptive work's zero target has no separate expiration cutoff; its original
operation deadline still limits preference.

`wait` retains a viable fallback; it is a nonblocking decision, not a sleeping
worker or a notification service. The public orchestrator revisits the decision
on relevant progress/deadline events without holding the owner mutex. A fallback's
CV wake budget includes its own deadline/lease and the preferred outgoing work's
original deadline and, for fixed work, minimum authorization expiration. Adaptive
zero is excluded from the timed wake calculation, so it cannot cause a busy loop.
Preferred work can remain
blocked in credential processing after losing viability, with no notification;
the timed wake rechecks election without treating that earlier preference expiry
as the fallback's operation timeout. With no
actual competing work, a ready incoming candidate opens immediately.

At the larger DID, readiness does not claim an opening slot. The driver calls
`network-claim-opening!` only **after receiving the smaller peer's committing
ACCEPT**. That claim records the observed commitment immediately. Thus preparing
one candidate cannot block the opposite candidate from reaching readiness.

An opening claim is exclusive. The smaller side calls `network-commit!` immediately
before committing ACCEPT to output. After commitment, retiring the selected
transport leaves a committed marker: retained fallbacks cannot replace it.
The peer entry disappears only after all reservations and logical work in that
cohort retire; independent later establishment can then begin normally.

Each physical reservation has a monotonically increasing generation. First commit
captures the current generation as an immutable cutoff, including then-unidentified
incoming reservations. Retiring the selected transport cannot erase commitment
while one of those reservations could still prove the same peer. Identification
and retirement sweep retained records: proof of a different peer releases that
reservation's hold immediately. Repeating commit never advances the cutoff.

Reservations newer than the cutoff cannot extend the old cohort. A newer candidate
for the same peer returns `wait`, not `duplicate`, while the old cohort remains;
it can claim opening after the old cohort resolves/retires, even if newer unknown
sockets keep arriving. The entry is retained without the old commit marker if a
newer identified candidate still needs it.

Cutoffs alone do not bound history: one stalled unknown could otherwise pin
arbitrarily many different completed peers. Retained commit records, including
active committed entries, therefore have a separate configurable
`NetworkLimits.election-history` cap (default 256, nonnegative fixnum). Zero disables
new history reservations. Exhausting it raises `ResourceLimitExceeded` before recording another
commit (and before claiming the larger endpoint's opening). Existing protection
is never evicted. Physical reservations retain their original independent capacity
accounting under `pending-connections` (default 32). Neither limit is derived from
the other, and no global unknown-socket barrier is introduced.
Normal worker deadlines/cleanup remain responsible for retiring stalled transports.

These helpers do not classify authentication, programming, or callback failures
as retryable. The orchestrator aborts affected work on terminal errors rather than
feeding those failures into ordinary fallback selection. An ordinary precommit
candidate failure can release its opening claim after cleanup.

### Connection Integration

The connection module supplies `NetworkConnection` with `this`, `parent`, `ready?`
and `candidate` fields, plus these internal helpers:

| Helper | Network's expectation |
| --- | --- |
| `make-network-connection(network, monitor, candidate, config, limits, capacity = #f)` | Prepare a dormant concrete parent and capture metadata; do not consume/close the candidate socket before CONFIRM. Network supplies its private shared stream capacity. Pre-activation close marks the parent closed; stream opening is not allowed. |
| `connection-activate!(impl)` | Consume the confirmed socket, install the initial finite lease and connection IO defaults, protect renewal capacity for adaptive candidates even without local automatic interest, and start real framed admission. Preserve pre-activation policy/seed. |
| `connection-shutdown!(impl)` | Close before joining all parent/admission/notification workers, finish eligible stream-close callbacks, and suppress only the exact stored parent-close failure. |
| `connection-expiration(impl) -> integer` | Return synchronized installed parent expiration, or candidate expiration before attachment. Called without the parent mutex. |
| `connection-enable-renewable!(impl, [seed = #f]) -> void` | Acquire parent mutex internally; atomically validate/enable protection, sticky local automatic interest, and nonfalse seed replacement. No IO, crypto, callbacks or joins; safe under Network's public-to-parent lock order. |
| `connection-protect-renewal!(impl) -> void` | Acquire parent mutex internally and admit only the protected allowance. Network uses it for uncovered explicit requests outside its own mutex. |
| `connection-request-renewal!(impl, required, deadline, [auth = #f]) -> void` | Block/coalesce after Network unlocks. Required expiration and absolute Unix deadline are integers. Return only with installed coverage or raise, preserving the same Connection and not repeating callbacks. Shared work may outlive a caller's wait. |

The pure `renewal.ss` module supplies `renewal-check-capacity!(ConnectionLimits) ->
void` for pending policy validation. These are implementation dependencies, not
additional public facade exports. The connection constructor, activation and
shutdown signatures remain unchanged. Network reads parent expiration directly
only when it already holds that parent's mutex; it never recursively calls the
synchronized getter in that scope.

`connection-parent-join!` and `ConnectionParent.mx/closed?/error` provide the lifetime
wait and exact terminal-result observation. Network never imports stream internals;
connection imports the shared interface/handshake modules, not this owner module.
The facade exposes no owner, handshake, transport or scheduler implementation types.

The separate history limit does not change reservation timing: the smaller endpoint
records history at `network-commit!`, and the larger endpoint at its opening claim
after observing ACCEPT. The transition layer itself has no application callback.
At the smaller endpoint, history-capacity failure after a normally returning open
callback cleans up and delivers its eligible close callback, rather than changing
the commit timing.

## Exports

| Binding | Purpose |
| --- | --- |
| [`NetworkOutgoing`](#networkoutgoing) | Track an outgoing attempt. |
| [`NetworkOwner`](#networkowner) | Keep the peer registry and election state. |
| [`NetworkReservation`](#networkreservation) | Hold a pending registration. |
| [`make-network-owner`](#make-network-owner) | Create a registry for a host. |
| [`network-attach!`](#network-attach) | Attach a connection to its owner. |
| [`network-claim-opening!`](#network-claim-opening) | Claim the opening transition. |
| [`network-commit!`](#network-commit) | Publish the elected connection. |
| [`network-identify!`](#network-identify) | Associate the pending connection with a peer. |
| [`network-outgoing!`](#network-outgoing), [`network-finish-outgoing!`](#network-outgoing) | Track the lifetime of an outgoing attempt. |
| [`network-ready!`](#network-ready) | Record readiness before publication. |
| [`network-reserve!`](#network-reserve) | Reserve a registry entry. |
| [`network-retire!`](#network-retire) | Retire a registry entry. |
| [`network-shutdown!`](#network-shutdown) | Start owner shutdown. |
| [`new-network`](#new-network) | Create the public network interface. |

## Reference

### Types and templates

#### NetworkOutgoing

```scheme def
(defclass NetworkOutgoing
  ((peer            : :string)
   (deadline        : :integer)
   (min-auth-expire : :integer)
   (started?        : :boolean := #f)
   (charged?        : :boolean := #t)
   (finished?       : :boolean := #f))
  final: #t)
```

Track an outgoing attempt.

#### NetworkOwner

```scheme def
(defclass NetworkOwner
  ((host       : :string)
   (limits     : NetworkLimits)
   (connections : NetworkCapacity)
   (streams     : NetworkCapacity)
   (peers      : PeerTable := (:> PeerTable (make-hash-table-string)))
   (pending    : (List NetworkReservation) := [])
   (generation : :integer := 0)
   (commits    : :fixnum := 0)
   (closed?    : :boolean := #f)
   (mutex      : :mutex := (make-mutex 'network-owner)))
  final: #t)
```

Keep the peer registry and election state.

#### NetworkReservation

```scheme def
(defclass NetworkReservation
  ((peer        :? :string := #f)
   (generation  :  :integer)
   (work        :? NetworkOutgoing := #f)
   (deadline    :  :integer)
   (expire      :  :integer := 0)
   (socket      :? StreamSocket := #f)
   (identified? :  :boolean := #f)
   (ready?      :  :boolean := #f)
   (charged?    :  :boolean := #f)
   (retired?    :  :boolean := #f))
  final: #t)
```

Hold a pending registration.

### Implemented interfaces

The network implements [`Network`](interface.md#network) and `ListenerMonitor`.
It accepts inbound sockets and receives listener shutdown notifications.

### Procedures

#### make-network-owner

```scheme def
(def (make-network-owner (host : :string)
                         (limits : NetworkLimits))
  => NetworkOwner)
```

Create a registry for a host.

#### network-attach!

```scheme def
(def (network-attach! (self : NetworkOwner)
                      (candidate : NetworkReservation)
                      (socket : StreamSocket))
  => :void)
```

Attach a connection to its owner.

#### network-claim-opening!

```scheme def
(def (network-claim-opening! (self      : NetworkOwner)
                             (candidate : NetworkReservation)
                             (now       : :integer))
  => :symbol)
```

Claim the opening transition.

#### network-commit!

```scheme def
(def (network-commit! (self : NetworkOwner)
                      (candidate : NetworkReservation)
                      (now : :integer))
  => :void)
```

Publish the elected connection.

#### network-identify!

```scheme def
(def (network-identify! (self : NetworkOwner)
                        (candidate : NetworkReservation)
                        (peer : :string))
  => :void)
```

Associate the pending connection with a peer.

#### network-outgoing!

```scheme def
(def (network-outgoing! (self            : NetworkOwner)
                        (peer            : :string)
                        (deadline        : :integer)
                        (min-auth-expire : :integer))
  => (Maybe NetworkOutgoing))
(def (network-finish-outgoing! (self : NetworkOwner)
                               (work : NetworkOutgoing))
  => :void)
```

Track the lifetime of an outgoing attempt.

#### network-ready!

```scheme def
(def (network-ready! (self : NetworkOwner)
                     (candidate : NetworkReservation)
                     (expire : :integer))
  => :void)
```

Record readiness before publication.

#### network-reserve!

```scheme def
(def (network-reserve! (self     :  NetworkOwner)
                       (work     :? NetworkOutgoing)
                       (deadline :  :integer))
  => (Maybe NetworkReservation))
```

Reserve a registry entry.

#### network-retire!

```scheme def
(def (network-retire! (self      : NetworkOwner)
                      (candidate : NetworkReservation))
  => :void)
```

Retire a registry entry.

#### network-shutdown!

```scheme def
(def (network-shutdown! (self : NetworkOwner))
  => :void)
```

Start owner shutdown.

#### new-network

```scheme def
(def (new-network (host           : :string)
                  (context        : CapabilityContext)
                  (monitor        : NetworkMonitor)
                  limits: (limits : NetworkLimits := (NetworkLimits))
                  config: (config : NetworkConfig := (NetworkConfig)))
  => Network)
```

Create the public network interface.
