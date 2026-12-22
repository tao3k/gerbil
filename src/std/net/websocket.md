# WebSockets

## Overview

Use a WebSocket for bidirectional messages over an upgraded HTTP connection. Both the client and the server handler expose the same interface.

A chat service can use one connection for messages in both directions. After
the HTTP upgrade, either peer can send the next message without waiting for
another HTTP request.

```scheme
(import :std/net/websocket)
```

### Echo one message

```scheme
(def (echo-one (ws : WebSocket))
  (ws.send (ws.recv)))
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`Message`](#message), [`BinaryMessage`](#message), [`TextMessage`](#message), [`CloseMessage`](#message), [`PingMessage`](#message), [`PongMessage`](#message) | Choose the payload representation. |
| [`WebSocket`](#websocket) | Send and receive messages. |
| [`+message-text+`](#message-text), [`+message-binary+`](#message-text), [`+message-close+`](#message-text), [`+message-ping+`](#message-text), [`+message-pong+`](#message-text), [`+message-types+`](#message-text) | Inspect the opcode. |
| [`+websocket-version+`](#websocket-version), [`+websocket-magic+`](#websocket-version) | Identify the opening handshake. |
| [`valid-message?`](#valid-message) | Check opcode and payload type. |
| [`websocket-connect`](#websocket-connect) | Open a client connection. |
| [`websocket-request-handler`](#websocket-request-handler) | Accept an HTTP upgrade. |

## Reference

### Types and templates

#### Message

```scheme def
(defstruct (BinaryMessage Message)
  ((data :- :u8vector)))
(defstruct (CloseMessage TextMessage)
  ())
(defstruct Message
  ((type     :- :fixnum)
   (partial? :- :boolean))
  constructor: :init!)
(defstruct (PingMessage BinaryMessage)
  ())
(defstruct (PongMessage BinaryMessage)
  ())
(defstruct (TextMessage Message)
  ((data :- :string)))
```

`TextMessage` and `CloseMessage` take a string. `BinaryMessage`, `PingMessage` and `PongMessage` take a u8vector. The optional second argument is the partial-frame flag, which defaults to `#f`.

#### WebSocket

`send` accepts a message and `recv` returns the next message. Both can raise a closed-stream error. `protocol` returns the negotiated protocol or `#f`. `max-frame-size` reports the frame limit in bytes.

```scheme def
(interface (WebSocket Socket)
  (send (msg :~ valid-message? :- Message)) => :void

  (recv) => Message

  (protocol) => (Maybe :string)

  (max-frame-size) => :fixnum)
```

### Implemented interfaces

A `WebSocket` extends [`Socket`](../io.md#base-socket-functionality), including its close and timeout operations.

### Constants

#### +message-text+

```scheme def
(def +message-text+ #x1)
(def +message-binary+ #x2)
(def +message-close+ #x8)
(def +message-ping+ #x9)
(def +message-pong+ #xA)
(def +message-types+ (list +message-text+ +message-binary+ +message-close+ +message-ping+ +message-pong+))
```

The message type field carries the numeric opcode. `+message-types+` lists the supported codes.

#### +websocket-version+

```scheme def
(def +websocket-version+ "13")
(def +websocket-magic+ "258EAFA5-E914-47DA-95CA-C5AB0DC85B11")
```

The handshake uses version 13 and the WebSocket protocol GUID.

### Procedures

#### valid-message?

```scheme def
(def (valid-message? (msg : Message)))
```

Check that the type field agrees with the concrete message class.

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

Pass a WebSocket URL. Optional keywords select redirects, additional headers, TLS context, subprotocol and frame size. Close the returned socket after use.

#### websocket-request-handler

```scheme def
(def (websocket-request-handler (continue        : (Fn (WebSocket) :void))
                                (select-protocol : ProtocolSelector := car)
                                max-frame-size: (max-frame-size : :fixnum := default-max-frame-size))
  => RequestHandler)
```

The returned HTTP handler passes an accepted socket to `continue`. Handle it within the call. The protocol selector receives the proposed protocol names.
