# Legacy HTTP requests

## Overview

This module is deprecated. Use [the HTTP client](http/client.md) for new code.
The `http-` procedures are re-exported from that module. The `request-`
procedures preserve the older names for operations on a `Request`.

When migrating a client, update the import and the request accessors together.
Check the response lifetime as well. A caller that reads only the status still
has to close the request.

```scheme
(import :std/net/request)
```

### Reading a response

Choose one way to consume the body. `request-content` and `request-text`
both close the request. When streaming through `request-socket-reader`,
close the request explicitly, even if the consumer raises an exception.

```scheme
(def (fetch-text url)
  (def req (http-get url))
  (values (request-status req) (request-text req)))
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`http-connect`](http/client.md#http-connect) | Establish a connection. |
| [`http-delete`](http/client.md#http-delete) | Delete a resource. |
| [`http-get`](http/client.md#http-get) | Request a representation. |
| [`http-head`](http/client.md#http-head) | Request headers. |
| [`http-options`](http/client.md#http-options) | Request supported options. |
| [`http-post`](http/client.md#http-post) | Submit data. |
| [`http-put`](http/client.md#http-put) | Replace a resource. |
| [`request-close`](#request-close) | Release the connection. |
| [`request-content`](#request-content) | Read the body. |
| [`request-cookies`](#request-cookies) | Raises an unimplemented-operation error. |
| [`request-headers`](#request-headers) | Inspect the headers. |
| [`request-json`](#request-json) | Raises an unimplemented-operation error. |
| [`request-socket`](#request-socket-request-socket-reader-request-socket-writer), [`request-socket-reader`](#request-socket-request-socket-reader-request-socket-writer), [`request-socket-writer`](#request-socket-request-socket-reader-request-socket-writer) | Access the underlying socket and buffers. |
| [`request-status`](#request-status) | Read the status code. |
| [`request-status-text`](#request-status-text) | Read the status line. |
| [`request-text`](#request-text) | Decode the body as text. |
| [`request-url`](#request-url) | Read the URL. |
| [`request?`](#request) | Recognize a request. |

## Reference

### Procedures

#### request-close

```scheme def
(def request-close Request-close)
```

`(request-close req) => :void` closes the buffered reader, buffered writer
and socket. It ignores errors from closing each resource.

#### request-content

```scheme def
(def request-content Request-content)
```

`(request-content req) => :u8vector` reads the remaining response body.
It closes the request even if reading fails.

#### request-cookies

```scheme def
(def (request-cookies (req : Request)))
```

`request-cookies` raises a `TODO` error. Use `request-headers`
to access the response headers.

#### request-headers

```scheme def
(def request-headers Request-headers)
```

`(request-headers req) => (AList :string :string)` returns the response
headers as name and value pairs.

#### request-json

```scheme def
(def (request-json (req : Request)))
```

`request-json` raises a `TODO` error. Use the
[JSON reader](../encoding/json.md) to decode a JSON response.

#### request-socket request-socket-reader request-socket-writer

```scheme def
(def request-socket Request-sock)
(def request-socket-reader Request-reader)
(def request-socket-writer Request-writer)
```

These procedures return the resources owned by the request. Read through
the buffered reader to include bytes the HTTP client has already fetched.

#### request-status

```scheme def
(def request-status Request-status)
```

`(request-status req) => :fixnum` returns the response status code.

#### request-status-text

```scheme def
(def request-status-text Request-status-line)
```

`(request-status-text req) => :string` returns the status line.

#### request-text

```scheme def
(def (request-text (req : Request))
  => :string)
```

`(request-text req) => :string` decodes the bytes from `request-content`
as UTF-8.

#### request-url

```scheme def
(def (request-url (req : Request))
  => :string)
```

`request-url` returns the URL of the request.

#### request?

```scheme def
(def request? Request?)
```

`(request? obj) => :boolean` recognizes a client `Request`.
