# SOCKS client protocols

Choose a client procedure according to the version supported by the proxy.
The requested destination travels through the proxy connection.

A proxy that accepts a host name can resolve it on the far side of the
connection. Preserve the name until you have chosen the protocol variant and
decided where resolution belongs.

```scheme
(import :std/net/socks/client)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`socks4-open`](#socks4-open) | Connect to the proxy and return a SOCKS4 client for subsequent requests. |
| [`socks4a-open`](#socks4a-open) | Connect to the proxy and return a SOCKS4a client that can supply a domain name to the proxy. |
| [`socks5-open`](#socks5-open) | Connect and perform the SOCKS5 handshake before returning the proxy client. |

See also [SOCKS proxies](../socks.md).

## Reference

### Procedures

#### socks4-open

```scheme def
(def (socks4-open (proxy : Address)))
```

Connect to the proxy and return a SOCKS4 client for subsequent requests.

#### socks4a-open

```scheme def
(def (socks4a-open (proxy : Address)))
```

Connect to the proxy and return a SOCKS4a client that can supply a domain name to
the proxy.

#### socks5-open

```scheme def
(def (socks5-open (proxy : Address)))
```

Connect and perform the SOCKS5 handshake before returning the proxy client.
