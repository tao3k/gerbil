# Stream socket endpoints

The two directions of a connected stream have separate reader and writer
views. Coordinate their shutdown when a protocol finishes sending before it
finishes reading.

For example, a client can signal the end of an upload by closing its writing
direction and still read the server's final response through the reading
direction.

```scheme
(import :std/io/socket/stream)
```

## Exports

| Binding | Description |
| --- | --- |
| [`stream-socket-close-reader`](#stream-socket-close-reader) | Shut down the receive half of the socket while leaving the send half available. |
| [`stream-socket-close-writer`](#stream-socket-close-writer) | Shut down the send half so the peer can observe end of input. |
| [`stream-socket-get-reader`](#stream-socket-get-reader) | Create a `Reader` sharing this socket. |
| [`stream-socket-get-writer`](#stream-socket-get-writer) | Create a `Writer` sharing this socket. |
| [`stream-socket-read`](#stream-socket-read) | Receive stream data into the destination byte range and report the number of bytes read. |
| [`stream-socket-shutdown`](#stream-socket-shutdown) | Disable input, output or both according to the direction argument. |
| [`stream-socket-write`](#stream-socket-write) | Send bytes from the supplied range through the stream socket. |

See also [Socket I/O](../socket.md).

## Reference

### Procedures

#### stream-socket-close-reader

```scheme def
(def (stream-socket-close-reader (reader : stream-socket-reader))
  => :void)
```

Shut down the receive half of the socket while leaving the send half available.

#### stream-socket-close-writer

```scheme def
(def (stream-socket-close-writer (writer : stream-socket-writer))
  => :void)
```

Shut down the send half so the peer can observe end of input.

#### stream-socket-get-reader

```scheme def
(def (stream-socket-get-reader (sock : stream-socket))
  => Reader)
```

Create a `Reader` sharing this socket. Closing it shuts down input.

#### stream-socket-get-writer

```scheme def
(def (stream-socket-get-writer (sock : stream-socket))
  => Writer)
```

Create a `Writer` sharing this socket. Closing it shuts down output.

#### stream-socket-read

```scheme def
(def (stream-socket-read (reader       : stream-socket-reader)
                         (output       : :u8vector)
                         (output-start : :fixnum)
                         (output-end   : :fixnum)
                         (input-need   : :fixnum))
  => :fixnum)
```

Receive stream data into the destination byte range and report the number of bytes
read.

#### stream-socket-shutdown

```scheme def
(def (stream-socket-shutdown (sock : stream-socket) (dir : :fixnum))
  => :void)
```

Disable input, output or both according to the direction argument.

#### stream-socket-write

```scheme def
(def (stream-socket-write (writer      : stream-socket-writer)
                          (input       : :u8vector)
                          (input-start : :fixnum)
                          (input-end   : :fixnum))
  => :fixnum)
```

Send bytes from the supplied range through the stream socket.
