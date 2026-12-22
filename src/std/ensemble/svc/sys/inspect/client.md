# Inspect client

Query a running Server through the [Inspect service](../inspect.md).
The client translates each method call into an actor request and applies
the configured timeout separately to each request.

A console can issue several queries through one client and display their
results locally. Refresh a query when you need the latest state of a service
or connection.

```scheme
(import :std/ensemble/svc/sys/inspect/client)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`new-inspect-client`](#new-inspect-client) | Create a client for the inspection service. |

## Reference

### Procedures

#### new-inspect-client

```scheme def
(def (new-inspect-client (peer : Peer)
                         timeout: (timeout : :real := 30))
  => Inspect)
```

Borrows a `Peer` and sends versioned requests through `defcall-actor`. Timeout is
real seconds per request. Remote failures become actor errors. The client owns no
thread or connection and needs no close. Set a sufficiently large timeout for
inventory queries with many slow services; caller timeout does not cancel work.
