# Control client

`:std/ensemble/svc/sys/control/client` implements the remote Control facade with
ordinary actor calls and the existing capability checks.

A remote management command can request a restart through this interface.
Establishing that the replacement has become ready requires a subsequent
observation of the Server.

```scheme
(import :std/ensemble/svc/sys/control/client)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`new-control-client`](#new-control-client) | Create a client for the control service. |

## Reference

### Procedures

#### new-control-client

```scheme def
(def (new-control-client (peer : Peer)
                         timeout: (timeout : :real := default-reply-timeout))
  => Control)
```

Borrows a `Peer`. Timeout is real seconds per request. Calls use `defcall-actor`,
so remote failures propagate as actor errors. The facade owns no thread or
connection and needs no close. Process requests are never automatically retried;
caller timeout does not cancel a request that may already have been accepted.
