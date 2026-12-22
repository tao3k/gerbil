# SOCKS proxies

Use a proxy to open a stream to a destination, or start a local SOCKS server. The client supports SOCKS4, SOCKS4a and SOCKS5.

A client has two destinations to keep straight. It first reaches the proxy,
then asks the proxy to reach the application server. The resulting stream
carries the application protocol.

```scheme
(import :std/net/socks)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`SOCKS`](#socks) | Inspect or use a client proxy. |
| [`SocksServer`](#socksserver) | Own a running server. |
| [`socks-connect`](#socks-connect) | Build a connector for one proxy. |
| [`socks-proxy`](#socks-proxy) | Open a proxy session. |
| [`start-socks-server!`](#start-socks-server) | Start a SOCKS listener. |
| [`stop-socks-server!`](#stop-socks-server) | Stop a server. |

## Reference

### Types and templates

#### SOCKS

`protocol` identifies the version and `proxy-address` returns the proxy endpoint. `connect` opens a stream to a destination. `bind` requests a listener at the proxy.

```scheme def
(interface SOCKS
  (protocol)

  (proxy-address)

  (connect (address : Address))
  => StreamSocket

  (bind (address :? InetAddress := #f))
  => ServerSocket)
```

#### SocksServer

```scheme def
(defstruct SocksServer
  ((sock   : ServerSocket)
   (thread : :thread)))
```

Keep the handle from `start-socks-server!` so that you can stop the listener.

### Implemented interfaces

The protocol-specific clients implement `SOCKS`. The caller owns the [stream socket](../io.md#stream-sockets) returned by `connect`.

### Procedures

#### socks-connect

```scheme def
(def (socks-connect proxy-address (protocol 'SOCKS4)))
```

Return a procedure taking a destination address. Each invocation opens a new connection through the proxy.

#### socks-proxy

```scheme def
(def (socks-proxy proxy-address (protocol 'SOCKS4)))
```

Choose `'SOCKS4`, `'SOCKS4a` or `'SOCKS5`. The default is `'SOCKS4`.

#### start-socks-server!

```scheme def
(def (start-socks-server! (addr : InetAddress)
                          allow-bind: (allow-bind? #f))
  => SocksServer)
```

Listen at the given Internet address. BIND requests are disabled unless `allow-bind: #t` is supplied.

#### stop-socks-server!

```scheme def
(def (stop-socks-server! (server : SocksServer))
  => :void)
```

Close the listener associated with the supplied server handle.
