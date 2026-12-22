# Actor Supervision Interface

## Overview

`:std/ensemble/host/supervisor/interface` defines local, Host-owned actor supervision.
The public Host API re-exports these types. `Host.supervisor()` returns a cached borrowed
Supervisor; ordinary registered actors do not become supervised implicitly.

Registration gives an actor a name. Supervision also tells the Host how to
manage that actor's lifetime. Choose the supervisor when the application needs
a policy for what happens after a child exits.

```scheme
(import :std/ensemble/host/supervisor/interface)
```

### Readiness And Name Ownership

Before spawning, the supervisor reserves the service name under the same Host mutex
used by ordinary `register-actor!`. Competing registrations and supervised starts cannot
claim it. The initializing actor has an owned, hidden entry and lifetime shadow; neither
its canonical name nor its service alias is exposed by Host lookup or actor enumeration.
Explicit registration from that actor is rejected until readiness is published.

Each invocation of `run` receives a fresh `:std/sync/completion` Completion. It initializes
its resources, posts readiness once with `completion-post!`, then enters its receive loop.
It does not register itself. The supervisor checks the exact incarnation, Host state,
reservation and startup deadline under the registry mutex before publishing both names.
Only then does `start!` return. Posting readiness is a signal, not a registration barrier;
callers needing the published service wait for `start!` to return.

Dependency waits reserve the name without spawning a thread. The supervisor invokes run
only after every configured prerequisite has published readiness; dependency waiting and
initialization share one startup timeout. Readiness is an observation, not a liveness lease.
A prerequisite can subsequently stop or fail, which stops all its transitive dependents as described below.

A completion error, exit before publication, or missed startup deadline fails the start.
Initial failure does not automatically restart. The failed entry remains inspectable;
its name hold is released only once the child has exited and been joined. A late readiness
post cannot publish the actor, and cancellation does not post to or consume its completion.
An explicit restart of such a failed entry must reacquire the name and may lose to a new owner.

Once started, the specification retains its name across stops, exits and restarts. Removal
releases it after successful shutdown and join. Ordinary registration may reuse it then.
Canonical identity changes on restart; old LocalActors and canonical Handles never redirect.
Messages and partially completed work are not replayed.

### Nested Supervision

`start-supervisor!` reserves a child name and starts a fresh supervisor owner. Its
`initialize` procedure receives the borrowed Supervisor in a separate owned actor,
with the owning Host bindings. It may start children and nested supervisors using
ordinary synchronous facade calls. Successful return establishes subtree readiness;
there is no completion to post or main loop to implement. The initializer must finish
the setup it wants readiness to represent before returning. The owner remains responsive
throughout initialization. An exception or startup timeout fails the start and begins
recursive cleanup, including joining the initializer.

`supervisor(name)` retrieves the current incarnation's facade, including during
initialization or shutdown. It returns false for ordinary actors and children without
a live owner. Every restart constructs a fresh owner and reruns `initialize`; old facades
raise Closed after their owner exits. `restart!` keeps its LocalActor result for both
kinds of child; retrieve the new facade with `supervisor(name)`.

Dependency names refer to siblings in the same supervisor. Service aliases remain
globally unique within the Host, so applications should choose distinct names for
descendants. A subtree can itself be a prerequisite in its parent's dependency graph.
Each supervisor has an independent restart window: a leaf exhausting its budget leaves
that leaf failed without implicitly failing the enclosing subtree. An unexpected subtree
owner failure reaches its parent, which applies that child's restart policy only
after recursive cleanup and join.

### Shutdown And Failure

Children implement the standard `proto:/actor/control` protocol and `@shutdown` reaction.
An acknowledgement precedes cleanup; only joined termination permits replacement or
resource release. Each child shutdown has its own deadline, beginning when shutdown is sent. A timeout
retains the live child, its name and specification, reports failure, and cancels any pending
automatic follow-through from that failed restart/removal request. A later exit does not
silently start a replacement or remove the specification.

Host close first refuses new supervised admission and cancels pending starts/restarts.
With `shutdown-order: 'parallel`, it requests shutdown from all children. With `dependency`,
it starts with independent leaves and waits for their joined exits before stopping their
prerequisites, including dependencies reached through stopped intermediate specifications.
Every dependency edge determines shutdown order. A child shutdown
timeout pauses further shutdown waves until an explicit Host close retry; a late exit alone
does not resume them. An exhausted aggregate budget also prevents further waves.
It joins the supervisor under one aggregate deadline before closing Network, storage or
capability context. On timeout, those dependencies remain usable and Host close can be
retried. The supervisor still processes exit notifications and inspection while stopping.
There is no forced termination or asynchronous exception injection. Supervised children
cannot synchronously close their owning Host or stop/restart/remove themselves.
Initializers and supervised descendants also cannot synchronously stop, restart or
remove an ancestor subtree: that would wait for their own exit.

Stopping a subtree quiesces its owner, stops its initializer cooperatively, and recursively
joins descendants in each owner's configured order. The absolute deadline propagates
downward, bounded by every enclosing stop budget and the nested SupervisorConfig. Names
and shared Host resources remain owned until the whole subtree joins. A blocked
initializer or leaf cannot be replaced merely because the deadline expired. An initializer
blocked in application code must return or cooperate with standard actor-control shutdown.

