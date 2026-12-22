# HTTP server lifetime

Construct a Server from its configuration, start it to accept connections
and stop it to release the listeners. Use the Server interface to manage
that lifetime.

Keep the server object in the component that owns the service lifetime. A
program running several listeners can then coordinate startup and shutdown
independently of the handlers serving individual requests.

```scheme
(import :std/net/http/server/server)
```

## Exports

| Binding | Description |
| --- | --- |
| [`new-http-server`](#new-http-server) | Construct a stopped server. |

See also [HTTP server](../server.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `http-server` | [`Server`](interface.md#server) |

### Procedures

#### new-http-server

```scheme def
(def (new-http-server (cfg : ServerConfig))
  => Server)
```

See [`new-http-server`](../server.md#new-http-server) in the HTTP server reference.
