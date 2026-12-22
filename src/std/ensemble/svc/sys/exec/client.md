# Execution client

The remote `Exec` interface submits execution requests to a Server and
provides access to running executions.

Keep the returned execution interface when the caller needs to observe a
long-running job. The initial request describes what to start, while the
execution describes that particular run.

```scheme
(import :std/ensemble/svc/sys/exec/client)
```

## Exports

| Binding | Description |
| --- | --- |
| [`new-exec-client`](#new-exec-client) | Build an `Exec` client for the given peer, using the specified host and request timeout. |

See also [Exec service](../exec.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `exec-client` | [`Exec`](interface.md#exec) |
| `execution-client` | [`Execution`](interface.md#execution) |
| `execution-io` | [`Closer`](../../../../io/interface/base.md#closer), [`ExecutionIO`](interface.md#executionio) |
| `group-client` | [`ExecutionGroup`](interface.md#executiongroup) |

### Procedures

#### new-exec-client

```scheme def
(def (new-exec-client (peer : Peer) host: (host : Host := (current-host))
                      timeout: (timeout : :real := default-reply-timeout))
  => Exec)
```

Build an `Exec` client for the given peer, using the specified host and request
timeout.
