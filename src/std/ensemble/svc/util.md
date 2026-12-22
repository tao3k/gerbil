# Service implementation utilities

`:std/ensemble/svc/util` shares request/reply and owned-worker handling between
services. It reuses the actor, completion, and thread abstractions; services retain
control of admission, resource ownership, readiness publication, and shutdown order.

A short administrative operation can reply directly from the service actor. A
longer one may need a worker whose completion and cleanup remain the
responsibility of the service that started it.

```scheme
(import :std/ensemble/svc/util)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`join-worker!`](#join-worker) | Join one worker and propagate its failure. |
| [`join-workers!`](#join-workers) | Wait for a list of workers to finish. |
| [`prune-workers!`](#prune-workers) | Join completed workers and retain those still running. |
| [`with-service-error`](#with-service-error) | Report service startup and runtime failures. |
| [`with-service-reply`](#with-service-reply) | Reply to a service request with its result or error. |
| [`request-source-host`](#request-source-host) | Determine the host that originated a request. |

## Reference

### Macros

#### join-worker!

```scheme def
(join-worker! worker log.debug "error joining request" operation: operation)
```

Macro joining an owned worker through `thread-join!/error`. Success discards the
worker's result and returns void. Failure invokes the supplied logging macro with
the message, optional fields, and `exception: (exception->string e)`, then returns
void. The worker expression is evaluated once. Formatting remains inside the
logging macro so disabled logging can skip it. Logging failures themselves escape.

Use this only where a worker failure must not fail the owning service. Joins that
intentionally propagate failures should continue calling `thread-join!/error`.

#### join-workers!

```scheme def
(join-workers! workers log.debug "error joining request")
```

Macro joining each worker in an owned list using `join-worker!`. It leaves the list
unchanged; the controller clears it when its cleanup is complete. No cancellation,
new queue, or timeout policy is introduced.

#### prune-workers!

```scheme def
(prune-workers! self.workers log.debug "error joining request")
```

Macro replacing an owned list variable or slot with its live workers. Completed
workers are joined with `join-worker!` and removed. The controller must exclusively
own list mutations. Optional log fields follow the same convention as above.

#### with-service-error

```scheme def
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

#### with-service-reply

```scheme def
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

### Procedures

#### request-source-host

```scheme def
(def (request-source-host (request    : Envelope)
                          (local-host : :string))
  => :string)
```

Returns the source Handle's host, or `local-host` for an empty-host Handle or a
LocalActor source. `request` is an already admitted Envelope and `local-host` is
the local Host DID. This resolves local addressing for temporary data/cursor grants;
it neither authenticates a request nor grants authority by itself.
