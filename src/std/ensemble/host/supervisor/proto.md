# Supervisor Host Bridge

`:std/ensemble/host/supervisor/proto` is private to Host and its supervisor implementation.
It separates registry ownership from mailbox-owned supervision without an import cycle.
Messages have no wire decoder and are not public administrative protocols.

An exit affects two kinds of state. The Host keeps the name registry current
and the supervisor decides what happens to the child. These messages
coordinate the two owners.

```scheme
(import :std/ensemble/host/supervisor/proto)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`!ActorExit`](#actorexit) | Report a child's termination after joining it. |
| [`!ActorReady`](#actorready) | Notify the supervisor that a child is ready. |
| [`!SupervisorFailed`](#supervisorfailed) | Report a supervisor failure to its owner. |
| [`!SupervisorInitialized`](#supervisorinitialized) | Report completion of a supervisor initializer. |
| [`!SupervisorRequest`](#supervisorrequest) | Represent a request to the local supervisor. |
| [`SupervisionRegistry`](#supervisionregistry) | Manage supervised actor names in the Host. |
| [`actor-reservation`](#actor-reservation) | Reserve a child actor's name. |
| [`proto:supervisor`](#protosupervisor) | Identify the local supervision protocol. |

## Reference

### Types and templates

#### !ActorExit

```scheme def
(defclass !ActorExit
  ((peer    : LocalActor)
   (result  : :t)
   (failure : :t))
  final: #t)
```

Exact child LocalActor, result, and failure. The existing Host lifetime shadow sends this
after join and registry retirement. The owner looks up the exact incarnation, preventing
late events from affecting replacements. There is no second death-observation thread.

#### !ActorReady

```scheme def
(defclass !ActorReady
  ((peer    : LocalActor)
   (status  :~ (one-of ready failed timeout cancelled))
   (failure : :t := #f))
  final: #t)
```

Exact child LocalActor, readiness status, and failure. Sent by the tracked readiness waiter;
the owner checks both incarnation and source thread before joining the waiter and processing
it. Readiness only permits an attempt to publish under the Host mutex, not an unconditional
registration.

#### !SupervisorFailed

```scheme def
(defclass !SupervisorFailed
  ((peer    : LocalActor)
   (failure : :t))
  final: #t)
```

Exact subtree LocalActor and failure. The child owner reports an operational failure
while retaining ownership of its descendants. The parent checks both sender identity
and current incarnation before starting cooperative shutdown/recovery. This notification
does not authorize replacement: the existing Host shadow must still report joined exit.

#### !SupervisorInitialized

```scheme def
(defclass !SupervisorInitialized
  ((failure : :t := #f))
  final: #t)
```

Failure, or false for successful return. Sent by the owned initializer after its user
procedure has unwound. The owner checks the exact initializer thread and joins it before
publishing readiness or handling the failure. Cancellation prevents late publication.

#### !SupervisorRequest

```scheme def
(defclass !SupervisorRequest
  ((operation :~ (one-of start start-supervisor supervisor stop restart remove lookup children shutdown on-failure))
   (argument  :  :t := #f)
   (caller    :? :string := #f))
  final: #t)
```

Operation (`start`, `start-supervisor`, `supervisor`, `stop`, `restart`, `remove`, `lookup`, `children`, or `shutdown`)
and argument; a one-of slot contract rejects other operations. The optional `caller`
string identifies the caller's enclosing child subtree. The facade derives it from
its actor-local supervisor scope, allowing the owner to reject a dependency restart
that would wait for the caller's own subtree to exit. This is a local-only protocol.
In addition to facade methods, the internal `shutdown`
operation carries an absolute real-valued deadline, shared with the caller's join budget.
The owner stores a request envelope while start or shutdown
is pending, and replies with standard !OK/!Error. It continues processing unrelated requests.

#### SupervisionRegistry

```scheme def
(interface SupervisionRegistry
  (reserve! (name : :string) (owner : LocalActor)) => actor-reservation
  (launch! (hold : actor-reservation) (params : ActorParams) (ready : Completion)) => LocalActor
  (publish! (hold : actor-reservation) (peer : LocalActor) (deadline : :real)) => :void
  (release! (hold : actor-reservation)) => :void)
```

Implemented privately by local-host. `reserve!(name, owner)` validates and holds a name;
`launch!(hold, params, ready)` installs a hidden entry and its ordinary Host shadow before
calling application code; `publish!(hold, peer, deadline)` atomically checks deadline,
identity, liveness and Host state before exposing the canonical name and service alias;
`release!(hold)` releases only the exact, joined reservation. Public ActorHost registration
checks the same holds under the same mutex.

#### actor-reservation

```scheme def
(defclass actor-reservation
  ((name  :  :string)
   (owner :  LocalActor)
   (peer  :? LocalActor := #f))
  final: #t)
```

Name, owning supervisor LocalActor, and nullable current child LocalActor. The Host mutex
protects the reservation and its peer. Exact object identity authorizes publication and
release; the reservation survives individual incarnations. A live peer prevents release.

### Constants

#### proto:supervisor

```scheme def
(def proto:supervisor "/ensemble/supervisor/local")
```

`/ensemble/supervisor/local`: local lifecycle requests, worker notifications, and shutdown
acknowledgements. Public callers use the Supervisor facade. Child shutdown uses standard
actor control; the private aggregate-close request also carries the caller's absolute deadline.
