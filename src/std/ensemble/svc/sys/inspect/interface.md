# Inspect interface and snapshots

`:std/ensemble/svc/sys/inspect/interface` defines the client contract and readable
value objects. Every defined configuration/status class uses `defobject-untaint`.

## Exports

| Export | Reference |
| --- | --- |
| `Inspect` | [Inspect](#inspect) |
| `InspectConfig` | [InspectConfig](#inspectconfig) |
| `ServerInfo` | [ServerInfo](#serverinfo) |
| `ChildInfo` | [ChildInfo](#childinfo) |
| `ServiceInfo` | [ServiceInfo](#serviceinfo) |
| `ConnectionInfo` | [ConnectionInfo](#connectioninfo) |
| `InspectStatus` | [InspectStatus](#inspectstatus) |
| `ActorInfo` | [Host snapshot](../../../host/interface.md#actorinfo) |
| `StreamInfo` | [Network snapshot](../../../network/snapshot.md#streaminfo) |
| `actor:/sys/inspect` | [Actor name](#actorsysinspect) |
| `proto:/sys/inspect` | [Protocol](#protosysinspect) |
| `inspect-capacity?` | [Capacity contract](#inspect-capacity) |

## Reference

### Inspect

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

### InspectConfig

| Slot | Contract | Default |
| --- | --- | --- |
| `max-requests` | Positive fixnum | 16 |
| `status-workers` | Positive fixnum, per inventory query | 4 |
| `status-timeout` | Positive finite real seconds, per status RPC | 5 |

### ServerInfo

`name`, `host` (Host DID), and `version` are strings. `aliases` contains the primary
name and configured aliases, deduplicated. `state` is `opening`, `running`,
`closing`, or `closed`. `listening` contains Addresses. `actors` and `connections`
are observed counts. The component observations are not globally atomic.

### ChildInfo

`name` is a string; `kind` is `actor` or `supervisor`. `state` is `waiting`,
`starting`, `running`, `stopping`, `stopped`, or `failed`. `waiting-for` lists
names; `restarts` counts restarts. `failure` is a diagnostic string or false.
No live actor, thread, or arbitrary child result is returned.

### ServiceInfo

`name` identifies a configured service. `child` is its `ChildInfo`, or false if
no supervisor entry was observed. `status` contains the successful status payload,
including false when that is the service's reply. `error` is false on success or
a diagnostic string on failure. Unconstructed services remain in the inventory.

### ConnectionInfo

`peer` is the remote DID. `address` and `peer-address` are the local and remote
Addresses. `direction` is `DIRECTION-IN` or `DIRECTION-OUT`. `expire` is the
observed negotiated expiration in absolute Unix seconds. This is metadata only.

### InspectStatus

Standard `!Status` returns `active` (owned live query count) and `max-requests`.
An inventory captures this status at admission, including that inventory query.

### actor:/sys/inspect

The registered actor name, `"/sys/inspect/v0"`.

### proto:/sys/inspect

The request/capability protocol, `"/sys/inspect/v0"`. Standard actor control uses
its own protocol.

### inspect-capacity?

Contract macro accepting positive fixnums.
