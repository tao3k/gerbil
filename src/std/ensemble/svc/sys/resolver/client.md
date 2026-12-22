# Resolver client

`:std/ensemble/svc/sys/resolver/client` implements the Host Resolver interface over
the administration actor protocol using `defcall-actor`.

The selected Server performs the lookup using its own address book and
upstreams. Reuse the client when comparing several destinations from that
Server's point of view.

```scheme
(import :std/ensemble/svc/sys/resolver/client)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`new-resolver-client`](#new-resolver-client) | Create a client for the resolver service. |

## Reference

### Procedures

#### new-resolver-client

```scheme def
(def (new-resolver-client (peer : Peer)
                          timeout: (timeout : :real := 10))
  => Resolver)
```

`new-resolver-client(peer, timeout: 10)` returns a Resolver with the same operations
as the [local Host facade](../resolver.md#resolver). It borrows the peer and owns no
Host or storage resources. Errors use the standard !Error/ActorError translation.
The timeout bounds waiting for replies, not the lifetime of an admitted operation.
