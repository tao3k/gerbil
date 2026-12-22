# Directory handlers

Map a URL prefix to a directory. A directory request serves its index file
when present. Directory listing generation is currently unimplemented.

A site with an `index.html` in each section can serve a whole tree with one
route. For a single asset with a fixed URL, use a [file handler](file.md).

```scheme
(import :std/net/http/server/handlers/directory)
```

## Exports

| Binding | Description |
| --- | --- |
| [`new-directory-handler`](#new-directory-handler) | Serve files under a route. |
| [`new-directory-listing-handler`](#new-directory-listing-handler) | Reserved binding. |

See also [HTTP request handlers](../handlers.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `directory-handler` | [`RequestHandler`](../interface.md#requesthandler) |

### Procedures

#### new-directory-handler

```scheme def
(def (new-directory-handler (rpath : :string) (path : :string))
  => RequestHandler)
```

See [`new-directory-handler`](../../server.md#new-directory-handler) in the HTTP request handlers reference.

#### new-directory-listing-handler

```scheme def
(def (new-directory-listing-handler (path : :string))
  => RequestHandler)
```

See [`new-directory-listing-handler`](../../server.md#new-directory-listing-handler) in the HTTP request handlers reference.
