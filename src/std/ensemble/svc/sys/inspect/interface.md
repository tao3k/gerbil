# Inspect interface and snapshots

`:std/ensemble/svc/sys/inspect/interface` defines the client contract and readable
value objects. Every defined configuration/status class uses `defobject-untaint`.

The records describe resources at the time of a query. A display can keep a
`ConnectionInfo` after the connection closes and compare it with a later
snapshot.

```scheme
(import :std/ensemble/svc/sys/inspect/interface)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`ActorInfo`](../../../host/interface.md#actorinfo) | Describe a registered actor's handle and aliases. |
| [`ChildInfo`](#childinfo) | Report a supervised child's state. |
| [`ConnectionInfo`](#connectioninfo) | Describe a connection and its peer. |
| [`Inspect`](#inspect) | Query Server, Host and supervision state. |
| [`InspectConfig`](#inspectconfig) | Set inspection limits and timeouts. |
| [`InspectStatus`](#inspectstatus) | Report the inspection service's current state. |
| [`ServerInfo`](#serverinfo) | Summarize Server identity and resource counts. |
| [`ServiceInfo`](#serviceinfo) | Describe a configured service and its state. |
| [`StreamInfo`](../../../network/snapshot.md#streaminfo) | Describe an active stream without retaining its I/O handles. |
| [`actor:/sys/inspect`](#actorsysinspect) | Name the inspection actor. |
| [`proto:/sys/inspect`](#protosysinspect) | Identify the inspection request protocol. |
| [`inspect-capacity?`](#inspect-capacity) | Check an inspection service capacity limit. |

## Reference

### Types and templates

#### ChildInfo

```scheme def
(defclass ChildInfo
  ((name        :  :string)
   (kind        :~ (one-of actor supervisor))
   (state       :~ (one-of waiting starting running stopping stopped failed))
   (waiting-for :  (List :string))
   (restarts    :  :fixnum)
   (failure     :? :string := #f))
  final: #t)
```

`name` is a string; `kind` is `actor` or `supervisor`. `state` is `waiting`,
`starting`, `running`, `stopping`, `stopped`, or `failed`. `waiting-for` lists
names; `restarts` counts restarts. `failure` is a diagnostic string or false.
No live actor, thread, or arbitrary child result is returned.

#### ConnectionInfo

```scheme def
(defclass ConnectionInfo
  ((peer         :  :string)
   (address      :  Address)
   (peer-address :  Address)
   (direction    :~ (one-of ,DIRECTION-IN ,DIRECTION-OUT) :- :fixnum)
   (expire       :  :integer))
  final: #t)
```

`peer` is the remote DID. `address` and `peer-address` are the local and remote
Addresses. `direction` is `DIRECTION-IN` or `DIRECTION-OUT`. `expire` is the
observed negotiated expiration in absolute Unix seconds. This is metadata only.

#### Inspect

```scheme def
(interface Inspect
  (info)
  => ServerInfo
  (platform)
  => :string
  (system)
  => :string
  (configure-command)
  => :string
  (actors)
  => List
  (services)
  => List
  (status (name : :string))
  => :t
  (supervision (path : (List :string) := []))
  => List
  (connections)
  => List
  (streams)
  => List)
```

| Method | Result |
| --- | --- |
| `info()` | `ServerInfo` |
| `platform()` | Server target triple from `system-type-string`, e.g. `x86_64-pc-linux-gnu` |
| `system()` | Gerbil and Gambit versions from `gerbil-system-version-string` |
| `configure-command()` | Full configure command embedded in the server's Gambit runtime, including quoting |
| `actors()` | List of `ActorInfo` for all live registered actors, including unsupervised actors |
| `services()` | List of `ServiceInfo`, in configured order |
| `status(name : :string)` | Service-specific standard actor-control status payload |
| `supervision(path : list-of-strings = [])` | Immediate `ChildInfo` children at the supervisor path; empty path selects the Host root |
| `connections()` | List of `ConnectionInfo` |
| `streams()` | List of `StreamInfo` |

Methods may raise actor errors. In an inventory, individual status-query failures
are retained in the corresponding `ServiceInfo.error` instead.

#### InspectConfig

```scheme def
(defclass InspectConfig
  ((max-requests   :~ inspect-capacity? :- :fixnum := 16)
   (status-workers :~ inspect-capacity? :- :fixnum := 4)
   (status-timeout :~ positive-finite-real? :- :real := 5))
  final: #t)
```

| Slot | Contract | Default |
| --- | --- | --- |
| `max-requests` | Positive fixnum | 16 |
| `status-workers` | Positive fixnum, per inventory query | 4 |
| `status-timeout` | Positive finite real seconds, per status RPC | 5 |

#### InspectStatus

```scheme def
(defclass InspectStatus
  ((active       : :fixnum)
   (max-requests : :fixnum))
  final: #t)
```

Standard `!Status` returns `active` (owned live query count) and `max-requests`.
An inventory captures this status at admission, including that inventory query.

#### ServerInfo

```scheme def
(defclass ServerInfo
  ((name        :  :string)
   (aliases     :  (List :string))
   (host        :  :string)
   (version     :  :string)
   (state       :~ (one-of opening running closing closed))
   (listening   :  (List Address))
   (actors      :  :fixnum)
   (connections :  :fixnum))
  final: #t)
```

`name`, `host` (Host DID), and `version` are strings. `aliases` contains the primary
name and configured aliases, deduplicated. `state` is `opening`, `running`,
`closing`, or `closed`. `listening` contains Addresses. `actors` and `connections`
are observed counts. The component observations are not globally atomic.

#### ServiceInfo

```scheme def
(defclass ServiceInfo
  ((name   :  :string)
   (child  :? ChildInfo := #f)
   (status :  :t := #f)
   (error  :? :string := #f))
  final: #t)
```

`name` identifies a configured service. `child` is its `ChildInfo`, or false if
no supervisor entry was observed. `status` contains the successful status payload,
including false when that is the service's reply. `error` is false on success or
a diagnostic string on failure. Unconstructed services remain in the inventory.

### Constants

#### actor:/sys/inspect

```scheme def
(def actor:/sys/inspect "/sys/inspect/v0")
```

The registered actor name, `"/sys/inspect/v0"`.

#### proto:/sys/inspect

```scheme def
(def proto:/sys/inspect "/sys/inspect/v0")
```

The request/capability protocol, `"/sys/inspect/v0"`. Standard actor control uses
its own protocol.

### Macros

#### inspect-capacity?

```scheme def
(inspect-capacity? x)
```

Contract macro accepting positive fixnums.
