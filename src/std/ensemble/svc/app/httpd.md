# HTTP application service

An ensemble application can run an HTTP server in its service actor or
supervise a group of native HTTP workers through Exec. Both forms give
Logger access to the request files. The HTTP request path writes directly
to a rotating sink in the process that accepted the connection.

## Exports

| Binding | Purpose |
| --- | --- |
| [`new-httpd-params`](#new-httpd-params) | Supervise an embedded server and its request sink. |
| [`new-httpd-worker-params`](#new-httpd-worker-params) | Supervise a group of workers sharing a listen address. |
| [`run-http-worker`](#run-http-worker) | Process entry point used by the worker group. |

## Reference

### new-httpd-params

`(new-httpd-params name listen mux sink: sink-name log: options)` returns
`ActorParams`. Supply a list of listen addresses and a constructed
`ServerMux`. The default sink name is `/net/httpd` and its active file
is `request.log`. The service owns the listener, sink and file registration
for its lifetime. Its control status returns the configured listeners.

### new-httpd-worker-params

`(new-httpd-worker-params name group-name factory address replicas
environment: env dependencies: groups)` returns `ActorParams`. Supply an
Exec group name, a fully qualified runtime binding for a zero-argument
`ServerMux` factory, one listen address string and a positive replica
count. The factory must be available in the server's release or installed
runtime. Workers start in the service directory. Each receives the
specified environment entries and a separate `GERBIL_EXEC_PRIVATE`
directory. `dependencies:` names prerequisite Exec groups.

Each worker binds its own socket with `SO_REUSEPORT`. At startup the
service checks that every live replica has reported its own PID and the
current launch identifier after binding. Startup failure removes the
group. Once ready, a control status request returns the group's current
`ExecutionGroupStatus`, including per-slot failures and restart counts.
Stopping the service unregisters all file views and removes the group.

Worker slots are numbered from zero. For service `/app/httpd/v0`, slot 2
writes `request.log` in its private directory. Logger exposes its active
file and plain rotated archives under `/app/httpd/v0/worker/2`. A live
follow keeps the slot’s name when Exec replaces the process.
[Logger file access](../sys/logger/files.md)

### run-http-worker

`(run-http-worker home factory address incarnation)` is the `gxrun`
entry point used by the service. It loads the active release for `home`,
calls the factory and starts one HTTP server. It writes an atomic ready
marker in its private directory and serves until stopped.

The [HTTP Server Tutorial](../../../../../doc/tutorials/httpd.md) exercises
the service with four workers and a persistent PostgreSQL pod.
