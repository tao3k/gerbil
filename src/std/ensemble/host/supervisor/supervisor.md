# Supervisor Implementation

## Overview

`:std/ensemble/host/supervisor/supervisor` implements the borrowed Supervisor facade and
its Host-owned supervisor actor. Public contracts are in [interface.md](interface.md).

The component that starts a child can use the supervisor through a borrowed
interface. The supervisor actor retains the child state across individual
calls, including the interval between a start and an exit notification.

```scheme
(import :std/ensemble/host/supervisor/supervisor)
```

### State And Synchronization

The actor mailbox owns specifications, incarnation indexes, pending request envelopes,
restart history and lifecycle states. Application procedures never run on this actor or
under registry locks. Host owns name reservations and ordinary lifetime shadows; its
private SupervisionRegistry interface provides the only registry transitions.

A child has one readiness waiter, created with spawn-host-thread and joined before the
record can be reused. It waits on the supplied Completion's mutex/CV with a deadline and
cancellation flag. Completion has no timed cancellable wait API, so this helper reuses
its synchronization without changing or consuming the child's one-shot publication.
Cancellation wakes and joins this waiter; it never cancels the child. The flag is protected
by the completion mutex, while all other child lifecycle mutations belong to the owner.

The owner handles child shutdown deadlines in its receive loop. Host's existing shadow
provides joined exit notifications; no supervisor-specific thread polls for child death.
Exact incarnation and waiter-source checks discard stale notifications. Startup publication
checks its deadline again under the Host mutex, including time spent waiting for that lock.

Standard local envelopes and !OK/!Error carry operations and responses. Facade receive waits
use short timed slices only to detect an unexpectedly exited owner; they do not resubmit
requests or reset lifecycle deadlines. The owner remains responsive while initialization
and child cleanup run elsewhere. Automatic restart uses a supervisor-wide sliding window;
exhaustion marks the triggering child failed without changing other children.

### Subtree Ownership

A supervised-supervisor specializes the existing supervised-child record. It adapts its
initializer to the same Host reservation, launch, readiness and lifetime-shadow bridge as
ordinary actors. Each launch constructs a fresh supervisor-actor and cached facade. A
separate owned initializer actor runs application setup; its joined successful completion
posts the parent's standard readiness Completion. Failure or cancellation starts cleanup
without publishing the subtree. An initializer that has not returned remains owned.

Every owner retains its own children, restart history and shutdown order. Recursive stop
uses the private shutdown request to carry one absolute deadline through descendants;
ordinary leaves still receive standard actor-control shutdown. Completion requires both
the initializer and all child incarnations to have joined and their holds to be released.
The Host shadow then reports the subtree's exit to its parent. No second exit observer
or forced cancellation is introduced.

Unexpected owner errors enter cooperative shutdown while keeping the mailbox responsive.
A failure during startup errors the parent's Completion; a later failure sends a private
notification to the parent. The owner raises the retained failure only after cleanup,
so the parent cannot replace it while descendants still use their names or Host resources.
A further cleanup failure pauses progress for explicit shutdown retry, including
final reservation release. Inspection requests do not retry failed cleanup. This
pause is distinct from a child deadline: late joined exits can still complete a
shutdown that timed out while waiting for children.

The receive timeout handler only surrounds mailbox selection. Selected reactions
run outside it, so a registry `Timeout` starts owner-failure cleanup like other
operational errors.

A non-inherited actor-local scope marker identifies supervised leaves, initializers and
owners. Walking its immutable parent chain rejects synchronous ancestor joins before
sending an RPC. The local request also carries the enclosing child name so the
owner can reject joins through a prerequisite's transitive dependent closure.
New application threads do not inherit this ownership marker.

### Dependencies

The supervisor retains the immutable list of prerequisite names from ActorParams. Admission only allows edges
to existing specifications that are not being removed. Referenced specifications cannot
be removed; immutable edges therefore form a DAG by construction. Reachability checks
also account for stopped intermediary specifications during ordered shutdown.

