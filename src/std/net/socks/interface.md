# SOCKS interface

The SOCKS contract describes the proxy operation independently of the
connection used to carry it.

A client can depend on the proxy operation while its caller chooses how to
reach the proxy. This separates the requested destination from the address of
the proxy itself.

```scheme
(import :std/net/socks/interface)
```

## Exports

| Binding | Description |
| --- | --- |
| [`SOCKS`](#socks) | Inspect or use a client proxy. |

See also [SOCKS proxies](../socks.md).

## Reference

### Types and templates

#### SOCKS

```scheme def
(interface SOCKS
  (protocol)
  (proxy-address)
  (connect (address : Address))
  => StreamSocket
  (bind (address :? InetAddress := #f))
  => ServerSocket)
```

SOCKS client interface.

See [`SOCKS`](../socks.md#socks) in the SOCKS proxies reference.
