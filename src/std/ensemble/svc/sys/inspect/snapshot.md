# Inspect snapshot collection

`:std/ensemble/svc/sys/inspect/snapshot` is internal to the service. It queries
owning interfaces and constructs metadata values, without a separate registry.

## Exports

| Export | Reference |
| --- | --- |
| `inspect-info` | [Server information](#inspect-info) |
| `inspect-actors` | [Actor inventory](#inspect-actors) |
| `inspect-services` | [Service inventory](#inspect-services) |
| `inspect-service-status` | [Individual status](#inspect-service-status) |
| `inspect-supervision` | [Supervision](#inspect-supervision) |
| `inspect-connections` | [Connections](#inspect-connections) |
| `inspect-streams` | [Streams](#inspect-streams) |

## Reference

### inspect-info

`(inspect-info server) => ServerInfo`. Combines Server identity/state and Host
resource counts. Does not hold the Server close mutex across component queries.

### inspect-actors

`(inspect-actors server) => list-of-ActorInfo`. Uses `Host.actors` to snapshot
canonical Handles and aliases. No local actor or thread references escape.

### inspect-services

`(inspect-services server config own-status) => list-of-ServiceInfo`. Keeps
configured order, including unconstructed/stopped services. An existing transient
workgroup bounds concurrent status RPCs. Each task writes one vector slot; joins
complete before publication. Each entry retains its own failure string.

### inspect-service-status

`(inspect-service-status server config own-status name) => any`. Uses
`Server.status` with the configured deadline. Returns the captured own status
for Inspect rather than issuing a recursive actor request.

### inspect-supervision

`(inspect-supervision server path) => list-of-ChildInfo`. Walks exact supervisor
names and returns immediate children. Missing subtrees raise `Closed`. Copies
only metadata fields, converting failure diagnostics to strings.

### inspect-connections

`(inspect-connections server) => list-of-ConnectionInfo`. Converts borrowed Host
connection facades into serializable metadata with no live IO authority.

### inspect-streams

`(inspect-streams server) => list-of-StreamInfo`. Uses Host's owning snapshot
operation; does not retain Stream or Connection handles.
