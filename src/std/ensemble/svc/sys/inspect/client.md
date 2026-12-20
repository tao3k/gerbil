# Inspect client

`:std/ensemble/svc/sys/inspect/client` adapts Inspect operations to actor requests.

## Exports

| Export | Reference |
| --- | --- |
| `new-inspect-client` | [Constructor](#new-inspect-client) |

## Reference

### new-inspect-client

`(new-inspect-client peer timeout: 30) => Inspect`

Borrows a `Peer` and sends versioned requests through `defcall-actor`. Timeout is
real seconds per request. Remote failures become actor errors. The client owns no
thread or connection and needs no close. Set a sufficiently large timeout for
inventory queries with many slow services; caller timeout does not cancel work.
