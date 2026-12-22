# Procedure handlers

Adapt a procedure of two arguments to the RequestHandler interface. The
server supplies a request and the corresponding response handler for each
call.

A closure can capture a database connection pool or a configuration value when
the route is installed. Each request then supplies only the request and
response arguments.

```scheme
(import :std/net/http/server/handlers/closure)
```

## Exports

| Binding | Description |
| --- | --- |
| [`new-closure-handler`](#new-closure-handler) | Wrap a procedure. |

See also [HTTP request handlers](../handlers.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `closure-handler` | [`RequestHandler`](../interface.md#requesthandler) |

### Procedures

#### new-closure-handler

```scheme def
(def (new-closure-handler (proc : :procedure))
  => RequestHandler)
```

See [`new-closure-handler`](../../server.md#new-closure-handler) in the HTTP request handlers reference.