The mailbox owner retains a reservation in `waiting`, with no child thread or readiness
waiter. Its receive deadline includes pending dependency waits. Readiness/exit/control
messages trigger reevaluation; there is no dependency polling worker. Launch preserves
the startup deadline established before the wait. Runtime loss uses the same cooperative
stop/join path. A mailbox-owned operation tracks the transitive dependent closure,
stops leaves first, and waits for joined exits before replacement. During restart it
starts prerequisites before dependents and completes the caller only after all are
ready. Each automatic closure restart consumes one shared budget attempt. Shutdown
timeout cancels replacement without discarding ownership. Existing Host shadows remain
the sole exit observers; there is no additional lifecycle worker or restart message.

Ordered close cancels startup/recovery work and stops live leaves concurrently.
Each wave uses `:std/struct/dag` to visit shared prerequisites once across all live
roots, retaining edges through stopped intermediaries without revisiting every
path through a reconverging graph. A joined
exit permits the next wave; acknowledgements and a stopped intermediate specification
alone do not. An expired child shutdown deadline pauses progress until explicit retry,
and each close attempt has one aggregate deadline rather than a budget per wave. During
close, inspection remains available but lifecycle mutations cannot bypass ordering.

### Logging

The `/ensemble/host/supervisor` logger emits DEBUG events for owner startup/shutdown,
child dependency waits/loss, launch/readiness/exit, stop/removal requests and automatic restarts. Child events
identify the service name and, when live, its exact peer; launch events include restart
policy and count. Startup and child failures, restart intensity exhaustion and shutdown
deadlines use WARN. Unexpected owner failure uses ERROR. Return values, run procedures
and message payloads are not logged.

## Exports

| Binding | Purpose |
| --- | --- |
| [`new-supervisor`](#new-supervisor) | Create an actor-backed supervisor. |
| [`normalize-supervisor-config`](#normalize-supervisor-config) | Validate and copy the supervision policy. |
| [`supervisor-on-failure!`](#supervisor-on-failure) | Register a failure notification for the owner. |
| [`supervisor-shutdown!`](#supervisor-shutdown) | Shut down the supervisor and wait for its children. |

## Reference

### Procedures

#### new-supervisor

```scheme def
(def (new-supervisor (registry : SupervisionRegistry)
                      (config   : SupervisorConfig))
  => Supervisor)
```

`new-supervisor(registry : SupervisionRegistry, config : SupervisorConfig) => Supervisor`.
Creates an actor-backed owner and waits for its startup completion. The owner inherits
Host parameters from its construction scope. Host caches this facade on first access;
construction does not register a public actor alias. Returns no Closer capability.

#### normalize-supervisor-config

```scheme def
(def (normalize-supervisor-config (config : SupervisorConfig))
  => SupervisorConfig)
```

Validates positive finite durations, a nonnegative fixnum restart limit and the shutdown
order, then returns an owned policy snapshot with exact durations. Host construction and supervisor creation
share this validation. This helper is private to the implementation modules.

#### supervisor-on-failure!

```scheme def
(def (supervisor-on-failure! (supervisor : Supervisor)
                            (notify     : :procedure))
  => :void)
```

`(supervisor-on-failure! supervisor notify)` installs a private owner callback
through the supervisor mailbox. It receives `(child-name failure)` on restart
intensity exhaustion and `(#f failure)` on owner failure. This applies to that
supervisor's direct children; it is not a recursive subtree event stream.

The callback must only notify its owner, without blocking or synchronously
calling back into the supervisor. Callback errors are logged and do not replace
supervision cleanup. The Server runner uses the root callback to select terminal
system-service exhaustion while leaving application-root failures supervised.

#### supervisor-shutdown!

```scheme def
(def (supervisor-shutdown! (supervisor : Supervisor))
  => :void)
```

Serializes aggregate-close callers with a dedicated mutex, sends a private shutdown
request carrying the absolute join deadline, and joins the owner under that same deadline.
This prevents mailbox delay from extending the aggregate budget. The owner also accepts
standard actor-control !Shutdown, establishing its budget at receipt. The join is the
completion barrier; no acknowledgement is treated as proof of exit. The owner first
disables child mutations, cancels pending starts, requests shutdown in the configured
order and processes the existing shadow notifications. After every
child and the initializer are joined it releases holds and exits. A join timeout leaves the owner and children
tracked; a later call retries. Host must not close shared dependencies before this succeeds.
Unexpected owner failure is propagated and likewise does not authorize dependency teardown.
