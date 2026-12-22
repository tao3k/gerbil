# Socket constructors

Use a listener to accept stream connections, a connector to initiate one, or
a datagram endpoint to exchange individual packets.

For a stream server, open one listener and pass each accepted connection to a
handler. The handler owns its connection and can use the same buffered
operations as a client.

```scheme
(import :std/io/socket/api)
```

## Exports

| Binding | Description |
| --- | --- |
| [`default-connect-timeout`](#default-connect-timeout) | Inspect socket defaults. |
| [`default-listen-backlog`](#default-listen-backlog) | Inspect socket defaults. |
| [`default-listen-sockopts`](#default-listen-sockopts) | Inspect socket defaults. |
| [`stream-connect`](#stream-connect) | Connect to a stream endpoint. |
| [`stream-listen`](#stream-listen) | Listen at a stream endpoint. |
| [`tcp-connect`](#tcp-connect) | Open a TCP client or server. |
| [`tcp-listen`](#tcp-listen) | Open a TCP client or server. |
| [`udp-multicast-socket`](#udp-multicast-socket) | Open a datagram socket. |
| [`udp-socket`](#udp-socket) | Open a datagram socket. |
| [`unix-connect`](#unix-connect) | Open a local client or server. |
| [`unix-listen`](#unix-listen) | Open a local client or server. |

See also [Socket I/O](../socket.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `basic-client-socket` | [`ClientSocket`](../interface/socket.md#clientsocket) |
| `basic-server-socket` | [`ServerSocket`](../interface/socket.md#serversocket) |
| `basic-socket` | [`Closer`](../interface/base.md#closer), [`NetworkTimeout`](../interface/socket.md#networktimeout), [`Socket`](../interface/socket.md#socket) |
| `datagram-socket` | [`DatagramSocket`](../interface/socket.md#datagramsocket) |
| `stream-socket` | [`StreamSocket`](../interface/socket.md#streamsocket) |
| `stream-socket-reader` | [`Closer`](../interface/base.md#closer), [`Reader`](../interface/base.md#reader) |
| `stream-socket-writer` | [`Closer`](../interface/base.md#closer), [`Writer`](../interface/base.md#writer) |

### Constants

#### default-connect-timeout

See [`default-connect-timeout`](../../io.md#default-connect-timeout) in the Socket I/O reference.

#### default-listen-backlog

See [`default-listen-backlog`](../../io.md#default-connect-timeout) in the Socket I/O reference.

#### default-listen-sockopts

See [`default-listen-sockopts`](../../io.md#default-connect-timeout) in the Socket I/O reference.

### Procedures

#### stream-connect

```scheme def
(def (stream-connect (addr  : Address)
                     (timeo : IOTimeout := default-connect-timeout))
  => StreamSocket)
```

See [`stream-connect`](../../io.md#stream-connect) in the Socket I/O reference.

#### stream-listen

```scheme def
(def (stream-listen (addr : Address)
                    backlog:  (backlog  : :fixnum := default-listen-backlog)
                    sockopts: (sockopts : (AList SockOpt :t) := default-listen-sockopts))
  => ServerSocket)
```

See [`stream-listen`](../../io.md#stream-listen) in the Socket I/O reference.

#### tcp-connect

```scheme def
(def (tcp-connect (addr  : InetAddress)
                  (timeo : IOTimeout := default-connect-timeout))
  => StreamSocket)
```

See [`tcp-connect`](../../io.md#tcp-connect) in the Socket I/O reference.

#### tcp-listen

```scheme def
(def (tcp-listen (addr : InetAddress)
                 backlog:  (backlog  : :fixnum := default-listen-backlog)
                 sockopts: (sockopts : (AList SockOpt :t) := default-listen-sockopts))
  => ServerSocket)
```

See [`tcp-listen`](../../io.md#tcp-connect) in the Socket I/O reference.

#### udp-multicast-socket

```scheme def
(def (udp-multicast-socket (group-ip-address : IPAddress)
                           (local-address    : InetAddress)
                           interface: (ifindex   : :fixnum := 0)
                           loopback:  (loopback? : :boolean := #f)))
```

See [`udp-multicast-socket`](../../io.md#udp-multicast-socket) in the Socket I/O reference.

#### udp-socket

```scheme def
(def (udp-socket (address :? InetAddress := #f))
  => DatagramSocket)
```

See [`udp-socket`](../../io.md#udp-multicast-socket) in the Socket I/O reference.

#### unix-connect

```scheme def
(def (unix-connect (addr  : UnixAddress)
                   (timeo : IOTimeout := !NoTimeout))
  => StreamSocket)
```

See [`unix-connect`](../../io.md#unix-connect) in the Socket I/O reference.

#### unix-listen

```scheme def
(def (unix-listen (addr : UnixAddress)
                  backlog:  (backlog  : :fixnum := default-listen-backlog)
                  sockopts: (sockopts : (AList SockOpt :t) := default-listen-sockopts))
  => ServerSocket)
```

See [`unix-listen`](../../io.md#unix-connect) in the Socket I/O reference.
