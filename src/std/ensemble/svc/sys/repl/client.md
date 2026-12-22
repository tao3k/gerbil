# Remote evaluation client

The client submits code to the Server and receives evaluation results. The
interactive frontend is responsible for expansion.

Use the [interactive frontend](../../../client/repl.md) for a prompt with
module synchronization. The client here is the lower layer for programs that
already have code ready to send.

```scheme
(import :std/ensemble/svc/sys/repl/client)
```

## Exports

| Binding | Description |
| --- | --- |
| [`new-repl-client`](#new-repl-client) | Create a client that opens REPL sessions on the given peer. |

See also [REPL service](../repl.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `repl-client` | [`Repl`](interface.md#repl) |
| `session-client` | [`Closer`](../../../../io/interface/base.md#closer), [`ReplSession`](interface.md#replsession) |

### Procedures

#### new-repl-client

```scheme def
(def (new-repl-client (peer : Peer)
                      host: (host : Host := (current-host))
                      timeout: (timeout : :real := 300))
  => Repl)
```

Create a client that opens REPL sessions on the given peer.
