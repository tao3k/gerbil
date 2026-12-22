# Ensemble services

A [Server](server.md) runs services under supervision. Each service
defines the operations it accepts, how a client reaches it and which
resources the service owns. Import individual modules under
`:std/ensemble/svc`.

| Package or module | Use it to |
| --- | --- |
| [Application services](svc/app.md) | Run an application such as an HTTP server under supervision. |
| [Service protocols](svc/proto.md) | Transfer data over an application stream and manage the lifetime of a transfer. |
| [System services](svc/sys.md) | Inspect and administer a running Server. |
| [`:std/ensemble/svc/util`](svc/util.md) | Implement request handling and worker cleanup shared by services. |

For example, the [filesystem service](svc/sys/fs.md) chooses the files
a client may access. The [data protocol](svc/proto/data.md) carries the
bytes. A service that stores data elsewhere can reuse the same protocol.
