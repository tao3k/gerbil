# Loader client

`:std/ensemble/svc/sys/loader/client` implements the borrowed Loader actor facade.

## Exports

| Export | Reference |
| --- | --- |
| `new-loader-client` | [Constructor](#new-loader-client) |

## Reference

### new-loader-client

Constructs `Loader` for a Peer and optional `timeout:`. Each of the five operations
sends its distinct versioned request using `defcall-actor`, checks the reply type,
and propagates actor errors. The facade owns neither the actor nor its Host.
