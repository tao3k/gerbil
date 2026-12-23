# Reverse proxy handlers

Hand each request on to another HTTP/1.1 server and pass its answer back
as it comes: bodies of any size in both directions, streamed answers such
as event streams, and WebSockets and other upgrades. The handler keeps
connections to the server behind for later requests.

```scheme
(import :std/net/http/server/handlers/proxy)
```

The handler is exported by `:std/net/http/server` too.

## Overview

Mount a proxy handler like any other handler, on a route of a
[mux](../mux.md) or for every path:

```scheme
(import :std/log :std/net/http/server)

(def app (new-proxy-handler "inet4:127.0.0.1:3000"))

(def server
  (new-http-server
   (ServerConfig
    log: (stderr-log-sink)
    listen: ["inet4:0.0.0.0:8080"]
    mux: (new-static-mux
          path: "/health" (new-closure-handler
                           (lambda ((req : Request) (res : ResponseHandler))
                             (res.write! OK [] (string->utf8 "ok"))))
          rest: "" app))))
```

### What goes up

The request goes to the server behind with its method and its target as
they came (path and query), as HTTP/1.1. Its fields are passed on as
[`proxy-request-headers`](#proxy-request-headers) gives them:

- The fields of one hop are dropped (RFC 9110, 7.6.1): `Connection`, the
  fields it names, `Keep-Alive`, `Proxy-Connection`, `Proxy-Authenticate`,
  `Proxy-Authorization`, `TE`, `Trailer`, `Transfer-Encoding` and
  `Upgrade`, with `Content-Length` and `Expect`, which the proxy writes
  itself.
- `Host` is passed as the client sent it.
- `X-Forwarded-For` is the client's address as the connection has it,
  `X-Forwarded-Proto` the listener's scheme (`http` or `https`) and
  `X-Forwarded-Host` the client's `Host`. Fields of those names from the
  client are dropped: a server behind can believe them.

A `headers:` procedure sees the request and those fields and returns the
fields to send, for a site's own changes:

```scheme
(new-proxy-handler "inet4:127.0.0.1:3000"
  headers: (lambda (req fields)
             (cons (cons "X-Request-Start" (number->string (time->seconds (current-time))))
                   fields)))
```

The procedure is called once per request, before anything is sent; if it
raises, the request does not go up and the client gets a `500`.

The request's body follows its head on its own thread, counted or in
chunks as it came, so a server behind that answers before the end of an
upload (a 413 of its own, a redirect) is heard at once. The upload ends with
the exchange however the exchange ends: when the answer is done, or has
failed, before the whole body went up, the thread is stopped, the
connection behind is closed, and the client's connection closes after the
answer, since the rest of its body was never read.

### What comes back

The answer's status line and fields are passed to the client by the
response's [`relay!`](../../server.md#relay-and-timeouts), with the one-hop fields
dropped as above ([`proxy-response-headers`](#proxy-response-headers)) and
the framing written by the client's server: the body keeps a known
length, is sent in chunks when the length is unknown, or until the
connection closes for an HTTP/1.0 client. An answer to `HEAD`, a `204` or a
`304` keeps its `Content-Length` and has no body. Interim `1xx` answers
other than `101` are read and dropped. Each part of the body is passed on as
soon as it comes: a line of an event stream does not wait for a buffer to
fill. Nothing is compressed or changed.

### Upgrades

A request with `Connection: upgrade` and an `Upgrade` field (a WebSocket)
goes up with them. When the server behind answers `101`, the client gets
the `101` with its fields, and the handler then copies bytes both ways
until either side closes. Any other answer is passed on as usual.

### Kept connections

Up to `keep-alive` idle connections to the server behind are kept for the
next requests. A connection is kept when the request's body was all sent,
the answer was whole and framed by a length or chunks, came as HTTP/1.1,
and did not say `Connection: close`. `idle-timeout` is a limit on reuse,
not a timer: a connection idle longer is not used again, and is closed when
it is next looked at, so an idle connection may stay open past it until
the next request.

Only a request that may be sent twice takes a kept connection: one without
a body, whose method is idempotent (`GET`, `HEAD`, `OPTIONS`, `TRACE`,
`PUT`, `DELETE`;
[RFC 9110, 9.2.2](https://www.rfc-editor.org/rfc/rfc9110.html#section-9.2.2)).
When the kept connection turns out to have been closed by the server behind
(the head cannot be written, or the connection ends before the answer's
first byte), the request goes again, once, on a new connection, so the
client does not see the race. Any other failure, a timeout included, is not
retried. A request with a body, or with another method (a `POST`, even an
empty one), goes on a new connection and is sent once.

### Timeouts

`connect-timeout` bounds the connection to the server behind and
`response-timeout` the wait for its answer's head, which may be long for a
report. After that, the bodies take as long as they take: the handler
lifts the client connection's deadlines with
[`timeouts!`](../../server.md#relay-and-timeouts), so the server's
`request-timeout` and `response-timeout` do not cut a long upload, a long
download or an event stream.

### Errors

Before any of the answer has gone to the client, a failure is answered by
the proxy itself, as `text/plain`:

| Answer | When |
| --- | --- |
| 413 Request Entity Too Large | The request's `Content-Length` is over `max-body`, or a chunked body grows past it. |
| 502 Bad Gateway | The server behind cannot be reached, fails before its answer's head (it closes the connection without answering, say), or answers with a `Content-Length` that is not decimal digits or that disagrees with another (its framing is unknown: [RFC 9112, 6.3](https://www.rfc-editor.org/rfc/rfc9112.html#section-6.3)); the connection behind is closed. |
| 504 Gateway Timeout | It does not connect within `connect-timeout`, or does not answer within `response-timeout`. |

After the answer has begun, a failure of the server behind cuts the
client's response: the connection closes without the last chunk or the
rest of the length, so that a client never takes a short body for a whole
one. A client that leaves mid-answer (a closed tab with an event stream
open) is no error: the connection to the server behind is closed and
nothing is logged.

## Exports

| Binding | Description |
| --- | --- |
| [`new-proxy-handler`](#new-proxy-handler) | A handler that passes requests to another server. |
| [`proxy-request-headers`](#proxy-request-headers) | The fields a request sends up. |
| [`proxy-response-headers`](#proxy-response-headers) | The fields an answer passes back. |

See also [HTTP request handlers](../handlers.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `proxy-handler` | [`RequestHandler`](../interface.md#requesthandler) |

A proxy handler may serve many requests at once; its kept connections are
shared behind a lock.

### Procedures

#### new-proxy-handler

```scheme def
(def (new-proxy-handler upstream
                        connect-timeout: (connect-timeout (IOTimeout 10))
                        response-timeout: (response-timeout (IOTimeout 300))
                        max-body: (max-body #f)
                        headers: (headers #f)
                        keep-alive: (keep-alive 32)
                        idle-timeout: (idle-timeout 30))
  => RequestHandler)
```

| Argument | Default | Meaning |
| --- | --- | --- |
| `upstream` | | The server behind: an address, or its text such as `"inet4:127.0.0.1:3000"`. A text naming a host is resolved for each new connection. |
| `connect-timeout` | 10 s | The bound on connecting to it. |
| `response-timeout` | 300 s | The bound on the wait for its answer's head. |
| `max-body` | `#f` | The largest request body in bytes, or `#f` for no bound; see [Errors](#errors). |
| `headers` | `#f` | A procedure from the request and the fields going up to the fields to send, or `#f`. It must return a list of string pairs. |
| `keep-alive` | 32 | How many idle connections to the server behind are kept; 0 opens one per request and asks the server behind to close it. |
| `idle-timeout` | 30 | Seconds after which an idle kept connection is not used again (closed when next looked at). |

The handler speaks plain HTTP to the server behind; TLS ends at this
server.

#### proxy-request-headers

```scheme def
(def (proxy-request-headers (req : Request))
  => (AList :string :string))
```

The fields that `req` sends up, as [What goes up](#what-goes-up) describes,
before the `headers:` procedure and the framing.

#### proxy-response-headers

```scheme def
(def (proxy-response-headers (headers : (AList :string :string)))
  => (AList :string :string))
```

An answer's `headers` without the fields of one hop and those its
`Connection` names, for a handler that does its own exchange and passes the
result to [`relay!`](../../server.md#relay-and-timeouts).
