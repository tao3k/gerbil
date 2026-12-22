# Application services

An application service gives a Server responsibility for starting and
stopping an application. The [HTTP service](app/httpd.md) illustrates
two ways to place the application.

- Use `new-httpd-params` to run the HTTP server in the service actor.
- To isolate the HTTP workers in separate processes, use the worker
  configuration in [`:std/ensemble/svc/app/httpd`](app/httpd.md) with
  the [Exec service](sys/exec.md).

In both configurations the process that accepts the connection writes
the request log. The [Logger service](sys/logger.md) provides access
to those logs.
