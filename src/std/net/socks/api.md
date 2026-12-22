# SOCKS connection API

Open a connection through a proxy or prepare a connector for repeated use.
The proxy endpoint and the destination address have distinct roles.

Use `socks-connect` when several connections will go through the same proxy.
Code that already accepts a connector can then keep taking ordinary
destination addresses.

```scheme
(import :std/net/socks/api)
```

## Exports

| Binding | Description |
| --- | --- |
| [`socks-connect`](#socks-connect) | Build a connector for one proxy. |
| [`socks-proxy`](#socks-proxy) | Open a proxy session. |

| Module | Re-exported bindings |
| --- | --- |
| [`:std/net/socks/interface`](interface.md) | [`SOCKS`](interface.md#socks) |
| [`:std/net/socks/server`](server.md) | [`SocksServer`](server.md#socksserver), [`start-socks-server!`](server.md#start-socks-server), [`stop-socks-server!`](server.md#stop-socks-server) |

See also [SOCKS proxies](../socks.md).

## Reference

### Procedures

#### socks-connect

```scheme def
(def (socks-connect proxy-address (protocol 'SOCKS4)))
```

See [`socks-connect`](../socks.md#socks-connect) in the SOCKS proxies reference.

#### socks-proxy

```scheme def
(def (socks-proxy proxy-address (protocol 'SOCKS4)))
```

See [`socks-proxy`](../socks.md#socks-proxy) in the SOCKS proxies reference.
