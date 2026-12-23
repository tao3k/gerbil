# Web application firewall handlers

Put a [web application firewall](../../../waf.md) in front of another handler: each request,
and each answer, goes through the firewall's rules as OWASP Coraza's HTTP middleware runs them,
and what the rules refuse never reaches the handler, or the client. With the OWASP Core Rule
Set, it guards an application or a [reverse proxy](proxy.md) as Coraza guards one in front of
Caddy.

```scheme
(import :std/net/http/server/handlers/waf)
```

Unlike the other handlers, this one isn't exported by `:std/net/http/server`: it brings the
whole firewall (its rule engine, its regular expressions and its tables), which a server
without one shouldn't load.

## Overview

The firewall is loaded once with [`load-waf`](../../../waf.md#load-waf), and wraps the handler
it guards:

```scheme
(import :std/log
        :std/net/http/server
        :std/net/http/server/handlers/waf
        :std/net/waf)

(def firewall (load-waf "/etc/waf/firewall.conf"))

(def app (new-proxy-handler "inet4:127.0.0.1:3000"))

(def server
  (new-http-server
   (ServerConfig
    log: (stderr-log-sink)
    listen: ["inet4:0.0.0.0:8080"]
    mux: (new-static-mux rest: "" (new-waf-handler app firewall)))))
```

With the configuration of the [firewall's overview](../../../waf.md#overview), a search for
`1' or '1'='1` is answered 403 and never reaches the server behind:

```
$ curl -s -o /dev/null -w '%{http_code}\n' "http://localhost:8080/search?q=1'+or+'1'='1"
403
$ curl -s -o /dev/null -w '%{http_code}\n' "http://localhost:8080/search?q=gerbil"
200
```

### A request, step by step

For each request, the handler makes a transaction and gives it the request as Coraza's
middleware does:

1. The target as it came is parsed as Go's `url.ParseRequestURI` parses it; a target that it
   refuses is answered 400, before any rule, as Go's server answers it.
2. The client's address and port (an IPv6 address in brackets, `[2001:db8::1]`, as Go's
   `RemoteAddr` has it), then the target, the method and the protocol.
3. Each header, then `Host` (which also gives `SERVER_NAME`), then each `Transfer-Encoding`,
   in that order, as Go's server moves those two out of the headers; then phase 1.
4. When the rules read request bodies (`SecRequestBodyAccess On`), the body is read, up to
   `SecRequestBodyLimit`, and phase 2 runs over it. The handler guarded then reads the body
   whole, as if nothing had read it.
5. The handler guarded answers through the firewall: phase 3 sees the answer's status and
   headers before any of it is sent, and phase 4 its body, when the rules read answers'
   bodies (below).
6. Phase 5 once the answer has ended, refused or not.

A refusal at any step ends the request there: what the rules refuse in phase 1 or 2 is never
seen by the handler guarded, and an answer refused in phase 3 or 4 never reaches the client.

### Refusals

An interruption is answered as its action says:

| Action | Answer |
| --- | --- |
| `deny` | Its `status:`, 403 when it gave none, with no body. |
| `redirect` | Its status (302 by default) and a `Location` field with its URL. |
| `drop` | None: the connection is closed. |

A status the server doesn't know (`status:499`) is sent as it is, as Go's server would.
`SecRuleEngine DetectionOnly` refuses nothing: every rule runs, and the log says what would
have been refused.

### Bodies and their limits

A request's body is read only when `SecRequestBodyAccess` is `On`, and only up to
`SecRequestBodyLimit` bytes (128 MiB unless the configuration says; the Core Rule Set's
recommended configuration has 13107200). A body that reaches the limit, exactly as Coraza
counts it, sets `INBOUND_DATA_ERROR` to 1, and then `SecRequestBodyLimitAction` decides:

- `Reject` (the default): the request is answered 413, before phase 2.
- `ProcessPartial`: phase 2 reads the first `SecRequestBodyLimit` bytes, and the handler
  guarded reads the whole body, those bytes and then the rest as it comes.

An answer's body is read by phase 4 only when `SecResponseBodyAccess` is `On` and its
`Content-Type` (without its parameters) is one that `SecResponseBodyMimeType` names. Such an
answer is held back, up to `SecResponseBodyLimit` bytes (512 KiB by default), until phase 4 has
read it; others are written through as they come. An answer that reaches the limit sets
`OUTBOUND_DATA_ERROR` to 1, and `SecResponseBodyLimitAction` decides:

- `ProcessPartial` (the default): phase 4 reads the first `SecResponseBodyLimit` bytes, then the
  answer is sent whole.
- `Reject`: the answer is replaced by a 500.

This holds for an answer written in one go, one begun with `begin!` and written in parts, and
one relayed by a proxy handler. Holding back means a streamed answer of an inspected type
reaches the client only once the limit or its end is reached: leave event streams' types out of
`SecResponseBodyMimeType`.

### Upgrades

A WebSocket or other upgrade goes through phase 3 like any answer, with status 101. When the
rules refuse it, the refusal is sent (a `drop` as a 403), the connection is closed, and the
handler guarded gets an `IOError` from `upgrade!` instead of the connection.

### Logging

The rules that log go to `load-waf`'s `log:`; [`error-log-line`](../../../waf.md#error-log-line)
makes Coraza's line of each. Each transaction's id (`UNIQUE_ID`) is unique to the handler.

### Threads

One handler serves any number of requests at once; the firewall is shared, and each request has
its own transaction.

## Exports

| Binding | Description |
| --- | --- |
| [`new-waf-handler`](#new-waf-handler) | A handler that runs the firewall in front of another. |

See also [HTTP request handlers](../handlers.md) and [`:std/net/waf`](../../../waf.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `waf-handler` | [`RequestHandler`](../interface.md#requesthandler) |

### Procedures

#### new-waf-handler

```scheme def
(def (new-waf-handler (next : RequestHandler) waf)
  => RequestHandler)
```

A handler that runs each request and its answer through the firewall `waf`, made by
[`load-waf`](../../../waf.md#load-waf), and passes what the rules allow to `next`.

The limits and their actions are read from `waf` once, here. Raises a `ContractViolation` for a
`SecRequestBodyLimit` or `SecResponseBodyLimit` that isn't a positive number, and for a
`SecRequestBodyLimitAction` or `SecResponseBodyLimitAction` other than `Reject` or
`ProcessPartial`.
