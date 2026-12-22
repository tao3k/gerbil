# Supervising local actors

A [Host](../host.md) can register an actor without supervising it.
Use the Supervisor when the Host should also start the actor, apply a
restart policy and stop it during shutdown.

Import `:std/ensemble/host` and call `(host.supervisor)` on a typed Host.
The returned Supervisor is shared. The Host owns its lifetime.

| Topic | What it covers |
| --- | --- |
| [Supervision interface](supervisor/interface.md) | Describe a child or subtree, wait for readiness and inspect its status. |
| [Supervisor implementation](supervisor/supervisor.md) | Follow the lifecycle of the supervisor actor, including restarts and shutdown. |
| [Host bridge](supervisor/proto.md) | See how local messages coordinate the Host's registry with the supervisor. These messages stay inside the process. |
