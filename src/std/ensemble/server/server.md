# Server implementation

## Overview

This module implements the [Server](../server.md) and the supervisor view each
service receives. The Server owns the services it starts.

`call-with-server` selects an existing Server, its Host and its home directory
for the duration of a call. It restores the caller's environment on return and
leaves the Server running.

```scheme
(import :std/ensemble/server/server)
```

### Implementation ownership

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

## Exports

| Binding | Purpose |
| --- | --- |
| [`call-with-server`](#call-with-server) | Run a procedure with the Server context installed. |
| [`new-server`](#new-server) | Construct a Server and start its configured services. |

## Reference

### Implemented interfaces

The local server implements `Server` and [`Closer`](../../io.md#closer).
The service supervisor implements `Supervisor` to manage its children.

### Procedures

#### call-with-server

```scheme def
(def (call-with-server (server : Server)
                      (thunk  : :procedure))
  => :t)
```

See [the public context helper](../server.md#call-with-server). This helper binds
parameters only; lifecycle ownership stays with its caller.

#### new-server

```scheme def
(def (new-server (directory  : :string)
                 (passphrase : :u8vector)
                 configure: (configure : :procedure := void)
                 roots: (roots : List := [])
                 input-anchors: (anchors : List := [])
                 system: (system : List := [])
                 application: (application : List := [])
                 on-error: (on-error :? :procedure := #f)
                 logger-on-error: (logger-on-error : :procedure := logger-exit-on-error))
  => Server)
```

See [the public constructor](../server.md#new-server) for arguments, ownership,
factory ordering, startup rollback, and configuration behavior.
