# Server implementation

`:std/ensemble/server/server` implements the owning Server and service-context
Supervisor facade. The public lifecycle and construction contract is documented
with the [Server facade](../server.md).

## Exports

| Export | Reference |
| --- | --- |
| `new-server` | [Construction](#new-server) |
| `call-with-server` | [Ambient context](#call-with-server) |

## Implementation ownership

The Server keeps a reverse construction-order list of configured service names.
The Host Supervisor owns their actual specifications, incarnations, dependency
graph, readiness completions, and shutdown operations. No separate Server actor
registry or recovery state machine is introduced. Concurrent service operations
use the Supervisor's existing operation admission and self-join guards.

Factories run once; their resulting ActorParams/SupervisorParams are copied before
adding dependencies or wrapping entry procedures. A contextual Supervisor facade
wraps child admission inside service subtrees and delegates other operations with
`defdelegate`. This preserves Server/home/Host/service-directory bindings without
changing the underlying Supervisor or assuming RPC callers' parameters are inherited.

Close is serialized independently of service lookups and callbacks. State changes
to closing before stopping services, and later start/restart/stop operations are
rejected. Service lookup remains available during cleanup so a service can contact
still-running prerequisites. An unsuccessful stop leaves borrowed storage open.
Successful close releases Host, keystore, and the instance lock in that order.

## Reference

### new-server

See [the public constructor](../server.md#new-server) for arguments, ownership,
factory ordering, startup rollback, and configuration behavior.

### call-with-server

See [the public context helper](../server.md#call-with-server). This helper binds
parameters only; lifecycle ownership stays with its caller.
