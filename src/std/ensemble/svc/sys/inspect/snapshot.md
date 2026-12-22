# Inspect snapshot collection

`:std/ensemble/svc/sys/inspect/snapshot` is internal to the service. It queries
owning interfaces and constructs metadata values, without a separate registry.

A client inspecting a stream needs its description without acquiring the
stream itself. Copying out the relevant fields lets the owner continue
managing the resource independently of the inspection.

```scheme
(import :std/ensemble/svc/sys/inspect/snapshot)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`inspect-actors`](#inspect-actors) | Collect handles and aliases of registered actors. |
| [`inspect-connections`](#inspect-connections) | Snapshot connection metadata without retaining live handles. |
| [`inspect-info`](#inspect-info) | Combine Server identity and state with Host resource counts. |
| [`inspect-service-status`](#inspect-service-status) | Query a single service's status with a deadline. |
| [`inspect-services`](#inspect-services) | Collect service status in configuration order. |
| [`inspect-streams`](#inspect-streams) | Snapshot active streams without retaining their I/O handles. |
| [`inspect-supervision`](#inspect-supervision) | List the immediate children of a supervisor by path. |

## Reference

### Procedures

#### inspect-actors

```scheme def
(def (inspect-actors (server : Server))
  => List)
```

Uses `Host.actors` to snapshot
canonical Handles and aliases. No local actor or thread references escape.

#### inspect-connections

```scheme def
(def (inspect-connections (server : Server))
  => List)
```

Converts borrowed Host
connection facades into serializable metadata with no live IO authority.

#### inspect-info

```scheme def
(def (inspect-info (server : Server))
  => ServerInfo)
```

Combines Server identity/state and Host
resource counts. Does not hold the Server close mutex across component queries.

#### inspect-service-status

```scheme def
(def (inspect-service-status (server : Server)
                             (config : InspectConfig)
                             (own    : InspectStatus)
                             (name   : :string))
  => :t)
```

Uses
`Server.status` with the configured deadline. Returns the captured own status
for Inspect rather than issuing a recursive actor request.

#### inspect-services

```scheme def
(def (inspect-services (server : Server)
                       (config : InspectConfig)
                       (own    : InspectStatus))
  => List)
```

Keeps
configured order, including unconstructed/stopped services. An existing transient
workgroup bounds concurrent status RPCs. Each task writes one vector slot; joins
complete before publication. Each entry retains its own failure string.

#### inspect-streams

```scheme def
(def (inspect-streams (server : Server))
  => List)
```

Uses Host's owning snapshot
operation; does not retain Stream or Connection handles.

#### inspect-supervision

```scheme def
(def (inspect-supervision (server : Server)
                          (path   : List))
  => List)
```

Walks exact supervisor
names and returns immediate children. Missing subtrees raise `Closed`. Copies
only metadata fields, converting failure diagnostics to strings.
