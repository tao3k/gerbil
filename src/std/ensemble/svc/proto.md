# Service transfer protocols

A service authorizes a transfer before the client opens its application
stream. Two modules separate the exchange of bytes from the lifetime of
the operation.

| Module | Responsibility |
| --- | --- |
| [`:std/ensemble/svc/proto/data`](proto/data.md) | Send or receive a one-shot transfer, optionally compressing the data incrementally. |
| [`:std/ensemble/svc/proto/transfer`](proto/transfer.md) | Give the owning service control over cancellation and completion. |

The [filesystem](sys/fs.md) and [loader](sys/loader.md) services use
the same data protocol. Each service decides where the received bytes
go and what to do when a transfer finishes.
