# Datagram operations

Sending and receiving preserve packet boundaries. A connected datagram
endpoint also has a default peer.

A server that replies to many clients needs the source address of each packet.
A client talking to a single server can select that peer once and reuse it
across sends.

```scheme
(import :std/io/socket/datagram)
```

## Exports

| Binding | Description |
| --- | --- |
| [`datagram-socket-connect`](#datagram-socket-connect) | Associate a default peer with this datagram socket for subsequent sends and receives. |
| [`datagram-socket-recvfrom`](#datagram-socket-recvfrom) | Receive a datagram into the specified output range. |
| [`datagram-socket-sendto`](#datagram-socket-sendto) | Send the selected bytes as one datagram to the specified peer. |

See also [Socket I/O](../socket.md).

## Reference

### Procedures

#### datagram-socket-connect

```scheme def
(def (datagram-socket-connect (sock : datagram-socket)
                              (peer : Address))
  => :void)
```

Associate a default peer with this datagram socket for subsequent sends and
receives.

#### datagram-socket-recvfrom

```scheme def
(def (datagram-socket-recvfrom (sock         : datagram-socket)
                               (peer         : :box)
                               (output       : :u8vector)
                               (output-start : :fixnum)
                               (output-end   : :fixnum)
                               (flags        : :fixnum))
  => :fixnum)
```

Receive a datagram into the specified output range. Store the sender's address in
the `peer` box and return the byte count.

#### datagram-socket-sendto

```scheme def
(def (datagram-socket-sendto (sock        : datagram-socket)
                             (peer        : Address)
                             (input       : :u8vector)
                             (input-start : :fixnum)
                             (input-end   : :fixnum)
                             (flags       : :fixnum))
  => :fixnum)
```

Send the selected bytes as one datagram to the specified peer.
