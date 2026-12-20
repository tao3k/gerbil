# FS client

`:std/ensemble/svc/sys/fs/client` implements the borrowed actor facade.

## Exports

| Export | Reference |
| --- | --- |
| `new-fs-client` | [Constructor](#new-fs-client) |

## Reference

### new-fs-client

`(new-fs-client peer timeout: default-reply-timeout) => FS`. Peer is a LocalActor
or Handle. Calls use `defcall-actor` and individual typed requests, translating
actor error replies to exceptions. Handle calls use the current ActorHost. Status
uses `/actor/control/v0`; other operations use `/sys/fs/v0`. The facade owns no
resources and does not stop the service. See [FS](interface.md#fs) for methods.
