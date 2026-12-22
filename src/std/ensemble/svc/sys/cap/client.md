# Capability client

Construct a remote `Cap` interface for the target Server. Its methods use
the service protocol to operate on the Server's live capability context.

Use the client when a console needs to inspect or change the running Server's
capability state. Operations apply to the selected Server, even when the
console has its own local profile.

```scheme
(import :std/ensemble/svc/sys/cap/client)
```

## Exports

| Binding | Description |
| --- | --- |
| [`new-cap-client`](#new-cap-client) | Connect a client to the capability administration service. |

See also [Capability administration service](../cap.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `cap-client` | [`Cap`](interface.md#cap) |

### Procedures

#### new-cap-client

```scheme def
(def (new-cap-client (peer : Peer)
                     timeout: (timeout : :real := 30))
  => Cap)
```

See [`new-cap-client`](../cap.md#new-cap-client) in the Capability administration service reference.
