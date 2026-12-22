# HTTP client API

This façade combines request construction, HTTP methods and header
utilities. Use `:std/net/http/client` for the public import.

The method chooses what to send. The returned `Request` lets you decide how
much of the response to read. A downloader can stream a large body while a
metadata query can stop after the headers.

```scheme
(import :std/net/http/client/api)
```

## Exports

| Module | Re-exported bindings |
| --- | --- |
| [`:std/net/http/client/methods`](methods.md) | [`defrequest-method`](methods.md#defrequest-method), [`http-delete`](methods.md#http-delete), [`http-get`](methods.md#http-get), [`http-head`](methods.md#http-head), [`http-options`](methods.md#http-options), [`http-post`](methods.md#http-post), [`http-put`](methods.md#http-put) |
| [`:std/net/http/client/request`](request.md) | [`http-connect`](request.md#http-connect), [`http-request`](request.md#http-request), [`Request`](request.md#request), [`Request-close`](request.md#request-close), [`Request-content`](request.md#request-content) |
| [`:std/net/http/client/util`](util.md) | [`http-basic-auth-header`](util.md#http-basic-auth-header), [`http-cookie-header`](util.md#http-cookie-header), [`http-digest-auth-header`](util.md#http-digest-auth-header), [`http-form-data-header`](util.md#http-form-data-header) |

See also [HTTP client](../client.md).
