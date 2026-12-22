# Application service trees

Standard application services will use `:std/ensemble/svc/app/<service>`. Programmer
services may live in any package. The runtime contract must not depend on the module
being installed under std or on its module path matching its configured service name.

No standard app service inventory or Service lifecycle interface is fixed yet.
Use a small programmer-defined store/jobs/frontend tree to establish requirements:

```text
app
  store       persistent state owner
  jobs        coordinator and independently supervised workers
  frontend    public request actor
```

Jobs depends on Store; Frontend depends on Jobs. These are service dependencies,
separate from module imports and the slash hierarchy of names. Reuse Supervisor
dependency and shutdown behavior rather than adding a separate recovery engine.

The whole app tree is created only after every configured sys service is ready.
Every initializer and actor must see the live current-server, the Server home in
current-server-directory, and its own service directory as current-directory.
Configuration resides in that directory's `config` file; persistent data survives
service stop and configuration removal.

The fixture should test a module outside std, duplicate relative filenames in
different service directories, actor restart context, readiness ordering, retained
failure status, and shutdown with Logger still available. Use these observations
to add methods to Server rather than committing to the earlier illustrative
Service.initialize proposal before its ownership semantics have been exercised.

## Application loggers

The HTTP application service uses `new-http-server` and accepts a mux and listener addresses through `new-httpd-params`. It starts and stops the HTTP server in its own service directory. The HTTP server owns one rotating request sink, named `/net/httpd` by default. Its active file is `log/request.log`.

An application can call `call-with-application-log-files` in the local Logger service module with a sink name, a `LogFiles` implementation, and a thunk. The files are registered while the thunk runs and unregistered on exit. The application retains ownership of the sink and depends on Logger for the lifetime of the registration. HTTP clients can generate a request, then an Ensemble operator can list, download, or search the record through the Logger protocol by choosing that sink. Live subscriptions through `Logger.stream` observe the process logger. [Garden service factory](../../../../../tutorial/ensemble/web.ss) · [Logger API](../../../../../std/ensemble/svc/sys/logger.md)
