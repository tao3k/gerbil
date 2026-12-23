# URLs

## Overview

Represent a URL as a string together with the parsed endpoint, scheme,
host, path and optional query. For percent encoding and form parameters
see [`:std/net/uri`](uri.md).

A link such as `../images/logo.svg` needs a base URL before a client can fetch
it. Parse the document URL once and reuse it while resolving each relative
link on the page.

```scheme
(import :std/net/url)
```

### Resolving a link

```scheme
(def base (URL "example.org/api/index"))
(URL-string base)                               ; => "https://example.org/api/index"
(URL-path (URL-relative "items" base))           ; => "/api/items"
(URL-path (URL-relative "/items" base))          ; => "/items"
(URL-query (URL-with-query base '(("n" . "3")))) ; => "n=3"
```

### Migration notes

As of v0.19, `url-rx` and `url-path-rx` are compiled [rx patterns](../text/rx.md).
Use `rx-search` in place of `pregexp-match` to get the same capture order.
Use `rx-match?` if you only need a predicate.

```scheme
(import :std/text/rx)
(rx-search url-rx "https://example.org/λ?q=é")
;; => ("https://example.org/λ?q=é" "https" "example.org" "/λ" "q=é")
(rx-search url-path-rx "/λ#anchor") ; => ("/λ#anchor" "/λ" #f)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`URL`](#url), [`URL?`](#url), [`make-URL`](#url) | Parse a URL. |
| [`url-path-rx`](#url-path-rx) | Split a request target. |
| [`url-rx`](#url-rx) | Match URL components. |
| [`as-url`](#as-url) | Accept either representation. |
| [`URL-from-components`](#url-from-components) | Build from a request target. |
| [`URL-relative`](#url-relative) | Resolve against a base. |
| [`URL-with-query`](#url-with-query) | Replace the query. |

## Reference

### Types and templates

#### URL

```scheme def
(defstruct URL
  ((string   :  :string)
   (address  :  Address)
   (proto    :  :string)
   (host     :  :string)
   (path     :  :string)
   (query    :? :string))
  print: (string)
  equal: (string)
  final: #t
  constructor: :init!)
```

```scheme def
(URL str)
```

A missing scheme defaults to `https` and a missing path to `/`. The fragment is discarded. Accessors expose `string`, `address`, `proto`, `host`, `path` and `query`. Equality uses the stored string. Malformed input raises a bad argument error.

### Constants

#### url-path-rx

```scheme def
url-path-rx
```

Capture the path and optional query, omitting a trailing fragment.

#### url-rx

```scheme def
url-rx
```

The regular expression used by `URL` captures the optional scheme, host, optional path and optional query.

### Procedures

#### as-url

```scheme def
(def (as-url x)
  => URL)
```

Return an existing URL unchanged, parse a string or raise a bad argument error for any other value.

#### URL-from-components

```scheme def
(def (URL-from-components (proto   : :string)
                          (host    : :string)
                          (target  : :string)
                          (address :? Address := #f))
  => URL)
```

Combine a protocol, host and target, separating the path and query. Supply an address to reuse an existing endpoint.

#### URL-relative

```scheme def
(def (URL-relative (str : :string)
                   (rel : URL))
  => URL)
```

An absolute URL supplies a new endpoint. A leading slash replaces the path. Other nonempty paths are appended to the directory of the base. The empty string selects the root. This operation does not collapse dot segments.

#### URL-with-query

```scheme def
(def (URL-with-query (url    : URL)
                     (params : (AList :string (Maybe :string))))
  => URL)
```

Return a copy with form-encoded parameters. An empty association list removes the query.
