# `:std/ensemble/host/resolver/resolver`

The resolver actor implementation provides a local registry and bounded upstream lookup. It starts
one hosted owner actor, registers the configured resolver alias with the ambient
`ActorHost`, answers address-book queries, accepts open self-registration and tracks
runtime upstream membership and epochs.

Connection coalescing, publication writes, announcements, timers,
production Host authentication and generic decoded-allocation budgets are intentionally
outside this module.

## Exports

| Export | Description |
| --- | --- |
| [`new-resolver`](#new-resolver) | Construct and start a hosted local resolver registry actor. |
| [`resolver-test-snapshot`](#resolver-test-snapshot) | Internal test snapshot for runtime topology, publication and lifecycle state. |
| [`resolver-quiesce!`](#resolver-quiesce) | Private borrowed-resource barrier after owner join. |
| [`resolver-resolve-host/deadline`](#resolver-resolve-hostdeadline) | Private Host lookup with a previously selected precise deadline. |

## Implementation Status

The reviewed actor core uses standard RPC results:
successful query, registration, upstream-control and private publication replies carry
`!OK value`; failures carry standard `!Error` with public string text, a named
[error code](interface.md#error-codes), and `proto:/ensemble/resolver` as the code namespace. Local RPC methods
use `defcall-actor` to unwrap successes and raise `ActorError` for error replies. They do
not raise resolver wire-error objects or recover numeric error codes from text.
`ActorError-code` and `ActorError-protocol` preserve the explicit metadata; the
exception message includes the remote message alongside caller context.

The loop uses protocol-scoped reactions, standard actor control and bounded
whole-request actors. Message-size enforcement and bounded inbound admission belong
to the future Host implementation, not a resolver-specific reply-fitting layer.

## Ownership And Actor Model

`new-resolver` borrows an `AddressBook` and the ambient `ActorHost`. It owns its runtime topology and owner actor, not a topology database.
Startup work runs inside the fresh owner actor context: the owner resolves
`actor-local-host`, obtains its local peer, admits supplied upstreams against static
bootstrap, registers `config.actor-name` and reports a tagged readiness result
before the constructor returns. Registration returns the owner's canonical Handle;
the resolver constructs and advertises its configured service-alias Handle instead.
`Resolver.handle` therefore remains stable at `Handle(host-did, config.actor-name)`.

The owner has one `<-` loop, with query, registration and resolver-control reactions
under their respective protocols. Standard `@ping` and `@shutdown` run under
`proto:/actor/control`. Correct destination routing belongs to the delivery layer,
not the resolver. The final spliced
`@unexpected` logs unhandled envelopes and conditionally replies with
`!Error "unexpected message"`; it does not mutate state. Raw non-envelope messages
are not consumed by envelope receive.

Local convenience methods enqueue ordinary actor envelopes to the owner's `LocalActor`
and wait with finite deadlines. The owner never performs nested waits or upstream sends
in Phase 4.

The owner checks the route, closing state and concurrency limit, then starts a tracked
response actor with `spawn/name`, retaining the receiving reaction's lexical context. The spawned actor performs validation,
AddressBook access, result construction and reply sending, with fresh actor identity
and inherited Host parameters. It uses the continuation protocol and grant, not the
request's proof, nonce or signature. Queries and registrations can execute concurrently;
the AddressBook implementation supplies its own synchronization.

Ordinary requests need a usable continuation and a live, bounded expiration before
processing. Missing or excessive deadlines receive `!Error "invalid request"`.
`<-` discards expired queued envelopes, and handlers recheck expiration after scheduling
and validation, including private publication updates. The upper bound allows the
integer-second ceiling used by the actor RPC helpers.

A bounded worker ledger is the sole response-capacity accounting. Admission joins
and removes dead handles under the lifecycle mutex and refuses work while the
ledger is at capacity. Finishing actors remain charged until they actually exit;
no live handler is joined on the admission path. Only the mailbox owner admits
and spawns work, and it stores each handle before processing another request or
shutdown. Joining the owner therefore fences the final handler snapshot for Host
quiescence. No separate operation counter, spinlock, or scheduler is needed.

`maximum-response-workers` defaults to 32 and must be positive. At capacity, ordinary
requests receive synchronous `!Error "busy"` before processing or mutation; no rejection
worker is spawned. Admission errors are also synchronous; errors discovered during
handling are answered by the handler. Resolver reply-send failures are logged separately
from operation failures. Standard actor-control and unexpected
reactions retain their ordinary send/error semantics.

This relies on the [Host send contract](../../../actor/host.md#actorhost): bounded,
nonblocking outbound admission, including pending connections. It bounds handler
execution, not inbound mailbox size or requests per second. Inbound admission limits
remain separate work, including direct local delivery which bypasses the Host.

## Local Query Semantics

Host and name queries can answer from static configuration with finite leases under
the agreed 2026-09-16 policy. This supersedes static exclusion. The incremental stdlib
build, 155-case focused suite and optimized test-module compile checks passed; see the
[verification checkpoint](../implementation-notes.md#phase-5a-build-and-focused-verification-2026-09-16).

For each DID, prefer its live dynamic registration as a whole; otherwise use its static
entry as fallback. This is read-time precedence only. Dynamic updates never delete or
overwrite static configuration, which remains independently inspectable and becomes
usable again after dynamic expiry. Do not merge static addresses or aliases into a live
dynamic record. For name queries, choose the effective record before matching aliases
and limiting results; a dynamic record omitting an alias shadows that static alias.
Return at most one complete registration per DID, not a limited mixture of both categories.

For a selected static entry, construct a dynamic wire snapshot with issued-at equal to
one captured current wall-clock second and expire equal to that time plus the configured
`static-answer-lifetime`. The lifetime remains bounded by the book's maximum lifetime.
Leave the stored static record unchanged and timestamp-free; do not cache the synthetic
lease back into the source book. Learned dynamic snapshots retain their timestamps when
forwarded. Existing ordering/conflict rules still apply, including same-second edits;
do not invent future issuance times to force acceptance. Removing or editing static
configuration does not retroactively revoke previously issued finite leases.

A local hit returns `resolver-result-found`. Name queries use the AddressBook's
`effective: #t` read mode to perform dynamic precedence before alias matching and LIMIT;
host queries choose the first live record from the book's dynamic-before-static order.
Raw book reads still expose both categories.

No aggregate byte estimate filters the answer or truncates a registration. Existing
per-registration wire limits still apply: timestamps add 16 bytes to a static record's
encoded size. If a selected record cannot be encoded within those limits, the resolver
returns `!Error "registration cannot be advertised"`, not a false miss or truncated
record. The static entry is left intact, even when it is valid for storage but too large
for a finite wire answer. Name queries fail the whole answer in this case rather than
silently omitting that record.

Maximum encoded message size is a Host-wide policy. The future Host must enforce it
for outbound messages and before inbound decoding, including envelope and credential
overhead. The resolver does not pre-serialize replies, fit them to a separate byte cap,
or retry an oversized reply with a smaller subset. A Host rejection is a reply-delivery
failure, not a miss or a reason to undo an already committed registration or topology
mutation. Exact size-rejection reporting under bounded nonblocking Host admission
remains Host implementation work. Direct local delivery does not use network encoding.

In the accepted local-only baseline, a miss with no configured upstreams and no refresh
request is scoped `resolver-result-not-found`. A miss with configured upstreams, a refresh
request or a trace cycle returns `resolver-result-exhausted`. Phase 5a extends that
baseline with upstream lookup and finite static answers, covered by the focused
verification checkpoint above.

## Phase 5: Sequential Upstream Search

The first implementation draft's reviewed defects and later static-answer policy are
implemented and covered by the authorized build/tests. The verification checkpoint
records the failures found and repaired as well as the final passing results.

Each incoming host or name query performs one bounded sequential search when the local
lookup misses or refresh bypasses it and forwarding bounds permit an eligible upstream.
Every attempt uses a fresh continuation
protocol allocated in the handler, an ordinary `Envelope` with the handler's own
`LocalActor` source and a standard
`Continue` reply descriptor. The Host supplies the interaction-scoped UCAN grant. The
handler rechecks the deadline, closing flag and captured peer epoch under the topology
mutex before invoking the Host's bounded nonblocking send. The handler then releases
the mutex and waits for the reply with a bounded deadline.

The reply must arrive on the expected continuation protocol with Host-validated reply
authority. That authority may be securely delegated to a fresh subactor or another
host; the resolver must not pin the reply's source actor name or host DID to the upstream.
Host ingress authenticates the presenting principal and verifies the UCAN chain rooted
in the authority issued to the selected upstream for this exact interaction, with scope,
attenuation and expiration. Unrelated protocol permission is insufficient. This is a
production Host prerequisite, not a claim of implemented UCAN ingress in this module.

The handler unwraps one standard `!OK` around `!ResolveResult` and validates every record
through `validate-resolve-result` before any cache mutation. A correctly correlated
`!Error` ends the attempt as unsuccessful. Its payload is already a string; the handler
does not check its length, emptiness or NUL content, parse it into numeric codes, or
reflect it to the caller. Encoded message-size enforcement belongs to the Host, not a
resolver error-text cap. Wrong-protocol, wrong-query-id
or invalid-host/alias replies are discarded while the original deadline remains live.

After whole-answer validation, the handler acquires the topology mutex again and
rechecks the deadline, closing flag and selected upstream's captured membership epoch,
even when a delegate delivered the answer. Under this lock it writes
each validated record through `AddressBook-update-host-registration!`, then re-reads
the live state for the final answer. Each record has its own transaction; a later
record failure does not roll back an earlier committed record. The lock is released
before the handler sends its final caller reply. This serializes learned-answer
acceptance with removal; removal may wait for an acceptance already inside the lock.
A result accepted before removal may finish delivery afterward.

The candidate snapshot captures all sorted upstream Handles and epochs under the topology
mutex before local book IO. Trace members and self are excluded from selection, but
remembered when deciding whether a negative answer represents a completed search. After
an actual forwarding search is admitted, a private process-local cursor rotates the
eligible snapshot once under that mutex. The cursor is normalized against the current
eligible count and advances once per search, not per peer or local hit. It is neither
persisted topology nor part of the public resolver snapshot.

The request actor visits each rotated candidate at most once. With remaining budget B
and k unvisited candidates including the current one, it reserves max(1, floor(B/k))
before bootstrap or send work, forwards that share minus one, and never refunds a failed
reservation. Siblings keep the original query ID, key, limit and once-extended trace,
decrement the original hop count once, and clear refresh. The original query deadline is
never renewed; each attempt receives its own rpc-timeout-capped precise deadline and
wire expiration.

An accepted found result returns immediately without querying or merging later peers.
An accepted not-found continues and counts as a completed peer-negative. Missing
bootstrap, stale membership, admission/transport failure, timeout, malformed-only or
correlated error replies, exhausted results and acceptance rejection make the search
incomplete but do not prevent a later found result. Exhausting the immutable snapshot
returns not-found only when every configured snapshot entry was eligible and completed
with an accepted negative; excluded, unavailable, failed or unsearched entries make the
final result exhausted. A local `!Error` returned while constructing the accepted answer
terminates the request unchanged, as do raised AddressBook failures through the existing
request-error mapping; neither is converted into another peer attempt.

The handler captures its start time before request validation. The query deadline is
bounded by that start plus maximum-query-duration and the incoming expiration; the
attempt deadline additionally respects rpc-timeout. Only wire expiration is rounded
up, never beyond the original envelope. Send admission, receive iterations and cache
acceptance use the precise deadline. Already-started storage can finish late and retain
committed writes, but cannot produce a late found result. Ordinary local hits and
bootstrap reads also recheck time after book IO.

Whole-answer validation is isolated from storage and transport: decoder/domain errors
discard a reply without ending the wait. A registration conflict or book admission
violation during one validated update ends the attempt as exhausted. Genuine storage
failures, including raised #f, retain the ordinary request-error mapping and do not
retire topology. Reconstruction reads only DIDs in the validated answer, filters static
or expired state, and rechecks alias membership; unrelated local alias hits cannot
substitute for a rejected or stale learned answer.

The receive loop consumes unrelated messages without replying. Discarded replies are
logged at debug level with a reason, upstream/epoch, source and actual/expected protocol;
Payloads and credentials are omitted. Logging is assumed not to raise in a viable process;
the resolver does not wrap logging calls in defensive exception handlers.
The existing actor macro
can internally drain expired envelopes without returning to the handler; an unbounded
expired ingress stream remains an actor/Host follow-up, not a solved starvation bound.
[lookup-test.ss](lookup-test.ss) adds multi-host routing, explicit trusted-local delegation,
bounded packet observations, storage faults and cooperative race tests. It does not
provide production UCAN verification. The accepted Phase 5a checkpoint passed 25 cases;
Phase 5b adds authored fallback, budget, rotation and retired-continuation regressions
plus review-repair cases for returned local errors, real receive timeout, fixed deadlines,
concurrent and topology-normalized rotation, first-found termination, snapshot churn,
acceptance rejection, terminal storage faults and shutdown between attempts. They require
a review-authorized run; the current test-only follow-up passed 37 isolated lookup cases
twice and 167 focused cases, plus the four optimized test-module checks. The fixed-deadline
regression observes two sequential real receive timeouts, gates the third candidate's
bootstrap read, then releases it after the original caller expiration and checks that no
third request or cache write occurs. The shutdown-between-attempts setup waits for its
control handler's reservation to be released before starting the capacity-one query.
Static answer coverage checks finite leases, non-destructive precedence, alias shadowing,
expiry fallback, unchanged learned leases and the timestamp-size boundary. AddressBook
tests separately check effective selection before LIMIT and preserved raw reads.

## Independent Queries

Resolver requests are not coalesced. Each root or forwarded query owns its original
query ID, result limit, trace, hop/budget bounds, deadline and reply context. Normal
requests select local effective records first; refresh skips that selection. Downstream
search is sequential against one captured topology/epoch snapshot, with positive caching.
There are no job registries, subscriber waits or separate discovery actors.

Hosts are expected to coalesce connection attempts for each peer and issue one query to
their own local resolver. Cross-Host traffic arriving at shared registries is forwarded
traffic. The former root-only sharing mechanism did not combine that traffic and has been
removed. Request-handler admission remains bounded by maximum-response-workers. Close
joins only the owner; handlers observe closure at existing downstream fences or finish
already-started local work. Host uses the separate private handler barrier before
releasing dependencies. No IO interruption or public close-semantic change is added.

## Query Diagnostics

Source `/ensemble/host/resolver` emits structured debug events for query start, local lookup
versus miss/refresh, upstream attempts, missing bootstrap, transport refusal, receive timeout,
retired membership/deadline, discarded replies, upstream acceptance and query completion.
Busy/closed admission and expired-reply suppression are also logged.

Query start, lookup-path, completion and failure records include explicit `host` and `name`
fields (the inapplicable field is false) for hotspot analysis. They include the caller's
`query-id` and a per-request `worker` identity; join attempt events by worker when callers
reuse query IDs. Start records include source, resolver, work bounds and precise deadline;
completion records include status, record count and elapsed seconds. Completion describes
lookup work, not proof of successful reply delivery. Upstream events include selected peer,
membership epoch, remaining budget and/or continuation protocol as applicable.

Enable DEBUG for this source and ensure the system and desired sink also allow DEBUG.
For a process-wide diagnostic run, `GERBIL_LOG_LEVEL=DEBUG` enables debug logging at startup.
Registrations, addresses, reply grants, credentials and upstream error text are not included
in these query events. DIDs and aliases are intentional diagnostic data: protect access to
logs and enable debug selectively on high-volume deployments.

## Registration Policy

Registration uses `/ensemble/resolver/register/v0`. The resolver trusts Host ingress to
have authenticated the message source and authorized the registration protocol. It then
enforces the Phase 4 open self-registration rule: a `Handle` source may register only
its own host DID, and a `LocalActor` source registers this resolver's local host DID.
All codec-valid addresses and aliases are allowed for that DID subject to the existing
shape, size and lifetime limits. There is no protected alias namespace, address class
restriction, DNS probe or reachability test in this phase.

The address book is authoritative for dynamic retention. The resolver acknowledges only
accepted, newer retained content is stale, and equal-issuance content conflict returns
`!Error "conflict"`.

## Upstream Control And Epochs

Control uses `/ensemble/resolver/control/v0`. New additions are validated against static,
nonempty local bootstrap data before runtime mutation. Dynamic-only bootstrap data is not
sufficient. Duplicate additions do not repeat the bootstrap check. Upstream-count policy
belongs to the Host; the resolver does not impose a membership-count limit.
Duplicate additions and absent removals
are idempotent and do not change the topology revision or epochs. Actual add/remove
operations publish the runtime set and then reply with the complete sorted upstream set.

A topology mutex serializes membership checks, bootstrap admission, runtime mutation,
membership/epoch publication and shutdown fencing. A handler
rechecks closing state and expiration after acquiring this mutex. Lock order is topology
then lifecycle; local admission and close never wait for topology while holding the
lifecycle mutex. Reply sending happens after releasing the topology mutex.

Each runtime membership receives a process-local epoch. Removing and re-adding the same
`Handle` gets a new epoch. Epochs are process-local because pending work does not survive
restart. During sequential search, even authorized delegated replies must pass the
selected upstream's epoch fence. Unsolicited replies reaching the owner retain its
unexpected-message reaction; attempt handlers consume unrelated envelopes without replies.

## Incoming Publication

The resolver accepts finite `!RegisterHost` requests on the registration protocol.
Outbound lease preparation, targets, retries and refresh scheduling belong to a separate
Host-owned publisher; the resolver retains no desired template or publisher state.

## Close And Failure Behavior

`Resolver.close` is cooperative and idempotent. It stops new local-call admission under a
short lifecycle mutex, enqueues standard `!Shutdown` to the owner and joins the owner
thread unless called from the owner itself. The early acknowledgement is consumed after
joining rather than left in the caller's mailbox. Concurrent closes join the same owner.
Remote `shutdown-actor` receives the standard early acknowledgement. The owner fences
topology state under the topology mutex, so local close can wait for an already executing
topology operation to finish. Handlers waiting
to enter that section reject as closed. No request actors are joined. In-flight
AddressBook work and reply delivery may complete or fail independently after the owner
exits, including if the borrowed book or Host is subsequently closed. The owner does
not close either borrowed resource. Host composition adds an explicit second boundary:
`resolver-quiesce!`, called after owner join, joins every retained response actor through
its reply/cleanup path before Host releases the book/context. Remote replies can fail
normally after Host admission stops; LocalActor shutdown and replies use direct mailbox
delivery. Quiescence is cooperative and may wait for synchronous book work.

Startup failures are reported through a standard readiness Completion; the constructor joins
the failed worker and re-raises the original value, including `#f`. Unexpected owner
failures after readiness mark the instance closing and
propagate through later owner joins. Requests queued but not yet dispatched may time
out; the resolver does not maintain a duplicate list of pending local envelopes or
send cleanup replies to them. New local calls after closing still raise `Closed`.
A primary failure, including
raised `#f`, is preserved if cleanup also fails; a standalone close failure propagates.
Ordinary lookup/registration failures are returned to their callers without poisoning
topology state.

Worker, delivery and cleanup exceptions are logged at debug level; the fatal event
that exits the reaction loop is logged at error level. Resolver actors
inherit `dump-stack-trace? #f`, suppressing automatic console dumps without changing
the caller's setting or a process-wide exception hook. Fatal owner failures are still
raised for local joins; logging does not turn failed shutdown into success.

## Reference

### `new-resolver`

```scheme
(new-resolver book (config (ResolverConfig))
                upstreams: (upstreams [])) => Resolver
```

Start a local resolver actor. `book` is a borrowed `AddressBook`; callers must keep it
open until after resolver shutdown. `upstreams:` must be supplied on every start as a
proper list of `Handle` values. The constructor normalizes, admits and deduplicates those
seeds while retaining the first occurrence. Runtime add/remove changes are not persisted.

The returned `Resolver` supports `peer`, `handle`, `resolve-host`, `resolve-name`,
`add-upstream!`, `remove-upstream!`, `upstreams` and inherited
`close` from `:std/ensemble/host/resolver/interface`.

### `resolver-quiesce!`

`(resolver-quiesce! resolver) => void` requires that the owner is already stopped.
It rejects entry from the `resolver` role of the shared
[`host-thread-key`](../thread.md#host-thread-key), set by owner and response actors.
It joins all retained handlers, attempts every join even after failure, clears the
bounded ledger and rethrows the first failure including raised `#f`. Calls from a
resolver worker are rejected. It does not send shutdown or close borrowed resources,
and is not part of the public Resolver interface/facade. Host invokes it even when
its preceding owner join reported a failure.

### `resolver-resolve-host/deadline`

`(resolver-resolve-host/deadline resolver host deadline) => ResolutionResult` is the
private Host entry for an already-selected precise absolute deadline. It uses the same
request, validation, actor RPC and cache engine as resolve-host, without rebasing a
relative timeout. It validates remaining time against maximum-query-duration and rounds
only the wire expiration upward; Host selects a deadline no later than the original
integer envelope expiration. Public lookup signatures remain unchanged.

### `resolver-test-snapshot`

```scheme
(resolver-test-snapshot resolver) => list
```

Internal test seam returning the concrete actor's handle, peer, sorted upstreams,
epoch alist, revision and lifecycle booleans. It is exported only
from the implementation module for deterministic Phase 4 tests and must not be
re-exported by a future public facade.
