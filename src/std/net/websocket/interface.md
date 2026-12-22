# WebSocket contracts

The message kind distinguishes text, binary data and control frames. Both
client and server endpoints use the same WebSocket interface.

Choose text for a protocol whose messages are strings and binary for payloads
such as encoded images. A close message belongs to the connection lifecycle
and needs separate handling.

```scheme
(import :std/net/websocket/interface)
```

## Exports

| Binding | Description |
| --- | --- |
| [`BinaryMessage`](#binarymessage) | Choose the payload representation. |
| [`CloseMessage`](#closemessage) | Choose the payload representation. |
| [`Message`](#message) | Choose the payload representation. |
| [`PingMessage`](#pingmessage) | Choose the payload representation. |
| [`PongMessage`](#pongmessage) | Choose the payload representation. |
| [`TextMessage`](#textmessage) | Choose the payload representation. |
| [`WebSocket`](#websocket) | Send and receive messages. |
| [`+message-binary+`](#message-binary) | Inspect the opcode. |
| [`+message-close+`](#message-close) | Inspect the opcode. |
| [`+message-ping+`](#message-ping) | Inspect the opcode. |
| [`+message-pong+`](#message-pong) | Inspect the opcode. |
| [`+message-text+`](#message-text) | Inspect the opcode. |
| [`+message-types+`](#message-types) | Inspect the opcode. |
| [`+websocket-magic+`](#websocket-magic) | Identify the opening handshake. |
| [`+websocket-version+`](#websocket-version) | Identify the opening handshake. |
| [`valid-message?`](#valid-message) | Check opcode and payload type. |

See also [WebSockets](../websocket.md).

## Reference

### Types and templates

#### BinaryMessage

```scheme def
(defstruct (BinaryMessage Message) ((data :- :u8vector)))
```

See [`BinaryMessage`](../websocket.md#message) in the WebSockets reference.

#### CloseMessage

```scheme def
(defstruct (CloseMessage TextMessage) ())
```

See [`CloseMessage`](../websocket.md#message) in the WebSockets reference.

#### Message

```scheme def
(defstruct Message
  ((type     :- :fixnum)
   (partial? :- :boolean))
  constructor: :init!)
```

See [`Message`](../websocket.md#message) in the WebSockets reference.

#### PingMessage

```scheme def
(defstruct (PingMessage BinaryMessage) ())
```

See [`PingMessage`](../websocket.md#message) in the WebSockets reference.

#### PongMessage

```scheme def
(defstruct (PongMessage BinaryMessage) ())
```

See [`PongMessage`](../websocket.md#message) in the WebSockets reference.

#### TextMessage

```scheme def
(defstruct (TextMessage Message) ((data :- :string)))
```

See [`TextMessage`](../websocket.md#message) in the WebSockets reference.

#### WebSocket

```scheme def
(interface (WebSocket Socket)
  (send (msg :~ valid-message? :- Message)) => :void
  (recv) => Message
  (protocol) => (Maybe :string)
  (max-frame-size) => :fixnum)
```

See [`WebSocket`](../websocket.md#websocket) in the WebSockets reference.

### Constants

#### +message-binary+

See [`+message-binary+`](../websocket.md#message-text) in the WebSockets reference.

#### +message-close+

See [`+message-close+`](../websocket.md#message-text) in the WebSockets reference.

#### +message-ping+

See [`+message-ping+`](../websocket.md#message-text) in the WebSockets reference.

#### +message-pong+

See [`+message-pong+`](../websocket.md#message-text) in the WebSockets reference.

#### +message-text+

See [`+message-text+`](../websocket.md#message-text) in the WebSockets reference.

#### +message-types+

See [`+message-types+`](../websocket.md#message-text) in the WebSockets reference.

#### +websocket-magic+

See [`+websocket-magic+`](../websocket.md#websocket-version) in the WebSockets reference.

#### +websocket-version+

See [`+websocket-version+`](../websocket.md#websocket-version) in the WebSockets reference.

### Procedures

#### valid-message?

```scheme def
(def (valid-message? (msg : Message)))
```

See [`valid-message?`](../websocket.md#valid-message) in the WebSockets reference.
