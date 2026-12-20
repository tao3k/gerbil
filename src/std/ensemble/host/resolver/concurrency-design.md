# Resolver Concurrency Reconciliation

## Authority And Scope

Current authority: [Coalesce Connections, Not Resolver Queries](../design-notes.md#agreed-coalesce-connections-not-resolver-queries-2026-09-17).
The resolver now uses independent request handlers with caller work bounds. All job-sharing,
subscriber-lifecycle and dedicated-discovery sections below are historical and superseded.

Latest review amendment: [Remove Discovery Admission Caps](../design-notes.md#agreed-remove-discovery-admission-caps-2026-09-17).
The former job/waiter caps and execution accounting below are superseded; response-worker
admission remains, with uncapped abandoned workers during stalled IO explicitly accepted.

Historical assignment (removed; preserved in git): Unified Root Discovery.
It reconciles the accepted key-only/dedicated-actor rules with the current uncommitted
source, including independent subscribers, cancellation/expiry publication, execution
capacity retained through worker exit and all close paths. The original Phase 5c
section and exact-compatibility handoff below are historical, not implementation authority.

Latest decision: [key-only root discovery](../design-notes.md#agreed-key-only-root-discovery-2026-09-17)
supersedes the exact-compatibility Phase 5c section below. Root jobs use configured work
bounds and independent subscriber deadlines, after ordinary local positive selection;
refresh bypasses that selection. Forwarded work remains independent. The old Phase 5c
assignment is historical. [Discovery actor ownership](../design-notes.md#agreed-discovery-actors-and-subscriber-lifetimes-2026-09-17)
is now agreed: dedicated job actors, independent subscribers, execution capacity retained
until actor exit, cooperative abandonment and closed notification on shutdown. Establish
ownership before spawn! without spawn-failure rollback; heap exhaustion is process-fatal.
The revised implementation assignment is linked above; source implementation is pending.
Existing snapshot/epoch fences remain required; topology revision no longer partitions
the root sharing index. No revised implementation is claimed here.

Prepared on 2026-09-16 at vyzo's request before a new implementation-model handoff.
This document reconciles the remaining resolver plan with the accepted whole-request
actor model. Phase 5b was accepted; the now-retired Phase 5c handoff was the next
bounded assignment, prepared for explicit launch and review. Later sections remain
design direction, not permission to implement all phases or claims of implementation.

The accepted code checkpoint is now `dbc5fc4b` (Phase 5b, sequential fallback/rotation,
37 lookup cases twice and 167 passing focused cases); `285c0de0` added the mandatory
editing protocol. The
[running notes](../implementation-notes.md) record executed tests.
The older [implementation plan](implementation-plan.md) remains useful for data and
wire contracts, but its raw owner-loop, owner-originated RPC, worker impersonation and
worker-joining directions are superseded by this document and the host design history.

Vyzo explicitly selected strict upstream-removal fencing: serialize learned-answer
acceptance, including AddressBook IO, with topology mutation using the existing
topology mutex. Removal and shutdown may wait for an already-started acceptance.
This is the one deliberate extension of the previous shutdown/locking contract.

## Execution Ownership

| Component | Responsibilities | Must not do |
| --- | --- | --- |
| Resolver owner | Protocol-scoped reactions, bounded admission, standard actor controls, fatal topology notification | Wait for an upstream, perform discovery cache IO, own a global RPC receive loop |
| Admitted request actor | Validation, local lookup, upstream attempts, reply validation, learned-answer acceptance, caller reply | Copy the owner's ActorState, release its response reservation while still doing work |
| AddressBook | Synchronized whole-registration storage, ordering, expiry/floor policy | Network discovery or topology policy |
| Topology mutex | Runtime membership/epochs/revision, send-admission fence, learned-answer acceptance fence, shutdown fencing | Network waits, receive loops, joins |
| Lifecycle mutex | Closing/closed flags and local admission | Wait for topology while held |
| Response spinlock | Check/increment/decrement active request-actor count | IO, callbacks, allocation or waiting |

Keep `spawn!` inside the original receiving reaction. Its fresh actor state supplies
the source identity and continuation sequence for downstream attempts. It retains the
original caller reaction for the final reply. A helper doing a nested receive must
not accidentally use that downstream envelope as the original reply route.

An admitted request actor may wait synchronously for an upstream: unlike the owner,
it serves only this bounded request. Its reservation covers waiting, validation,
caching, and final sending. At most one upstream attempt is live per query job.
Do not add an extra response actor or unbounded per-attempt threads.

## Correlation And Trust

Each attempt has a fresh continuation protocol, selected Handle and captured epoch,
forwarded request, precise local deadline and integer wire expiration. These values
live in the request actor's lexical attempt state. No shared pending table or owner
reply dispatcher is needed for Phase 5a.

The exact continuation routes the reply into the request actor's own mailbox. Verify
the standard `!OK`/`!Error` wrapper and the expected query result; never accept a result
merely because its protocol begins with `/interaction/`.

A correctly correlated standard !Error ends the attempt unsuccessfully. Its type already
provides a string; per vyzo's Phase 5b review decision, do not add nonempty, NUL or
resolver-specific byte-length checks. Host-wide encoded message bounds own oversized
message refusal. Do not parse or reflect the remote error text, and do not confuse an
upstream error (eligible for bounded fallback) with a terminal local acceptance error.

Vyzo's 2026-09-16 review decision replaces source-host equality with delegated reply
authority. A reply may come from a fresh subactor or a delegate on another host. Do not
compare its actor name or host DID with the configured upstream as an authorization
check. Network identity is still authenticated by Host ingress; it is not impersonated.

The Host must issue reply authority to the selected upstream for this exact fresh
continuation, permitting secure UCAN delegation with attenuation. Ingress verifies the
presenting principal, the delegation chain rooted in that interaction's grant, scope
and expiration before delivery. An unrelated protocol permission, a claimed source,
nonfalse Auth or knowledge of the continuation string is not sufficient authority.
The resolver relies on this boundary; it does not verify UCANs or introduce a new
authorization adapter, provenance token or registration signature. In-process actors
remain within the trusted process boundary; LocalActor is not proof of remote authority.

Keep the configured full Handle and epoch as the membership key, even when several
resolver aliases share a host. Re-adding a removed Handle creates a different epoch.
This selected upstream membership remains the trust anchor even when a delegate replies:
never substitute the delegate's identity or a newly added epoch. Removal/re-add must
invalidate acceptance of the old attempt, including delegated replies. Each attempt
still needs its own exact continuation and full result validation.

Use an explicit bounded receive loop rather than blindly unwrapping the first reply
with `defcall-actor`. Malformed/wrong-protocol/wrong-query replies do not end or extend
the attempt. Consume them and keep its original absolute deadline. Consume unrelated
envelopes in this temporary actor without replying to junk. Check the precise deadline
and current closing/membership state on every dispatched receive-loop iteration so
handled junk cannot restart the wait. An expired queued reply is not usable merely
because receive finds it.

There is an existing actor-layer limit to this guarantee: `<-` drains expired queued
envelopes internally without returning to a reaction. An unbounded stream of already
expired envelopes can therefore prevent the handler from reaching its checks. Phase 5a
must document this, test finite junk sequences, and not claim adversarial mailbox
starvation safety. Changing actor receive or implementing Host ingress bounds requires
a separate increment, not a private raw-mailbox replacement in this handoff.

## Send And Acceptance Fences

Snapshot immutable candidate Handles and their epochs under topology-mutex, then
release it before ordinary local AddressBook work. A snapshot is not a lease on trust.

Before each downstream send, acquire topology-mutex and recheck closing, deadline,
and the selected Handle's epoch. Admit the send through normal `send-message!` while
still holding the mutex. The Host contract makes this bounded local admission, not a
network operation. Release before any receive. This closes the check-then-enqueue race
with removal; already admitted packets are not recalled. Bootstrap addresses are read
locally, never discovered through the resolver itself. Check them outside the send
critical section, and recheck membership/deadline afterward.

Validate the entire received answer outside topology-mutex. Then acquire it and
recheck deadline, closing and epoch before any cache mutation. Under this same lock:

1. Recheck time-sensitive validity at acceptance, not merely at receipt. A now-expired
   answer yields exhausted with zero writes, not a storage error.
2. Apply validated registrations through AddressBook's normal update API. Each record
   has its own transaction; partial successful caching survives a later storage error.
3. Re-read live dynamic state only for DIDs in that validated answer. Apply the original
   host/alias predicate again. Do not substitute unrelated cached alias candidates.
4. Materialize the terminal result snapshot, or an exhausted/error outcome.

Check closing/deadline between book operations and before accepting the terminal
result. If an operation begun before the deadline finishes afterward, retain its
committed effect but do not return found on that expired attempt. No asynchronous
abort or rollback is implied. Finite deadlines bound admission/waits, not stalled
disk latency. The outer handler still drops a reply when the caller envelope expires.

Do not send the final caller reply while holding topology-mutex. Acceptance linearizes
before its release: a result accepted before removal may finish delivery afterward,
just as previously learned cache entries survive removal. Replies not yet accepted
when removal publishes must not write the cache or satisfy a query. A removed/re-added
peer's old response fails even if its DID and actor alias are unchanged.

This serializes learned-answer application with removal, not all queries. Local hits
and direct self-registration retain the existing AddressBook-only synchronization.
Holding topology while waiting for the book can delay topology operations; no hard
real-time storage latency is claimed. AddressBook must never call back into resolver
topology while holding its own lock. Preserve topology -> lifecycle ordering, and never
hold lifecycle while entering topology or book IO. Learned-answer IO and Host-send
failures do not imply divergent runtime topology and must not retire the resolver.

## Deadlines And Shutdown

Retain the plan's finite job and attempt deadlines, original wire expiration, trace,
hop count and charged RPC budget. Standard `->>>` cannot express a separately precise
local deadline and rounded wire bound; construct the envelope with the existing actor
utilities and receive until the captured absolute time. Do not change actor macros.

Shutdown stops new work through the existing closing flag, then closes owned topology
state under topology-mutex. It may wait for a learned-answer acceptance already using
that mutex, as explicitly approved. It does not join request actors. Standard remote
`@shutdown` acknowledgement remains early; local owner joining waits for cleanup.

A waiting request actor learns of removal/closing on its next receive iteration or
finite attempt timeout. Phase 5a does not add a thread registry, cancellation mailbox
broadcast or polling thread to wake it sooner. Closing/epoch checks reject any later
send or acceptance. Its reservation is released by its own cleanup. Already-started
ordinary book work and final reply delivery may finish/fail independently. Callers may
close borrowed resources after owner shutdown; detached actors must handle those
failures, not use freed topology state. Tests must release gates and join test callers
before destroying their own fixtures, without making production close join handlers.

## Static Answers And Read Precedence

Vyzo's later 2026-09-16 source-review decision supersedes static exclusion from resolver
answers. Both query kinds use a live dynamic record when available, otherwise a static
entry. This is read-time precedence, not deletion, merging or replacement of the stored
static configuration. Keep both categories independently inspectable; after dynamic
expiry, the unchanged static entry is available for fallback.

Issue a finite answer from a selected static entry using one captured wall time as
issued-at and that time plus static-answer-lifetime as expire. Do not store that synthetic
lease. Learned dynamic answers keep their original timestamps through caching/forwarding.
For name queries, choose the effective record before alias matching and limiting: a
live dynamic record that omits a static alias shadows it, and each DID contributes at
most once. The implementation adds opt-in AddressBook name-hosts effective: #t, selecting
in SQL before LIMIT while leaving raw reads unchanged. The focused build/test checkpoint
verifies this implementation; fetching a limited mixed list and then filtering is not sufficient.

Local static selection/lease construction stays outside topology-mutex, like local
dynamic lookup. Refresh bypasses both local categories. Learned acceptance retains its
existing dynamic-only reconstruction for validated DIDs; it cannot substitute local
static fallback for an unusable downstream result. Existing conflict, deadline and epoch
rules remain unchanged. See the [recorded decision](../design-notes.md#agreed-finite-static-answers-and-dynamic-precedence-2026-09-16).

## Lookup Stages

The accepted Phase 5a increment added one upstream attempt per incoming query. Candidate
snapshot order was deterministic. It used decremented hops and conservative child budget, so a
chain of nodes could recurse, but an individual node did not try a second peer.
Unsearched candidates prevented reporting a complete scoped miss. This describes the
historical stage, not the current sequential search or completion of Phase 5.

The accepted Phase 5b increment adds sequential fallback and rotation of the starting
candidate under the topology mutex. The existing handler owns all attempts; never fork a full copy of the
budget to every peer. Later additions do not enlarge an existing candidate snapshot.
The completed Phase 5b implementation contract requires: reserve one
bounded cursor position only for a forwarding search, spend a share for each visited
candidate without refunds (including failed bootstrap/admission), and aggregate accepted
per-peer negatives separately from search completeness. Local hits do not rotate;
excluded/failed/unsearched peers prevent not-found unless a later accepted found succeeds.
The running notes record its review and verification. Do not relaunch that assignment.

Phase 5c adds root-only coalescing after independent lookup behavior is reviewed.
The direction is shared logical job state, not a shared owner mailbox: one admitted
handler leads the lookup, compatible handlers wait for an immutable completion and
each replies through its own captured reaction. A job's completion excludes caller
query IDs/grants; construct each waiter's result with its own ID. No extra leader
thread or ActorState sharing is needed. Terminal failure must publish completion so
followers cannot hang if the leader raises. Each live handler keeps its response slot.
The job registry is for coalescing, not a list to join at shutdown.

Keep exact compatibility of query kind/key, limit, refresh, hops/budget, hard deadline
and topology revision; check cycles before joining. Enforce maximum-jobs and
maximum-waiters as well as the response-worker bound. The accepted Phase 5b uses only
the existing response-worker bound; those two job-sharing settings remain reserved until this stage.
The retired Phase 5c assignment specified the admission, locking,
capacity and completion rules for review/implementation. It counts all active logical
lookups against maximum-jobs, including local and independently forwarded work, and
counts the leader in the per-job maximum-waiters. Registry admission and topology
snapshot capture are atomic under topology -> lifecycle; completion/detach use lifecycle
only. Existing topology-held send and acceptance fences remain intact.

The handoff does not add a caller-cancellation API. Closing forbids joins/new jobs,
but followers await leader completion or their original deadlines, preserving detached
local-work completion after shutdown. A stalled executing leader retains its job slot.
These are prepared Phase 5c staging rules, not a claim that coalescing is implemented.

## Publication Direction

Phase 6 remains separate. The owner can maintain scheduling metadata and check due
times after reactions and receive timeouts, but must not perform publication book IO
or block waiting for receipts. It dispatches bounded finite publication work to fresh
actors. Such work uses the same send/membership and accepted-receipt fencing rules,
plus desired-template generation and announcement identity.

Retain one immutable announcement per cycle, one in-flight registration RPC per peer
epoch, bounded retry/jitter, and unchanged timestamps on retries. No persistent counter,
one sleeping thread per peer, copied owner state or forced cancellation. Shutdown
disables new scheduling; late receipts cannot restore schedules after closing/removal
or a template-generation change. No worker joins are implied.

Before Phase 6 implementation, settle the finite publication-work capacity, scheduler
wakeup/ownership details, and the initial-local-write generation fence in its handoff.
Also reconcile retry classification with the accepted string `!Error` contract: the
old plan's numeric wire-error branches cannot be copied, and arbitrary public error
text must not be parsed as a stable machine code without an explicit decision.
These are future design gates, not freedom for the Phase 5a implementer to invent APIs.
