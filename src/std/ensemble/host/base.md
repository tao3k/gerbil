# Host Base

## Overview

`:std/ensemble/host/base` is a private module holding the Host implementation's
shared concrete types and utilities. It exists so the owning
[Host](../host.md) and its implementation modules (like the outbound
[sender](sender.md)) can share state representations without import cycles or
forcing everything into one module. It is not exported through the public
facade and does not own workers or perform routing itself.

```scheme
(import :std/ensemble/host/base)
```

### Shared State

Behavior contracts for the types and the queue bound live with their users;
see [Host](../host.md) and [sender](sender.md).

The connection index is protected by the Host mutex and is independent of outbound
sender accounting. Open callbacks populate it before Network ready publication;
close callbacks remove an entry only if its exact Connection still matches. It
neither reserves a sender slot nor grants readiness/authorization beyond Network's
own contracts.

## Exports

| Binding | Purpose |
| --- | --- |
| [`actor-host-facade`](#actor-host-facade) | Borrowed ActorHost view. |
| [`host-activity`](#host-activity) | Exact-connection activity and retirement claim. |
| [`host-entry`](#host-entry) | Application registration and shadow ownership. |
| [`host-handler`](#host-handler) | Protocol registration and optional expiration. |
| [`host-handler-task`](#host-handler-task) | Owned stream/notification callback and join state. |
| [`host-keepalive`](#host-keepalive) | Independent peer interest and initial readiness completion. |
| [`host-network-monitor`](#host-network-monitor) | Private NetworkMonitor view. |
| [`host-outbound`](#host-outbound) | Queued envelope and captured local error target. |
| [`host-reader`](#host-reader) | Inbound reader, activity and cleanup/join ownership. |
| [`host-sender`](#host-sender) | Bounded peer queue, recovery history and sender/output ownership. |
| [`local-host`](#local-host) | Host registry, connection index and lifecycle state. |
| [`network-control-facade`](#network-control-facade) | Borrowed network inspection and outgoing stream control. |
| [`host-idle-timeout`](#host-idle-timeout) | Fixed five-minute idle interval. |
| [`host-sender-wake`](#host-sender-wake) | Channel control wake. |
| [`log`](#log), [`log.debug`](#log), [`log.verbose`](#log), [`log.error`](#log) | Shared Host diagnostics. |
| [`host-capped-double`](#host-capped-double) | Double a finite backoff up to its configured cap. |
| [`host-check-live!`](#host-check-live) | Reject a closed Host. |
| [`host-clock`](#host-clock) | Exact representation of absolute Unix wall time. |
| [`host-complete-keepalives!`](#host-complete-keepalives) | Complete pending requests on confirmed readiness. |
| [`host-deliver-error!`](#host-deliver-error) | Best-effort direct local error delivery. |
| [`host-error-envelope`](#host-error-envelope) | Construct a fresh nonrecursive error reply. |
| [`host-fail-keepalives!`](#host-fail-keepalives) | Remove failed pending requests or invalidate all interests. |
| [`host-has-keepalive?`](#host-has-keepalive) | Test pending or active peer interest. |
| [`host-thread-key`](thread.md#host-thread-key) | Shared non-inherited worker role and close guard. |
| [`host-purge-queue!`](#host-purge-queue) | Drop expired queue entries while retaining FIFO. |
| [`host-reset-recovery!`](#host-reset-recovery) | Reset the peer's full retry/cooldown history. |
| [`host-retry-delay`](#host-retry-delay) | Uniform bounded retry jitter. |
| [`spawn-host-thread`](#spawn-host-thread) | Spawn an actor-backed, debug-wrapped worker. |

## Reference

### Types and templates

#### actor-host-facade

```scheme def
(defclass actor-host-facade
  ((host :- local-host))
  final: #t transparent: #f)
```

Holds its local-host and implements only the borrowed ActorHost view. Its operations
are installed by host.ss, not duplicated in this module.

#### host-activity

```scheme def
(defclass host-activity
  ((connection      :- Connection)
   (time            : :real)
   (retiring?       : :boolean := #f)
   (opening-streams : :fixnum := 0)
   (user-streams    : :fixnum := 0))
  final: #t transparent: #f)
```

An exact Connection, last actor-message activity time and an idle-retirement claim.
Stored separately from the canonical-peer reuse index, so late closure of an older
connection cannot remove replacement ownership. Pending application opens and live
application streams are counted on this same record and exempt only the connection
from idle retirement. Open cleanup and exact backend close notifications release
these interests under the Host mutex. No renewal/lease state is duplicated.

#### host-entry

```scheme def
(defstruct host-entry
  ((thread      :- :thread)
   (name        :  :string)
   (peer        :- LocalActor)
   (aliases     :  List)
   (shadow      :? :thread)
   (visible?    :  :boolean := #t)
   (reservation :? actor-reservation := #f)
   (failure     :  :t := #f))
  final: #t transparent: #f)
```

Application thread, canonical name, local peer, aliases and optional shadow thread.
Supervised entries additionally carry visibility, a name reservation, and the child's
captured failure. They remain hidden until the supervisor publishes readiness. The same
shadow joins ordinary and supervised actors; supervised retirement additionally clears
the exact reservation peer and notifies its owner after cleanup. Ordinary registration
does not own the application thread's lifetime. Registry mutations use the Host mutex.
Generated type/accessor bindings are grouped with the keyword-constructed struct.

#### host-handler

```scheme def
(defstruct host-handler
  ((handler   :- public/StreamHandler)
   (expire    :? :integer)
   (one-shot? :  :boolean))
  final: #t transparent: #f)
```

Public StreamHandler and optional exact Unix expiration. The Host mutex protects the
protocol index and claims removal/expiration exactly once. The record has no independent
worker; the existing scheduler and admission paths enforce its deadline.

#### host-handler-task

```scheme def
(defclass host-handler-task
  ((handler :- public/StreamHandler)
   (stream  :? public/Stream := #f)
   (event   :~ (one-of stream expire remove))
   (thread  :? :thread := #f)
   (done?   :  :boolean := #f))
  final: #t transparent: #f)
```

Public handler, optional public stream, event (`stream`, `expire` or `remove`), joinable
actor thread and completion flag. The Host owns the task before starting the callback;
workers acquire the Host mutex as their initial publication gate. Completion follows
callback cleanup. The scheduler joins completed tasks before releasing their accounting;
shutdown snapshots all remaining tasks and joins them before releasing dependencies.

#### host-keepalive

```scheme def
(defclass host-keepalive
  ((host       :- local-host)
   (record     :- host-sender)
   (completion :- Completion := (make-completion 'host-keepalive))
   (active?    :  :boolean := #f)
   (closed?    :  :boolean := #f))
  final: #t transparent: #f)
```

Owning local-host, peer record, standard Completion for the initial request, and active/
closed flags. Host implements only Closer on this type. Membership and flags belong to
the Host mutex; callers wait on Completion outside that mutex. Completed handles remain
in the peer table until release or aggregate shutdown. They own no stream or worker.

#### host-network-monitor

```scheme def
(defclass host-network-monitor
  ((host :- local-host))
  final: #t transparent: #f)
```

Holds its local-host for private Network admission/lifetime notifications. Host installs
its methods; callers are not given an owning Network through this facade.

#### host-outbound

```scheme def
(defstruct host-outbound
  ((envelope :- Envelope)
   (reply    :? LocalActor))
  final: #t transparent: #f)
```

An owned Envelope and nullable captured LocalActor for deferred failure delivery.
Capturing the target prevents later alias rebinding from redirecting its error.

#### host-reader

```scheme def
(defclass host-reader
  ((stream  :- Stream)
   (connection :- Connection)
   (thread :? :thread := #f)
   (activity : :real)
   (busy? : :boolean := #f)
   (retiring? : :boolean := #f)
   (done? : :boolean := #f)
   (failure : :t := #f))
  final: #t transparent: #f)
```

Exact inbound Stream, joinable reader and recorded failure. Remains charged until
owned input cleanup and join complete, independently of Network close notification.
The connection reference, activity timestamp, validated-dispatch pin and retirement
flag coordinate idle policy under the Host mutex. `done?` is published only after
cleanup; the worker performs no further Host/dependency access afterward.

#### host-sender

```scheme def
(defclass host-sender
  ((peer                 :  :string)
   (channel              :- Channel)
   (worker               :? :thread := #f)
   (done?                :  :boolean := #f)
   (phase                :~ (one-of idle active retry cooldown) := 'idle)
   (current              :? host-outbound := #f)
   (queued               :  :fixnum := 0)
   (queue-expire         :? :integer := #f)
   (waiting?             :  :boolean := #f)
   (attempts             :  :fixnum := 0)
   (discovered?          :  :boolean := #f)
   (retry-base           :  :real := 0)
   (retry-at             :  :real := 0)
   (cooldown             :  :real := 0)
   (cooldown-until       :  :real := 0)
   (activity             :  :real := 0)
   (keepalives           :- HashTable := (make-hash-table-eq))
   (keepalive-connection :? Connection := #f)
   (keepalive-since      :? :real := #f)
   (connection           :? Connection := #f)
   (connection-closed?   :  :boolean := #f)
   (stream               :? Stream := #f)
   (output               :? ActorOutput := #f)
   (stream-closed?       :  :boolean := #f)
   (open-pending?        :  :boolean := #f)
   (retiring?            :  :boolean := #f)
   (failure              :  :t := #f))
  final: #t transparent: #f)
```

Canonical peer, bounded channel, queued count/next expiry, current envelope, worker
and completion flag, exact connection/stream/output references, observed close flags,
activity time, pending/active keepalive table, confirmed keepalive connection and
continuous-readiness timestamp, attempt budget, once-per-cycle discovery flag and retained retry/cooldown state. Keyword construction
initializes empty ownership and history. The sender owns output use and cleanup;
admission, callbacks and scheduler coordinate shared state under the Host mutex.
`waiting?` covers an outstanding blocking dequeue: its consumed item remains charged
until the worker reacquires the Host mutex, and the scheduler must not purge that queue.

#### local-host

```scheme def
(defclass local-host
  ((name              :  :string)
   (mutex             :- :mutex)
   (closed?           :  :boolean)
   (close-owner       :? :thread)
   (close-cv          :- :condvar)
   (close-done?       : :boolean)
   (close-failed?     : :boolean)
   (close-error       : :t)
   (context           :? CapabilityContext)
   (address-book      :? AddressBook)
   (resolver          :? Resolver)
   (resolver-config   :? ResolverConfig)
   (publisher         :? Publisher)
   (supervisor        :? Supervisor)
   (supervisor-config :- SupervisorConfig)
   (stopping?         :  :boolean := #f)
   (config            :? HostConfig)
   (network           :? Network)
   (monitor           :? NetworkMonitor)
   (closing-shadows   : List)
   (readers           :- HashTable)
   (closing-readers   : List)
   (handlers          :- HashTable)
   (handler-tasks     :- HashTable)
   (closing-handlers  : List)
   (connections       :- HashTable)
   (activity          :- HashTable)
   (senders           :- HashTable)
   (closing-senders   : List)
   (scheduler-worker  :? :thread)
   (scheduler-cv      :- :condvar)
   (scheduler-failed? : :boolean)
   (worker-failure    : :t := #f)
   (names             :- HashTable)
   (reservations      :- HashTable)
   (entries           :- HashTable)
   (this              :  Host)
   (actor-host        :- ActorHost)
   (network-facade    :- public/Network)
   (network-control   :- public/NetworkControl)
   (resolver-facade   :- public/Resolver)
   (context-facade    :- public/CapabilityContext))
  final: #t transparent: #f
  constructor: :init!)
```

Concrete Host implementation state, including private resolver/policy ownership, registry, connection
index, activity records, reader/sender records, shared scheduler/CV and close completion.
Name reservations share the registry mutex. The lazy Supervisor facade and copied policy
belong to Host; stopping? prevents new supervised admission while children clean up before
ordinary Host teardown. A supervised shutdown timeout leaves closed? false and retains
these dependencies for inspection and a later close attempt.
Custom initialization installs empty tables and cached interface views; operational
implementations live in host.ss. Persistent scheduler cleanup failure is retained
directly, with `#f` meaning no failure, without a completed-worker history list.

#### network-control-facade

```scheme def
(defclass network-control-facade
  ((host :- local-host))
  final: #t transparent: #f)
```

Holds its local-host and implements the public NetworkControl interface. Host installs
its methods alongside the monitor and scheduler. It opens application streams through
the existing resolver and Network and exposes no component ownership.

### Constants

#### host-idle-timeout

```scheme def
(def host-idle-timeout 300)
```

The constant 300 seconds. Also the continuous keepalive readiness interval required
to reset recovery history; not a configuration knob or a wire heartbeat interval.

#### host-sender-wake

```scheme def
(def host-sender-wake 'host-sender-wake)
```

Control-only channel message. channel-sync bypasses the channel limit so shutdown and
stream-close wakes can pass a full data queue. Receivers recheck owned state; the wake
is not permission to publish queued work or release ownership.

#### log

```scheme def
log
```

Shared `/ensemble/host` logger and generated `log.debug`, `log.verbose` and `log.error`
macros, following the ensemble Network logger pattern. Disabled source levels skip
argument evaluation. Input and sender workers reuse this logger; full-envelope verbose
records follow the [Host diagnostics policy](../host.md#diagnostics).

### Procedures

#### host-capped-double

```scheme def
(def (host-capped-double (base : :real)
                         (maximum : :real))
  => :real)
```

`host-capped-double(base, maximum)` doubles exact values and caps at the configured
maximum. Inputs are validated Host configuration/state, not untrusted wire data.
No uncapped exponential is computed.

#### host-check-live!

```scheme def
(def (host-check-live! (self  : local-host)
                       (where : :t))
  => :void)
```

Takes a local-host and diagnostic context; raises Closed when the Host is closed.
Call under the Host mutex when liveness must serialize with admission or shutdown.

#### host-clock

```scheme def
(def (host-clock)
  => :real)
```

Returns the exact representation of `##current-time-point`. This prevents finite
configured delay arithmetic from overflowing through an inexact conversion; it
does not make time monotonic or change the Unix time base.

#### host-complete-keepalives!

```scheme def
(def (host-complete-keepalives! (record : host-sender))
  => :void)
```

Takes a peer record, marks pending interests active and posts each Completion once.
Requires the Host mutex and confirmed Network readiness with renewable policy attached.

#### host-deliver-error!

```scheme def
(def (host-deliver-error! (target   : LocalActor)
                          (envelope : Envelope))
  => :void)
```

Takes a captured LocalActor and error Envelope. Outside admission locks, rechecks
expiration and target liveness before direct thread-send. This is best-effort local
delivery, not remote publication or an acknowledgement.

#### host-error-envelope

```scheme def
(def (host-error-envelope (self     : local-host)
                          (envelope : Envelope)
                          (message  : :string)
                          (code     : :fixnum))
  => Envelope)
```

Takes a local-host, request Envelope, public message string and fixnum code. Requires
the request's Continue and returns fresh Envelope/Auth wrappers, rooted at the Host
service identity, using the continuation protocol/grant and original expiration.
The error has no continuation and cannot recursively request another error.

#### host-fail-keepalives!

```scheme def
(def (host-fail-keepalives! (record  : host-sender)
                           (failure : :t)
                           all?: (all? : :boolean := #f))
  => :void)
```

Takes a peer record, failure and optional `all?: #f`. Removes pending interests and posts
the failure to their Completions. Active handles survive ordinary recovery failure;
`all?: #t` also invalidates them for shutdown or scheduler failure. Requires the Host
mutex. Collects removals before mutating the table.

#### host-has-keepalive?

```scheme def
(def (host-has-keepalive? (record : host-sender))
  => :boolean)
```

Takes a peer record and returns whether its interest table is nonempty. Includes pending
requests and already returned handles. Requires the Host mutex.

#### host-purge-queue!

```scheme def
(def (host-purge-queue! (record : host-sender)
                        (now : :real))
  => :void)
```

Takes a sender record and current time. Requires the Host mutex and no outstanding
blocking dequeue. Drains the bounded Channel, drops expired messages/control wakes,
and rebuilds live FIFO order with `with-list-builder`, maintaining count and earliest
expiry. It neither clones payload graphs nor manufactures replies for expired work.

#### host-reset-recovery!

```scheme def
(def (host-reset-recovery! (record : host-sender)
                           (config : HostConfig))
  => :void)
```

Takes a peer record and HostConfig. Resets attempts, discovery, retry base/deadline and
cooldown history. Called under the Host mutex after successful actor publication or
five minutes of continuous confirmed keepalive connectivity. Connection-only setup
success resets its cycle's attempt count separately, preserving backoff progression.

#### host-retry-delay

```scheme def
(def (host-retry-delay (base : :real))
  => :real)
```

`host-retry-delay(base)` selects uniform jitter from `[base/2, base]` using
`random-real` and exact arithmetic. Host scheduler/retry CV waits are bounded to a
five-minute slice even for very large configured durations, and remain wakeable.
Network operation budgets are separate and unchanged.

#### spawn-host-thread

```scheme def
(def (spawn-host-thread (name  : :symbol)
                        (thunk : :procedure))
  => :thread)
```

Takes a symbol name and zero-argument thunk and returns a joinable actor thread.
Locals use actor slots rather than the global plain-thread table. The debug-logging
wrapper runs after worker cleanup; individual workers retain their own settlement
and failure-record responsibilities. No implicit application registration.
