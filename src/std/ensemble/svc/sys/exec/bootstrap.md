# Subserver bootstrap

This internal Exec module handles the private startup connection between the
execution owner and the subserver process.

## Exports

| Export | Purpose |
| --- | --- |
| [SubserverBootstrap, rendezvous](#bootstrap-values) | Child configuration and parent-owned endpoint. |
| [container-slot, container-rendezvous](#bootstrap-values) | Mount points for the child slot and bootstrap directory inside a container. |
| [call-with-rendezvous, await-subserver](#parent) | Manage the socket and accept readiness. |
| [call-with-bootstrap, bootstrap-send](#child) | Read startup inputs and send the result. |

## Reference

### Bootstrap values

`SubserverBootstrap` carries the launch descriptor, home, inherited roots, input
anchors, optional cgroup root, and the resolved announcements for a container
listener. The child sees its home under `container-slot` and connects to
the socket under `container-rendezvous`. `rendezvous` holds the listener and a
temporary copy of the unlock credential inside the parent process.

### Parent

`call-with-rendezvous` obtains the credential from the parent's encrypted
keystore and creates a private socket directory for one execution.
`await-subserver` sends the credential and configuration over the accepted
connection and waits for readiness. Each replacement receives a fresh trust
snapshot. The execution owner closes the listener when the payload exits.

### Child

`call-with-bootstrap` reads the length-prefixed credential and configuration,
invokes its callback and cleanses the credential buffer on return or error.
`bootstrap-send` writes and flushes the startup result on the same socket.
