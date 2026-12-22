# Ensemble Host Design Notes

## Nested Supervision (2026-10-28)

Approved SupervisorParams(name, initialize, config, restart, dependencies,
startup-timeout, shutdown-timeout), Supervisor.start-supervisor! returning a borrowed
Supervisor, and Supervisor.supervisor(name) retrieving the current live incarnation.
ChildStatus.kind distinguishes actor and supervisor. The initializer runs in an owned
actor, receives its facade, and establishes readiness by returning successfully after
setting up children. The supervisor owns its main loop and registration.

Stop/restart/remove apply to either kind; restart! retains its LocalActor return. Every
restart creates a fresh subtree and facade, reruns initialization, and closes old facades
after their owner exits. All descendants and the initializer must join before replacement
or resource release. Timeout retains ownership; cancellation remains cooperative. Parent
absolute shutdown deadlines propagate recursively and cannot be extended at lower levels.

Dependencies are sibling-scoped while service aliases remain Host-wide. Restart budgets
belong to each supervisor; leaf budget exhaustion does not implicitly escalate. An owner
failure must drain its subtree before its parent can replace it. Non-inherited actor-local
ownership markers reject synchronous self/ancestor joins. Server/service composition
remains the next separate increment.

## Actor Dependency Policies (2026-10-28)

Historical policy, superseded on 2026-11-04: dependencies are now string names;
all dependents stop on loss and participate in prerequisite restarts. There is
no per-edge `on-loss` policy. See [the current contract](../../../../std/ensemble/host/supervisor/interface.md).

Approved ActorDependency(name, on-loss), ActorParams.dependencies, and ChildStatus.waiting-for
with a waiting state. Dependencies reference already-configured children in the same
supervisor; immutable edges and refusal to remove referenced specifications preserve a DAG.
Waiting reserves the child name without spawning, sharing startup-timeout with readiness.
Runtime loss independently ignores, stops, or cooperatively restarts a dependent; automatic
recovery uses the existing restart budget and never overlaps a still-running incarnation.
SupervisorConfig.shutdown-order defaults to parallel, with dependency ordering available.
Ordered shutdown preserves prerequisites until dependents join, including through stopped
intermediaries; timeouts retain ownership and require explicit retry for further waves.
Nested supervision and Server composition remain later increments.

## Actor Supervision And Reserved Readiness (2026-10-27)

Vyzo accepted a borrowed Host.supervisor facade with start!, stop!, restart!, remove!,
lookup and children. Startup specifications are ActorParams, not ChildSpec. Run receives
a fresh standard Completion inside its supervised actor thread and posts it when ready
to enter the main loop. There is no ambient supervised-ready! procedure and the child
does not register itself. The supervisor publishes the exact child after readiness.

Reserve the configured service name under the shared Host registry mutex before spawning.
Ordinary register-actor! must check these holds too. Initializing entries are tracked but
hidden; registration checks readiness, deadline, exact incarnation and Host state atomically.
Holds persist across stops and restarts and are released by removal after join. Initial
startup failure releases its hold only after joined exit, retaining a failed inspection
entry; an explicit retry then reacquires the name and may conflict with a newer owner.

The first implementation uses one-for-one restart with temporary/transient/permanent
policies and a shared intensity bound. Existing Host shadows observe child termination;
a separate cancellable Completion waiter handles readiness only. Normal actor-control
shutdown acknowledgement precedes cleanup, so joins decide when replacement is allowed.
Timeout retains the living child and hold and cancels a failed restart/removal's follow-through.

Host close quiesces supervision before closing shared dependencies. A timeout leaves the
Host open but disables new supervised starts, allowing inspection, cooperative cleanup and
a later close retry. No forced termination or core changes. Dependency policies, nested
supervision and Server/service composition remain subsequent work.

## Peer Keepalive (2026-10-25)

NetworkControl.ensure-connection! returns a standard Closer for an independent peer
interest. Pending requests and active handles live in the existing bounded peer record.
Reuse the sender's retry/cooldown, discovery and scheduler; connection-only work opens
no actor stream. Complete pending requests only after Network.connect! readiness and
renewable-policy attachment, not from the earlier open callback. Initial failure removes
pending requests; active handles drive later reconnect cycles.

Store confirmed keepalive connectivity separately from actor-output ownership. Keepalive
pins the peer connection, while idle actor streams retire independently. Successful
connection-only setup resets its cycle's attempt count but retains backoff history;
publication or five minutes of continuous confirmed connectivity resets the history.
Last release wakes retry waits and restores idle policy without a new grace period.
Host shutdown invalidates all interests and uses existing Network close/worker joins.

## Shared Host Worker Marker (2026-10-24)

Replace the individual reader/sender/scheduler/lifecycle/handler/resolver/publisher
keys with one private host-thread-key. Each worker sets its role on entry. Host.close
has one guard checking this key and the independent Network worker key; resolver
quiescence compares the role to `resolver`. The shared key lives in host/thread so
components and source-instrumented test Hosts use the same identity. It remains a
non-inherited thread local, preserving application child-thread behavior.

## Incoming Application Handlers (2026-10-24)

The incoming handler increment adds exact-protocol registration to NetworkControl,
with optional absolute Unix expiration. Reject live duplicates; replacement requires
explicit removal. Expiration/removal stop new admissions while accepted streams remain
application-owned. Expiration is a registration deadline, not a stream lease. The actor
transport protocol remains reserved, and Network still authenticates streams before Host
dispatch. Definitive admission selects the current registration under the Host mutex;
the earlier advisory policy check reserves nothing.

Reuse spawn-host-thread for stream and notification callbacks, with owning Host dynamic
bindings. Callbacks run outside locks and may overlap. Normal stream-handler return
permits handoff, while exceptions abort that stream. Claim each registration's sole
expiration/removal callback under the Host mutex; run the callback independently so it
cannot block scheduler expiration or reaping. Reuse the existing scheduler for deadlines
and completed-worker joins. Executing/finishing callbacks remain charged with actor readers
against inbound worker capacity even after their streams close. Local administrative
notifications always run, counting toward subsequent inbound admission.

Shutdown stops admission, claims remaining notifications, closes Network, then joins all
callback workers before releasing Host dependencies. Workers must finish cooperatively;
reject synchronous Host close from callback workers before state changes. Callback errors
are isolated and logged. Failure cleanup explicitly casts the public Stream to Closer
before dotted close: calling `.close` directly on a prefixed public Stream in a module
with an unprefixed backend Stream triggers the deferred prefix bug and tries the wrong
interface cast. No core or Network implementation changes are needed. Peer
keepalive remains the next separate increment.

## Interface Implementation Rule (2026-10-24)

Implement inherited methods on their declaring interfaces, before the derived interface,
in one grouped `implement` form. Define each method once. Interface inheritance alone does
not install the separate base prototype needed for casts. This applies to NetworkTimeout
and Closer on Stream, Network on NetworkControl, and analogous ownership/I/O interfaces
throughout ensemble. Keep borrowed facade restrictions: implementing a declared base is
not permission to add owning interfaces that the facade deliberately excludes.

## Outgoing Network Control Increment (2026-10-24)

After the Resolver increment passed 324 cases, the next increment implements cached
Host.network-control, borrowed Network/Connection facades and application-owned outgoing
Streams. Incoming handlers and explicit peer keepalive are separate subsequent increments.
Their unfinished methods are removed from NetworkControl for now; StreamHandler stays draft.

Opening reuses an indexed peer or resolves addresses on a miss, then uses Network's
renewable connection lease and connection-linked stream authorization. The optional auth
argument applies to the stream; the context supplies transport authority. The actor
transport protocol remains reserved. Calls are synchronous, reuse Network limits and
setup deadlines, and add no actor workers or independent retry/replay machinery.

Pending opens and live application streams pin the exact connection through host-activity
counts under the existing Host mutex. Backend close notifications release live interest;
retained wrappers do not. Actor idle retirement remains independent, and releasing the
last interest preserves the existing activity timestamp. A prior scheduler retirement
claim wins over a new open. Network shutdown unblocks admitted setup and I/O.

Public/ prefixes remain internal, with backend calls dotted. The Host module additionally
imports the distinct public Resolver lookup method bindings to keep dotted lookup working
around the deferred core bug. Core and low-level Network source remain unchanged.

## Combined Resolver And Internal Address Book (2026-10-23)

This supersedes the separate AddressBook facade described below. Host exposes one
cached Resolver: `lookup-addresses` returns Address lists, `lookup-hosts` returns DID
lists, and `add-host!` replaces static addresses/aliases without changing dynamic state.
The facade also inspects/adds/removes upstream Handles; addition requires an existing
static bootstrap route. Local operations remain available when discovery is disabled.
No HostRegistration or ResolutionResult crosses this public interface.

The address book moved into `:std/ensemble/host/addrbook`. Public `new-host` accepts
DID and capability context, opening its book internally from HostConfig. The accepted
default path is `":memory:"`; a configured filesystem path retains registrations across
restart. Cleanup defaults to 60 seconds. Book limits follow ResolverConfig or defaults
when discovery is disabled. Failed construction closes its book without taking ownership
of the supplied context. The internal composition constructor remains for ownership
and fault fixtures; it is not exported through the public Host API.

The public/ import workaround and core freeze below remain in force.

## Deferred Core Bug: Dotted Dispatch Loses Import Prefixes (2026-10-23)

Vyzo confirmed this as a core bug and deferred its repair. Core changes are frozen
in this session; another session owns core work. Vyzo selected a local workaround:
inside the private component implementation, import public interfaces with `public/`
and leave backend interfaces and the UCAN extension unprefixed. This preserves
dotted forwarding throughout, including `self.backend.grant!`. Public API names
remain unchanged. The reproducer below describes the conflicting import layout.

Reproducer in this checkout:

```scheme
(import :std/ensemble/host/interface
        (prefix-in :std/ensemble/ucan/interface ucan/)
        (prefix-in :std/ensemble/ucan/ext ucan/))

(def (probe (ctx : ucan/CapabilityContext) (issuer : :string))
  => ucan/Token
  (ctx.grant! ucan/INVOKE issuer issuer "/test" 0 subject: issuer))
```

Expected: invoke the prefixed UCAN extension, whose arguments include issuer.
Observed: expansion selects the public `CapabilityContext-grant!`, whose signature
omits issuer, and reports an unexpected argument. The chained unchecked call
`self.backend.grant!` similarly selects `&CapabilityContext-grant!` instead of
`ucan/&CapabilityContext-grant!`.

In [`%%app-dotted`](../../../../gerbil/core/contract.ss), method identifiers are
reconstructed using `interface-info-name` in the call site's lexical context.
The original name is `CapabilityContext`; the imported prefix is lost. This also
affects ordinary interface methods, not just extensions. With unchecked forwarding,
the wrong interface's dispatch offsets can select unrelated backend operations.
Four of the six component cases failed after merely correcting the import direction
while retaining dotted calls: address queries, resolver upstream inspection,
capability inspection, and post-close queries. In particular, `normalize-did` reached
the backend's `add-output-anchor!` implementation.

Evidence: `/home/vyzo/tmp/ensemble-host/component-imports-20261023/verification.log`.
The test harness exited zero despite `ERROR CHECK` and `ERROR HARNESS`; inspect
those markers and case results rather than treating its exit status as success.
Future regression coverage should include both prefixed extension calls and
ordinary checked/unchecked calls where a same-named public interface is in scope,
including chained slot receivers.

## Implemented: Lookup And Capability Facades (2026-10-23)

Host now caches concrete AddressBook, Resolver and CapabilityContext facades, with
accessors named `address-book`, `resolver` and `capability-context`. Resolver is `#f`
when disabled. The wrappers implement only their public interfaces; full backend
interfaces and cleanup authority remain owned by Host. Accessors retain identity
after close, and operations preserve backend synchronization and closed-state behavior.

CapabilityContext includes the previously agreed `grant!`: it reuses UCAN grant
issuance with the canonical Host DID fixed as issuer, returning the signed token
without saving it or installing trust. Backend query options, deadlines, refresh,
exceptions and resolver actor RPC behavior are forwarded unchanged. Network control,
application streams/handlers and peer keepalive handles remain the next increment.

## Agreed: Public Component Names Without View Suffix (2026-10-23)

Vyzo chose naked component names for the public Host interfaces: `Network`,
`Connection`, `Stream`, `NetworkControl`, `AddressBook`, `Resolver`, and
`CapabilityContext`. The forward network type alias is `@Network`. Name shadowing
is intentional; consumers combining these with owning backend interfaces use
`prefix-in` for the low-level imports. Ownership and method contracts are unchanged.
The component accessors and concrete facades remain the next implementation increment.

## Host-Owned Publisher Revised For Review (2026-10-23)

Vyzo authorized the publisher actor and required registry-address update messages and
shutdown through standard actor control. Following review, publication attempts use
owned subactors and the existing `->>>` helper. The mailbox owner retains scheduling,
membership and snapshot identity checks, and capped jittered retry policy. It no longer
implements RPC correlation or reply deadlines. At most one worker per Handle and at
most `maximum-registries` total workers run, including retired memberships.
Local persistence precedes fanout. Accepted receipts echo the semantic snapshot; stale
receipts supply bounded ordering hints without caching or fabricated future issuance.
Changed snapshots wait beyond prior issuance to avoid same-second conflicts.

`new-host` accepts `announced-addresses:`, `aliases:`, `registries:` and `publisher-config:`.
Nonempty announced addresses enable the default publisher. An explicit PublisherConfig
can start it dormant; explicit #f requires empty publication inputs. Lookup upstreams
and publication targets remain independent; both reuse the supplied AddressBook routes.
Defaults are 600-second refresh, +/-10% jitter, and 3600-second registration TTL, with
validation against book policy and refresh/RPC/timestamp-rounding margin.

The actor registers `/ensemble/publisher/v0`. Its control protocol provides
`!SetAnnouncement`, `!SetRegistries`, `!SetRegistryAddresses`, `!GetRegistryAddresses`
and `!GetPublication`. Registry route messages replace/read shared static bootstrap
addresses while preserving static aliases; learned dynamic precedence and existing
connections remain normal Host routing policy. Removing target membership invalidates
its result; the worker remains owned until joined. Re-addition waits for the old
worker to finish. Already sent packets cannot be recalled.

Startup and content changes publish promptly. Regular refresh and retries have jitter;
coordinated startup fanout remains immediate in this increment and outside the steady
traffic estimate. This supersedes the earlier open retry/content-ordering decisions;
startup spreading can be reviewed separately. Actor `!Shutdown` on `proto:/actor/control`
stops the loop without withdrawal. Host sends it from a fresh lifecycle actor and joins
the owner before borrowed resources close, including constructor cleanup paths. The
owner joins all outstanding subactors before exiting, even after failure. Reply delivery
cannot prevent shutdown; the join, not the acknowledgement, permits resource release.
Storage remains synchronous. Timing starts after blocking operations; permanent storage
failures and unexpected worker failures stop the owner rather than retrying forever.

MCP balance and checkout-local module expansion checks pass. Builds and runtime tests
are deferred: vyzo required a review stop and prohibited builds while the other session
is building. This entry describes implemented source, not runtime verification.

## Publication Timing And Capacity Proposal (2026-10-01)

Vyzo requires configurable publication rate and address-registration TTL, with
message-rate and bandwidth estimates for small, medium and large networks. These
control whole dynamic registration snapshots (addresses plus aliases). They are
separate from actor-envelope expiration, Network leases, and the resolver's finite
static-answer lifetime. Existing AddressBook maximum-lifetime remains an admission
ceiling (3600 seconds by default).

Vyzo accepted the following timing defaults; publisher settings are not yet implemented:

- `publication-interval`: 600 seconds between regular announcement cycles.
- `registration-ttl`: 3600 seconds from a new snapshot's issued-at to expire.
- `publication-jitter`: 0.1, selecting each regular interval independently and uniformly
  from 540 to 660 seconds (9–11 minutes), independently across Hosts. Vyzo requested
  jitter; +/-10% is the selected default. New startup schedules and failure retries must also be spread so
  a coordinated restart does not defeat the steady-state estimate.

Validate positive timing and sufficient TTL margin over the maximum jittered
interval and bounded RPC deadline. TTL must satisfy the configured book's admission
limits; a remote registry may have different policy. Retransmission preserves the
original issuance and expiration. Successful refresh creates a new snapshot;
forwarded/cached records retain their original expiry. Startup and explicit content
changes trigger prompt publication. Precise startup spreading, retry policy and
content-change/same-second ordering remain to be settled.

Ten-minute regular publication exceeds the existing five-minute actor/connection idle
threshold throughout the default jitter range. Otherwise idle connections may retire
before the next publication, requiring a reconnect. Other traffic or live interests can
keep a connection reusable. Connection reuse/interest policy remains to be settled;
the traffic estimate below excludes reconnect cost. One-hour expiry bounds a dynamic
announcement's remaining lifetime after its final successful publication; this is not
a failure detector, and static bootstrap routes do not expire under this setting.
Increasing TTL alone does not reduce traffic: the publication interval controls regular
load. The one-hour default equals the default AddressBook admission ceiling; shorter
configured book limits require a compatible publication TTL.

A checkout-local serializer/framing measurement used real generated Ed25519 keys,
prepared invocation/reply credentials, the existing registration/receipt types, and
the current envelope codec. Signed application frames before compression measured:

| Snapshot | Request bytes | Receipt bytes | Total bytes |
| --- | ---: | ---: | ---: |
| 1 DNS address, no aliases | 1153 | 1142 | 2295 |
| 2 DNS addresses, 4 aliases | 1257 | 1246 | 2503 |
| 16 DNS addresses, 64 aliases | 2883 | 2869 | 5752 |

These fixtures use short example DNS/alias strings and the direct invocation credential
plus continuation delegation chain. They are samples, not message-size bounds. Longer
names, more authorization alternatives and deeper chains increase bytes. The large
sample uses maximum collection counts, not maximum field lengths. No network packets
or compression ratio were measured.

The following successful steady-state model assumes every Host publishes to all three
registries every 600 seconds on average, with one request and one receipt per target and a rounded
3 KiB planning allowance per exchange. For N Hosts, R targets, interval I and exchange
size S: publications/s = N*R/I; messages/s = 2*N*R/I; bytes/s = N*R*S/I. Count each
transmitted request/receipt once, rather than summing both endpoint NIC observations.

| Network | Hosts | Publications/s, all targets | Messages/s, all targets | Traffic, all targets | Publications/s per registry |
| --- | ---: | ---: | ---: | ---: | ---: |
| Small | 1000 | 5 | 10 | 15 KiB/s (0.12288 Mbit/s) | 1.67 |
| Medium | 10000 | 50 | 100 | 150 KiB/s (1.2288 Mbit/s) | 16.67 |
| Large | 100000 | 500 | 1000 | 1.465 MiB/s (12.288 Mbit/s) | 166.67 |

