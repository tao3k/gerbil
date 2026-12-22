# Dynamic HTTP routing

The dynamic mux resolves files and configured handlers under a root
directory. It loads the expander at construction. Interpreted servlets are
disabled by default.

Consider how a new file should become visible. With a directory-based layout
the mux can follow the site tree. For a fixed collection of application
routes, a [static mux](static.md) is simpler.

```scheme
(import :std/net/http/server/mux/dynamic)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`DynamicConfig`](#dynamicconfig) | Configures the document root, handler selection and cache lifetime of a dynamic multiplexer. |
| [`new-dynamic-mux`](#new-dynamic-mux) | Initializes configured modules once. |

See also [HTTP request routing](../mux.md).

## Reference

### Types and templates

#### DynamicConfig

```scheme def
(defclass DynamicConfig
  ((root            : :string := (current-directory))
   (handlers        : List    := [])
   (enable-servlets : :boolean := #f)
   (cache-ttl       : :real   := 120.)
   (cache-max-size  : :fixnum := 16384)
   (app             : :t      := #f)))
```

Configures the document root, handler selection and cache lifetime of a dynamic
multiplexer. Servlets are disabled by default.

### Procedures

#### new-dynamic-mux

```scheme def
(def (new-dynamic-mux (cfg : DynamicConfig))
  => ServerMux)
```

Initializes configured modules once. Servlet factories receive this mux's
configuration even when called on a different HTTP server thread.
