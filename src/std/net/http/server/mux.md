# HTTP request routing

A [`ServerMux`](../server.md#servermux) selects a
[handler](handlers.md) for each request. Supply the mux in
[`ServerConfig`](../server.md#serverconfig) when starting the server.

Use a static mux for a route table defined by the program. A dynamic mux is
useful when the contents of a directory also determine which resource handles
a URL.

## Static routes

Import `:std/net/http/server` for
[`new-static-mux`](../server.md#new-static-mux). The first matching
rule wins. Place a specific path before a broader prefix that includes it.

```scheme def
(import :std/net/http/server)

(def (routes health other)
  (new-static-mux
   path: "/app/health" health
   rest: "/app" other))
```

The second rule matches `/app` and its descendants, including
`/app/health`. It leaves `/apple` alone. The `file:` and `dir:`
forms combine these matching rules with file and directory handlers.

## Dynamic routes

[`:std/net/http/server/mux/dynamic`](mux/dynamic.md) exports
`DynamicConfig` and `new-dynamic-mux`. Use this module when the server
loads handler modules or interpreted servlets. Constructing the mux
loads the expander. Servlet evaluation is disabled by default.