Per Host this is 18 publication exchanges/hour and 1.27 MiB/day under the allowance.
Each registry receives N/I requests/s and emits N/I receipts/s; its request-plus-reply
byte rate is N*S/I. Registry replication is direct Host fanout, with no registry-to-registry
traffic assumed. Rates scale linearly with target count and exchange size, inversely
with interval. One-minute publication multiplies these estimates by ten; five-minute
publication doubles them. Ten minutes reduces the earlier two-minute proposal's regular
traffic by 80%, and halves the five-minute proposal's traffic. Symmetric jitter preserves
the mean interval and expected steady-state rates while spreading publication cycles.

The estimate excludes retries, startup/reconnection handshakes, Network/TLS/TCP framing,
lookups and application traffic. Compression is not credited. It is not a capacity
benchmark: connection count, crypto and registry storage writes need separate sizing.
Artifacts and exact calculation inputs are in
`/home/vyzo/tmp/ensemble-host/publication-sizing-20261001/`.

## Agreed: Explicit Announced Addresses And Supplied Registries (2026-10-01)

The next publication increment uses explicitly supplied announced addresses,
separate from listening addresses. Do not infer advertised reachability from wildcard
bindings, bound interfaces or addresses behind NAT. The Host's semantic aliases remain
part of the whole announcement snapshot.

Publication registries must also be supplied. The existing agreed separation between
publication targets and resolver lookup upstreams remains; they may refer to the same
registry but are not implicitly the same configuration.

Vyzo initially proposed an API to retrieve and update registry addresses, then noted
that resolver bootstrap already supplies them. Source confirms `new-host` accepts
registry Handles through `upstreams:` and the supplied AddressBook must contain static,
nonempty addresses for those hosts. AddressBook already provides inspection and static
registration replacement. Publication should reuse that address storage and ordinary
Host routing; no separate registry address store is needed. Handles on the same host
share its DID-keyed address mapping.

The earlier proposal for an additional address-management API is therefore not an
implementation requirement. Whether publication uses the lookup registry set by default,
and how publication targets are exposed/updated, remain under discussion. Publication
defaults are agreed above; snapshot-update policy remains open. No source implementation or new
verification is implied by this entry.

## Agreed: Host Resolver Startup, Discovery And Quiescence

Host owns the resolver internally, enabled by default with ResolverConfig matching the
supplied AddressBook. Constructor `resolver-config: #f` disables it; `upstreams:` supplies
runtime Handles and defaults to empty. Bootstrap is existing static, nonempty book data,
not a constructor-side mutation or persisted topology. Explicit policy/book mismatch is
an error; the default static-answer lifetime respects a shorter book maximum.

Use ordinary recursive Host routing from resolver response actors. The peer sender can
block on its local resolver RPC because it already has an owned actor context. Static
upstream addresses keep the recursive send on the normal local-address path. Full peer
or queue capacity returns an ordinary error to the resolver. There is no special internal
facade, reserved capacity, separate queue, or blanket refusal of internal messages behind
application work. The initial proposal for such refusal was withdrawn during discussion.
Required bootstrap must be retained while membership is active; missing bootstrap is a
bounded failure, not an invitation to discover the registry recursively.

Reuse connections first, then usable local addresses, then one bounded query per peer
cycle. Discovery consumes the current establishment attempt, not a separate retry budget.
The selected absolute deadline is bounded by the initiating envelope and resolver maximum
query duration. No later arrival rebases it. Failed resolution is terminal for the cycle;
only established transport provenance still permits retries. Host neither duplicates
resolver validation/cache logic nor adds publication or application name resolution.

The launch prompt's shutdown-routing hazard was corrected by source inspection:
Resolver.close addresses a LocalActor, and send-message! directly enqueues it without
ActorHost admission. Early Host admission stop therefore remains valid. The real lifetime
gap is detached handlers. Preserve public owner-only Resolver.close and early protocol
acknowledgement; add a private bounded handler ledger and post-owner quiescence join.
Host retains book/context until resolver handlers and ordinary Host workers are finished.
Synchronous borrowed work can delay close and is never forcibly interrupted.

Bind this Host only around spawning the fresh resolver owner and lifecycle actor. Neither
construction nor close should initialize/register the caller as a hosted application
actor or change its cached Host. Owner/response/lifecycle close guards are non-inherited.

SQLite remains the existing build-spec condition until it becomes unconditional. No
source configuration hook or fallback shim is added. The owning Host/sender/API entries
join the resolver's conditional build group because they now import its implementation.

The incremental build and final 180-case focused run passed, including 21 integration
cases and the review regressions. See the newest implementation record for exact
evidence and the unresolved intermittent native crash observed during verification;
passing reruns do not explain it. Actor-thread debug rendering was subsequently
repaired and verified with focused formatter/log tests.

## Agreed: Host-Owned Resolver Package

The resolver implementation, facade, tests and documentation now live under
`std/ensemble/host/resolver`. The future publisher will be a sibling Host subsystem,
not part of the resolver's lookup or registration receiver. Host will not expose the
full owning Resolver interface; the narrow view remains the application boundary.

This preparatory relocation does not start the resolver from Host or add discovery.
No compatibility module is retained at the old path. Unreleased module-derived type
identities may change; compatibility is not required. Explicit protocol strings,
actor aliases and logger names are unchanged. Historical commands in the implementation
log retain the paths used when those runs occurred.

## Checkpoint 4: Implemented And Verified

