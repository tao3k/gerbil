# Host Outbound Sender

## Overview

`:std/ensemble/host/sender` is the private per-peer outbound worker implementation.
The owning [Host](../host.md) admits work and runs the shared scheduler; the concrete
state is in [base](base.md). Neither workers nor state helpers are public facade API.
The same worker handles actor delivery and connection-only keepalive recovery.

```scheme
(import :std/ensemble/host/sender)
```

### Ownership

One sender per canonical peer owns FIFO processing, at most one current envelope
and its cached [ActorOutput](output.md). A worker parked with reusable output waits
on the bounded Channel. Host close and exact stream-close notifications use
limit-bypassing control wakes. Nonblocking selection and admission share the Host
mutex. A blocking dequeue retains ownership of its returned item and revalidates
state under that mutex before processing; it is not permission to publish on a
retired stream. Scheduler queue purging excludes an outstanding blocking dequeue.

The worker is actor-backed and does not register as an application actor. Its local
resolver RPC uses direct LocalActor delivery. Ordinary remote resolver requests originate
from resolver response actors and reuse the same Host admission/sender machinery. Cleanup
ends with `done?` publication and a scheduler wake; no further Host/context/book
access follows. The scheduler joins before clearing its handle or starting another
worker for that record. Empty cooldown history has no dedicated worker, connection,
stream or compression/message-controller buffers.

### Recovery Policy

One Host attempt includes optional address discovery and all Network endpoint and
credential fallback. Connection reuse precedes local AddressBook reads; a usable local
address list bypasses discovery. A cycle may discover only once, with an absolute deadline
bounded by ResolverConfig.maximum-query-duration and the initiating envelope when present.
Tails do not reset it. Successful publication resets discovery eligibility with the attempt
budget, so a later cycle on the same sender may discover again. Lookup executes
outside the Host mutex; after return, exact record/worker
ownership, Host state, remaining lifetime and live work fence the dial handoff.

Discovery uses existing resolver validation and cache writes, not a second cache. Found
results provide addresses. Not-found/exhausted, timeout, invalid results and storage/RPC
errors are terminal for the cycle, even if an underlying exception has a transport-like
type or a stale-resource callback races with lookup. An internal HostDiscoveryError marks
that provenance. Transport retries afterward read the book rather than requerying.

One Host transport attempt includes all Network endpoint and credential fallback. A cycle
defaults to three attempts, with initial retry bases 0.25 and 0.5 seconds. Continued
failures double the base to its configured cap and select uniform jitter from
`[base/2, base]`. New arrivals do not reset attempts or selected deadlines.

Setup timeout and explicitly classified transient connect errors can retry.
Authorization, admission and resource-limit failures end the cycle. Raw Timeout,
arbitrary IOError and unclassified exceptions are not assumed transient.
Separately, exact close observations can prove an operated-on cached resource stale;
replacement remains within the budget. A stale callback cannot invalidate its
replacement, and policy/classified nontransient failures remain terminal.
When a failed-publication cycle still has live queued work, observing stale output
before selecting the next current item uses the same budgeted retry delay as observing
it after selection. Empty idle retirement does not schedule a reconnect.

Terminal failure/exhaustion atomically detaches the current/queued failed batch,
installs a fresh bounded channel and fixes cooldown before notification or cleanup.
Arrivals afterward belong to the fresh queue and cannot move that deadline. The
old worker remains charged until cleanup and join complete, even if cooldown has
already elapsed. Detached batches are built in FIFO order with `with-list-builder`,
not cons/reverse. Their temporary coexistence with a fresh queue is not a bound on
arbitrary envelope object-graph heap.

Cooldown defaults to 5/10/20/40/60 seconds without jitter. Empty queues retain history.
Cooldown expiry resets the attempt budget but not the retry base or cooldown
progression. Successful publication or five continuous minutes of confirmed keepalive
readiness resets all backoff. Connection-only setup finishes its attempt cycle without resetting
retry/cooldown history; stream establishment alone does not reset history. The shared
scheduler starts an eligible peer only for live work. Under pressure, empty inactive history with no owned
resources or keepalive interests may be evicted after its cooldown deadline.

Expiration is never refreshed. Retry waits remove expired current/queued work and
stop without live messages or keepalive interest. Already-started Network connect/open
operations may finish under their own budgets; live work is checked before the next setup stage,
output allocation, preparation and publication. No asynchronous per-message
cancellation, unchanged-authority retry or new credential-refresh policy is added.

A preparation failure with reusable output affects only that envelope. Successful
authorization preparation is retained for the same current envelope across prepublication
stream replacement: its consumed hint is already wire credentials, not a fresh hint.
Settlement or expiry clears that preparation state before another item is selected. Once
publication starts, failure is uncertain: settle current exactly once without
replay, retire output, and recover only untouched live successors. `sent` means
local output completion, not application delivery or acknowledgment.

### Peer Keepalive

