# Host Base

`:std/ensemble/host/base` is a private module holding the Host implementation's
shared concrete types and utilities. It exists so the owning
[Host](../host.md) and its implementation modules (like the outbound
[sender](sender.md)) can share state representations without import cycles or
forcing everything into one module. It is not exported through the public
facade and does not own workers or perform routing itself.

## Exports

| Export | Kind | Meaning |
| --- | --- | --- |
| [`host-entry`](#host-entry) | final struct | Application registration and shadow ownership. |
| [`host-reader`](#host-reader) | final class | Inbound reader, activity and cleanup/join ownership. |
| [`host-activity`](#host-activity) | final class | Exact-connection activity and retirement claim. |
| [`host-handler`](#host-handler) | final struct | Protocol registration and optional expiration. |
| [`host-handler-task`](#host-handler-task) | final class | Owned stream/notification callback and join state. |
| [`host-outbound`](#host-outbound) | final struct | Queued envelope and captured local error target. |
| [`host-sender`](#host-sender) | final class | Bounded peer queue, recovery history and sender/output ownership. |
| [`host-keepalive`](#host-keepalive) | final class | Independent peer interest and initial readiness completion. |
| [`host-has-keepalive?`](#host-has-keepalive) | procedure | Test pending or active peer interest. |
| [`host-complete-keepalives!`](#host-complete-keepalives) | procedure | Complete pending requests on confirmed readiness. |
| [`host-fail-keepalives!`](#host-fail-keepalives) | procedure | Remove failed pending requests or invalidate all interests. |
| [`host-reset-recovery!`](#host-reset-recovery) | procedure | Reset the peer's full retry/cooldown history. |
| [`local-host`](#local-host) | final class | Host registry, connection index and lifecycle state. |
| [`actor-host-facade`](#actor-host-facade) | final class | Borrowed ActorHost view. |
| [`network-control-facade`](#network-control-facade) | final class | Borrowed network inspection and outgoing stream control. |
| [`host-network-monitor`](#host-network-monitor) | final class | Private NetworkMonitor view. |
| [`spawn-host-thread`](#spawn-host-thread) | procedure | Spawn an actor-backed, debug-wrapped worker. |
| [`host-check-live!`](#host-check-live) | procedure | Reject a closed Host. |
| [`host-error-envelope`](#host-error-envelope) | procedure | Construct a fresh nonrecursive error reply. |
| [`host-deliver-error!`](#host-deliver-error) | procedure | Best-effort direct local error delivery. |
| [`host-thread-key`](thread.md#host-thread-key) | re-export | Shared non-inherited worker role and close guard. |
| [`host-sender-wake`](#host-sender-wake) | value | Channel control wake. |
| [`host-idle-timeout`](#host-idle-timeout) | value | Fixed five-minute idle interval. |
| [`host-clock`](#host-clock) | procedure | Exact representation of absolute Unix wall time. |
| [`host-capped-double`](#host-capped-double) | procedure | Double a finite backoff up to its configured cap. |
| [`host-retry-delay`](#host-retry-delay) | procedure | Uniform bounded retry jitter. |
| [`host-purge-queue!`](#host-purge-queue) | procedure | Drop expired queue entries while retaining FIFO. |
| [`log`, `log.debug`, `log.verbose`, `log.error`](#log) | logger/macros | Shared Host diagnostics. |

## Shared State

Behavior contracts for the types and the queue bound live with their users;
see [Host](../host.md) and [sender](sender.md).

The connection index is protected by the Host mutex and is independent of outbound
sender accounting. Open callbacks populate it before Network ready publication;
close callbacks remove an entry only if its exact Connection still matches. It
neither reserves a sender slot nor grants readiness/authorization beyond Network's
own contracts.

## Reference

### host-entry

Application thread, canonical name, local peer, aliases and optional shadow thread.
Supervised entries additionally carry visibility, a name reservation, and the child's
captured failure. They remain hidden until the supervisor publishes readiness. The same
shadow joins ordinary and supervised actors; supervised retirement additionally clears
the exact reservation peer and notifies its owner after cleanup. Ordinary registration
does not own the application thread's lifetime. Registry mutations use the Host mutex.
Generated type/accessor bindings are grouped with the keyword-constructed struct.

### host-reader

Exact inbound Stream, joinable reader and recorded failure. Remains charged until
owned input cleanup and join complete, independently of Network close notification.
The connection reference, activity timestamp, validated-dispatch pin and retirement
flag coordinate idle policy under the Host mutex. `done?` is published only after
cleanup; the worker performs no further Host/dependency access afterward.

### host-activity

An exact Connection, last actor-message activity time and an idle-retirement claim.
Stored separately from the canonical-peer reuse index, so late closure of an older
connection cannot remove replacement ownership. Pending application opens and live
application streams are counted on this same record and exempt only the connection
from idle retirement. Open cleanup and exact backend close notifications release
these interests under the Host mutex. No renewal/lease state is duplicated.

### host-outbound

An owned Envelope and nullable captured LocalActor for deferred failure delivery.
Capturing the target prevents later alias rebinding from redirecting its error.

### host-sender

Canonical peer, bounded channel, queued count/next expiry, current envelope, worker
and completion flag, exact connection/stream/output references, observed close flags,
activity time, pending/active keepalive table, confirmed keepalive connection and
continuous-readiness timestamp, attempt budget, once-per-cycle discovery flag and retained retry/cooldown state. Keyword construction
initializes empty ownership and history. The sender owns output use and cleanup;
admission, callbacks and scheduler coordinate shared state under the Host mutex.
`waiting?` covers an outstanding blocking dequeue: its consumed item remains charged
until the worker reacquires the Host mutex, and the scheduler must not purge that queue.

### host-keepalive

Owning local-host, peer record, standard Completion for the initial request, and active/
closed flags. Host implements only Closer on this type. Membership and flags belong to
the Host mutex; callers wait on Completion outside that mutex. Completed handles remain
in the peer table until release or aggregate shutdown. They own no stream or worker.

### host-has-keepalive?

Takes a peer record and returns whether its interest table is nonempty. Includes pending
requests and already returned handles. Requires the Host mutex.

### host-complete-keepalives!

Takes a peer record, marks pending interests active and posts each Completion once.
Requires the Host mutex and confirmed Network readiness with renewable policy attached.

### host-fail-keepalives!

Takes a peer record, failure and optional `all?: #f`. Removes pending interests and posts
the failure to their Completions. Active handles survive ordinary recovery failure;
`all?: #t` also invalidates them for shutdown or scheduler failure. Requires the Host
mutex. Collects removals before mutating the table.

### host-reset-recovery!

Takes a peer record and HostConfig. Resets attempts, discovery, retry base/deadline and
cooldown history. Called under the Host mutex after successful actor publication or
five minutes of continuous confirmed keepalive connectivity. Connection-only setup
success resets its cycle's attempt count separately, preserving backoff progression.

### local-host

Concrete Host implementation state, including private resolver/policy ownership, registry, connection
index, activity records, reader/sender records, shared scheduler/CV and close completion.
Name reservations share the registry mutex. The lazy Supervisor facade and copied policy
belong to Host; stopping? prevents new supervised admission while children clean up before
ordinary Host teardown. A supervised shutdown timeout leaves closed? false and retains
these dependencies for inspection and a later close attempt.
Custom initialization installs empty tables and cached interface views; operational
implementations live in host.ss. Persistent scheduler cleanup failure is retained
directly, with `#f` meaning no failure, without a completed-worker history list.

### actor-host-facade

Holds its local-host and implements only the borrowed ActorHost view. Its operations
are installed by host.ss, not duplicated in this module.

### network-control-facade

Holds its local-host and implements the public NetworkControl interface. Host installs
its methods alongside the monitor and scheduler. It opens application streams through
the existing resolver and Network and exposes no component ownership.

### host-network-monitor

Holds its local-host for private Network admission/lifetime notifications. Host installs
its methods; callers are not given an owning Network through this facade.

### spawn-host-thread

Takes a symbol name and zero-argument thunk and returns a joinable actor thread.
Locals use actor slots rather than the global plain-thread table. The debug-logging
wrapper runs after worker cleanup; individual workers retain their own settlement
and failure-record responsibilities. No implicit application registration.

### host-check-live!

Takes a local-host and diagnostic context; raises Closed when the Host is closed.
Call under the Host mutex when liveness must serialize with admission or shutdown.

### host-error-envelope

Takes a local-host, request Envelope, public message string and fixnum code. Requires
the request's Continue and returns fresh Envelope/Auth wrappers, rooted at the Host
service identity, using the continuation protocol/grant and original expiration.
The error has no continuation and cannot recursively request another error.

### host-deliver-error!

Takes a captured LocalActor and error Envelope. Outside admission locks, rechecks
expiration and target liveness before direct thread-send. This is best-effort local
delivery, not remote publication or an acknowledgement.

### host-sender-wake

Control-only channel message. channel-sync bypasses the channel limit so shutdown and
stream-close wakes can pass a full data queue. Receivers recheck owned state; the wake
is not permission to publish queued work or release ownership.

### host-handler

Public StreamHandler and optional exact Unix expiration. The Host mutex protects the
protocol index and claims removal/expiration exactly once. The record has no independent
worker; the existing scheduler and admission paths enforce its deadline.

### host-handler-task

Public handler, optional public stream, event (`stream`, `expire` or `remove`), joinable
actor thread and completion flag. The Host owns the task before starting the callback;
workers acquire the Host mutex as their initial publication gate. Completion follows
callback cleanup. The scheduler joins completed tasks before releasing their accounting;
shutdown snapshots all remaining tasks and joins them before releasing dependencies.

### host-idle-timeout

The constant 300 seconds. Also the continuous keepalive readiness interval required
to reset recovery history; not a configuration knob or a wire heartbeat interval.

### host-clock

Returns the exact representation of `##current-time-point`. This prevents finite
configured delay arithmetic from overflowing through an inexact conversion; it
does not make time monotonic or change the Unix time base.

### host-capped-double

`host-capped-double(base, maximum)` doubles exact values and caps at the configured
maximum. Inputs are validated Host configuration/state, not untrusted wire data.
No uncapped exponential is computed.

### host-retry-delay

`host-retry-delay(base)` selects uniform jitter from `[base/2, base]` using
`random-real` and exact arithmetic. Host scheduler/retry CV waits are bounded to a
five-minute slice even for very large configured durations, and remain wakeable.
Network operation budgets are separate and unchanged.

### host-purge-queue!

Takes a sender record and current time. Requires the Host mutex and no outstanding
blocking dequeue. Drains the bounded Channel, drops expired messages/control wakes,
and rebuilds live FIFO order with `with-list-builder`, maintaining count and earliest
expiry. It neither clones payload graphs nor manufactures replies for expired work.

### log

Shared `/ensemble/host` logger and generated `log.debug`, `log.verbose` and `log.error`
macros, following the ensemble Network logger pattern. Disabled source levels skip
argument evaluation. Input and sender workers reuse this logger; full-envelope verbose
records follow the [Host diagnostics policy](../host.md#diagnostics).
