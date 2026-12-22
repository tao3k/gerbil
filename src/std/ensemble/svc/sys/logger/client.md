# Logger client

Construct the remote logging façade to change logging configuration and
inspect recorded output. Ordinary application log calls use `:std/log`.

A remote console can inspect the log inventory before deciding whether to
search, download a file or watch new messages as they arrive. Keep the client
for the duration of that investigation.

```scheme
(import :std/ensemble/svc/sys/logger/client)
```

## Exports

| Binding | Description |
| --- | --- |
| [`new-logger`](#new-logger) | Handle calls use the current ActorHost and its ordinary capability checks. |

See also [Logger service](../logger.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `logger-client` | [`Logger`](interface.md#logger) |

### Procedures

#### new-logger

```scheme def
(def (new-logger (peer : Peer)
                 timeout: (timeout : :real := default-reply-timeout))
  => Logger)
```

See [`new-logger`](../logger.md#new-logger) in the Logger service reference.
