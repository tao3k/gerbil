# WebSocket frames

The implementation handles frame lengths, masking and message assembly. Keep
the configured frame limit distinct from the total length of a fragmented
message.

A large message can arrive in several frames. The frame reader handles their
wire representation so a consumer can work at the level of messages.

```scheme
(import :std/net/websocket/socket)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`websocket`](#websocket) | Tracks the connection's buffered streams, endpoint role, frame limits and close state. |
| [`default-max-frame-size`](#default-max-frame-size) | The default limit is 1 MiB per frame. |
| [`frame-mask!`](#frame-mask) | Apply the repeating frame mask to the selected byte range in place. |
| [`message`](#message) | Construct a message of the requested type, marking it as a fragment when `partial?` is true. |
| [`message-data`](#message-data) | Return the payload as bytes, encoding text messages as UTF-8. |
| [`message-data->string`](#message-data-string) | Return string data unchanged or decode a byte payload as UTF-8. |
| [`message-data->u8vector`](#message-data-u8vector) | Return a byte vector unchanged or encode a string as UTF-8. |
| [`read-frame`](#read-frame) | Read one frame from the buffered input and decode its header and payload. |
| [`write-frame`](#write-frame) | Write a frame header and payload using the masking rules for this endpoint. |

See also [WebSockets](../websocket.md).

## Reference

### Types and templates

#### websocket

```scheme def
(defstruct websocket
  ((sock           :- StreamSocket)
   (reader         :- BufferedReader)
   (writer         :- BufferedWriter)
   (server?        :- :boolean)
   (closed?        :- :boolean)
   (proto          :- (Maybe :string))
   (max-frame-size :- :fixnum)
   (mask           :- (Maybe :u8vector)))
  final: #t
  constructor: :init!)
```

Tracks the connection's buffered streams, endpoint role, frame limits and close
state.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| [`websocket`](#websocket) | [`NetworkTimeout`](../../io/interface/socket.md#networktimeout), [`Socket`](../../io/interface/socket.md#socket) |

### Constants

#### default-max-frame-size

```scheme def
(def default-max-frame-size (expt 2 20))
```

The default limit is 1 MiB per frame.

### Procedures

#### frame-mask!

```scheme def
(def (frame-mask! (data  : :u8vector)
                  (start : :fixnum)
                  (end   : :fixnum)
                  (mask  : :u8vector))
  => :void)
```

Apply the repeating frame mask to the selected byte range in place. Applying the
same mask again recovers the original data.

#### message

```scheme def
(def (message (type     : :fixnum)
              (data     : :t)
              (partial? : :boolean := #f))
  => Message)
```

Construct a message of the requested type, marking it as a fragment when
`partial?` is true.

#### message-data

```scheme def
(def (message-data (msg : Message))
  => :u8vector)
```

Return the payload as bytes, encoding text messages as UTF-8.

#### message-data->string

```scheme def
(def (message-data->string (data : :t))
  => :string)
```

Return string data unchanged or decode a byte payload as UTF-8.

#### message-data->u8vector

```scheme def
(def (message-data->u8vector (data : :t))
  => :u8vector)
```

Return a byte vector unchanged or encode a string as UTF-8.

#### read-frame

```scheme def
(def (read-frame (reader         : BufferedReader)
                 (max-frame-size : :fixnum))
  => (Values :u8vector :fixnum :fixnum))
```

Read one frame from the buffered input and decode its header and payload.

#### write-frame

```scheme def
(def (write-frame (writer : BufferedWriter)
                  (data   : :u8vector)
                  (start  : :fixnum)
                  (end    : :fixnum)
                  (typ    : :fixnum)
                  (fin    : :fixnum)
                  (mask   :? :u8vector))
  => :void)
```

Write a frame header and payload using the masking rules for this endpoint.
