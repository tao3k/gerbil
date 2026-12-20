# Resolver client

`:std/ensemble/svc/sys/resolver/client` implements the Host Resolver interface over
the administration actor protocol using `defcall-actor`.

## Exports

| Export | Reference |
| --- | --- |
| `new-resolver-client` | [Constructor](#new-resolver-client) |

## Reference

### new-resolver-client

`new-resolver-client(peer, timeout: 10)` returns a Resolver with the same operations
as the [local Host facade](../resolver.md#resolver). It borrows the peer and owns no
Host or storage resources. Errors use the standard !Error/ActorError translation.
The timeout bounds waiting for replies, not the lifetime of an admitted operation.
