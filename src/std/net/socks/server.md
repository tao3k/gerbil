# SOCKS server lifetime

The server owns a listener and the work of handling accepted connections.
Pair startup with shutdown when the service leaves scope.

The listener accepts a connection to the proxy. Each client then names a
second destination, and the proxy relays traffic between the two connections
for the lifetime of the session.

```scheme
(import :std/net/socks/server)
```

## Exports

| Binding | Description |
| --- | --- |
| [`SocksServer`](#socksserver) | Own a running server. |
| [`start-socks-server!`](#start-socks-server) | Start a SOCKS listener. |
| [`stop-socks-server!`](#stop-socks-server) | Stop a server. |

See also [SOCKS proxies](../socks.md).

## Reference

### Types and templates

#### SocksServer

```scheme def
(defstruct SocksServer
  ((sock   : ServerSocket)
   (thread : :thread)))
```

See [`SocksServer`](../socks.md#socksserver) in the SOCKS proxies reference.

### Procedures

#### start-socks-server!

```scheme def
(def (start-socks-server! (addr : InetAddress)
                          allow-bind: (allow-bind? #f))
  => SocksServer)
```

See [`start-socks-server!`](../socks.md#start-socks-server) in the SOCKS proxies reference.

#### stop-socks-server!

```scheme def
(def (stop-socks-server! (server : SocksServer))
  => :void)
```

See [`stop-socks-server!`](../socks.md#stop-socks-server) in the SOCKS proxies reference.