### Dependency Recovery

Dependency names identify specifications in the same supervisor, not arbitrary registered
actors or remote services. Dependencies must already be configured. Admission rejects self,
unknown, duplicate or currently-removing dependencies and retains the immutable dependency list.
Specifications cannot change their dependency edges, and referenced children cannot be
removed. Consequently each new edge points to an older specification: cycles cannot be
introduced, and stopped/failed specifications remain valid references.

Dependencies are hard requirements. Stopping or losing a prerequisite stops all its
transitive dependents. They stop from leaves inward; each actor's cleanup must finish
before its prerequisites receive shutdown. If the prerequisite remains unavailable,
the dependents remain stopped.

Both explicit and automatic restart operate on the complete transitive dependent
closure, including stopped specifications. After the old actors have all exited,
prerequisites start first. Each dependent starts only after its internal prerequisites
publish readiness, then receives its own startup budget. The explicit restart reply
waits until the whole closure is ready and returns the named child's fresh LocalActor.
Dependent restart policies do not opt them out of this operation.

The triggering child's `temporary`, `transient`, or `permanent` policy determines
whether an unexpected exit initiates automatic restart. An automatic closure restart
consumes one attempt from the supervisor-wide budget. Explicit restart does not consume
that budget. Exhaustion leaves the trigger failed and its dependents stopped.

Failure during startup cancels replacement and cleans up the affected closure. A
shutdown timeout reports failure and cancels replacement; late exit permits cleanup,
but never replays the failed restart. The specifications remain available for an
explicit retry. Stop and removal may cancel a pending restart; overlapping explicit
restarts are rejected. Intersecting automatic losses supersede the prior operation
and include its members in the resulting cleanup. Independent closures can progress
concurrently. A dependent cannot synchronously stop or restart its own prerequisite.

## Exports

`SupervisorConfig` has a `defobject-untaint` method for format/serde readers,
including validation of the `shutdown-order` discriminant. Supervisor normalization
still checks numeric policy constraints.

