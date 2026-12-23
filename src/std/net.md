# Networking

Start with [standard I/O](io.md) for connected sockets, listeners and
buffered streams. For HTTP, use [the client](net/http/client.md) to issue
requests or [the server](net/http/server.md) to dispatch requests to handlers.
The [local example](net/http.md) runs both ends. The [HTTP tutorial](../tutorial/httpd/README.md) builds a complete service.
The [network programming tutorial](../tutorial/proxy/README.md) builds a bidirectional
relay.

## Modules

| Import | Use it to |
| --- | --- |
| [`:std/net/http/client`](net/http/client.md) | Send HTTP requests and read responses. |
| [`:std/net/http/server`](net/http/server.md) | Configure a listener, request multiplexer and handlers. |
| [`:std/net/websocket`](net/websocket.md) | Exchange WebSocket messages. |
| [`:std/net/address`](net/address.md) | Describe and resolve network endpoints. |
| [`:std/net/netip`](net/netip.md) | Work with IP addresses. |
| [`:std/net/uri`](net/uri.md) | Encode and decode URI components. |
| [`:std/net/url`](net/url.md) | Parse URLs and resolve relative references. |
| [`:std/net/mime/types`](net/mime.md) | Look up media types and filename extensions. |
| [`:std/net/ssl`](net/ssl.md) | Configure TLS connections. |
| [`:std/net/waf`](net/waf.md) | Run ModSecurity rules, such as the OWASP Core Rule Set, over requests, as Coraza does. |
| [`:std/net/waf/libinjection`](net/waf/libinjection.md) | Detect SQL injection and cross-site scripts in request values, as libinjection does. |
| [`:std/net/socks`](net/socks.md) | Connect through a SOCKS proxy. |
| [`:std/net/smtp`](net/smtp.md) | Send mail through an SMTP server. |
| [`:std/net/sasl`](net/sasl.md) | Implement authentication exchanges. |
| [`:std/net/json-rpc`](net/json-rpc.md) | Exchange JSON-RPC requests and responses. |
| [`:std/net/s3`](net/s3.md) | Access S3 buckets and objects. |
| [`:std/net/repl`](net/repl.md) | Run a network REPL for debugging. |
| [`:std/net/request`](net/request.md) | Use the v0.18 HTTP client compatibility API. |

## Client and server names

The client and server both define `Request`. If a module needs both, use
an import prefix or import only the bindings it needs.

```scheme
(import (prefix-in :std/net/http/client client.)
        (prefix-in :std/net/http/server server.))
```
