# WebSocket API

This façade combines endpoint constructors with operations on complete
messages. A single message can span several frames.

Keep the message kind alongside the payload when forwarding traffic. A message
containing the bytes of a UTF-8 string can still be a binary message if the
sender chose that kind.

```scheme
(import :std/net/websocket/api)
```

## Exports

| Binding | Description |
| --- | --- |
| [`WebSocket-recv-all`](#websocket-recv-all) | Collect fragments into one message, enforcing the maximum message size across the entire sequence. |
| [`WebSocket-send-all`](#websocket-send-all) | Send a complete message, splitting it into frames as needed. |

| Module | Re-exported bindings |
| --- | --- |
| [`:std/net/websocket/client`](client.md) | [`websocket-connect`](client.md#websocket-connect) |
| [`:std/net/websocket/interface`](interface.md) | [`+message-binary+`](interface.md#message-binary), [`+message-close+`](interface.md#message-close), [`+message-ping+`](interface.md#message-ping), [`+message-pong+`](interface.md#message-pong), [`+message-text+`](interface.md#message-text), [`+message-types+`](interface.md#message-types), [`+websocket-magic+`](interface.md#websocket-magic), [`+websocket-version+`](interface.md#websocket-version), [`BinaryMessage`](interface.md#binarymessage) |
| [`:std/net/websocket/interface`](interface.md) | [`CloseMessage`](interface.md#closemessage), [`Message`](interface.md#message), [`PingMessage`](interface.md#pingmessage), [`PongMessage`](interface.md#pongmessage), [`TextMessage`](interface.md#textmessage), [`valid-message?`](interface.md#valid-message), [`WebSocket`](interface.md#websocket) |
| [`:std/net/websocket/server`](server.md) | [`websocket-request-handler`](server.md#websocket-request-handler) |

See also [WebSockets](../websocket.md).

## Reference

### Procedures

#### WebSocket-recv-all

```scheme def
(def (WebSocket-recv-all (wsock            : WebSocket)
                         (max-message-size : :fixnum))
  => Message)
```

Collect fragments into one message, enforcing the maximum message size across the
entire sequence.

#### WebSocket-send-all

```scheme def
(def (WebSocket-send-all (wsock : WebSocket)
                         (msg   :~ valid-message? :- Message))
  => :void)
```

Send a complete message, splitting it into frames as needed. A message marked
partial is rejected.