| Binding | Purpose |
| --- | --- |
| [`ActorParams`](#actorparams) | Specify how to start and supervise a child actor. |
| [`ChildStatus`](#childstatus) | Inspect a child's state and restart history. |
| [`Supervisor`](#supervisor) | Start, inspect and stop supervised children. |
| [`SupervisorConfig`](#supervisorconfig) | Set restart limits, timeouts and shutdown order. |
| [`SupervisorParams`](#supervisorparams) | Specify how to initialize a child supervisor. |

Generated type and interface bindings are grouped with their owning definitions.

## Reference

### Types and templates

#### ActorParams

```scheme def
(defclass ActorParams
  ((name             : :string)
   (run              : :procedure)
   (restart          :~ (one-of temporary transient permanent) := 'transient)
   (dependencies     :  (List :string) := [])
   (startup-timeout  : :real := 10)
   (shutdown-timeout : :real := 10))
  final: #t)
```

| Slot | Default | Contract |
| --- | --- | --- |
| `name : :string` | required | Nonempty service alias, excluding canonical UUIDs and the reserved Host service name. |
| `run : :procedure` | required | Called as `(run ready)` in a fresh supervised actor thread with owning Host bindings. |
| `restart :~ (one-of temporary transient permanent)` | `transient` | `temporary`, `transient`, or `permanent`. |
| `dependencies : List` | `[]` | Immutable list of distinct names of configured prerequisites. |
| `startup-timeout : :real` | 10 seconds | Positive finite budget through prerequisite waiting, initialization, readiness and registration. |
| `shutdown-timeout : :real` | 10 seconds | Positive finite budget for each child stop and join. |

`temporary` never restarts automatically; `transient` restarts exceptional exits;
`permanent` also restarts normal exits. Explicit stop suppresses automatic restart.
Each invocation of run must construct fresh resources and clean them up on exit. Normal
return supplies the last result; an exception supplies the last failure. Symbolic policies use one-of slot contracts: invalid construction or mutation raises
ContractViolation before admission. Policy fields are copied at admission; borrowed strings and returned values are immutable by convention.

#### ChildStatus

```scheme def
(defclass ChildStatus
  ((name        :  :string)
   (kind        :~ (one-of actor supervisor) := 'actor)
   (state       :~ (one-of waiting starting running stopping stopped failed))
   (actor       :? LocalActor := #f)
   (waiting-for :  List := [])
   (restarts    :  :fixnum := 0)
   (result      :  :t := #f)
   (failure     :  :t := #f))
  final: #t)
```

A snapshot with `name`, `kind` (`actor` or `supervisor`, default `actor`), `state`, nullable `actor : LocalActor`, `waiting-for`, `restarts`,
`result`, and `failure`. States are `waiting`, `starting`, `running`, `stopping`, `stopped`,
and `failed`, enforced by a one-of slot contract. `waiting-for` lists unsatisfied prerequisite names while waiting, otherwise
it is empty. A waiting child has no actor thread.
`actor` identifies the current incarnation, including a timed-out child still alive.
`restarts` counts explicit and automatic restart attempts. Result/failure describe the
last exit or lifecycle failure; `#f` denotes no failure. A snapshot is not a liveness lease.

#### Supervisor

```scheme def
(interface Supervisor
  (start! (params : ActorParams)) => LocalActor
  (start-supervisor! (params : SupervisorParams)) => Supervisor
  (supervisor (name : :string)) => (Maybe Supervisor)
  (stop! (name : :string)) => :boolean
  (restart! (name : :string)) => LocalActor
  (remove! (name : :string)) => :boolean
  (lookup (name : :string)) => (Maybe ChildStatus)
  (children) => List)
```

| Method | Result | Contract |
| --- | --- | --- |
| `start!(params : ActorParams)` | `LocalActor` | Reserve a new child name, wait for prerequisites, spawn, await readiness and publish. Reject a duplicate configured name. |
| `start-supervisor!(params : SupervisorParams)` | `Supervisor` | Reserve a new subtree name, await prerequisites and successful initialization, then publish its owner and return its facade. |
| `supervisor(name : :string)` | nullable `Supervisor` | Current live subtree facade, or false for absent, ordinary, waiting or stopped children. |
| `stop!(name : :string)` | `:boolean` | Stop and join the child and all transitive dependents in order. Keep specifications and holds; false if absent. |
| `restart!(name : :string)` | `LocalActor` | Stop/join the dependency closure, then restart prerequisites first and await all readiness. Unknown name is an error. |
| `remove!(name : :string)` | `:boolean` | Reject configured dependents; otherwise stop/join, remove the specification and release its hold; false if absent. |
| `lookup(name : :string)` | nullable `ChildStatus` | Current child snapshot. |
| `children()` | list of `ChildStatus` | Snapshot of all configured children, including stopped and failed entries. |

Operations use local actor RPC and standard result messages. Operational failures raise
ActorError; a closed owner raises Closed. Stop/remove/restart may cancel an outstanding
start. An overlapping restart is rejected while its caller is pending; stop/removal can cancel it. Inspection
remains available during pending work. Once Host shutdown begins, child mutations are
refused so they cannot bypass shutdown ordering. Caller abandonment does not undo an admitted RPC.
The facade implements no Closer and exposes no supervisor actor or thread ownership.

#### SupervisorConfig

```scheme def
(defclass SupervisorConfig
  ((restart-limit    : :fixnum := 3)
   (restart-window   : :real := 60)
   (shutdown-timeout : :real := 10)
   (shutdown-order   :~ (one-of parallel dependency) := 'parallel))
  final: #t)
```

Passed as `supervisor-config:` to `new-host`; copied and validated at construction.
The root supervisor starts lazily on first access. SupervisorParams.config supplies
the same policy independently for each nested supervisor.

| Slot | Default | Contract |
| --- | --- | --- |
| `restart-limit : :fixnum` | 3 | Nonnegative maximum automatic restarts across all children within the window. Zero disables automatic restarts. |
| `restart-window : :real` | 60 seconds | Positive finite sliding window. |
| `shutdown-timeout : :real` | 10 seconds | Positive finite aggregate shutdown/join budget, never reset between dependency waves. |
| `shutdown-order :~ (one-of parallel dependency)` | `parallel` | `parallel` or `dependency`. |

Recovery includes the triggering child and all its transitive dependents. Exhaustion
leaves the trigger failed and dependents stopped, retaining their specifications.
Unrelated children continue. Explicit restart is an administrative action and does not consume
the automatic-restart budget. Durations use the existing Unix wall-clock time base.

#### SupervisorParams

```scheme def
(defclass SupervisorParams
  ((name             : :string)
   (initialize       : :procedure)
   (config           : SupervisorConfig := (SupervisorConfig))
   (restart          :~ (one-of temporary transient permanent) := 'transient)
   (dependencies     :  (List :string) := [])
   (startup-timeout  : :real := 10)
   (shutdown-timeout : :real := 10))
  final: #t)
```

| Slot | Default | Contract |
| --- | --- | --- |
| `name : :string` | required | Host-wide service alias, with the same restrictions as ActorParams. |
| `initialize : :procedure` | required | Called as `(initialize supervisor)` in an owned actor; successful return establishes readiness. Its return value is ignored. |
| `config : SupervisorConfig` | fresh SupervisorConfig | Copied policy for this subtree's children and aggregate shutdown. |
| `restart :~ (one-of temporary transient permanent)` | `transient` | Parent's restart policy for this subtree. |
| `dependencies : List` | `[]` | Immutable list of sibling prerequisite names in the parent. |
| `startup-timeout : :real` | 10 seconds | Positive finite budget including dependency waiting and initialization. |
| `shutdown-timeout : :real` | 10 seconds | Positive finite budget for stopping and joining the entire subtree. |

Policy snapshots and fresh-incarnation rules match ActorParams. The initializer should
construct resources anew on every invocation; descendants own their own cleanup.
