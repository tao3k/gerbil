# WebSocket clients

The client opens a connection and negotiates the HTTP upgrade before
returning a WebSocket.

Once the upgrade succeeds, keep the resulting socket for the conversation. The
server can send an event even when the client has no request outstanding.

```scheme
(import :std/net/websocket/client)
```

## Exports

| Binding | Description |
| --- | --- |
| [`websocket-connect`](#websocket-connect) | Open a client connection. |

See also [WebSockets](../websocket.md).

## Reference

### Procedures

#### websocket-connect

```scheme def
(def (websocket-connect (url : :t)
                        redirect:       (redirect       :  :boolean := #f)
                        headers:        (headers        :^ (AList :string :string) := [])
                        ssl-context:    (ssl-context    :~ SSL_CTX? :- :foreign := (default-client-ssl-context))
                        protocol:       (proto          :? :string := #f)
                        max-frame-size: (max-frame-size :  :fixnum := default-max-frame-size))
  => WebSocket)
```

HTTP checks the complete header list before connecting.

See [`websocket-connect`](../websocket.md#websocket-connect) in the WebSockets reference.