The bounded peer record holds pending requests and independent active Closer handles.
With no actor messages, the worker calls connection setup without opening an actor
stream. Successful Network.connect! confirms readiness and attaches renewable policy;
only then are pending Completions posted. Incoming open notifications alone do not
establish readiness. The confirmed keepalive connection is separate from the actor
output reference, so output cleanup cannot discard peer interest.

Initial terminal failures/exhaustion fail and remove pending requests. Active handles
survive and cause another cycle after cooldown. An exact connection-close callback
clears readiness and wakes the worker/scheduler. No worker is retained solely for a
healthy connection, and no separate cooldown timer exists. Last release stops future
recovery when no messages remain, allowing an already-started Network operation to
finish normally. Peer interests prevent capacity eviction and connection idle retirement,
while actor-stream idle retirement remains independent.

### Cleanup And Diagnostics

Output is aborted before wrapper release. Once ActorOutput construction begins,
its ownership contract includes failure cleanup; the sender does not repeat that
constructor's cleanup. An open stream not transferred to ActorOutput remains the
sender's cleanup responsibility. Unexpected output-cleanup failures are retained
for a close owner that captures the worker; expected abort-related Closed and
ordinary delivery failures are not Host-close failures. As before, completed/reaped
delivery work does not create a lifetime history of close failures.

Shutdown abandons pending work without late error replies, including fresh cooldown
arrivals. Retry waits are wakeable and guard mutex ownership on exceptional exit.
Idle retirement never establishes a connection without messages or keepalive interest.

The shared `/ensemble/host` logger records attempts, retries/replacements, exhaustion,
cooldown transitions and reset at debug level with peer/stage/attempt/bounded reason.
Full envelopes remain structured verbose fields, with distinct uncertain-publication
records. Exceptions are formatted inside lazy logging macros. See the
[sensitive-data warning](../host.md#diagnostics).

## Exports

| Binding | Purpose |
| --- | --- |
| [`host-sender-connect`](#host-sender-connect) | Look up a connection to a peer. |
| [`host-sender-establish!`](#host-sender-establish) | Attempt to establish a connection and optionally open an actor stream. |
| [`host-sender-retryable?`](#host-sender-retryable) | Decide whether a setup failure permits another attempt. |
| [`host-sender-thread`](#host-sender-thread) | Deliver queued messages and maintain connectivity for one peer. |

## Reference

### Procedures

#### host-sender-connect

```scheme def
(def (host-sender-connect (self : local-host) (record : host-sender))
  => Connection)
```

Uses the canonical-peer connection index in expected O(1) time. The index includes
inbound connections without sender records. Empty-address Network.connect! still
owns readiness and renewable-policy attachment, outside the Host mutex. A genuinely
new connection uses current usable HostRegistration addresses, then bounded resolver
discovery on a miss. No duplicate Network election/fallback/renewal state machine or
special resolver capacity is introduced. Full admission is an ordinary failure. Required
static upstream bootstrap prevents discovery from depending on its own queried sender.

#### host-sender-establish!

```scheme def
(def (host-sender-establish! (self    : local-host)
                            (record  : host-sender)
                            (stream? : :boolean := #t))
  => (Values :symbol :t))
```

One setup attempt. With `stream? #f`, returns `connected` and the confirmed Connection
without opening an actor stream. Pending-open ownership is reserved before callbacks,
so exact closure between the open callback and open-stream! return cannot be overwritten
as live. Statuses are `ok` with owned ActorOutput, `retry` with a classified setup
failure, `stale` for an observed closed/retiring resource, `failed` with the original
terminal exception, `empty` when live work expired between stages,
or `terminal` when Host stops the worker.

The sender opens a connection-linked actor stream on the renewable connection. One
OPEN offers the eligible proofs together. The peer selects the longest proof
it trusts, which can expire before the connection lease. Network looks for fresh
authority before that stream expires. If the peer refuses OPEN, a request with
a reply continuation carries the refusal back to the caller, where the agent
can obtain a grant before retrying.

#### host-sender-retryable?

```scheme def
(def (host-sender-retryable? (failure : :t))
  => :boolean)
```

Returns true for Network EstablishmentTimeout, or an EstablishmentError with code
`connect` whose SocketConnectError cause has errno ECONNREFUSED, ECONNRESET,
ECONNABORTED, EHOSTUNREACH, ENETUNREACH, ENETDOWN or ETIMEDOUT. It does not inspect
exception messages or treat raw IOError/Timeout as transient. Resolver and TLS
negotiation codes are not on this Host retry whitelist.

#### host-sender-thread

```scheme def
(def (host-sender-thread (self : local-host) (record : host-sender))
  => :void)
```

The joinable worker body. Selects live FIFO work, establishes/replaces output within
the budget, prepares credentials, and handles ActorOutput's explicit outcomes.
Consumed current ownership survives blocking waits and is cleared on settlement,
never replayed after uncertain publication. Errors use the captured local reply
target and original lifetime. Sender loops are tail-recursive; finishing publishes
completion for the scheduler/close owner instead of deleting replacement ownership.
