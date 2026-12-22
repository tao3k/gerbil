# HTTP application service

## Overview

Start an HTTP server inside the service actor with `new-httpd-params`. To run
several native workers on a shared listen address, use
`new-httpd-worker-params` to supervise the group through Exec.

In either arrangement the process that accepts the connection writes the
request log directly to a rotating sink. Logger can inspect the resulting
files.

```scheme
(import :std/ensemble/svc/app/httpd)
```

### Application loggers

An embedded server writes to `log/request.log` in its service directory.
The default sink name is `/net/httpd`. The [Logger service](../sys/logger.md)
can list, download and search the files by sink name.

Use `call-with-application-log-files` to make another application's files
available to Logger. Supply the sink name, a `LogFiles` implementation and
a thunk. The registration lasts for the dynamic extent of the call.
The application owns the sink and Logger must be running throughout.
See the [example service](../../../../tutorial/ensemble/web.ss).

## Exports

| Binding | Purpose |
| --- | --- |
| [`new-httpd-params`](#new-httpd-params) | Supervise an embedded server and its request sink. |
| [`new-httpd-worker-params`](#new-httpd-worker-params) | Supervise a group of workers sharing a listen address. |
| [`run-http-worker`](#run-http-worker) | Process entry point used by the worker group. |

## Reference

### Procedures

#### new-httpd-params

```scheme def
(def (new-httpd-params (name   : :string)
                       (listen : List)
                       (mux    : ServerMux)
                       sink: (name-of-sink : :string := "/net/httpd")
                       log: (options : LogFileConfig := (LogFileConfig file: "request.log")))
  => ActorParams)
```

`new-httpd-params` returns
`ActorParams`. Supply a list of listen addresses and a constructed
`ServerMux`. The default sink name is `/net/httpd` and its active file
is `request.log`. The service owns the listener, sink and file registration
for its lifetime. Its control status returns the configured listeners.

#### new-httpd-worker-params

```scheme def
(def (new-httpd-worker-params (name : :string) (group-name : :string)
                              (factory : :string) (address : :string)
                              (replicas :~ exec-positive? :- :fixnum)
                              environment: (environment : List := [])
                              dependencies: (dependencies : List := []))
  => ActorParams)
```

`new-httpd-worker-params` returns `ActorParams`. Supply an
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

#### run-http-worker

```scheme def
(def (run-http-worker (home : :string) (factory : :string) (address : :string) (incarnation : :string)))
```

`run-http-worker` is the `gxrun`
entry point used by the service. It loads the active release for `home`,
calls the factory and starts one HTTP server. It writes an atomic ready
marker in its private directory and serves until stopped.

The [HTTP Server Tutorial](../../../../tutorial/httpd/README.md) exercises
the service with four workers and a persistent PostgreSQL pod.
