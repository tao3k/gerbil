# Socket state

The socket records hold the native device and the state shared by the
interface views of that device. Construct sockets through the public socket
API.

A reader and a writer can refer to the same connection. Follow their shared
device when reasoning about which operation owns the socket and when its final
close takes effect.

```scheme
(import :std/io/socket/types)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`basic-client-socket`](#basic-client-socket) | Common socket state for operations on a connected peer. |
| [`basic-server-socket`](#basic-server-socket) | Listening socket state shared by accept operations. |
| [`basic-socket`](#basic-socket) | Holds the socket device, synchronization lock and directional timeouts. |
| [`datagram-socket`](#datagram-socket) | Socket state for sending and receiving individually addressed datagrams. |
| [`stream-socket`](#stream-socket) | Connected byte stream shared by its reader and writer. |
| [`stream-socket-reader`](#stream-socket-reader) | A read-side view of a stream socket with independent shutdown. |
| [`stream-socket-writer`](#stream-socket-writer) | A write-side view of a stream socket with independent shutdown. |

See also [Socket I/O](../socket.md).

## Reference

### Types and templates

#### basic-client-socket

```scheme def
(defstruct (basic-client-socket basic-socket) ())
```

Common socket state for operations on a connected peer.

#### basic-server-socket

```scheme def
(defstruct (basic-server-socket basic-socket) ())
```

Listening socket state shared by accept operations.

#### basic-socket

```scheme def
(defstruct basic-socket
  ((dev         :- SocketDevice)
   (lock        :- RWLock)
   (timeo-in    :- IOTimeout)
   (timeo-out   :- IOTimeout)
   (local       :? Address)
   (remote      :? Address))
  transparent: #f
  print: (dev)
  constructor: :init!)
```

Holds the socket device, synchronization lock and directional timeouts.

#### datagram-socket

```scheme def
(defstruct (datagram-socket basic-client-socket) ())
```

Socket state for sending and receiving individually addressed datagrams.

#### stream-socket

```scheme def
(defstruct (stream-socket basic-client-socket) ())
```

Connected byte stream shared by its reader and writer.

#### stream-socket-reader

```scheme def
(defstruct stream-socket-reader ((sock :- stream-socket))
  final: #t)
```

A read-side view of a stream socket with independent shutdown.

#### stream-socket-writer

```scheme def
(defstruct stream-socket-writer ((sock :- stream-socket))
  final: #t)
```

A write-side view of a stream socket with independent shutdown.
