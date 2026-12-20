# Supervisor Host Bridge

`:std/ensemble/host/supervisor/proto` is private to Host and its supervisor implementation.
It separates registry ownership from mailbox-owned supervision without an import cycle.
Messages have no wire decoder and are not public administrative protocols.

## Exports

| Export | Reference |
| --- | --- |
| `proto:supervisor` | [Local protocol](#protosupervisor) |
| `actor-reservation` | [Name reservation](#actor-reservation) |
| `SupervisionRegistry` | [Host operations](#supervisionregistry) |
| `!SupervisorRequest` | [Local request](#supervisorrequest) |
| `!ActorExit` | [Joined termination](#actorexit) |
| `!ActorReady` | [Readiness observation](#actorready) |
| `!SupervisorInitialized` | [Initializer completion](#supervisorinitialized) |
| `!SupervisorFailed` | [Owner failure](#supervisorfailed) |

## Reference

### proto:supervisor

`/ensemble/supervisor/local`: local lifecycle requests, worker notifications, and shutdown
acknowledgements. Public callers use the Supervisor facade. Child shutdown uses standard
actor control; the private aggregate-close request also carries the caller's absolute deadline.

### actor-reservation

Name, owning supervisor LocalActor, and nullable current child LocalActor. The Host mutex
protects the reservation and its peer. Exact object identity authorizes publication and
release; the reservation survives individual incarnations. A live peer prevents release.

### SupervisionRegistry

Implemented privately by local-host. `reserve!(name, owner)` validates and holds a name;
`launch!(hold, params, ready)` installs a hidden entry and its ordinary Host shadow before
calling application code; `publish!(hold, peer, deadline)` atomically checks deadline,
identity, liveness and Host state before exposing the canonical name and service alias;
`release!(hold)` releases only the exact, joined reservation. Public ActorHost registration
checks the same holds under the same mutex.

### !SupervisorRequest

Operation (`start`, `start-supervisor`, `supervisor`, `stop`, `restart`, `remove`, `lookup`, `children`, or `shutdown`)
and argument; a one-of slot contract rejects other operations. The optional `caller`
string identifies the caller's enclosing child subtree. The facade derives it from
its actor-local supervisor scope, allowing the owner to reject a dependency restart
that would wait for the caller's own subtree to exit. This is a local-only protocol.
In addition to facade methods, the internal `shutdown`
operation carries an absolute real-valued deadline, shared with the caller's join budget.
The owner stores a request envelope while start or shutdown
is pending, and replies with standard !OK/!Error. It continues processing unrelated requests.

### !ActorExit

Exact child LocalActor, result, and failure. The existing Host lifetime shadow sends this
after join and registry retirement. The owner looks up the exact incarnation, preventing
late events from affecting replacements. There is no second death-observation thread.

### !ActorReady

Exact child LocalActor, readiness status, and failure. Sent by the tracked readiness waiter;
the owner checks both incarnation and source thread before joining the waiter and processing
it. Readiness only permits an attempt to publish under the Host mutex, not an unconditional
registration.

### !SupervisorInitialized

Failure, or false for successful return. Sent by the owned initializer after its user
procedure has unwound. The owner checks the exact initializer thread and joins it before
publishing readiness or handling the failure. Cancellation prevents late publication.

### !SupervisorFailed

Exact subtree LocalActor and failure. The child owner reports an operational failure
while retaining ownership of its descendants. The parent checks both sender identity
and current incarnation before starting cooperative shutdown/recovery. This notification
does not authorize replacement: the existing Host shadow must still report joined exit.
