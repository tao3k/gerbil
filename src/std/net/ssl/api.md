# TLS API

This façade combines client and server constructors, socket contracts and
TLS errors. The transport remains accessible through the stream I/O
interfaces.

Use the client constructors for outbound connections and the server
constructors for listeners and accepted sockets. Both sides expose the
negotiated stream to ordinary Gerbil I/O code.

```scheme
(import :std/net/ssl/api)
```

## Exports

| Module | Re-exported bindings |
| --- | --- |
| [`:std/net/ssl/client`](client.md) | [`default-client-ssl-context`](client.md#default-client-ssl-context), [`insecure-client-ssl-context`](client.md#insecure-client-ssl-context), [`ssl-client-upgrade`](client.md#ssl-client-upgrade), [`ssl-connect`](client.md#ssl-connect) |
| [`:std/net/ssl/error`](error.md) | [`ssl-error?`](error.md#ssl-error), [`SSLError`](error.md#sslerror), [`SSLHandshakeError`](error.md#sslhandshakeerror) |
| [`:std/net/ssl/interface`](interface.md) | [`SSLSocket`](interface.md#sslsocket), [`TLS`](interface.md#tls) |
| [`:std/net/ssl/libssl`](libssl.md) | [`make-actor-tls-context`](libssl.md#make-actor-tls-context), [`make-client-ssl-context`](libssl.md#make-client-ssl-context), [`make-mutual-tls-context`](libssl.md#make-mutual-tls-context), [`make-server-ssl-context`](libssl.md#make-server-ssl-context), [`ssl-context-add-server-name!`](libssl.md#ssl-context-add-server-name), [`ssl-context-certificate-names`](libssl.md#ssl-context-certificate-names), [`SSL_CTX?`](libssl.md#ssl_ctx) |
| [`:std/net/ssl/server`](server.md) | [`ssl-listen`](server.md#ssl-listen), [`ssl-server-upgrade`](server.md#ssl-server-upgrade) |

See also [SSL/TLS Sockets](../ssl.md).
