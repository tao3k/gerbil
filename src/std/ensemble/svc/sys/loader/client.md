# Loader client

A [Loader](../loader.md#loader) client can upload a module to a Server
and request that the Server load it. Uploading and loading are separate
operations, so the caller can inspect the inventory between them.

A deployment tool can finish transferring the required artifacts before
requesting any loads. This makes a failed transfer distinguishable from a
failure while initializing a module.

```scheme
(import :std/ensemble/svc/sys/loader/client)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`new-loader-client`](#new-loader-client) | Create a client for the loader service. |

## Reference

### Procedures

#### new-loader-client

```scheme def
(def (new-loader-client (peer : Peer)
                        timeout: (timeout : :real := default-reply-timeout))
  => Loader)
```

Constructs `Loader` for a Peer and optional `timeout:`. Each of the five operations
sends its distinct versioned request using `defcall-actor`, checks the reply type,
and propagates actor errors. The facade owns neither the actor nor its Host.