Direct remote delivery, bounded recovery, cooldown retention and idle retirement are
committed in `f529f5a8`. The incremental build and 275 focused tests passed. See the
[verification record](implementation-notes.md#checkpoint-4-focused-verification-passed) and newest
[implementation notes](implementation-notes.md). The remaining dated entries record
decisions and historical state, not active launch instructions. Superseded standalone
handoffs have been removed; Git retains their history.

The existing base/sender/host split remains. A single actor-backed Host scheduler owns
cooldown restart, expired queued work, idle claims and completed-worker reaping. Peer
records include workers, queued peers and cooldown-only history under one capacity.
Failed-batch detachment installs a fresh bounded Channel and fixes the deadline before
notifications/cleanup. A replacement worker cannot start until the old handle is joined.
Empty history survives until eligible pressure eviction. Only successful publication
resets retry/cooldown backoff; cooldown expiry resets the cycle attempt count, not its
retained backoff base.

Connection reuse remains an O(1) canonical-peer index, independent of sender capacity.
Activity uses exact Connection identity plus individual stream timestamps. Valid input
pins resources from completed authorization through Host dispatch, not during headers,
decode/unfinished authorization or rejected drains. Successful handling refreshes time;
control/renewal does not. Idle close is explicit and never itself initiates recovery.
The fixed interval is five minutes on the existing absolute Unix clock.

The reviewed Network prerequisite uses typed exceptions with code/cause slots and
`defraise/context`, not new Network interface parameters. Host additionally records
exact cached-resource close observations; healthy-cache generic I/O and unrelated
Timeout/Closed/unknown/false failures are not presumed transient. Network still owns
fallback, election, renewal, transport capacities and authorization expiry.

Shared close and partial-construction cleanup stop/wake scheduling, close IO outside
locks, join workers/shadows and abandon cooldown queues before dependency release.
The new scheduler close-entry marker is non-inherited. There are no raw threads,
per-peer timer threads, application-actor joins or forced thread termination in this
implementation. Focused verification passed; platform/SMP stress and throughput claims
remain outside that evidence.

## Agreed: Indexed Host Connections And In-Place FIFO Construction

Host tracks callback-admitted Connections in a canonical-peer hash table instead
of materializing/scanning Network connection snapshots for reuse. This index is
separate from sender ownership: an inbound connection need not have a sender, and
retiring a sender must not hide a reusable connection. Open callbacks precede ready
publication, so the sender still uses Network.connect! outside the Host mutex to
await readiness/attach lease policy. A close callback removes only the exact indexed
Connection. Stream-close notification similarly looks up its peer's sender directly
and checks exact Stream identity. No new identity normalization is needed.

Draining an owned sender batch uses the standard list builder to preserve FIFO order
in place, without reverse copying or a second traversal. The previously approved
base/sender split, bounded-channel representation and configurable outbound-queue-limit
remain intact. Its default is 256 pending envelopes plus one current; the configuration
decision supersedes earlier fixed-only queue-limit wording. These are implementation
and policy decisions, not a measured throughput claim or Checkpoint 4 recovery work.

## Agreed: Actor-Backed Host Workers (2026-09-20)

Host-owned shadows, readers and future sender workers use a private
`spawn-host-thread` helper backed by `spawn-actor`, with an outer debug-logging
exception wrapper. Runtime actor threads keep their locals in per-thread slots,
avoiding the global locals table used by plain threads. They remain joinable and
are not implicitly registered application actors. Entry markers are still
non-inherited thread locals.

Reader failure recording and owned cleanup remain inside the worker before the
outer logger, preserving shared-close results. Reader construction/cleanup diagnostics
use debug level too. This supersedes earlier Host-specific plain `spawn-thread`
directions, not the general-purpose thread API or Network's existing worker helper.
No recoverable spawn-failure rollback, supervisory policy or runtime change is added.

## Agreed: Canonical DIDs After Admission (2026-09-20)

Before Checkpoint 3, vyzo selected canonical DID identity as an internal invariant,
not an operation repeated at every comparison. `canonical-did?` performs strict,
nonallocating lexical admission for the canonical Base64url Ed25519 representation.
Unsigned external APIs may normalize supported aliases once. Internal context,
issuance, trust-matching and authenticated Network paths require canonical identities
and compare strings directly. Admitted identity strings and token graphs are immutable
by convention; raw decoded/directly constructed tokens are not thereby admitted.

Every token-chain node's issuer and non-wildcard audience must be canonical before
that node's key lookup/signature verification. Noncanonical references return malformed
token verification, including for standalone audiences and ancestors. Expired-first
ordering and cycle rejection remain. Signing rejects noncanonical fields without
rewriting them; parent verification enforces the same rule for borrowed chains.
Protocol/group capabilities are not DIDs; the existing literal audience wildcard
and narrowing/trust semantics remain unchanged.

UCAN persistence validates canonical token identities before storing/caching and on
reopen; stored roots are checked on admission to the cache. Noncanonical signed
snapshots must be reissued, not migrated by changing their text. No signature
projection, compatibility path, schema bump or signature revalidation on DB load.
Explicit unsigned root, key-conversion, AddressBook and public Network/Host input
boundaries retain their supported normalization behavior.

HELLO and Host wire Handle endpoints reject noncanonical DID spellings rather than
normalizing signed claims. Host authorization therefore no longer projects source,
destination or token identities through the context. This supersedes earlier signed
DID-alias acceptance and the malformed-endpoint/context ambiguity: malformed endpoint
text now fails codec admission, while actual context exceptions retain their normal
failure contract. No Checkpoint 3 routing or recovery work is included.

The implementation and 646-case verification are recorded in the running log. The
reduction in repeated work is source/test-based; no throughput benchmark is claimed.

The detached envelope codec and separate credential preparation/authorization
helpers are implemented and verified. See [codec.md](../../../../std/ensemble/host/codec.md), [auth.md](../../../../std/ensemble/host/auth.md)
and the latest [implementation checkpoint](implementation-notes.md). Earlier pending
statements below describe the state when each decision was recorded. Atomic registration
batches, constructor listeners and remote admission preparation (canonical destination,
source normalization and expiration selection) are also implemented. Remote transport
and recovery now integrate these helpers. Resolver integration, publication and services
remain future work. Codec signature verification alone does not authorize delivery.

The message I/O increment is implemented and reviewed. See the current
[Message I/O API](../../../../std/io/msg.md) and
[implementation notes](../../io/msg-implementation-notes.md).

## Agreed: Direct Remote Delivery Scope (2026-09-19)

Direct delivery was implemented through bounded review checkpoints after an abandoned
whole-transport attempt. Its completed scope includes listening, bounded admission/workers,
existing source/auth/codec integration,
inbound authorization/dispatch, delivery errors, bounded recovery/cooldown, idle
retirement, diagnostics and cooperative cleanup. Resolver discovery/publication,
public component views, user streams/keepalive handles, services and supervision stay
out of scope. Do not add dormant implementations of those future APIs.

Retry jitter is uniform in `[base/2, base]`, with the previously agreed exponential
base and cap. Cooldown retains its specified doubling sequence without added jitter.
An already-started Network setup operation may finish under its existing operation
budgets after a queued message expires; recheck/drop before later setup, signing or
publication. Message expiration is not a transport authorization lease or a new
per-call cancellation facility. This clarifies the earlier setup-expiration wording;
it does not promise cancellation exactly at message expiry.

Reuse existing `host-error-remote-unavailable` for remote operational failures in this
increment, with bounded stage-specific text and explicit uncertainty after publication
starts. Keep the existing unknown-actor/group codes and error namespace unchanged.

The source review and separately authorized build/test gates are complete. Required
Network API changes were reviewed as a narrow error-provenance prerequisite, not hidden
by parsing generic IOError text or reaching into private state.

## Agreed: Unreleased Actor Transport Uses v0 (2026-09-19)

Use `/ensemble/actor/v0` for the forthcoming actor transport protocol and
`gerbil/ensemble/actor-envelope/v0` followed by one NUL byte for the envelope
signing domain. Nothing has shipped; there is no compatibility fallback for the
previous v1 signing domain. This supersedes the earlier v1 domain selection.
The codec and independent test fixture now use v0; transport integration remains
pending. The selected integration scope is recorded in the handoff above.

## Agreed: Borrowed Codec Buffers And Detached-Only Signatures (2026-09-19)

The codec borrows preconstructed MessageWriter/MessageReader controllers. It neither
constructs controllers nor repeats their size-limit validation. Encode prepares a
signed pending message without publishing; the caller owns deadline checks, flush
and close. Decode fills the existing bounded reader buffer, verifies original bytes,
then deserializes directly through its cached view.

Expose the pending writer payload buffer/length and the complete unread reader
payload buffer for this purpose. Reserve the 64-byte signature slot through normal
writer admission. Temporarily place the domain tag at the end of that slot, adjacent
to B, to sign/verify a contiguous range without copying the payload. Encode overwrites
the slot with the signature; decode saves the signature first and restores it before
reading, including on verification failure. No extra wire bytes or general seek API.

Range variants of digest-sign!/digest-verify! avoid slicing copies and preserve
caller buffer capacity. Use the buffer cache with a power-of-two 64-byte request for
detached signature temporaries, returning them on every exit. Necessary nonce,
serde/decoded-object and native crypto allocations are not prohibited; redundant
full-frame buffers and payload/transcript copies are.

Remove Auth.signature entirely: the envelope signature exists only in the transport
frame and temporary signature buffer, never in decoded Auth. Auth retains its nonce
and credentials; UCAN token signatures are unchanged. This supersedes all earlier
requirements below to serialize Auth.signature as #f or restore it after decoding,
as well as the initial allocating whole-frame codec API.

## Agreed: Direct Remote Delivery Startup And Address Lookup (2026-09-19)

The next increment targets direct remote actor delivery, without adding resolver
services, general stream-handler registration or public component views.

- Add constructor-supplied listening addresses through `listen:`. Keep the owning
  Network private; listener startup is part of Host construction and its existing
  failure/ownership cleanup contract.
- Reuse an existing Network connection before attempting address lookup and dialing.
  For a new connection, use the peer's current addresses from the supplied AddressBook.
- Do not perform recursive or implicit resolver discovery in this increment. A
  pre-spawned resolver actor and resolution when the AddressBook has no address are
  deferred to a later increment.

Startup, address lookup, source ownership, message lifetime and output-timeout
defaults are recorded below. Credential construction details, retry defaults and
the concrete keepalive-control surface still need discussion before implementation.

## Agreed: Direct Envelope Authorization And Source Rewriting (2026-09-19)

Stream authorization admits the actor transport protocol, not arbitrary application
messages. Each inbound envelope requires an INVOKE proof covering its application
protocol and receiving Host. Its source Host must match the authenticated connection
peer and its destination Host must be the receiver. Third-party forwarding is out
of scope; a future explicit relay service is preferable to allowing arbitrary
forwarded messages through this path.

The sending Host prepares envelope credentials, including reply grants, before
transmitting the envelope. Outbound source normalization follows these rules:

- Replace a LocalActor source with a Handle containing this Host's DID and that
  source actor's canonical UUID, not an alias or necessarily the sending thread's
  actor name.
- For an explicitly supplied Handle source, preserve its actor name exactly,
  including an alias, while replacing its host with this Host's DID. Do not force
  the name back to the sending actor's UUID or resolve an explicit alias to a UUID.
- This deliberately allows one actor to initiate an interaction whose replies go
  to another local actor/handle. The transport sender and chosen reply destination
  need not be the same actor.

Normalize the source before completing credentials so the authorization applies
to the actual outgoing envelope. Reply authority remains scoped to the advertised
continuation protocol, not the original request protocol. These rewrite rules
apply to locally submitted outbound envelopes, never to incoming envelopes as a
substitute for verifying their peer identity and authorization.

## Agreed: Outgoing Authorization Hint Forms (2026-09-19)

Accept three caller-side authorization hint forms for remote envelopes:

- #f: construct INVOKE credentials using the Host's CapabilityContext and matching
  output anchors.
- A DELEGATE token: use it as an explicit parent to derive an INVOKE from this
  Host to the destination Host, scoped to the envelope protocol and expiration.
- An INVOKE token: use an already issued credential, including a reply credential,
  only when its issuer, destination, protocol and lifetime match the outgoing
  operation. Its lifetime must cover the selected envelope expiration.

Reject other forms initially, including arbitrary hint objects and caller-supplied
credential lists. An explicit hint must stand on its own: failure does not silently
fall back to unrelated context credentials. These forms describe outgoing hints,
not permission to trust incoming credentials without verification.

Host generates the outgoing envelope nonce and signature after source normalization;
caller-provided signature fields are not trusted. Before using the UCAN delegation
helper, check that an explicit parent covers the selected expiration: the helper
clamps expiration, whereas Host must reject rather than silently shorten message
lifetime. Exact signing representation and reply-grant preparation remain to be
settled. Implementation remains pending.

## Agreed: Generated Invocation Credential Alternatives (2026-09-19)

Without an explicit outgoing hint, CapabilityContext.provide-invoke! supplies a
direct INVOKE plus alternatives derived from matching output anchors. Carry those
alternatives in Auth.auth so receivers with different trust anchors can verify an
appropriate chain. Accept invocation authorization when at least one candidate
establishes the required authority. Every candidate used to authorize must match
the authenticated sender, receiving Host, application protocol and envelope
expiration coverage, as well as pass normal credential verification.

An explicit DELEGATE or INVOKE hint produces only its selected invocation
credential, without unrelated alternatives. Caller-supplied credential lists remain
unsupported; the alternative set is Host-generated wire data. The envelope
signature covers the entire transmitted credential set.

Credentials and continuation grants count toward the existing frame-size limit.
Reject an oversized completed envelope rather than silently truncating credentials.
This records the wire credential policy; implementation remains pending.

## Agreed: Continuation Reply Grants And Delegation (2026-09-19)

For a request from Host A to Host B with a continuation and Continue.auth set to
#f, A issues a DELEGATE grant from A to B, scoped to Continue.protocol and expiring
at the envelope's selected expiration. Without a continuation, issue no reply grant.
B's send-reply! carries the grant as the reply's authorization hint; B derives and
signs an INVOKE from B to A, and A verifies the resulting chain on receipt. The
original application protocol supplies no implicit reply authority.

An explicit Continue.auth may be an existing DELEGATE token addressed to B that
covers the continuation protocol and selected expiration. Validate it without
modifying it; reject an unsuitable grant rather than silently replacing it.
Incoming credentials and resulting invocation chains still require verification.

Reply authority deliberately is not bound to an actor name, interaction or single
use. The protocol dictates the continuation. The recipient may further delegate
the reply grant as it sees fit, subject to the existing capability narrowing,
audience, signature and expiration rules. Do not introduce actor/interaction binding
or prohibit further delegation as an implicit restriction of this path. Direct
transport still verifies the actual sending peer and rejects third-party envelope
forwarding; delegation of authority is not forwarding of an unchanged envelope.

This records the agreed construction and scope; implementation remains pending.

## Agreed: Detached Envelope Signature And No Transport Deduplication (2026-09-19)

Finalize source normalization, expiration, invocation credentials and continuation
reply grants, and generate a fresh 16-byte random envelope nonce. Set the envelope's
Auth.signature to #f and marshal that completed unsigned envelope once into bytes B.
Sign domain-tag || B with the sending Host's key, using a versioned domain-separation
tag. The exact tag bytes remain to be specified.

B covers every serialized envelope field: source, destination, protocol, expiration,
payload, continuation including its grant, completed authorization credentials and
nonce. Nested token signatures are included unchanged. Only the envelope signature
is absent, represented by Auth.signature = #f.

The actor-transport frame is:

```text
[u32 big-endian payload length][64-byte detached signature][unsigned envelope bytes B]
```

The length counts the signature plus B, excluding the four-byte prefix. The existing
configured message payload limit includes those 64 signature bytes; it is not a
limit on B alone. The complete frame, including its length prefix, goes inside the
persistent compressed stream, with the agreed per-envelope flush.

Verify the signature over the original received B bytes, not a remarshal of the
decoded envelope. Actor serde supports DAGs but does not establish canonical byte
encoding for arbitrary payloads. The receiver also checks the source against the
authenticated connection peer and verifies envelope authorization. After verification
it may populate Auth.signature with the detached signature for local delivery.
The transmitted representation does not contain a second copy of that signature.

There is no Host transport-level deduplication in this increment. Enforce expiration
and nonce length, but a nonce alone does not prevent replay. Protocols requiring
deduplication use their own interaction identifiers. Never automatically replaying
an envelope after uncertain publication remains a sender recovery rule, not an
exactly-once delivery guarantee. No replay cache is implied by signature validation.

This settles the wire layout and signing input, not its implementation.

## Agreed: Wire Credential Shape And First Codec Increment (2026-09-19)

On the wire, Auth.auth is always a nonempty list of INVOKE tokens, including when
an explicit hint selects just one credential. Caller-side hints remain #f or a
single token as specified above; the wire list is not an additional accepted hint.

The signing domain is exactly the ASCII bytes gerbil/ensemble/actor-envelope/v0
followed by one NUL byte. It is implicit, not transmitted in every frame. Sign
that tag followed by B. This fixes the previously unspecified domain-tag bytes.
A future incompatible format requires a new signing domain and a distinguishable
actor-transport protocol version; verification must not guess among formats.

The agreed first implementation boundary is an independently tested envelope
codec/signature increment: bounded encode/decode, detached signatures, credential
representation and structural validation, with tests for tampering, trailing bytes,
malformed fields and size limits. It does not yet implement dialing, recovery or
services. No codec implementation has been made as part of this design discussion.

## Agreed: Inbound Verification And Bad-Frame Handling (2026-09-19)

Read a bounded actor frame using the agreed oversize skip/hard-ceiling rules.
Require a 64-byte detached signature and nonempty serialized envelope bytes B.
Verify domain-tag || B using the authenticated connection peer's public key before
decoding application payloads; do not decode an untrusted source to select the key.
Decode exactly one envelope from B and reject trailing bytes.

Require the transmitted envelope's Auth.signature to be #f, its nonce to be exactly
16 bytes, and its expiration to be explicit and unexpired. Check that its source
Host equals the authenticated connection peer and its destination Host equals this
Host. Verify INVOKE authority for its application protocol before local dispatch.
After verification the detached signature may be restored into Auth.signature.

When the frame boundary remains intact, skip a rejected frame and continue reading.
This includes bad signatures, malformed envelopes, invalid source/destination,
expiration and failed invocation authorization. Log rejection without an automatic
error reply. Rejected frames refresh neither actor-stream nor connection activity;
invalid traffic must not keep otherwise idle resources alive. Closing the stream
for an isolated bad envelope would merely invite its recreation.

Close the actor stream when framing or transport is unusable, including truncated
frames, broken compression and lengths above the portable hard ceiling. Oversized
frames within that ceiling retain bounded skip behavior. Idle retirement must be
able to close a reader waiting for input or draining rejected data; such work is not
an indefinite activity pin. This does not add a special drain deadline.

These are agreed receive-path semantics, not implemented verification or dispatch.

## Agreed: Host-Bound Capability View Grant Issuance (2026-09-19)

The future capability-context view exposes at least grant!, allowing users to issue
signed grants without exposing the owning CapabilityContext or its private keys.
The issuer is bound to this Host's DID, not supplied by the caller. Callers supply
token type, audience, protocol and expiration, with an optional group, using the
underlying grant operation's supported token kinds and validation rules.

Return the signed token without automatically saving it or installing an anchor.
Issuing a grant does not establish trust at another Host. The view does not grant
callers authority to sign as other principals held by the underlying context.
This is an agreed future API, not an implemented component view.

## Agreed: Canonical Registration Of Outbound LocalActor Sources (2026-09-19)

When preparing an outbound envelope whose LocalActor source is the current thread,
automatically register its canonical UUID if absent, with normal Host lifecycle
tracking. ActorState initialization belongs to its owning thread: send! can initialize
that state normally and capture the UUID before enqueueing.

Every non-current LocalActor source must already be registered in this Host. Use
that registration's canonical UUID, never the caller's UUID or a registration alias.
Reject an unregistered non-current source even if its ActorState is initialized.
The caller can instead supply an explicit Handle. LocalActor retains its sole thread
slot; the proposed published-name slot is withdrawn.

Do not add another identity registry, cross-thread ActorState/thread-local inspection,
owner-mediated initialization requests or thread-interrupt! machinery. Local delivery
remains unchanged; source normalization requires no runtime/core change.

Reject the envelope before publication if the source actor is already dead.
Registration and Host shutdown serialize through existing Host ownership and locking.
This does not guarantee that the actor remains alive until a reply arrives.

Explicit Handle sources retain their actor name exactly, with only their host
replaced by this Host's DID as agreed above. They require neither alias lookup nor
registration. This policy applies to locally submitted outbound envelopes only;
inbound source verification is unchanged. The private preparation helper is implemented
and tested, and is called by remote admission preparation. Remote transport integration
remains pending.

### Registration Batches

Make ActorHost.register! and register-actor! variadic: zero or more supplied names
register the current actor's canonical UUID plus all supplied aliases. Always return
the canonical Handle, including when aliases were supplied. Callers construct alias
Handles themselves. The helper continues to return #f when no Host is available.

Validate the entire batch before changing Host registrations, including creating a
new canonical entry. A rejected batch must leave no partial registration. This
supersedes the earlier behavior of establishing canonical tracking before rejecting
an alias. These registration API changes are implemented and tested, including duplicate
names, existing aliases, invalid types, reserved names, collisions and dead-alias reuse.

## Agreed: Envelopes Move At The Send Boundary (2026-09-19)

Calling `send!` transfers ownership of the envelope and mutable Auth/Continue
metadata. The sender must not mutate or resend them afterward, including through
aliases. Normal return, rejection, expiration/drop and exceptions do not restore
ownership; a retry uses fresh mutable wrappers. The same contract applies to
`send-message!` and direct LocalActor delivery, which already passes the actual
object through `thread-send` rather than copying it.

Host may rewrite the outgoing envelope in place, replacing its source and filling
message credentials and continuation grants. Local delivery transfers ownership
onward to the receiver; remote delivery retains Host ownership through queuing,
serialization or rejection. Shared immutable payloads, signed tokens and configuration
remain shareable and immutable. Sender-side aliases must not mutate payload data
concurrently with delivery/serialization. No deep copying or runtime alias checks
are implied by this contract.

A static audit found no production actor helper that mutates or resends an
outstanding envelope. `send-reply!` creates fresh Envelope/Auth wrappers but consumes
its supplied `continue:` descriptor directly; its contract now says so. One test
reused a Continue across two replies and was changed to use distinct wrappers with
a shared immutable grant. Future fanout must similarly use separate mutable metadata
per delivery. Outbound credential/source rewriting is still pending implementation.

Only documentation and the shared-continuation test were changed here. MCP balance
and source-expansion checks passed; `./build.sh test std/actor/...` passed all three
actor test modules. No production implementation was changed or rebuilt.

## Agreed: Finite Remote Message Lifetime (2026-09-19)

Add a configurable Host `message-ttl` for remote envelopes without an explicit
expiration. Preserve a supplied Envelope.expire; otherwise assign admission time
plus message-ttl once when accepting the remote send. Queueing, connection setup
and replacement attempts consume that same lifetime and must not refresh it.
This policy is independent of connection and stream leases and does not add an
expiration to direct local delivery.

Request credentials and continuation reply grants must cover the selected
expiration. An explicit delegation parent that cannot cover it causes failure;
do not silently shorten the interaction.

The agreed default message-ttl is 60 seconds. Actor streams have a separate
10-second output timeout, configurable through HostConfig and applied specifically
to actor streams rather than changing every Network stream's timeout. The output
timeout bounds blocked output independently of the envelope's overall lifetime.
Explicit request/reply deadlines remain unchanged. This records policy only, not
an implemented remote delivery path.

## Agreed: Activity, User Streams And Bounded Recovery (2026-09-19)

Host tracks connections and actor streams to distinguish active use from mere
existence. Default connections are activity-managed; configured connection and
stream lifetimes provide the basis for renewal and idle retirement. Renewal must
be coalesced rather than performed for every message. Network's sticky renewable
interest alone does not implement an idle policy.

An open, live user-owned stream prevents its connection from being classified as
idle, even when it has no traffic. Host must not reclaim that connection merely
because actor streams are inactive. Closed/terminal streams no longer supply that
interest; a retained reference to an already closed stream must not pin forever.
Actual resource charges still remain until Network completes retirement. An explicit
keepalive interest through the future NetworkControlView provides a separate reason
to retain a connection. Its release API remains to be settled. Neither kind of
interest overrides credential validity, peer shutdown or transport failure.

The outbound worker owns its per-peer FIFO and cached actor stream. Preparation
failure before publication rejects only that envelope if framing remains reusable.
Publication failure invalidates the stream; the current envelope must not be replayed
automatically because delivery is uncertain. Untouched envelopes may use a replacement
stream, retaining their original expiration.

Transient establishment/replacement failures may be retried under configurable,
finite attempt limits and capped exponential backoff with jitter. New arrivals must
not extend an already failing recovery indefinitely. Expired envelopes are removed
individually. Exhausted recovery fails the remaining queue with bounded best-effort
continuation errors. This replaces the earlier proposal to fail the whole batch
immediately on the first establishment failure. Retry defaults remain undecided.

Network now exposes [AuthorizationFailure and AdmissionRefused](../../../../std/ensemble/network/error.md),
both IOError subclasses with reason accessors, so Host can make retry/refresh/refusal
decisions without parsing messages. Existing ResourceLimitExceeded, timeout, transport
and closed-state distinctions remain relevant. Public connection rejection retains
the final wire reason through cleanup; callback-raised exceptions remain unchanged.
This preparatory Network increment is implemented and verified. Host activity
tracking, configured recovery and remote actor delivery remain future work.

## Agreed: Outbound Worker Ownership And Deferred Signing (2026-09-19)

Use one outbound worker per peer to own FIFO processing, preparation, serialization,
signing and publication. send! transfers envelope ownership immediately, preserves
explicit expiration or assigns admission time plus TTL, and admits work under a
short Host lock. Admission does not perform credential lookup, signing, dialing,
serialization or wait for queue space.

Drop expired work individually. Cheap validation and source normalization may occur
earlier, but establish or reuse the actor stream before credential issuance,
marshaling and signing. Recheck expiration immediately before that expensive work
and again before publication. Defer signing until about to transmit, avoiding work
for messages dropped during setup or cooldown.

Preparation failure rejects only that envelope when publication has not begun.
Stream-establishment authorization failure instead ends the recovery cycle under
the agreed policy. The worker retains ownership across stream replacement and
never transfers a partially published envelope for retry. During cooldown release
the worker when possible; peer state and queued work remain Host-owned, with a
shared scheduler waking eligible peers.

Queue-full errors for locally submitted outbound envelopes use direct thread-send
to the local reply target, following existing Host error delivery. Resolve the local
target, check continuation and expiration, and deliver outside the admission lock.
No deferred error queue or extra error worker is needed. Error envelopes have no
continuation, preventing error loops. Bounded actor mailboxes would require Gambit
changes and are explicitly out of scope. The 256-envelope outbound FIFO limit does
not bound actor mailboxes or total retained message memory.

## Agreed: Publication Deadlines And Existing Unix-Time Timing (2026-09-19)

Bound publication by the earlier of envelope expiration and the configured actor
output timeout (default 10 seconds). One deadline covers the complete frame write
and compression flush; partial progress never restarts it. Before publication,
expiration drops the envelope without damaging the stream. If the deadline expires
after publication begins, invalidate the actor stream and fail that envelope without
replay; untouched queued envelopes retain their original expirations and may use a
replacement stream.

Use existing Unix-time deadlines for this increment, including publication, idle
retirement, retry delays and cooldown scheduling. Envelope expiration remains an
absolute Unix timestamp. Recheck it at the agreed boundaries and preserve one
absolute publication deadline, capped by expiration and the output timeout, without
resetting it on progress. Wall-clock adjustments can shorten or extend elapsed
waiting and inactivity intervals; this limitation is explicit.

This supersedes the earlier monotonic-clock proposal after assessment. Source
inspection found that std/time/timeout converts relative timeouts to absolute Unix
time and Network stream waits use that machinery. Gambit's scheduler reads wall
time through ##get-current-time!. Gambit also provides monotonic clock primitives,
but monotonic bookkeeping alone would not make blocked IO waits monotonic. Proper
enforcement would require broader timeout changes or periodic bounded rechecks.

Defer monotonic timing to a separate runtime/IO improvement. No clock bindings or
runtime changes are needed for this Host increment. If shared POSIX time facilities
are needed later, extend std/os/time rather than adding Host-private clock FFI.
This is a source-based assessment and design decision, not runtime verification.

## Agreed: Transport Diagnostics And Deferred Logger Service (2026-09-19)

Add debug logging around message drops and connection/actor-stream lifecycle events:
expiration, capacity rejection, preparation failure, recovery exhaustion, uncertain
publication, establishment, loss, replacement, retirement, retry attempts, cooldown
entry/expiry and backoff reset. Instrument corresponding Network lifecycle events
through its existing logger. Debug summaries identify peer, stage, attempt and
failure reason, not full payloads or credentials; routine per-message success need
not produce debug output.

Allow full-envelope logging at verbose level for in-situ debugging. Guard logging
so disabled verbose output does not format messages. Full envelopes may expose
payloads and delegable credentials, making verbose logging an explicit diagnostic
choice rather than a default. Logger levels should be dynamically adjustable using
Gerbil's existing logging controls, not a parallel logging framework.

Record a future Host logger service actor with operations to query logger levels,
set a named logger's level, and restore its inherited/default level. Remote access
requires its own administrative protocol authorization, not merely admission to
actor transport. Local and remote requests use the same service behavior.

The logger service is explicitly deferred to the broader service effort when doing
servers, not a separate implementation increment now. Transport instrumentation and
worker changes above are also design records, not completed implementation.

## Agreed: Five-Minute Actor Idle Retirement (2026-09-19)

Use a five-minute sliding inactivity interval for actor streams and actor-only
connections, separate from authorization lease durations. This supersedes using
configured connection/stream lifetimes directly as idle thresholds.

Successful inbound or outbound actor messages refresh the connection's activity
timestamp and the relevant actor stream's timestamp. Renewal and control traffic
do not refresh actor activity. Retire an actor stream after five minutes without
such activity, provided no pending output or in-progress envelope prevents idle
retirement. Merely waiting for the next envelope header is not active work.

A connection becomes eligible for retirement after five minutes without message
activity when there is no pending actor work, live user stream or explicit keepalive
interest. A live user stream exempts its connection from this idle retirement even
without traffic, but does not pin unrelated idle actor streams. Retain Network's
default one-hour connection lease with renewal for that connection, subject to
configuration and authorization. The hour is a renewable lease duration, not an
idle timeout for a connection pinned by a user stream.

When the last user stream closes, use the last actual message activity rather than
starting a new idle interval. If already idle for five minutes and no other interest
remains, the connection is immediately eligible for retirement. Explicit keepalive
withdrawal semantics remain to be settled.

Use Network's coalesced renewal while resources are wanted; Host explicitly retires
idle resources because sticky renewable interest does not implement idle policy.
Credential expiry, peer closure and transport failure take precedence over activity
or retention interest. These are design decisions only, not implemented tracking.

## Agreed: Explicit Peer Keepalive Interest (2026-09-19)

The future NetworkControlView.ensure-connection! establishes or reuses a connection
and returns an owned, closeable peer-level keepalive handle. Each successful call
owns one independent interest. Closing a handle releases only that interest;
repeated close is harmless. Failed requests leave no retained interest. Host
shutdown invalidates all handles and stops recovery.

While any handle remains active, exempt the peer's connection from idle retirement
and renew its finite Network lease, subject to authorization. Interest survives
connection replacement: after connection loss, keep attempting reconnection using
the agreed bounded recovery cycles and exponential cooldown, even with no queued
messages. Authorization, admission and resource failures still end the current
cycle and enter cooldown; interest does not bypass those checks.

Releasing the last handle stops interest-driven reconnects. Queued actor work may
still justify recovery. An existing connection becomes activity-managed rather
than being forcibly closed; use its existing activity timestamp without a fresh
five-minute grace period. Live user streams retain their separate pinning effect.
Reconnection never replays an envelope whose publication was uncertain.

Successful envelope publication resets recovery backoff as agreed below. For
keepalive recovery, five minutes continuously connected is an additional reset
condition, allowing recovery without message traffic. Brief connection flapping
does not reset backoff. Active keepalive interest prevents peer-state eviction.

These decisions replace connection-bound keepalive with peer-level reconnect
interest. The control view and keepalive implementation remain future work.

## Agreed: Remote Recovery Defaults (2026-09-19)

Use three establishment attempts total by default, including the initial attempt.
One Host attempt includes Network's existing address/credential fallback; individual
addresses and credentials do not each consume a Host attempt. Retry backoff starts
at 250 ms, then 500 ms, with jitter. Cap exponential delay at 2 seconds when a
configured attempt limit permits further retries. The exact jitter distribution
remains to be specified.

Arrivals join the existing per-peer FIFO without resetting its recovery budget.
Expiration remains per-envelope. Finite attempts bound retry count, not elapsed
time: setup must also respect existing operation timeouts and envelope expiration.

Authorization failure and explicit admission refusal terminate recovery rather
than retrying unchanged requests. Credential refresh is separate future work.
Transient transport/setup timeouts may be retried; arbitrary IOError or Closed
exceptions are not automatically retryable. Resource exhaustion fails the queued
batch without automatic retries within that cycle. A closed cached stream or
connection is discarded and may be replaced within the recovery budget. Host
shutdown fails immediately without replacement. Unknown errors fail rather than
being assumed transient.

Publication failure fails the current envelope without replay. Only untouched
queued envelopes enter replacement recovery. Exhaustion atomically detaches and
fails the remaining queue with the already agreed bounded best-effort continuation
errors. New arrivals cannot extend the failing recovery they joined. Later arrivals
may start a fresh recovery only after the per-peer cooldown described below.

### Per-Peer Recovery Cooldown

A failed recovery cycle leaves a per-peer cooldown. This applies both to exhausted
transient retries and to authorization, admission and resource failures that end a
cycle early. Host shutdown remains terminal, not a reason to schedule recovery.

The initial cooldown defaults to 5 seconds and doubles after each further failed
cycle, capped at a configurable maximum defaulting to 60 seconds: 5, 10, 20, 40,
60 seconds, then 60 seconds thereafter. The initial cooldown is configurable too.
The cooldown starts when the cycle fails; new arrivals neither shorten nor extend
it and do not reset its backoff.

During cooldown, new messages may enter the same bounded per-peer FIFO, subject to
normal admission limits and their original expiration. They do not trigger connection
attempts. The failed cycle's detached batch remains failed; it is not requeued.
At cooldown expiry, a fresh recovery cycle starts only if unexpired work remains.
Retain the backoff across an empty queue so intermittent arrivals cannot bypass it.

Reset the cooldown backoff to its initial value after successful envelope
publication, or after five minutes continuously connected for keepalive recovery
as agreed above, not merely connection or stream establishment. Publication success
here is local output completion, not an application delivery acknowledgement.
Publication failures still never cause automatic replay of the current envelope.

### Bounded Peer-State Retention

Bound the peer-state table by the existing Host-derived outbound connection ceiling,
without adding a separate configuration knob. Active workers, queued peers and
cooldown-only records share this bound. A cooldown-only record needs no live
connection, stream, message buffer or dedicated worker; retaining it does not itself
reserve a Network connection or stream charge.

Never evict a record before its cooldown deadline. After that deadline, an empty
record with no active worker becomes eligible for eviction under capacity pressure.
Otherwise retain its backoff, including across an empty queue. If no slot is
reclaimable, reject new-peer admission with resource exhaustion; existing peers
retain their slots. Normal queue and Network capacity limits still apply.

Eviction deliberately loses the peer's failure history. Its next admission starts
fresh, but eviction cannot let it bypass its recorded cooldown deadline. This is
the agreed bounded-retention compromise, not indefinite per-peer failure memory.

These defaults supersede the undecided retry defaults above. This records policy
only; recovery and remote delivery remain unimplemented.

## Agreed: Portable Message Hard Ceiling (2026-09-18)

Configured message limits and valid incoming frames are bounded by 268435452
payload bytes (`2^28 - 4`), on both 32-bit and 64-bit platforms. Bundled Gambit uses
two tag bits on 32-bit objects and signed 30-bit fixnums, with maximum `2^29 - 1`.
The next-power-of-two capacity for payload plus the four-byte prefix must fit too:
its maximum is `2^28`, hence the ceiling. See [Message I/O](../../../../std/io/msg.md) for
the source definitions establishing this representation. No 1 GiB messages.

The wire prefix remains unsigned big-endian u32. Payloads at or below the
configured limit are accepted. Above-configured announcements through the hard
ceiling remain loggable/skippable through bounded reusable storage. Headers above
the hard ceiling instead raise a distinguishable size error and invalidate the
reader; no skipping or resynchronization is supported. This supersedes all earlier
unqualified oversized-header skip language below. Decode generically before
validation/narrowing, then keep controller frame accounting in fixnums.

Constructors still require positional payload limits and preallocate full rounded
limit + 4 buffers. The future Host default remains 262140. Borrowed closes remain
no-ops and the removed msg facade remains removed. Subsequent authorized builds and
tests passed on x86-64; no 32-bit runtime verification is claimed. See the message
I/O implementation notes. No Host/Network integration is authorized by this change.

## Agreed: Borrowed Message View Close Is A No-Op (2026-09-18)

Vyzo's latest ownership decision supersedes the earlier borrowed-view close
delegation below. `MessageReader.reader()` and `MessageWriter.writer()` return
borrowed views whose close methods are no-ops. Derived message delimiters,
including nested delimiters, follow the same rule. Borrowed close never closes
the controller or underlying I/O, flushes, discards, skips or consumes input,
invalidates a view, or releases a buffer. Pending payload, read position and
delimiter accounting remain unchanged; repeated close is harmless even after
controller failure or closure.

Controllers retain sole close ownership: explicit controller close discards
unpublished output, invalidates borrowed storage before returning it exactly once,
and closes underlying I/O. Retained views' data operations still raise `Closed`
after controller close, including delimiters at local EOF. Borrowed close does
not extend message-local delimiter lifetimes across skip or advancement.

Keep the removed `:std/io/msg` facade removed; public imports remain `:std/io` or
`:std/io/msg/api` with the message interfaces. The review-time build/test pause was
subsequently lifted and this ownership revision was verified with the message I/O
increment. No Host/Network integration is authorized.

## Agreed: Message I/O Boundaries And Borrowed Views (2026-09-18)

Both message controllers inherit Closer only. MessageWriter exposes writer() as a
cached borrowed BufferedWriter, flush() to drain buffered serialization and publish
one prefixed frame, and discard() to discard all unpublished bytes in both layers.
Successful publication resets the message. Explicit flush with no payload publishes
a zero-length frame; close never implicitly publishes a frame.

MessageReader exposes reader() as a cached borrowed BufferedReader, next-message()
to read the next prefix and return the payload length or EOF, and skip-message() to
discard buffered payload and drain the remaining current payload. Payload reads
before the first header are usage errors. Reads at a message boundary return local
EOF without consuming the next header. Advancing with unread payload, including
buffered read-ahead, is a usage error. Oversized headers return their announced length;
normal payload reads reject that state, but skipping is available. Skipping a consumed
message is a no-op; skipping before a header is a usage error. Zero-length frames are
valid generic messages, but not valid serialized actor envelopes.

An over-limit write or serialization failure requires discard before reuse. A failed
downstream frame write invalidates the controller because publication may be partial.
The earlier agreement delegated borrowed buffered view close to the controller.
That close rule is superseded by the no-op borrowed-close agreement above;
discard and ownership cleanup belong exclusively to explicit controller close.

Construct with open-message-writer(writer, limit) and
open-message-reader(reader, limit), returning the respective controller
interfaces and acquiring reusable cache-backed storage. Framing is fixed to a
four-byte unsigned big-endian payload length, not a configurable framing scheme.
Use a distinguishable message-size error carrying attempted/announced size and limit,
contract errors for invalid sequencing, Closed after closure, and an I/O error for
truncated framing. An oversized header itself does not raise: next-message returns
its length for the owner to log and skip. Normal payload reads in that state raise
the message-size error.

## Agreed: Bounded Outbound Actor Queues (2026-09-18)

Bound pending outbound actor-message queues; do not permit unbounded growth. Vyzo
selected dropping tail messages with error responses when queues reach capacity.
Use best-effort continuation errors subject to expiration and no-error-loop rules.
Use 256 pending envelopes per peer, plus the currently written envelope. Reject
newly arriving tail messages rather than evicting older admitted work. Error replies
obey admission bounds too and cannot recursively generate errors on rejection.
Do not add a separate peer-count setting: use connection and stream limits together
with the Host's NetworkMonitor. Pending opening work must be bounded before creating
persistent queues, workers or buffers; successful-open counts alone are insufficient.
The current NetworkMonitor allow-* callbacks are advisory, not reservation hooks;
the integration must explicitly account for pending work and release failed opens.
An envelope-count bound does not by itself bound the retained size of arbitrary
in-memory payloads; do not describe it as a strict byte-memory bound.

## Agreed: Remote Actor Envelope Framing (2026-09-18)

Use length-prefixed serialized envelopes inside the persistent zlib stream, reusing
the actor serializer. The prefix describes the serialized envelope's uncompressed
byte length; the prefix itself is also compressed. Flush explicitly once per envelope.
Zlib flush markers are not message boundaries. Use an unsigned 32-bit big-endian
length and a configurable default maximum payload of 262140 bytes
(256 KiB minus the four-byte prefix). Message constructors require an explicit
positional payload limit; the generic layer supplies no default. Each controller
preallocates the complete frame capacity, rounded up to a power of two. At this
Host default each side uses 262144 bytes, or 512 KiB per reader/writer pair,
excluding zlib and network buffering.
This fixes the initial flush policy left open in the compression discussion below.

## Agreed: Reusable Message I/O And Oversize Policy (2026-09-18)

Introduce reusable MessageWriter and MessageReader abstractions in std/io/msg.
Each stream owns persistent cache-backed buffering, independent of other streams.
The writer reserves four leading bytes for the length, accumulates serialized output
without growing past the payload limit, and publishes prefix plus payload on flush.
Compose with BufferedWriter and existing serde; buffering drainage alone must not
commit a message. Flush buffered serialization output, then the message frame, then
zlib. Discard unpublished partial serialization on failure; close must not implicitly
commit an unfinished message. A failed downstream publication invalidates the framing
writer rather than allowing a possibly duplicated retry.

The reader exposes one bounded message at a time, with explicit advancement and
skipping. Require exactly one envelope with no trailing data, including any bytes
held by an outer BufferedReader. Clean EOF between messages differs from truncation
inside a header or payload. Detailed interface methods and buffering reset mechanics
remain to be settled; the objective is no per-message framing-buffer allocation,
not a claim that serde object/context allocation disappears.

MessageWriter must not implement Writer directly. Expose its cached BufferedWriter
through writer(); that view already supports Writer for byte-oriented clients.
Keep serialization writes on this single buffered path so direct writes cannot
bypass pending buffered data. MessageWriter.flush commits the frame, whereas the
exposed BufferedWriter.flush only drains bytes into the unpublished message buffer.
MessageReader likewise does not implement Reader directly: expose its cached
BufferedReader through reader() to keep read-ahead and boundary accounting coherent.
Both message controllers implement Closer. Closing releases their owned cached
buffers exactly once and invalidates their borrowed buffered views; repeated close
is harmless. Closing a MessageWriter discards unpublished output rather than sending
it. Each controller owns its underlying writer or reader and closes it too, matching
the zlib wrapper ownership convention. Cleanup must return buffers even if underlying
close raises, and stale borrowed views must never access returned/reused cache storage.

An oversized incoming frame is logged and skipped, not immediately fatal. Inspect
the announced length before allocating payload storage, then drain exactly that many
decompressed bytes through fixed-size reusable storage to preserve zlib history.
Do not impose a special per-frame drain deadline: a healthy slow stream should not
be closed solely because an oversized frame takes time to drain. Use ordinary stream
lifecycle and I/O timeout policy instead. Set an output timeout on the sending stream
to bound blocked writes; this does not enforce a receiver-side drain deadline or
protect against an arbitrary peer trickling input. Close on actual I/O timeout,
truncation, decompression failure or other I/O error because partial framing cannot
be resumed as a new message.
Rate-limit repeated oversize logs. Do not decode the skipped envelope or attempt a
continuation error; the sender's interaction timeout handles the missing response.
Limits need not be negotiated. Skipping preserves valid framing, but cannot recover
from a false length or arbitrary corrupt input. The proposed dedicated ten-second
drain budget is withdrawn; the output-timeout value remains to be settled.

## Agreed: Remote Actor Streams And Compression (2026-09-18)

The next increment targets actor routing through Network, not exposing the Network
facade. Integration, envelope framing, authorization, stream caching and failure
handling still need discussion before an implementation assignment.

Use one outbound actor-protocol stream per remote Host. Bidirectional traffic uses
two streams, one opened by each sender; do not add convergence to a single stream.
Use persistent zlib compression across envelopes. Vyzo accepts the tradeoff of
sharing compression history across actor messages. `Z_SYNC_FLUSH` retains the
dictionary while making pending bytes available; flushing does not erase the
cross-message compression advantage.

Extend the zlib writer API with `DeflateWriter`, inheriting `Writer` and adding a
zero-argument `flush` method. Deflate constructors retain their `Writer` return
types and return actual Writer views; callers use a checked `: DeflateWriter` cast
to access flush. Existing `:- Writer` callers need no migration. Keep the existing
per-write `flush:` construction option. Actor routing disables automatic per-write
flushing and explicitly flushes at message or batch boundaries; batching policy
remains to be settled.

Explicit flush drains `Z_SYNC_FLUSH` output completely, retains compression history,
and then flushes an underlying BufferedWriter when present. It neither finishes the
compressed stream nor closes the underlying writer. Repeated flushes without new
input succeed without treating zlib's no-progress result as a failure. Do not expose
arbitrary flush modes yet; close continues to finish with `Z_FINISH`.

Review the existing zlib-write loop: it stops when input is consumed, even if the last
deflate call filled its output buffer. Consuming input does not establish completion
of a sync flush. The implementation must drain pending flush output with empty input
as needed and test this boundary, including small output buffers and repeated flushes.

The actor writer owns the stack: envelope framing, persistent DeflateWriter, then the
network stream writer. No separate compression thread or per-envelope zlib allocation
is required. Framing and decompression limits remain open design items. This records
the agreed design, not an implemented zlib interface or remote routing protocol.

## Agreed: Per-Actor Shadow Reaping (2026-09-18)

Vyzo rejected the shared polling reaper proposal: it introduces scan-dependent cleanup
latency and O(n) scans while Gerbil threads are cheap. Track each actor with one shadow
thread that joins it and retires its exact entry and still-owned aliases. Repeated
sends/registrations do not create duplicate shadows. Normal and exceptional completion,
including raised #f, both trigger cleanup. This supersedes the shared service/reaper
implementation proposal, not implicit registration or non-ownership of application actors.

Shadows must also exit when the Host closes without terminating or waiting indefinitely
for application actors. Use timed joins with closure checks: each wait has a one-second
base plus a fresh random increment of at most one second. Actor completion wakes the
join immediately; jitter desynchronizes closure checks, not actor-completion detection.
Concurrent shadow waits do not become a fresh serial timeout for every shadow during
close. Scheduling/cleanup still preclude a hard real-time shutdown guarantee.

Host-generated delivery errors use the reserved service Handle whose actor name is
"/ensemble/host/root". Application registration cannot claim it. The external contract
is the Handle, not a dedicated thread: no backing root actor is required initially,
and one can be added later without changing the identity. Reservation alone promises
no request-processing service or administrative/UCAN authority. This supersedes both
the shared-reaper source proposal and the suggestion to source errors from the caller.

## Agreed: Stage The Local ActorHost First (2026-09-18)

Vyzo selected a staged executable Host interface: actor-host plus inherited Closer
for the first implementation, retaining the other view definitions for later
integration rather than supplying fake components or TODO accessors. This temporarily
narrows the five-accessor draft; it does not abandon the compositional design.

Explicit registration rejects a name already owned by another live actor. A dead
owner can be retired before name reuse; re-registration by the same owner is
idempotent. UUID-shaped names are reserved for canonical registration, including
before an actor's first hosted send and after its retirement. Canonical registration
is implicit on first hosted send; actors need not explicitly register their UUID.
If they do, only their own canonical name is permitted and the operation is idempotent.
The original policy established canonical tracking before alias checks. This is now
superseded by [registration batches](#registration-batches): validation failure creates
no new registration. Existing entries still retain their tracking after a rejected batch.

The [local Host implementation](../../../../std/ensemble/host.md) provides registration, local delivery,
lifetime tracking, errors and close. Its completed assignment has been retired;
the original staging proposals remain in Git history. Network delivery, component
integration, Server/services and actor/process supervision remain subsequent increments.

## Agreed: Compositional Host And Concrete Views (2026-09-18)

Host owns its components but no longer inherits ActorHost or directly accumulates
their operational methods. It retains Closer and exposes actor-host, network-control,
address-book, resolver and capability-context accessors. ActorHost is already narrow
and has no Closer mixin, so it needs no separate ActorHostView.

Keep the existing full component interfaces unchanged. Borrowed views are independent
interfaces implemented by concrete facades holding the full interfaces, not merely
recasts of their underlying objects. Those facades implement only the view and its
declared bases. Return paths must retain this boundary: StreamView.connection returns
ConnectionView, and ConnectionView.network returns NetworkView, never an owning Network.
Application-owned streams may still close their own IO; borrowed component views cannot
close Host-owned components. This is supported-API ownership, not an in-process sandbox.

An authorized administrative service will expose coordinated management operations;
its interfaces are a later step. The initial interface-only draft in interface.ss
proposes read-only component views and Host-mediated stream control, with restricted
capability inspection/verification. Those method selections, stream lease policy and
handler lifecycle remain subject to review. No facade implementation is present yet.
Use export #t for this module at vyzo's request; interface-out has a separate known bug.

## Agreed: Cooperative Actor Supervision Direction (2026-09-18)

Vyzo proposes Host-associated primitives for starting actors or actor sets with a
supervisory policy, inspired by Erlang supervisory trees. Explicitly supervised
actors have lifecycle ownership; ordinary actors implicitly registered by sending
remain tracked, not owned or automatically restarted. Server services can use actor
subtrees; supervision of child Server processes remains a separate facility.

The proposed implementation uses supervisor actors and Host lifetime notifications,
without running restart/startup procedures inside routing or registry critical
sections or duplicating actor-death observation. Restart creates a fresh thread,
ActorState and canonical UUID from a startup specification. Public aliases can provide
stable rendezvous, but old canonical Handles do not redirect to replacements and
mailboxes/partially processed messages are not automatically replayed. Exact primitives,
child specifications and restart policies are not yet selected. One-for-one,
one-for-all, rest-for-one and bounded restart intensity were discussed as options,
not as an implemented or fully approved policy framework.

### Agreed: Separate Dependency Policies

Services can start through the Host supervision API and express dependencies. The
Server supplies service configuration and dependency declarations; Host supervision
executes the lifecycle plan without understanding service-specific functionality.

Keep ownership and dependencies distinct: the supervision tree gives each child one
owner, while readiness dependencies may form a DAG. Thread creation and alias
registration alone do not establish readiness; service initialization must complete.
Dependency ordering can also inform shutdown, with dependents stopping before their
dependencies under an explicitly selected dependency-ordered policy.

Vyzo accepted separate policies for startup prerequisites and ongoing dependency
loss. A startup dependency does not by itself imply that its later failure stops or
restarts an already-ready dependent. Runtime dependency-loss behavior must be specified
separately. Defaults, readiness signaling, dependency references and concrete policy
choices remain to be designed; no implicit cascading restart behavior is selected.

### Agreed Shutdown Contract

- Supervised actors implement standard actor-control shutdown. The supervisor sends
  shutdown requests and joins their threads with a timeout. The standard @shutdown
  acknowledgement precedes cleanup and is not termination evidence; the join is.
- Normal exit permits the supervisor to proceed with shutdown or an authorized
  restart. Exceptional exit exposes the failure for supervision policy. Join timeout
  means the actor may still be running, holding locks or mutating shared state.
- A timeout stops the restart sequence and escalates to the enclosing supervisor or
  Server. Retain tracking; do not remove registration or claim the child stopped
  merely because its join timed out. Do not start a replacement against resources
  that the still-running actor may continue to manipulate.
- Use one shutdown deadline rather than resetting a full timeout after acknowledgement
  or for each join. Request shutdown from all children before joining unless an
  explicit dependency-ordered shutdown policy is chosen.
- Timeout does not automatically authorize thread-terminate!. Forced termination
  can abandon mutexes and leave shared structures inconsistent outside scopes with
  disabled interrupts. It is a last resort, not proof that restarting inside the
  same process is safe. Injected exceptions through thread-interrupt! remain excluded.
- Any future forced-termination policy requires explicit discussion and offers no
  guarantee that the containing process remains healthy. Process-level supervision
  supplies the hard-termination boundary without corrupting the parent's Scheme
  heap or mutexes; it does not roll back external effects.

This records the supervision direction and agreed cooperative shutdown behavior.
It does not implement supervisory primitives or select forced-termination authority.

## Agreed: Non-Raising Operational Send Failures (2026-09-18)

Vyzo accepted treating ordinary delivery failures as messaging outcomes rather than
synchronous exceptions in the sending actor. This supersedes the synchronous
admission-rejection rule in the routing decision below and the earlier requirement
that queue overload raise IOError. Bounded, nonblocking sending is unchanged.

- Missing/dead destinations, exhausted queues, establishment failures and other
  expected delivery failures return normally and attempt an !Error reply through
  the envelope's Continue. Immediate and deferred failures share this policy.
- With no Continue, a failed message may be dropped. Expired envelopes are discarded
  without late replies. Normal return means the Host handled the send attempt,
  not that it admitted or delivered the message.
- A closed Host raises Closed synchronously: communication through that Host is no
  longer viable. Argument-contract violations and internal programming errors remain
  visible; do not implement the operational guarantee with blanket exception masking.
  Process-fatal resource exhaustion is outside the viable-process guarantee.
- Failure replies are best-effort. Local-origin failures can ordinarily be delivered
  directly to the sender's mailbox. Remote failure replies remain subject to outbound
  limits and may themselves be dropped. Do not introduce an unbounded emergency queue
  or recursively generate errors for delivery-error envelopes, which have no Continue.
- Finite interaction deadlines provide the fallback when both delivery and failure
  notification fail. A caller choosing an unbounded wait accepts indefinite waiting.

The existing continuation protocol/grant, expiration, honest responder identity and
ingress authorization requirements still apply. Do not report certain nondelivery
after a possibly delivered write or silently replay the application message.
ActorHost interface wording and future Host implementation must adopt this contract;
this entry changes design notes only, not the current Scheme interface or test fixtures.

## Agreed: Routing, Delivery Errors And Actor Tracking (2026-09-18)

The Host owns local message admission and pending messages; the Network retains
transport establishment, authentication and connection election. Concurrent sends
to one canonical peer DID share connection-establishment work, not independent
resolver queries. A Network connection alone is not an actor-message delivery path:
the Host must also establish and own the messaging stream and its reader/writer.
Configured resolver upstreams use static bootstrap addresses without recursively
depending on resolution of themselves. Exact messaging-stream lifecycle and queue
representation remain implementation choices to discuss.

### Known Delivery Failures

After admitting an envelope, the Host reports known delivery failure through its
advertised Continue when present. A failed establishment attempt retires its pending
batch and emits an !Error for requests expecting replies; subsequent sends may start
a new attempt. Callers decide whether to retry. An incoming authenticated and
authorized envelope addressed to a missing actor likewise receives an !Error if it
advertises a reply path. Messages without a reply path receive no response.

- Use the continuation protocol, its reply-grant hint and the original expiration.
  The responding Host delivery service retains its own identity, never impersonating
  the missing actor. Existing delegated/fresh-responder reply semantics apply.
- Superseded by the non-raising send decision above: immediate admission rejection
  was synchronous and did not additionally
  generate an asynchronous error reply. Admission still cannot wait for discovery,
  connection establishment, network IO or queue space.
- Generated delivery errors have no Continue. Failure to deliver an error can be
  logged but cannot recursively generate another error. Expired requests receive no
  late error reply.
- Authenticate and authorize network ingress before disclosing actor absence.
  A failed write after transmission may leave delivery uncertain; do not claim
  nondelivery or automatically replay a possibly delivered application message.
- Use distinct protocol-qualified codes for establishment failure and unknown actor,
  with bounded public text rather than raw transport exceptions. Exact codes and
  delivery-service identity remain to be selected.

### Canonical Registration And Lifetime

Explicit aliases and implicit registration share one actor registry. On its first
hosted send, the current thread is registered under its ActorState's canonical UUID.
Explicit register! validates the whole alias batch, ensures that canonical entry exists,
then associates the requested aliases with it. Repeated sends/registrations reuse the
entry and lifetime tracking.
The current sender's state is available within send!; canonical registration precedes
outbound visibility so a fast reply cannot race ahead of its reply destination.
Wire source identity uses this Host's DID and the actor's UUID, not a public alias.

A Host-owned internal service observes actor termination, joins completed actors and
retires their canonical entry and aliases. It must not indefinitely join one live
actor while preventing cleanup of others. Normal and exceptional completion both
retire registration; actor failure must not kill the tracking service. The runtime
completion-observation mechanism is not yet chosen.

Cleanup removes only bindings still owned by the retiring entry, so delayed cleanup
cannot remove a subsequently reassigned alias. Routing also recognizes terminated
destinations during the interval before cleanup and applies missing-actor handling.
Tracking is not execution ownership: Host shutdown stops routing and clears its
registry, but does not kill arbitrary application threads merely because they used
the Host. Server services and supervised child processes retain their own lifetime
ownership. Alias collision/replacement policy remains open.

### Same-Host Handle Rendezvous

After registering the sender, send! resolves a Handle naming this Host directly in
the local registry. Canonical UUIDs and public aliases both work. Delivery goes to
the actor mailbox without discovery, network IO or serialization, preserving protocol,
Continue and expiration. Missing/dead targets use the delivery-error policy above;
expired envelopes are discarded. The existing direct LocalActor path is unchanged.

This is ordinary in-process trust, not a cross-host credential exchange. It does not
exempt a message arriving from the network from ingress authentication/authorization.
Resolve an alias separately for each send; rebinding does not redirect an already
routed envelope. Replies identify the responder canonically so further interaction
can target that actor rather than an alias replacement.

These decisions settle the routing direction, not a complete Host implementation or
wire protocol. No Scheme source, build or runtime test changed while recording them.

## Agreed: Server Composition And Scoped Child Lifetimes (2026-09-17)

Vyzo accepted a Server abstraction in `:std/ensemble/server` above the Host. A Server
contains exactly one Host and owns high-level configuration and service lifecycle.
The Host remains the communication mechanism: network ownership, local actor tracking,
routing, authentication/authorization, and its resolver and publisher actors. A Host
remains usable without a Server.

Services are explicitly configured, not an automatically exposed administrative core.
A service may own multiple actors and resources; actor registration alone does not
establish service readiness. Candidate services include module loading, evaluation/REPL,
address-book and resolver management, credential rotation, supervision and inspection.
Management services use the underlying components' APIs rather than duplicating state.
These are service directions, not approval of a complete service framework or wire API.

### Child Launch And Isolation

A supervisory service can launch child Servers in separate processes, each with its
own Host and configured services. The supervision tree need not be the communication
topology: children may establish authorized peer connections without routing all traffic
through their parent.

- Updated 2026-11-17: native unsandboxed execution must work across Gerbil's supported
  platforms. Podman and optional cgroup execution are Linux-specific; neither is a
  prerequisite for native executable, module or managed-subserver launches. Prefer
  rootless containers where available.
- Process separation is not sandboxing. Container filesystem access, networking,
  resource limits and credentials require explicit policy. Never silently fall back
  from requested sandboxing to native execution.
- A launch backend supplies launch, exit observation, termination and resource cleanup.
  Backend-specific configuration is appropriate; do not pretend all isolation mechanisms
  have identical security properties.
- BSD jail and macOS-specific isolation backends are future work with contributors
  able to test them; ordinary native process execution is part of the portable backend.
  Docker/Podman on macOS generally involves a Linux VM, not native jail semantics.
- Process/container startup and child Server readiness are separate events. Loss of
  Host connectivity does not establish process exit.

### Identity And Trust

The root Server can use a static, administrator-provisioned identity and configuration;
administrative tooling remains to be built. Dynamic child launches support both a
provisioned long-lived identity and a fresh keystore/Host identity for each launch.
Avoid concurrent launches accidentally sharing a provisioned identity.

For fresh children, install the parent's implicit roots and explicit roots as roots
in the child's keystore. This inherits trust, not private keys or the parent's privileges.
Treat inherited roots as a launch-time snapshot; later propagation belongs to credential
management. Whether the parent itself needs an additional root entry or scoped control
grants must be resolved against the existing capability model, not inferred from parenthood.
Module loading does not implicitly grant access to parent storage or administrative power.

Semantic aliases provide discoverable names independently of canonical Host DIDs. Existing
non-unique aliases permit replacement overlap while finite registrations expire; discovery
is not an authoritative inventory of live processes.

### Inspection And Lifetime Ownership

Explicitly configured, authorized inspection should expose local service inventory and
directly supervised children, supporting recursive tooling. Child information includes
launch identity, Host identity when known, launch mode, lifecycle/readiness and retained
exit information. A local launch identifier is distinct from the Host DID, covering startup,
termination and repeated launches using the same provisioned identity. Secret credentials
and launch configuration must not leak through inspection. Unreachable or unauthorized
subtrees are incomplete results, not evidence that no children exist.

Update (2026-11-17): the [Exec cleanup contract](../../../../std/ensemble/svc/sys/exec.md#agreed-cleanup-contract-2026-11-17)
supersedes the unconditional subtree guarantee below for ordinary native execution.
Portable `group` cleanup is the default; `contained` requires a supported backend
and never silently falls back. With `gxexec`, an independent native monitor
handles group cleanup on Server death. Direct launch manages the payload PID during orderly shutdown. A direct
child can survive a Server crash.

Historical starting contract: each child belongs to one running parent instance.
Parent stop or crash terminates its entire child subtree; a restarted parent creates a new execution scope and does not adopt
or restart orphaned executions. Reusing a provisioned identity does not preserve an old
execution. This avoids requiring durable child adoption or restart reconciliation.

Graceful shutdown can request child shutdown with a bounded grace period before forced
termination. Crash enforcement must not depend on parent cleanup code: both native and
container backends require OS-backed lifetime coupling that reaches descendants. Process
groups, remembered PIDs, or the Podman invocation alone do not establish this guarantee;
Linux parent-death signals alone are not a complete recursive cleanup design.

The operational contract is that parent death unconditionally triggers termination of
the entire child subtree, without restart, adoption or continued independent operation.
Termination propagation takes time; this is not simultaneous death or rollback of prior
effects. Backend mechanisms remain open and require abrupt-death and nested-child tests.

This entry records the agreed starting design only. No Server implementation, launch
backend, service protocol, build or runtime verification is implied.

## Agreed: Host-Owned Publisher, Resolver Registration Receiver (2026-09-17)

Outbound publication belongs to a separate Host-owned publisher actor. The resolver
only accepts incoming `!RegisterHost` requests and answers queries; it owns no desired
template, publication targets, refresh schedule or retry state. Publication targets are
supplied by the Host and need not equal resolver lookup upstreams. Disabling publication
or shutdown sends no withdrawal; accepted finite leases expire normally.

The abandoned resolver API (`publication:` and `set-publication!`) and publisher-only
jitter/retry settings are removed. Resolver `publication-lifetime` is renamed
`static-answer-lifetime` because it remains solely for finite static-derived answers.
The AddressBook interface remains unchanged; its update operation is authoritative.

## Agreed: Coalesce Connections, Not Resolver Queries (2026-09-17)

Hosts will query their own local resolver when establishing a peer connection. The Host
can combine queued messages behind one connection attempt and issue one resolution query.
Root-query coalescing inside the resolver duplicates that responsibility; requests from
different Hosts converge at shared registries as forwarded queries, which the root-only
mechanism never combined. Vyzo accepted removing resolver jobs, subscribers and dedicated
discovery actors instead of repairing that lifecycle machinery.

Retain independent Phase 5b-style queries, caller-specific deadlines/hops/budgets/limits,
local positive selection/caching, sequential fallback, epoch fencing and response admission.
Retain the reviewed seed contracts, standard deduplication and direct logging/spawn behavior.
No job/waiter caps return. Host connection coalescing remains integration work, not a resolver
feature. Production diagnostics should expose query host/name for hotspot analysis, with
worker/query correlation, work bounds, attempt outcomes and elapsed time, but no credentials
or registration payloads. All earlier resolver-coalescing decisions below are historical.

## Agreed: Remove Discovery Admission Caps (2026-09-17)

Vyzo accepted removing maximum-jobs, maximum-waiters and execution accounting. Existing
request admission is sufficient; subscribers remain counted as response workers. Keep the
job index for sharing and subscriber counts for last-departure cancellation, not for a
second admission policy. Remove the unused configuration fields rather than retain no-op
settings. Abandoned discovery workers may accumulate during stalled IO after subscribers
release their response slots. This tradeoff is explicitly accepted. This decision supersedes
the execution-capacity and waiter-cap requirements in the earlier decisions and handoffs.

## Agreed: Discovery Actors And Subscriber Lifetimes (2026-09-17)

Vyzo accepted a dedicated actor per active root discovery job, separate from caller
request actors. Actors are cheap in Gerbil; this makes execution ownership explicit
instead of making the first caller's handler change roles when its deadline expires.
This settles the ownership/lifecycle questions in the key-only decision below.

- A keyed job owns its discovery actor, configured fixed deadline/work bounds,
  immutable topology snapshot and completion. Each caller handler is a subscriber
  owning its wait deadline, result limit and original reply context.
- Only the discovery actor performs upstream attempts and learned-answer acceptance.
  Maximum-jobs bounds discovery executions; maximum-response-workers bounds caller
  handlers; maximum-waiters bounds subscribers per job. The worker is not a subscriber
  and does not consume a response-worker reservation.
- Register the job and first subscriber before spawn!. Treat spawning as successful
  in a viable process. Vyzo explicitly excludes recoverable spawn failure: heap
  exhaustion means the process should exit, not attempt complicated rollback/recovery.
  Do not add spawned? flags or unwind machinery to undo admission around spawn!.
  This supersedes the preceding proposal to unwind registration on spawn failure.
  Normal exceptions in the running actor, IO failures and ownership cleanup still apply.
- Completion publishes result data or a tagged failure, wakes subscribers and removes
  the job from the sharing index before caller replies. Each subscriber sends its own
  envelope. A failed reply does not affect another subscriber or undo cached state.
- Last-subscriber departure marks the job abandoned and removes it from the sharing
  index. Later callers cannot join abandoned work. Retain its execution-capacity charge
  until the discovery actor actually exits, including when blocked in existing IO.
  New discovery can return busy while abandoned executions occupy all slots.
- Abandonment is cooperative: check before another attempt and before learned-answer
  acceptance. An existing receive can finish at its finite attempt deadline, and a book
  operation already begun can finish and retain its commit. No forced interruption,
  cancellation thread or immediate wakeup mechanism is required.
- Shutdown stops creation/joining, cancels active discovery jobs and wakes subscribers
  with closed. Discovery actors exit cooperatively; close does not join them. Preserve
  early shutdown acknowledgement and topology-serialized acceptance ordering. This
  supersedes the old direction to leave discovery subscribers waiting after close.
  Already-started ordinary local-book work remains allowed to finish after owner exit.
- Topology changes do not restart or split a keyed job. New subscribers share its
  original snapshot. Live epoch checks still reject old attempts after removal/re-add;
  a not-found outcome is scoped to the job's captured search, not current topology.

The key-only/configured-work, refresh and independent-forwarded-query decisions stand.
Implementation and a revised handoff remain pending; this entry records the agreement
without changing Scheme source or claiming new verification.

## Agreed: Key-Only Root Discovery (2026-09-17)

Vyzo rejected exact deadline/parameter compatibility as too much complexity for too
little sharing, and accepted key-only root discovery. This supersedes the exact-key
Phase 5c assignment below and its current implementation, not the accepted Phase 5b
search or Host trust model.

- Index active root discovery by query kind and canonical host DID or semantic alias
  only. Caller deadlines, limits, refresh flags, work bounds and topology revision do
  not partition the index.
- Perform normal local positive lookup before joining discovery. Refresh skips that
  local selection. Both normal misses and refresh callers can share the same active
  downstream search; refresh must not be satisfied by substituting this node's cache.
- A discovery job owns a fixed, resolver-configured duration, hops, budget and bounded
  name-result count, independent of its first subscriber's deadline/work parameters.
  Subscribers cannot renew that lifetime or extend already transmitted expirations.
- Subscribers retain their own wait deadlines, query IDs, result limits and reply
  routes/grants. Earlier expiration detaches that subscriber without cancelling work
  needed by others. Each receives a bounded subset; a name limit is a maximum, not a
  promise to fill that many slots.
- Completion ends the job. Share found or the appropriate scoped not-found/exhausted
  outcome, without automatically starting another search or granting a fresh budget
  merely because a subscriber has time remaining.
- Forwarded requests remain independent. Their traces, deadlines and budgets describe
  a recursive branch and must retain the existing cycle and work-accounting semantics.
- Keep immutable per-job topology snapshots and live membership/epoch fences. Dropping
  revision from the sharing key does not make a running search inherit newly added
  peers or allow removed/re-added peers to validate old attempts.

At this discussion point the revision still needed to reconcile execution ownership with independent subscriber lifetimes,
last-subscriber departure, capacity and shutdown, and document resolver-configured work
bounds versus caller-supplied root fields. Those implementation details are not permission
to silently rewrite contracts or copy the old leader-lifetime assumptions. No revised
implementation or replacement handoff is approved by this decision alone.
The later discovery-actor decision above settles ownership, capacity and shutdown.

Only documentation changed while recording this decision. The reported 46/176 passing
cases verify the old exact-compatibility implementation, not this revised design.

## Objective

Interactively design and implement the `Host` interface in `:std/ensemble/host`.
It provides the mechanism for actors to communicate across network boundaries.

## Working Approach

- Explore the design together, interleaving discussion with implementation of
  individual components. No big upfront design or predetermined implementation plan.
- Agree on the next small increment before implementing it. Decide only what that
  increment needs; leave unrelated questions open until they become relevant.
- Record agreed decisions separately from proposals, source observations and open
  questions. Existing drafts are starting points, not automatically settled contracts.
- Use implementation experience and verification to inform the next discussion.
  Ask before changing agreed behavior or introducing a substantial new abstraction.
- Later explicit decisions supersede earlier ones; preserve the reasoning and mark
  superseded decisions rather than silently rewriting the history.

## Related Material

- [Host interface draft](../../../../std/ensemble/host/interface.ss)
- [Internal address-book interface](../../../../std/ensemble/host/addrbook/interface.ss)
- [Implementation notes](implementation-notes.md)
- [Network API](../../../../std/ensemble/network.md)
- [Actor host interface](../../../../std/actor/host.ss)

## Initial Context (2026-09-14)

The following discussion records the starting drafts and successive proposals.
The [implemented first increment](#agreed-first-increment-implementation-2026-09-14)
below is the current actor-side contract; earlier tentative layouts are historical.

The existing Host draft extends `ActorHost` and `Closer`. It exposes a capability
context and address book, connection establishment, stream opening, and registration
and removal of protocol stream handlers. Its `StreamHandler` draft includes stream
handling and expiration/removal notifications. The address-book draft resolves host
DIDs to addresses and describes address registration/removal with optional lifetimes.

These are observations of the current drafts, not approval of all their details.
The completed network package is the existing transport/authentication substrate;
this discussion concerns the actor-host layer above it.

## Proposed: Envelope-Only Host Sending (2026-09-14)

Vyzo proposes narrowing `ActorHost` by removing its `send-reply!` and `broadcast!`
methods. All host-mediated messages would use `send!(Envelope)`, with envelope
construction belonging to the caller-side utilities and macros. This is the first
discussion topic, together with revisiting nested actor replies and interactions.
No actor source change or complete interaction redesign is approved by this entry.

### Current Source Observations

- `send-message!` sends `LocalActor` destinations directly to their thread, `Handle`
  destinations through host `send!`, and `ActorGroup` destinations through host
  `broadcast!`. Group destination information already lives in the envelope.
- Interaction-level `send-reply!` constructs local reply envelopes, but delegates
  replies to a `Handle` source to the host method. Removing the host method does not
  imply removing this helper or `-->`, `-->?` and `-->>`.
- `Envelope.continue` identifies the reply being delivered. `Options.continue`
  requests a further reply and supplies its sequence number and optional reply
  authorization. These are distinct directions of the conversation.
- Local reply construction uses the current thread's actor peer as source, the
  original sender as destination, the original protocol/expiration, and the requested
  reply sequence number. Actor peer identity and sequence allocation are thread-local;
  reaction envelope bindings are lexical to the receive context.
- The Handle reply path has no production implementation yet. Its `ReplyOption.auth`
  handling is not established by simply reusing the local reply constructor. Likewise,
  merging group dispatch into send does not settle group membership/fan-out policy
  or imply that request/reply helpers aggregate group replies.

### Discussion Boundary

The proposed split is caller-owned envelope construction and host-owned delivery.
Before implementing the reply changes, clarify nested conversation semantics and
the identity/reply route when another Scheme thread handles an interaction. Keep
reply authorization explicit; do not silently discard it or infer a new policy.

## Proposed: Per-Interaction Reply Protocols (2026-09-14)

### Motivation

Vyzo identified the authorization problem with retaining the request protocol on
replies. A shutdown request uses `proto:/actor/control`; requiring the recipient to
have reciprocal control-protocol authority merely to acknowledge it would also
authorize control requests in the origin. Reply sequence correlation does not
separate those capabilities.

### Proposed Representation And Flow

- Remove `Envelope.continue`.
- Remove `ReplyOption.seqno` and give the reply option a protocol instead, alongside
  reply authorization. The outgoing reply uses that advertised protocol, not the
  original request protocol.
- Give each actor a random UUID name recorded in its actor state. Keep a local
  sequence counter for generating unique per-interaction protocol paths:
  `/interaction/<actor-uuid>/<seqno>`.
- A request expecting a reply still uses the operation's protocol in its envelope.
  Its reply option advertises the newly generated interaction protocol.
- Interaction helpers/macros wait and thread on the reply protocol alone, rather
  than matching the original protocol plus an envelope sequence number.
- A reply that itself expects another reply advertises a fresh protocol belonging
  to its sender. Each direction thus supplies its own narrowly scoped return path.
- The representation permits multiple replies on one interaction protocol. Broadcast
  reply collection and its lifecycle policy will be revisited later; do not impose
  one-shot behavior as part of this change.

### Discussion Notes

This separates permission to invoke an operation from permission to answer a
particular interaction, and fits the earlier proposal for caller-constructed
envelopes delivered through `ActorHost.send!`. The UUID/sequence path provides
identity and correlation, not authorization by itself. The reply authorization
must cover the advertised interaction protocol rather than the operation protocol.
The authorization responsibility and hint flow are settled in the clarification
below; detailed credential machinery belongs to Host implementation work.

The earlier question about handing interactions to other Scheme threads is not
resolved by this proposal. The immediate discussion concerns reply authority and
conversation threading. No actor source or serialization change has been made yet.

## Agreed: Host-Owned Authorization And Reply Hints (2026-09-14)

- The reply option's auth supplies a token grant authorizing replies on its
  advertised interaction protocol. Creating that grant belongs to the Host
  implementation, not the actor package.
- Message auth has a boundary-dependent role. At `ActorHost.send!`, caller-supplied
  auth is an anchor/hint for the Host to construct credentials. On the receiving
  host's boundary, the resulting credentials prove authorization for the message.
  An outgoing hint alone is not a verified incoming proof.
- When an interaction helper constructs a reply, the incoming reply option's auth
  flows into the outgoing message auth as that hint. With the current wrapper types,
  this means carrying `ReplyOption.auth` into the outgoing `AuthOption.auth`.
- Actor utilities preserve the hint and construct the envelope using the advertised
  reply protocol. They do not issue or validate UCAN grants, sign messages, or fill
  authentication nonce/signature fields. The original request's message proof is
  not blindly reused as proof for a reply in the opposite direction.
- The sending Host fills the appropriate credentials from the supplied hint; the
  receiving Host handles verification. Reply authority is scoped to the interaction
  protocol rather than granting reciprocal authority for the original operation.

This preserves the proposed single `ActorHost.send!(Envelope)` boundary: Host owns
credential preparation and delivery, while actor helpers own message construction
and interaction threading. Implementing that actor-side change does not require
designing the entire Host authorization subsystem first.

## Agreed: First Actor-Side Increment (2026-09-14)

Vyzo authorized updating ActorHost, actor state, interaction primitives and the
message envelope for the discussed reply-protocol design, with adjacent std/actor
documentation and tests. Additional requirements:

- `ActorHost.lookup` returns `(Maybe Peer)`, not `(Maybe Handle)`.
- Add `ActorHost.actors`, returning the locally known actors as a list of Peer.
- Add `register-actor!` in the state module. It registers a supplied public name
  through the available actor host, or returns #f when there is no host so the actor
  can also operate in-process. Host discovery uses the nullable actor-local-host?.
- Keep Host credential generation and broadcast reply collection outside this
  actor-side increment. Do not add a complete Host implementation yet.

## Agreed Refinement: Flat Envelope And Continue (2026-09-14)

Before implementing the schema, vyzo proposed reusing `Envelope.continue` for the
reply descriptor rather than deleting the slot, renaming `ReplyOption` to `Continue`,
and removing the now-thin `Options` wrapper. Expiration and message auth would move
directly onto Envelope.

Vyzo accepted this flatter representation. The shape at this discussion point is:

| Object | Fields |
| --- | --- |
| Envelope | source, dest, message, protocol, nullable Continue in continue, nullable expire, nullable message auth |
| Continue | reply protocol and optional reply authorization grant |
| AuthOption | Existing auth hint/credentials, optional nonce and signature |

This supersedes the earlier *proposed representation* that removed Envelope.continue
and retained Options.continue. It does not restore a continuation sequence number:
Envelope.protocol identifies this message's protocol, while Envelope.continue
advertises the protocol and grant for a subsequent reply. Receives still match on
the interaction protocol, not a separate sequence field.

The actor-side reply helper would carry the incoming Continue.auth into its new
message's AuthOption.auth. The sending/receiving Host authorization responsibilities
remain unchanged. No runtime schema change has been made while this refinement is
being discussed.

## Discussion: Auth Naming And The Trust Boundary (2026-09-14)

Vyzo proposes renaming `AuthOption` to `Auth`: authentication is required for
cross-host messages, not an optional wire feature. It is unnecessary for direct
in-process delivery, where actors share the process's trust and memory boundary.
The suggested name describes the authentication data rather than its optional
presence in a locally constructed envelope.

Distinguish the three stages:

- An in-process message may have no auth record; local delivery does not perform
  the cross-host authorization exchange.
- A caller-built envelope at `ActorHost.send!` may omit auth or carry an anchor/hint.
  The sending Host is responsible for producing the required credentials before
  transmitting across the host boundary.
- A cross-host received message requires valid authentication/authorization data;
  its receiving Host performs verification. In-process trust is not an exemption
  for another process reached through a Unix socket merely because it is on the
  same machine.

With the rename, `Envelope.auth` is a nullable `Auth` record in the common in-memory
representation, while `Continue.auth` remains the reply grant carried forward as
its credential hint. Nullability of the common representation does not make remote
authentication optional. No in-process sandbox or isolation guarantee is introduced.
No source/schema edits have been made during this discussion.

## Agreed: First Increment Implementation (2026-09-14)

Vyzo accepted `Continue`, the flat envelope, and `Auth`, and requested proceeding
with the actor-side increment. The current implementation is:

- `ActorHost` has name, register!, lookup, actors and send!. lookup returns
  `(Maybe Peer)`; actors returns a list of locally known Peer values. Host-level
  send-reply! and broadcast! are removed, not retained as compatibility methods.
- `Envelope` directly holds source, dest, message, protocol, nullable Continue in
  continue, nullable expire and nullable Auth. Options, ReplyOption and AuthOption
  are removed. Continue holds a protocol and opaque reply grant/hint.
- Each Scheme thread's ActorState has a lazily initialized UUID string name and
  local sequence counter. `actor-local-name` returns that stable identity;
  `actor-next-interaction-protocol!` produces `/interaction/<uuid>/<seqno>`.
  Public registration aliases do not rename that identity or replace the LocalActor.
- `register-actor!` takes a string alias, delegates through actor-local-host? when
  present, returns `(Maybe Handle)`, and returns #f without a host. Present-host
  errors propagate, including raised #f. Optional discovery does not populate the
  host cache; the existing required accessor still does.
- Actor helpers construct every reply envelope, using the advertised protocol and
  copying Continue.auth into a fresh Auth.auth hint, with no reused request nonce
  or signature. LocalActor delivery remains in-process; Handle and ActorGroup route
  through the one ActorHost.send! method. Credential work remains Host-owned.
- `->>>`/`->>` start fresh reply protocols. `-->>` advertises the next reply protocol
  and inherits the received envelope's expiration; absent expiration means no local
  wait deadline. Independent nested `->>>` calls retain their own timeout/expire
  arguments rather than automatically inheriting an ancestor's deadline.
- Receive clauses match only protocol and payload. `@continue` remains a useful
  reaction binding, now a Continue descriptor or #f, not a sequence number; there
  is no receive-side continue: filter. Protocol expressions are captured once in
  caller context before scanning, so nested protocol: @protocol is unambiguous.
  Raw mailbox values remain available for raw receive rather than failing envelope
  expiration checks.
- v0.19 documentation is adjacent to the actor source: [Host](../../../../std/actor/host.md),
  [state](../../../../std/actor/state.md), [messages](../../../../std/actor/message.md),
  [interactions](../../../../std/actor/interaction.md) and [serde](../../../../std/actor/serde.md).
  Legacy doc/reference material is untouched and will be ported separately.

This does not implement the ensemble Host, grant issuance/verification, group reply
collection, or transfer of an actor's identity to another Scheme thread. It adds no
one-shot constraint to reply protocols. Verification and pending review are recorded
in [implementation-notes.md](implementation-notes.md).

## Agreed: Documentation Review Polish (2026-09-14)

Vyzo reviewed the actor code as good and requested aligning the argument sigils
in `->` and using a consistent module documentation layout:

- The first section after the description is an exports index linking symbols
  to their reference documentation. Locally defined symbols use local anchors;
  re-exports link to their owning documentation.
- The final section is reference documentation, with one subsection per symbol.
  Interfaces, classes and structs are documented as whole entities rather than
  expanding their generated constituents. Generated procedure wrappers belong
  with their source procedure.
- Gambit extern bindings are explicitly out of scope for both the export index
  and the reference section.

Applied to the five new actor module documents and recorded in `src/std/AGENTS.md`.
Legacy `doc/reference` remains untouched. This pass uses static documentation and
whitespace checks only; builds and runtime tests remain paused during review.

## Agreed Direction: Resolver Actors And Host Registration

The next discussion concerns resolving a Handle's host DID to network addresses.
The address book remains storage for known mappings, not a discovery algorithm.
Vyzo proposes a Host-owned resolver actor, started with the Host, which accepts
a target DID and can recursively query configured resolver actor handles. Those
handles' host addresses are bootstrapped in the local address book.

Vyzo agrees that the resolver protocol should also support host registration:
a host announces its own address mapping when it starts and periodically refreshes
it while alive. A small number of resolver/registry actors is the intended initial
deployment model, including networks with thousands of hosts. A DHT is deferred,
not required by the initial resolver design. This is an architectural direction,
not a measured capacity claim or authorization to implement the entire subsystem.

Protocol details remain open. Proposed considerations for the next increment:

- Finite registration validity, bounded by registry policy; refresh before expiry
  with jitter. Preserve validity through forwarded answers rather than extending
  cached data's lifetime at every hop.
- Authenticate authority to announce the named DID's mapping. Announced addresses
  remain connection candidates, subject to address policy and target-DID verification.
- Define whether an announcement replaces the host's previous dynamic address set,
  how stale updates are handled, and how dynamic entries coexist with static ones.
- Bound recursive work and detect loops; keep the resolver responsive while awaiting
  upstream replies, and avoid bootstrap resolution depending on itself.
- Coalesce concurrent lookups for a DID. Treat a miss as scoped lack of knowledge,
  not proof that the host does not exist globally.
- The address-book getter currently returns addresses without validity metadata;
  the later metadata decision below settles that the book should expose it.

No resolver messages, actor implementation, address-book changes, or Host draft
changes have been made during this discussion.

## Agreed: Timestamp-Based Registration Ordering

Vyzo rejects requiring a persistent registration counter: a host may be wiped and
reinstantiated on another machine. Registration ordering will instead use a Unix
issuance timestamp. Physical hosts are assumed to have loosely synchronized clocks
through NTP; the existing absolute-expiration model already depends on usable clocks.
Do not introduce durable counter state or require an incarnation-history transfer.

Proposed protocol rules, still to be finalized:

- Compare issuance timestamps, not expiration timestamps, when deciding which
  dynamic mapping is newer. A refresh gets a new issuance time and expiration;
  retransmission preserves the original announcement's fields.
- An identical same-timestamp announcement is idempotent and does not extend its
  validity. Conflicting contents with the same timestamp should be rejected.
- Reject issuance timestamps beyond the allowed future clock-skew window; enforce
  finite registration validity independently. Otherwise a far-future timestamp
  could suppress legitimate subsequent announcements.
- Unix seconds match the existing expiration convention; a conflicting update
  within the same second can retry at a later timestamp. Precision and the allowed
  skew remain protocol choices, not implemented behavior.
- A reinstantiated host whose clock trails the previous publisher may temporarily
  lose timestamp comparisons. Retry once its clock passes the retained issuance
  time rather than falling back to arrival ordering. NTP does not establish a
  strict causal order across machines.

This records the ordering decision only; no resolver implementation or tests yet.

## Agreed: Issuance Naming, Clock Validation And Lookup Metadata

Vyzo accepts `issued-at` as the issuance field name, accepts temporary stale-order
rejection when a reinstantiated host's clock trails its predecessor, and agrees
to reject issuance too far ahead of the registry's clock. A host with a severely
incorrect clock is not expected to function correctly with the expiration model.
The tolerance and timestamp precision remain to be selected; the earlier future-skew
check is now agreed direction rather than merely a proposed requirement.

The address book should return addresses together with metadata, including issuance
and expiration, rather than requiring the resolver to keep that information in a
separate side table. The return shape and corresponding update contract are not
yet settled. One proposed shape is a host-level mapping record containing the
complete advertised address set, `issued-at`, and `expire`, keeping registration
replacement and forwarding aligned. Per-address records are an alternative; they
must not accidentally turn whole-registration replacement into independent merging.
Static bootstrap entries still need a distinction from finite dynamic registrations.

An old issuance timestamp is not by itself invalid in a cached or forwarded answer:
an unexpired mapping may legitimately have been issued well before the current
clock-skew window. Future-skew validation and expiration checks have different roles.

Only discussion notes changed; the address-book and Host source drafts are untouched.

## Agreed Direction: Whole-Mapping Records

Vyzo accepted proceeding with a record for the complete advertised address set,
carrying `issued-at` and `expire`. The host DID is the address-book key. Dynamic
replacement must operate on the complete registration, not merge individually
versioned addresses from successive announcements. The next contract discussion
concerns static/dynamic coexistence; no interface edits are authorized by this note.

Proposed refinement to the earlier single-record lookup shape:

- Keep at most one current dynamic mapping and one separately configured static
  mapping per host. Lookup returns a list of usable mapping records, dynamic first
  and static second, omitting expired or absent mappings. This preserves metadata
  and static fallback without synthesizing a combined registration.
- Static mappings have no issuance or expiration; their absence identifies local
  configuration, not a publishable unbounded registration. The registry protocol
  requires both timestamps for dynamic announcements. Static records are not
  forwarded as dynamic registrations.
- A dynamic update atomically compares issuance and replaces only the dynamic
  record. Return the retained dynamic record so the registry can acknowledge a
  duplicate or report that a newer announcement is already stored. Conflicting
  announcements with equal issuance remain errors under the proposed tie rule.
- A separate static setter replaces configured bootstrap addresses; an empty set
  clears that static entry. Dynamic registrations cannot overwrite that entry.
- Returned records are borrowed and immutable by convention. Expiration filters
  lookup results; it must not implicitly erase the ordering state needed to reject
  stale updates. Retention and eventual reclamation of that state remain open.

These are proposed API/storage semantics, not implemented behavior. Authorization,
clock-skew and registration-lifetime policy remain registry responsibilities;
recursive discovery does not belong in the address book.

## Agreed Direction: Non-Unique Semantic Host Names

Vyzo accepted the outlined static/dynamic address-book contract and introduces
semantic host-name resolution. The DID remains the unique canonical host name;
a host may have any number of semantic names or aliases, and an alias need not
be unique across hosts. Shared aliases enable anycast rather than implying a
uniqueness constraint or broadcasting every request to all matching hosts.

Proposed integration, not yet an implemented protocol or storage schema:

- Keep DID resolution and alias resolution distinct. An alias resolves to candidate
  canonical host DIDs; selection policy chooses one for an interaction. Handle.host
  remains a DID rather than ambiguously accepting an alias. This is host discovery,
  distinct from a Handle's actor name and register-actor! aliases within one host.
- Include the host's complete alias set alongside its addresses in the registration
  snapshot, with the same issued-at and expire. A newer registration atomically
  replaces that host's address/alias claims. Removing an alias removes only this
  host's membership, never other hosts sharing the alias.
- Alias membership is a secondary index over current registrations, not a separate
  independently renewed lease. Expired registrations do not supply name candidates,
  and stale updates must not restore removed memberships. Exact book/index API
  placement is still to be settled.
- Canonical-DID authentication remains mandatory after selection. Authority to
  register one's own DID does not by itself establish permission to join a protected
  semantic service name; open versus restricted alias membership is registry policy,
  separate from uniqueness.
- Choose a canonical destination for an interaction and retain that identity for
  its routing. Anycast is not implicit failover/replay of a possibly delivered
  application message; candidate selection and retry guarantees remain separate.

Only design/handoff notes changed. No resolver or address-book source edits, builds,
tests, or new commit during this discussion.

## Agreed Direction: Alias-Bearing Registrations

Vyzo accepted the proposed semantic-name integration: registrations describe a
host's complete address and alias sets with shared issuance and expiration;
semantic lookup supplies canonical host candidates for anycast. The precise
storage API, membership policy and candidate-selection policy still need definition.

The next proposed storage increment is a passive, indexed address book:

- Name the record HostRegistration and include its canonical host DID alongside
  addresses, aliases, issued-at and expire. Self-contained records can be returned
  by either DID or alias lookup without a second lookup to recover their identity.
- Maintain the alias secondary index in the address-book implementation, in the same
  atomic update as dynamic registration replacement. Keep authorization and network
  recursion in the resolver/registry actor, not in the book.
- DID lookup returns usable dynamic/static registrations in the agreed preference
  order. Alias lookup returns usable registrations advertising that alias, retaining
  their metadata; caller policy selects canonical host candidates. A lookup is a
  snapshot, not a guarantee of subsequent reachability. Exact method names and
  duplicate-DID handling across static/dynamic matches remain API details.

Proposed bounded ordering-state retention, for a fixed maximum registration lifetime L:

- A dynamic announcement must have issued-at < expire <= issued-at + L, as well as
  satisfy the future-skew limit and be unexpired when accepted. The maximum lifetime
  is measured from issuance, not receipt, so forwarding does not restart it.
- After retaining issuance T for a DID, keep its ordering state until at least T + L,
  even if its mapping expires earlier. No earlier admitted announcement can still
  be valid beyond that horizon. Expired addresses and alias memberships do not
  become lookup results merely because ordering state is retained.
- After that horizon, ordering state can be reclaimed: older announcements fail
  expiration validation. This relies on enforcing the lifetime bound on all admitted
  dynamic records, including cached/forwarded ones. If the policy can change, retention
  must still cover the lifetime bound used for previously admitted records.

These proposals close storage questions without introducing a DHT, consensus,
durable registration counters, or a full resolver implementation. No source edits yet.

## Agreed Requirement: Persistent Address Books

Vyzo requires persistence across registry restarts and permits selecting the storage
format; SQLite is a suggestion, not a user-imposed dependency. Select SQLite for the
initial implementation rather than introducing both a dictionary backend and a
separate snapshot/journal format. This supersedes the proposed in-memory-only first
component. The AddressBook interface remains independent of storage and discovery.

Repository context inspected without execution:

- `std/ensemble/ucan/db.ss` provides SQLite owner lifecycle, statement-cache locking,
  schema-version checks, and reopen patterns using the current `std/db` APIs.
- `std/ensemble/keystore/persistent.ss` provides durable snapshot publication with
  file and directory fsync, but whole-book rewrites are a poor fit for frequent
  independent host refreshes and indexed alias queries.
- The inspected SQLite implementation does not explicitly configure WAL or synchronous
  mode. Durability settings must be chosen explicitly, not assumed from that example.

Implementation direction, with schema/API details still to be finalized:

- Persist static/dynamic registration records, their aliases, issuance/expiration,
  and ordering-retention deadlines. Keep the alias index transactionally consistent
  with its registrations. Do not discard ordering state at mapping expiry.
- Compare-and-replace a registration, update alias memberships, and retain the
  necessary ordering horizon in one transaction. A successful registration reply
  must follow successful commit; a lost reply can be retried idempotently.
- Use the database as authoritative storage, without a separate application-level
  mirror initially. Follow the existing single-owner/serialized-connection pattern;
  sharing one database among independent live registries is not implied.
- Reopen using the original absolute timestamps, not fresh TTLs. Filter expired
  registrations immediately and reclaim ordering state only after its recorded
  retention deadline. Preserve previously required horizons if lifetime policy changes.
- Use an explicitly versioned SQL schema and durable local-file settings; WAL with
  synchronous FULL is the proposed file-backed configuration. Pending lookups, live
  connections and refresh timers are runtime state and are not persisted.
- Address payload encoding must avoid coupling persistence to transient DNS caches.
  Existing tagged address text and generic serde support were inspected, but neither
  should be assumed to round-trip every constructible Address without reviewing its
  limits. SQLite's signed integer and text/NUL boundaries also need validation in
  the implementation. No specific payload codec has been implemented yet.

No database, schema file, implementation, build or tests were created during this
discussion. The SQLite choice does not reintroduce a persistent counter on publishing
hosts; their issuance timestamps remain the ordering mechanism.

## Agreed: Resolver Package And Durable Upstream Control

Vyzo considers the work sufficiently scoped for a complete implementation plan:
implement `std/ensemble/addrbook` and put the resolver/registry actor in the separate
`std/ensemble/host/resolver` package. A faster model will implement from the approved
handoff, followed by review by the main model. This request creates the plan; it
does not launch implementation or authorize new builds/tests in this session.

The resolver must retain the ability to add and remove upstream resolver/registry
Handles dynamically under a separate control authorization protocol. When asked
about restart behavior, vyzo explicitly selected persistent changes: acknowledge
after durable commit, and use startup configuration only to seed a new store rather
than restoring previously removed peers on reopen.

The consolidated [implementation plan](resolver/implementation-plan.md) specifies
the package boundaries, prospective APIs, SQLite schemas, protocol separation,
bounded recursion/coalescing, publication scheduling, tests and review gates. It
chooses a separate resolver-owned topology database rather than putting control
configuration into the passive address-book interface. Runtime peer epochs fence
late replies after removal/re-addition; removal does not recall already transmitted
requests or retroactively revoke previously cached registrations.

Concrete defaults and detailed schema/API decisions in the plan are plan-review
choices, not retroactive claims of individual approval in earlier discussion. The
production Host authentication/delivery adapter remains an explicit dependency;
trusted-local adapter tests cannot substitute for it. No allow-all production
adapter, new registration signature format, or full Host implementation is implied.

Static plan review tightened several contracts before handoff: durable reclamation
floor for clock rollback after cleanup, dynamic-only filtering before alias-query
limits, idempotent accepted acknowledgements without a racy unchanged status,
atomic topology initialization, rollback-failure owner retirement, explicit admission
scope tokens, shared-cache authorization, attempt deadlines and publication-generation
fences. These are planned safeguards, not executed test results.

## Agreed: Host Ingress Authorization And Separate Registration (2026-09-15)

During Phase 3 review, vyzo rejected the resolver-specific authorization adapter
(`ResolverAuth`, previously `ResolverAdapter`) as superfluous. The Host must
authenticate network messages, bind their source identity and contents, and authorize
delivery on the actual envelope protocol before delivering them to an actor. Actors
rely on that delivery invariant rather than calling back into an authorization adapter.
The earlier adapter and admission-scope requirements are superseded, not deprecated.

- Remove ResolverAuth, authorize-request!, authorize-answer!, ResolverAdmission and
  the associated provenance side tables and opaque coalescing-scope tokens. Do not
  replace them with another resolver authorization interface, callback or wrapper.
- Do not replace the adapter constructor argument with an explicit ActorHost argument
  or a resolver-owned host slot. The Host is implicit through current-actor-host and
  actor-local state. Use standard actor sending/reply/registration utilities. The
  Host establishes the actor context before startup; required actor-local-host access
  caches that selection. Registration must occur in the resolver actor's thread.
- In-process actors share the process trust boundary. Do not add private delivery
  evidence to defend against arbitrary Scheme threads in that same process. Another
  process, including one reached over a Unix socket, still crosses the Host boundary.
- Give registration its own independently authorized protocol, separate from queries
  and topology control. This permits narrower grants and adds defense in depth.
- Retain resolver-owned domain checks: exact request-protocol dispatch, payload/size/
  time validation, self-registration subject identity, address and protected-alias
  policy, query correlation, configured upstream trust and live membership/epochs.
  Protocol permission alone does not authorize arbitrary registration contents.
- Keep the shared discovery-cache model. Authorized equivalent root queries can share
  work without opaque authorization scopes; preserve the existing query/deadline/
  topology compatibility requirements and each waiter's limits, route and reply grant.
- Keep bounded nonblocking sending and bootstrap requirements as Host integration
  requirements, not as methods on a new adapter. No resolver reentry or network waits
  in the mailbox owner. The resolver does not own or close the ambient Host.

Concrete protocol naming for the revision:

| Purpose | Constant | Request protocol | Requests |
| --- | --- | --- | --- |
| Query | proto:/ensemble/resolver | /ensemble/resolver/v0 | !ResolveHost, !ResolveName |
| Registration | proto:/ensemble/resolver/register | /ensemble/resolver/register/v0 | !RegisterHost |
| Control | proto:/ensemble/resolver/control | /ensemble/resolver/control/v0 | !AddUpstream, !RemoveUpstream, !ListUpstreams |

Replies, including errors, still use the request's advertised Continue.protocol and
reply grant. They do not require reciprocal query/registration/control permission.
The new registration protocol does not rename the canonical resolver actor alias
actor:/ensemble/resolver, whose value remains /ensemble/resolver/v0.

Host authentication must make the source usable for domain checks. A claimed Handle,
nonfalse Auth, successful untaint or an interaction-looking protocol string alone
does not establish that invariant. Configured upstream registries may attest other
hosts' records under the existing trusted-registry model; no subject signature format
is introduced. Alias-to-actor reply identity must not be guessed from literal equality
between a public registration alias and a canonical actor name.

Vyzo requested recording this decision, static review of Phase 3 and a detailed
revision handoff for the implementation model. That discussion changed documentation
only, not Scheme/SQL code. The completed revision handoff is now retired to Git history;
findings and verification outcomes are summarized in [implementation-notes.md](implementation-notes.md).
The resolver actor, recursive lookup, publication and production Host remain outside
this revision. No build or runtime test was run in this review session.

## Agreed: Trusted Topology Storage Fault Model (2026-09-15)

Before main reviewed the completed Phase 3 revision, vyzo clarified that the topology
database is only manipulated by our code. Users or other programs manually changing
rows/schema are outside the fault model. This supersedes the earlier requirements
for hostile/corrupt-row decoding and deliberate stored-content corruption tests.
Use the same trusted-storage principle already adopted for the address book.

- Validate external configuration, seeds and mutation inputs before writing. Read
  persisted values as ordinary SQL values and reconstruct Handles without repeating
  DID normalization, scalar/NUL/UTF-8 validation, storage-type policing or self checks.
- Remove raw-BLOB TEXT casts, decode/re-encode integrity guards and repeated content
  scans from topology reads. Do not replace them with checksums, integrity-check
  passes, alternate provenance or a second trusted-data wrapper.
- Keep safe creation/opening, schema-version compatibility, expected identity and
  required SQLite durability settings. Failed initialization may legitimately leave
  version-zero storage; never silently initialize or reset an existing store.
- A valid store may be opened under changed configuration. Check the persisted peer
  count and upstream actor byte lengths against the new limits on open. Do not run
  those compatibility checks again on every lookup, or silently truncate stored peers.
- Keep transaction/SQL/IO failure handling, borrowed statement cleanup, primary error
  preservation including #f, and retirement on uncertain begin/commit or failed
  rollback. There is no change to cooperative cancellation or the commit boundary.
- Native SQL errors remain errors. Required queries must work; exhaustive schema-shape
  checks and corruption-oriented foreign_key_check scans are not needed. The current
  topology schema has no foreign-key relationships to audit.
- Retain the now-reproduced non-scalar actor INPUT validation and its regression.
  That establishes the valid Unicode actor/wire contract before writes; it is not
  permission to treat our persisted records as hostile. Keep malformed UTF-8 validation
  at actual external endpoint/wire decoding boundaries.
- Remove tests that fabricate invalid persisted rows or DROP/ALTER a valid schema to
  demand custom corruption diagnostics. Keep compatibility fixtures, real failed
  initialization, ordinary SQL failure injection and transaction-method fault tests.

The follow-up handoff recorded main's static review and precise implementation tasks;
it is now completed and retired to Git history. At that discussion point the
authorization revision was implemented, but the storage simplification and test repairs
were still pending. Main changed documentation only during that discussion.

## Phase 3 Accepted And Handoffs Retired (2026-09-15)

Vyzo accepted Phase 3 after the trusted-storage follow-up and main's final repairs,
including direct equal? comparisons for transparent Handles. Removed the completed
address-book and resolver handoff documents at his request. Their history remains in
Git; current verification and deferred work remain in
[implementation-notes.md](implementation-notes.md), and the implementation plan is
retained for future increments. This acceptance does not start Phase 4 or implement
production Host authentication/delivery.

## Agreed: Phase 4 Registry Policy And Publication Staging (2026-09-15)

Vyzo requested a precise Phase 4 implementation handoff and selected these two
previously unsettled contracts:

- Open self-registration: a protocol-authorized host may register any codec-valid
  addresses and semantic aliases for its own DID, subject to all size/time limits.
  Phase 4 introduces no protected alias namespace or extra address restrictions.
  Structural validity is not a reachability guarantee; no DNS/network probe is added.
- Dormant publication configuration: publication: and set-publication! validate and
  retain a runtime-only local template. They do not create a local dynamic record,
  announce to upstreams or schedule refreshes yet. Those effects remain Phase 6 work.
  Setter success means configuration accepted, not publication completed.

Phase 4 is the local registry actor: startup/registration, local dynamic queries,
self-registration, runtime upstream add/remove/list, membership epochs and cooperative
shutdown. Phase 5 recursive queries and Phase 6 publication are not bundled into it.
Absent upstream producers, interaction replies are unsolicited and dropped; full
in-flight correlation retirement will be tested when those producers are implemented.
Do not build an unused generic pending-job framework merely to simulate future work.

The Phase 4 handoff (since retired) supplies concrete staging choices
and acceptance tests. Preparing it changes documentation only and does not start
the implementation model, builds or tests. No commit or push is requested here.

## Agreed: Protocol Reactions And Fresh Response Subactors (2026-09-15)

Vyzo rejected the initial Phase 4 actor implementation. Its raw consuming dispatcher
and custom shutdown message are not the accepted actor integration. This supersedes
the earlier handoff's raw-loop, owner-only response and private stop-marker directions.

- Use a main actor loop with <- reactions explicitly matching each message under its
  proper protocol. Query, registration and resolver-control messages remain separate.
- Handle standard actor control under proto:/actor/control using @ping and @shutdown.
  Remove the custom resolver-stop message rather than retaining a second shutdown API.
- The standard @shutdown acknowledgement means the shutdown request was handled and
  the actor is shutting down. Its acknowledgement intentionally precedes shutdown
  logic. A remote caller needs only that acknowledgement; a local controller can join
  the actor thread to wait for actual cleanup/termination. Do not change @shutdown to
  delay acknowledgement until termination.
- Spawn response subactors in the lexical scope of the receiving reaction, capturing
  the request/reply context. Each subactor inherits the actor Host parameter and
  creates its own fresh ActorState, peer identity and sequence counter.
- A reply is not tied to one particular actor identity. Correlation is through the
  advertised reply protocol and, remotely, authorization for that protocol. Do not
  copy the parent's ActorState, impersonate the parent in response envelopes or require
  reply.source to equal the registered resolver actor merely to accept a response.
- Keep registry mutation and membership/epoch publication serialized by the main actor;
  captured response snapshots and grants can be used by response subactors. Retain
  explicit ownership and cooperative cleanup of spawned work, not forced termination.

The current Phase 4 implementation remains rejected. The previous handoff is marked
superseded pending a revised assignment incorporating these decisions and the static
review findings. This clarification changes documentation only, not actor source,
builds or test results. Phase 3 acceptance and the open self-registration/dormant
publication decisions are unchanged.

## Agreed: Wildcard Reactions, Standard Results And @spawn (2026-09-15)

Vyzo refined the Phase 4 replacement and requested an implementation-model prompt:

- Preserve the existing nonblocking meaning of literal <- else. Unhandled envelopes
  use an ordinary catch-all reaction instead, with the normal lexical reaction bindings.
- Add literal protocol: _ as an envelope protocol-pattern wildcard. It is syntax,
  not an expression to evaluate or the string "_". Exact protocol expressions keep
  their current once-only evaluation in the enclosing reaction context.
- Change @unexpected to a spliced reaction expansion: ,@(@unexpected logf) expands
  into protocol: _ followed by a payload catch-all which logs source/message/protocol
  and conditionally sends !Error "unexpected message" with -->?. Place it last.
  This replaces the earlier direction to silently discard every unhandled envelope.
- Wrap resolver RPC successes in standard !OK and failures in standard !Error so
  defcall-actor can implement the RPC interface. !Error's payload is bounded public
  text under the existing actor contract, not a nested resolver-specific wire error.
  Standard actor control responses are already wrapped and must not be wrapped twice.
- Add @spawn to gerbil/core/more-sugar as the exact body shorthand requested:
  (@spawn expr rest ...) expands to (spawn (lambda () expr rest ...)). It adds no
  supervisor, identity copying, custom state or different thread semantics. Response
  subactors use it in their receiving reaction's lexical scope.
- Core adjacent documentation does not exist here and adding any is explicitly out of
  scope for this PR. The core change is limited to the macro and existing core tests;
  actor/resolver source-adjacent docs may be updated normally.

The replacement handoff (since retired) incorporates these
decisions and supersedes the initial Phase 4 assignment. The existing source has not
yet been rewritten for them. This preparation performs no build or runtime tests.

## Agreed: Direct Implementation And spawn! (2026-09-15)

Vyzo stopped the implementation-model handoff workflow. Main now implements small
increments directly and vyzo reviews them before the next increment. The resolver
rewrite remains pending while the actor macro support is completed first.

- The body-spawning macro is named spawn!, not @spawn. Tests exposed a collision with
  the generated checked-call @spawn macro for the typed runtime spawn procedure.
  Vyzo selected spawn! as the visually distinct name. Its expansion is still exactly
  (spawn (lambda () expr rest ...)); runtime contracts and exports are unchanged.
- The wildcard uses Gerbil's unbound _ syntax marker. A lexically bound _ remains an
  ordinary protocol expression, following the existing underscore? convention.
- gxensemble is out of scope and will be replaced after the ensemble work. Tutorials
  are also out of scope; their v0.19 rewrite belongs in a future PR. Do not migrate
  their historical @unexpected call sites in this increment.
- No adjacent core documentation is added. Existing actor interaction documentation
  describes protocol wildcards and the spliced unexpected reaction.

Main completed the macro-support increment and verified it as recorded in
[implementation-notes.md](implementation-notes.md). The failed Phase 4 resolver source
is not rewritten or accepted by that verification.

## Agreed: Nonblocking Host Admission And Response Bounds (2026-09-16)

Vyzo accepted a bound on concurrent resolver response actors and clarified that a busy
reply can be sent synchronously. ActorHost.send! must be bounded local admission, not
network delivery: it cannot wait for discovery, connection establishment, socket writes
or queue space. Existing connections enqueue for writers; missing connections use a
bounded pending queue and start or reuse connection work. Full queues reject immediately
without admission; successful return is not a delivery acknowledgement. Workers discard
expired messages. The interface documents IOError for immediate capacity rejection.

The resolver's maximum-response-workers defaults to 32. The owner checks capacity before
processing ordinary requests, including mutations. At capacity it sends !Error "busy"
directly, without another worker. Standard actor controls remain available. Successful
responses capture owner-produced snapshots and spawn lexically; completed workers are
reaped and all remaining workers joined at shutdown. Busy/response delivery failures are
logged separately from request validation and storage failures.

This is a concurrency limit, not an end-to-end rate or ingress bound. Outbound Host
queues and inbound actor mailboxes are separate budgets; LocalActor delivery bypasses
Host.send!. Production Host queues and inbound admission remain later work, not an
implicit claim of the resolver worker cap.

### Refinement: Counter And Detached Responses

Vyzo replaced worker-list ownership/reaping/joining with a single spinlock-protected
counter. Reserve before processing; release on synchronous completion or failure;
after a successful spawn, the response actor decrements the counter in its own cleanup.
No list of response actors is retained. Spinlock critical sections perform only the
counter check/update, never IO or callbacks.

Shutdown does not join response actors. They use captured snapshots, not the owned
topology store, and can complete or fail independently after the owner exits. The
Host remains borrowed and can subsequently close; such delivery failures are logged
and still release the response slot. This explicitly supersedes the worker ownership
and join directions above and in historical handoffs, not local owner-thread joining.

## Agreed: Whole-Request Actors For SMP (2026-09-16)

Vyzo requested moving the whole request into spawn!, not merely sending owner-produced
replies, to permit registry-host parallelism with v0.19 SMP/M:N scheduling. The owner
now does protocol dispatch and bounded admission. Validation, AddressBook access,
result construction and reply delivery belong to the spawned handler; the existing
spinlock counter covers its entire lifetime.

Queries and registrations use the AddressBook's synchronization. A separate topology
mutex serializes membership checks, durable changes, runtime membership/epoch publication
and topology-store closure. Queries capture topology snapshots under that mutex and
release it before AddressBook work. Publication-template assignment uses the same mutex.

Shutdown marks closing and closes the store under the topology mutex, possibly waiting
for an active topology operation, but never joining handlers or waiting for ordinary
AddressBook IO or reply delivery. Waiting topology handlers reject as closed. Fatal
topology failures are recorded before releasing the mutex, wake the owner, and propagate
through local close/join even if normal shutdown is racing with the failure.

This supersedes owner-serialized request execution and the snapshot-only response-actor
description above. The bounded nonblocking Host contract, detached actors, synchronous
busy admission replies and separate inbound admission work are unchanged. SMP throughput
still needs testing on an SMP runtime; local gated tests establish concurrency behavior,
not hardware parallel speedup.

## Agreed: Host-Owned Message Size Limits (2026-09-16)

While resuming reply-size work, vyzo identified maximum encoded message size as a
shared actor-delivery concern, not resolver policy. The Host implementation will have
a configurable maximum message size and enforce it for outbound messages and before
inbound decoding. Final envelope identity and credentials are Host-owned; resolver-side
payload sizing cannot establish the final wire bound. Aggregate decoded allocation and
nesting budgets likewise remain shared Host/serde work.

- Remove ResolverConfig.maximum-payload-bytes and approximate registration-byte fitting.
  Do not replace them with resolver-specific serialization guards or busy fallbacks.
- Keep resolver domain/work limits, including per-registration sizes, field lengths,
  query result counts, upstream capacity, recursion budgets and concurrent handlers.
  Name replies return bounded subsets by record count, always with complete records.
- Keep the deterministic relay's encoded-packet cap as an independent fixture setting,
  not a resolver configuration field or implemented production Host guarantee.
- Host reply rejection does not roll back a committed registry mutation. It is delivery
  uncertainty like other send failures. The precise oversized-message failure contract
  must be settled with the Host's bounded nonblocking send implementation.

This supersedes the proposed next resolver increment for serialized wrapped-reply
bounds and the earlier plan's resolver-owned aggregate payload fitting. No Host source
implementation, default production message limit or new size-error API is selected here.

## Resolver Concurrency Reconciliation And New Handoff (2026-09-16)

The reply-source restriction in the original handoff is superseded by the delegated
reply-authority decision below; the whole-request execution and locking decisions stand.

Vyzo requested reconciling the remaining resolver design with whole-request actors,
then preparing a new implementation-model handoff under the root editing protocol.
This is a scoped return to delegated implementation, not permission to replay retired
Phase 4 assignments or launch an agent in this preparation session.

The [reconciliation](resolver/concurrency-design.md) replaces the old owner-centric
pending-RPC algorithm: each admitted request actor owns its exact downstream continuation,
bounded wait and final caller reply. The owner stays responsive; fresh actors do not
impersonate the owner or require responder actor names to equal a service alias.

Vyzo explicitly selected strict removal fencing at the cache boundary. The epoch check
and learned-answer cache writes/live reconstruction run under the existing topology
mutex. Removal and shutdown can wait for an acceptance already in progress. Ordinary
local lookups and self-registration stay outside this lock. This narrowly extends the
earlier shutdown rule; it does not authorize network waits under topology, handler
joining, a worker registry, or fatal topology retirement on ordinary cache/send errors.
A result accepted before removal can finish delivery afterward; prior cache contents
are not retroactively revoked.

The then-next Phase 5a assignment (now retired) implemented one upstream
attempt per query, validation and fenced caching. Sequential fallback, rotation,
coalescing and publication remain subsequent increments. Their reconciliation records
future review gates, especially publication capacity/scheduling and error classification
under string !Error results; it does not pretend those details were previously settled.

Static source review also identified a preexisting receive limitation: <- internally
drains expired envelopes without returning to handler-level deadline checks. The handoff
must not claim adversarial starvation safety or modify actor macros to hide that gap.
No new Scheme/SQL implementation or build/test execution occurred in this preparation.

## Agreed: Delegated Resolver Reply Authority (2026-09-16)

During the first Phase 5a review, vyzo rejected pinning a reply's source host to the
configured upstream. Secure delegation is an intentional UCAN capability, not an
exception to work around. Actor-name equality would break ordinary subactor replies;
host-DID equality would additionally break delegation to another host. Neither belongs
in resolver reply authorization.

The agreed trust model is capability-based:

- The Host issues reply authority to the selected upstream for the exact fresh
  continuation protocol. That authority permits secure delegation with attenuation.
- Host ingress authenticates the presenting principal and verifies the delegation
  chain rooted in that interaction's grant, including scope and expiration, before
  actor delivery. A delegate retains its own identity; it does not impersonate the
  upstream. An unrelated protocol permission, claimed source, nonfalse Auth or knowledge
  of the continuation string does not establish this authority.
- The resolver relies on that Host boundary, correlates the exact continuation and
  validates the complete answer. It neither pins the source actor/host nor verifies
  UCANs itself. No ResolverAuth, private provenance token or new auth API is introduced.
- The selected configured upstream Handle and captured membership epoch remain the
  trust anchor for the attempt. The delegate's identity never replaces them. Removal
  or remove/re-add invalidates old attempts before acceptance, including delegated
  replies; acceptance already completed before removal retains the existing semantics.
- This decision concerns replies to an upstream lookup. Direct self-registration still
  checks the registration subject against the authenticated source host; no delegated
  registration policy was approved here.

This supersedes the earlier expected-source-host/LocalActor restriction and the first
review's proposal to add a literal source-host comparison. Other findings remain:
missing acceptance epoch/deadline fences, broken receive patterns, unchanged forwarding
budgets/traces, incorrect cache/result/error handling, and missing downstream/race tests.

Update the active reconciliation, handoff, plan and resolver documentation together.
Tests must accept authorized cross-host delegates and reject unrelated authority at
the fixture's Host boundary, including unauthorized senders on the upstream host. Use
trusted-local authorization modeling without claiming real UCAN cryptographic coverage.
Production Host enforcement remains future work; this decision does not implement it,
repair or accept the Phase 5a draft, or authorize builds, commits or pushes.

## Agreed: Finite Static Answers And Dynamic Precedence (2026-09-16)

During source review, vyzo requested making static registrations generally available
through resolver queries, not only advertising this registry's own host. Preconfigured
registries should be useful without first publishing dynamic records for every known
host. Remote answers must nevertheless have finite leases.

Vyzo selected live dynamic precedence and explicitly confirmed that this must NOT
destroy static configuration. Precedence is a read-time selection rule:

- Keep static and dynamic records separately stored and independently inspectable.
  Dynamic arrival, replacement, expiry and reclamation must not remove or rewrite the
  preconfigured static entry. Only an explicit static-configuration mutation does that.
- For a DID with a live dynamic registration, select that whole record for the answer.
  Do not merge in static addresses or aliases it omits. In particular, a static alias
  does not match a name query when the live dynamic record for that DID omits it.
- When no live dynamic record exists, select the static entry as fallback. This keeps
  preconfigured addresses available during an outage after dynamic registrations expire.
  Raw AddressBook inspection continues to expose static configuration while shadowed.
- For a selected static entry, construct a finite dynamic wire snapshot with issued-at
  equal to the current wall-clock second and expire equal to that time plus the existing
  configured publication-lifetime, bounded by the book's maximum lifetime. Keep the stored
  static entry timestamp-free; do not persist the synthesized lease into either category.
- Preserve timestamps on actual dynamic records, including learned static-derived
  answers. Only the registry answering from its own static configuration issues a new
  lease; intermediate caches must not renew it merely because they answer another query.
- Host and name queries both follow this policy. Select at most one record per DID;
  for names, apply alias matching and the result limit after dynamic/static precedence.
  Do not filter/deduplicate an already limited raw mixed-category list and call that
  correct effective-name selection.
- Refresh still bypasses this node's local positive answers, both dynamic and static.
  Learned-answer acceptance reconstructs only validated DIDs from retained dynamic
  state; local static fallback cannot rescue a rejected or unusable downstream answer.

Issuing these answers is an assertion by the configured trusted registry, not an
end-to-end host signature or an immortal registration. Existing ordering rules remain:
newer issuance wins; equal, identical records are harmless retries; equal-issuance
conflicts are rejected. Configuration changes within one second can conflict until
a later issuance. Do not manufacture future timestamps to win conflicts. Removing or
editing static configuration affects subsequent answers; already issued leases may
remain cached until their expiration. Clock/skew and reclamation-floor policy still apply.

This supersedes earlier dynamic-only resolver lookup requirements, not the AddressBook's
separate storage categories or the finite dynamic-only wire format. Implementing bounded
effective-name selection may need a reviewed AddressBook read extension; no schema change
or destructive storage migration is implied. The current source and tests still implement
the prior exclusion rule. This entry records the decision only; builds and tests remain
deferred until vyzo's review is complete.

Implementation follow-up: vyzo subsequently requested the fix. The source now provides
opt-in AddressBook name-hosts effective: #t for bounded read-time precedence and resolver
lease synthesis without storage mutation; see the [checkpoint](implementation-notes.md#static-answers-implemented-awaiting-review-2026-09-16).
Existing wire bounds remain enforced: adding timestamps to a storage-valid static entry
can exceed its per-registration limit. Such an answer returns an explicit advertisement
error rather than truncating the entry or destroying configuration. Review and runtime
verification of these changes remain outstanding.

## Prepared: Phase 5b Sequential Fallback Handoff (2026-09-16)

After reviewing, verifying and committing Phase 5a as `1647b794`, vyzo requested the
next implementation-model handoff and plans to use a different model. Main prepared
the Phase 5b handoff (now removed; preserved in git) and a standalone launch prompt;
no model was launched and no implementation/build/test work occurred in this preparation.

The increment remains sequential upstream fallback plus a private bounded rotation
cursor, not coalescing or publication. The handoff makes the remaining details concrete
for review/launch: capture membership epochs before local IO; reserve rotation once only
for a forwarding search; spend a conservative share on each candidate visit with no
refunds; retain one fixed job deadline and a fresh protocol for each sequential attempt.
All-negative completion requires accepted negatives from every configured snapshot peer;
failures, exclusions and unsearched peers remain exhausted unless a later found succeeds.
Real storage errors terminate rather than being hidden by fallback.

The same admitted actor/reservation owns the entire search. Existing static/dynamic
precedence, finite leases, delegated reply authority, cache/removal fences, and ordinary
local completion after shutdown remain unchanged. Preparing these detailed choices is
not a claim of implemented behavior or separate approval to execute every future phase.
Default launch mode stops after code/tests/docs and static edit gates for main/vyzo review;
build/test execution needs explicit authorization.

## Agreed: Standard Error Replies Need No Text Validation (2026-09-16)

During Phase 5b review, vyzo confirmed that he had explicitly instructed the implementer
to remove resolver-specific validation of standard !Error reply text. The first-pass
review finding proposing restoration of that validation is superseded.

The !Error type already establishes a string payload. A correctly correlated upstream
!Error ends the current attempt as unsuccessful, regardless of the text's length,
emptiness or NUL content. The resolver neither
interprets that text as an error code nor reflects it to the caller. No separate UTF-8
length, nonempty or NUL check belongs in this receive path.

Maximum encoded message size belongs to the Host for all actor messages. An oversized
message can be refused there; this is not a reason to duplicate payload-size policy in
each actor. Production Host enforcement remains a separate integration prerequisite,
not a guarantee supplied by the current trusted-local test fixture.

Exact continuation correlation, Host-owned delegated reply authority, deadlines and
selected-upstream epochs are unchanged. A remote !Error permits bounded fallback and
makes the search incomplete; a local error from acceptance/answer construction still
terminates the request rather than being hidden by fallback.

Other registration/query domain limits remain intact.

## Prepared: Phase 5c Coalescing Handoff (2026-09-17)

After accepting Phase 5b at `dbc5fc4b`, vyzo requested the next implementation prompt.
Main prepared the now-retired Phase 5c handoff for root-only
coalescing in the existing request actors, then completed its static consistency review.
Vyzo may switch implementation agents in the same session; the handoff is self-contained
and the standalone launcher is optional. No agent is launched by preparing these notes.

The assignment makes the previously recorded sharing direction concrete: exact query/
deadline/topology compatibility, atomic snapshot and job admission, one leader execution,
bounded follower waits, caller-independent completion and each handler's own reply grant.
Its staging choices count the leader in maximum-waiters and all active logical lookups
in maximum-jobs, including local and independently forwarded work. Those choices are
specified for this assignment, not retroactive claims of individual design approval.

The existing topology-held send/acceptance fences remain unchanged. Completion precedes
per-caller sending and preserves raised #f. Shutdown forbids new joins without joining
handlers or discarding already-started ordinary local work; no cancellation API is added.
The handoff requires independent-query regressions to remain intentional after sharing,
and distinguishes fixture-modeled reply grants from production UCAN enforcement.

Only planning documents changed. Phase 5c source is not implemented and its tests have
not run. The default assignment stops for review after source/tests/docs and structural/
syntax checks, before builds or runtime tests; publication and production Host remain later.
## Agreed: Host-Owned Resolver Membership Policy (2026-09-17)

The Host supplies the resolver's complete upstream set on every start and owns any
upstream-count policy. The resolver validates Handles and requires static, nonempty
AddressBook bootstrap data, but does not cap membership. Runtime add/remove operations
are process-local. The Host installs static bootstrap data before membership and removes
membership before clearing data still needed by any upstream on that Host.

## Agreed: Client Console, Execution and Container Builds (2026-11-15)

The current decisions are recorded with their owning packages:

- [Client console and shell](../client/design-notes.md): outbound-only lightweight
  Hosts, client-side REPL expansion/debugging, and shell terminal handling.
- [Exec](../../../../std/ensemble/svc/sys/exec.md): program/module/subserver/container launch modes,
  optional backend support, IO, signals, managed-container composition and restarts.
- [Server lifecycle control](../server/design-notes.md#server-process-control-2026-11-15):
  restart with existing or replacement executable/installation.
- [Service inventory](../svc/design-notes.md): no separate Shell service;
  Exec supplies process and terminal operations to the shell client.

After building Gerbil, `make alpine-image` produces an Alpine execution base
and build sidecar for static project binaries. The image contains the matching
Gerbil installation, musl toolchain and development dependencies. Image building
and publication are separate, explicit steps. See the [image build guide](../../../../guide/docker.md#alpine-build-image-from-a-local-checkout).

Server deployments may be naked standalone binaries. Module execution, managed
subservers and their Podman composition are optional, advertised capabilities;
none may assume a full Gerbil system is installed on the server machine.
