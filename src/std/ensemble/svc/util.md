# Service implementation utilities

`:std/ensemble/svc/util` shares request/reply and owned-worker handling between
services. It reuses the actor, completion, and thread abstractions; services retain
control of admission, resource ownership, readiness publication, and shutdown order.

## Exports

| Export | Reference |
| --- | --- |
| `join-worker!` | [Join one worker](#join-worker) |
| `join-workers!` | [Drain workers](#join-workers) |
| `prune-workers!` | [Reap completed workers](#prune-workers) |
| `with-service-reply` | [Reply boundary](#with-service-reply) |
| `with-service-error` | [Service error boundary](#with-service-error) |
| `request-source-host` | [Source identity](#request-source-host) |

## Reference

### join-worker!

```scheme
(join-worker! worker log.debug "error joining request" operation: operation)
```

Macro joining an owned worker through `thread-join!/error`. Success discards the
worker's result and returns void. Failure invokes the supplied logging macro with
the message, optional fields, and `exception: (exception->string e)`, then returns
void. The worker expression is evaluated once. Formatting remains inside the
logging macro so disabled logging can skip it. Logging failures themselves escape.

Use this only where a worker failure must not fail the owning service. Joins that
intentionally propagate failures should continue calling `thread-join!/error`.

### join-workers!

```scheme
(join-workers! workers log.debug "error joining request")
```

Macro joining each worker in an owned list using `join-worker!`. It leaves the list
unchanged; the controller clears it when its cleanup is complete. No cancellation,
new queue, or timeout policy is introduced.

### prune-workers!

```scheme
(prune-workers! self.workers log.debug "error joining request")
```

Macro replacing an owned list variable or slot with its live workers. Completed
workers are joined with `join-worker!` and removed. The controller must exclusively
own list mutations. Optional log fields follow the same convention as above.

### with-service-reply

```scheme
(with-service-reply request
  (e (log.debug "request failed" exception: (exception->string e)))
  operation ...)
```

Macro evaluating the request once, then the operation body. The body's result is
wrapped in `!OK`. On an operation error, the handler runs with its exception bound
to `e`, and the response becomes `!Error` containing `exception->string`.

The reply is sent outside the operation catch. A send failure propagates without
running the operation error handler or attempting another reply. The handler owns
logging policy; production service wrappers include the `exception:` field.

Use for synchronous operation results, including work performed in a reply
subactor. Services with deferred replies retain their explicit reply ownership.

### with-service-error

```scheme
(with-service-error ready log.error "service failed"
  initialization-and-loop ...)
```

Macro catching a service-body failure, posting the original exception to `ready`
only if readiness has not yet been published, logging it with `exception:`, and
reraising it. The successful body result is unchanged. Owned cleanup belongs inside
the body, normally through `unwind-protect!`, so it runs before error publication.

The macro does not post successful readiness, establish a directory, construct
resources, or choose a restart policy. Logger's process-wide ownership and custom
failure policy remain explicit in Logger rather than using this boundary.

### request-source-host

```scheme
(request-source-host request local-host) => :string
```

Returns the source Handle's host, or `local-host` for an empty-host Handle or a
LocalActor source. `request` is an already admitted Envelope and `local-host` is
the local Host DID. This resolves local addressing for temporary data/cursor grants;
it neither authenticates a request nor grants authority by itself.
