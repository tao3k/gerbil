# Static HTTP routing

The mux tests rules in declaration order. Put an exact path before a prefix
that also matches it. A rest match includes the named path and its
descendants.

A route for `/images/logo.svg` can coexist with a rule for everything under
`/images/`. Put the logo first if it needs special treatment, and leave the
general fallback until last.

```scheme
(import :std/net/http/server/mux/static)
```

## Exports

| Binding | Description |
| --- | --- |
| [`StaticRule`](#staticrule) | Pair a predicate with a handler. |
| [`match-request-path`](#match-request-path) | Match a path exactly. |
| [`match-request-rest`](#match-request-rest) | Match a subtree. |
| [`new-static-mux`](#new-static-mux) | Combine rules. |

See also [HTTP request routing](../mux.md).

## Reference

### Types and templates

#### StaticRule

```scheme def
(defstruct StaticRule
  ((match?  : (Fn (Request) :t))
   (handler : RequestHandler)))
```

See [`StaticRule`](../../server.md#staticrule) in the HTTP request routing reference.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `static-mux` | [`ServerMux`](../interface.md#servermux) |

### Procedures

#### match-request-path

```scheme def
(def (match-request-path (path : :string))
  => (Fn (Request) :boolean))
```

See [`match-request-path`](../../server.md#match-request-path) in the HTTP request routing reference.

#### match-request-rest

```scheme def
(def (match-request-rest (path : :string))
  => (Fn (Request) :boolean))
```

See [`match-request-rest`](../../server.md#match-request-rest) in the HTTP request routing reference.

#### new-static-mux

```scheme def
(def (new-static-mux . rules)
  => ServerMux)
```

See [`new-static-mux`](../../server.md#new-static-mux) in the HTTP request routing reference.
