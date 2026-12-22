# Accepting connections

An accept operation waits on the listening socket and returns a separate
endpoint for the peer. Keep the listener open to serve subsequent
connections.

Keep the listener in the accept loop and give the accepted socket to a
handler. A slow conversation can then run in its own thread while the loop
accepts more clients.

```scheme
(import :std/io/socket/server)
```

## Exports

| Binding | Description |
| --- | --- |
| [`server-socket-accept`](#server-socket-accept) | Wait for a connection and return its stream socket. |

See also [Socket I/O](../socket.md).

## Reference

### Procedures

#### server-socket-accept

```scheme def
(def (server-socket-accept (sock : basic-server-socket))
  => StreamSocket)
```

Wait for a connection and return its stream socket. The listening socket remains
available for further accepts.
