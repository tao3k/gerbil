# TLS socket contracts

The socket interface exposes TLS-specific operations alongside the
byte-stream operations of a connected socket.

A protocol parser can take a plain byte reader once the handshake is complete.
Keep the `SSLSocket` at the layer that needs to inspect or manage the TLS
connection itself.

```scheme
(import :std/net/ssl/interface)
```

## Exports

| Binding | Description |
| --- | --- |
| [`SSLSocket`](#sslsocket) | Use TLS over a stream socket. |
| [`TLS`](#tls) | Inspect the TLS session. |

See also [SSL/TLS Sockets](../ssl.md).

## Reference

### Types and templates

#### SSLSocket

```scheme def
(interface (SSLSocket StreamSocket TLS))
```

See [`SSLSocket`](../ssl.md#sslsocket) in the SSL/TLS Sockets reference.

#### TLS

```scheme def
(interface TLS
  (peer-certificate))
```

See [`TLS`](../ssl.md#tls) in the SSL/TLS Sockets reference.
