# Connecting and listening

These helpers initialize the underlying socket for a connection or a
listener. The public constructors choose the appropriate domain and socket
type.

The setup differs on the two ends of a conversation. A client connects to a
remote address. A server binds a local address and keeps it available for
successive accepts.

```scheme
(import :std/io/socket/socket)
```

## Exports

| Binding | Description |
| --- | --- |
| [`socket-connect`](#socket-connect) | Open and connect a socket device for the endpoint, observing the connection timeout. |
| [`socket-listen`](#socket-listen) | Open a socket device, apply the options and bind it to the address for listening with the given backlog. |

See also [Socket I/O](../socket.md).

## Reference

### Procedures

#### socket-connect

```scheme def
(def (socket-connect (addr  : EndpointAddress)
                     (type  : :fixnum)
                     (proto : :fixnum)
                     (timeo : IOTimeout))
  => SocketDevice)
```

Open and connect a socket device for the endpoint, observing the connection
timeout.

#### socket-listen

```scheme def
(def (socket-listen (addr     : EndpointAddress)
                    (type     : :fixnum)
                    (proto    : :fixnum)
                    (backlog  : :fixnum)
                    (sockopts : (AList SockOpt :t)))
  => SocketDevice)
```

Open a socket device, apply the options and bind it to the address for listening
with the given backlog.
