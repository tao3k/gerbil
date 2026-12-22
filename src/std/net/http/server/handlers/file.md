# File handlers

A file handler serves one path. The caching variant can keep the contents of
small files in memory across requests.

Use a single-file route when the public URL and the file's location have
little in common. A frequently requested, rarely changed asset such as a logo
is a candidate for caching.

```scheme
(import :std/net/http/server/handlers/file)
```

## Exports

| Binding | Description |
| --- | --- |
| [`new-caching-file-handler`](#new-caching-file-handler) | Cache file contents. |
| [`new-file-handler`](#new-file-handler) | Serve one file. |

See also [HTTP request handlers](../handlers.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `caching-file-handler` | [`RequestHandler`](../interface.md#requesthandler) |
| `file-handler` | [`RequestHandler`](../interface.md#requesthandler) |

### Procedures

#### new-caching-file-handler

```scheme def
(def (new-caching-file-handler (path : :string))
  => RequestHandler)
```

See [`new-caching-file-handler`](../../server.md#new-caching-file-handler) in the HTTP request handlers reference.

#### new-file-handler

```scheme def
(def (new-file-handler (path : :string))
  => RequestHandler)
```

See [`new-file-handler`](../../server.md#new-file-handler) in the HTTP request handlers reference.
