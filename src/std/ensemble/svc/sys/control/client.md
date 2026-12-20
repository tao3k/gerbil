# Control client

`:std/ensemble/svc/sys/control/client` implements the remote Control facade with
ordinary actor calls and the existing capability checks.

## Exports

| Export | Reference |
| --- | --- |
| `new-control-client` | [Constructor](#new-control-client) |

## Reference

### new-control-client

`(new-control-client peer timeout: default-reply-timeout) => Control`

Borrows a `Peer`. Timeout is real seconds per request. Calls use `defcall-actor`,
so remote failures propagate as actor errors. The facade owns no thread or
connection and needs no close. Process requests are never automatically retried;
caller timeout does not cancel a request that may already have been accepted.
