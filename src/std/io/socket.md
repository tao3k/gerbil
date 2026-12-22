# Socket I/O

Import [`:std/io`](../io.md) for the socket constructors and interfaces.
The constructors live in `:std/io/socket/api`. Supply a typed
[address](../net/address.md) to select a local or Internet endpoint.

A stream gives you an ordered sequence of bytes. If your application needs
records, add [message framing](msg/api.md) or define a delimiter. A datagram
already carries a packet boundary.

## Streams and datagrams

| Transport | Connect or bind | Listen |
| --- | --- | --- |
| TCP | [`tcp-connect`](../io.md#tcp-connect) | [`tcp-listen`](../io.md#tcp-connect) |
| Unix domain streams | [`unix-connect`](../io.md#unix-connect) | [`unix-listen`](../io.md#unix-connect) |
| Stream selected by address | [`stream-connect`](../io.md#stream-connect) | [`stream-listen`](../io.md#stream-listen) |
| UDP | [`udp-socket` and `udp-multicast-socket`](../io.md#udp-multicast-socket) | Receive on the bound socket. |

Accepting a connection on a [`ServerSocket`](../io.md#serversocket)
returns a [`StreamSocket`](../io.md#streamsocket). The listener remains
available for the next connection. Close each accepted socket when its
session ends and close the listener when the server stops accepting work.

A [`DatagramSocket`](../io.md#datagramsocket) preserves message boundaries.
On a stream, the application supplies the framing. See the
[network programming tutorial](../../tutorial/proxy/README.md)
for a relay that copies bytes in both directions.
