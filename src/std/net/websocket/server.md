# WebSocket upgrade handler

Install this handler in an HTTP server to negotiate a WebSocket connection.
Once upgraded, the application exchanges messages over the resulting
endpoint.

An HTTP mux can send just one route to the upgrade handler. This lets a page
and its live event stream share a listener while ordinary requests keep their
HTTP handlers.

```scheme
(import :std/net/websocket/server)
```

## Exports

| Binding | Description |
| --- | --- |
| [`websocket-request-handler`](#websocket-request-handler) | Accept an HTTP upgrade. |

See also [WebSockets](../websocket.md).

## Reference

### Procedures

#### websocket-request-handler

```scheme def
(def (websocket-request-handler (continue        : (Fn (WebSocket) :void))
                                (select-protocol : ProtocolSelector := car)
                                max-frame-size: (max-frame-size : :fixnum := default-max-frame-size))
  => RequestHandler)
```

See [`websocket-request-handler`](../websocket.md#websocket-request-handler) in the WebSockets reference.
