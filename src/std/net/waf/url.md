# Request URIs as Go reads them

`:std/net/waf/url` parses a request's URI and writes it back exactly as Go's `net/url` package
(go1.27) does: it is a translation of `url.ParseRequestURI`, `URL.String`, `URL.EscapedPath` and the
escaping and unescaping beneath them. It is part of the internals of
[`:std/net/waf`](../waf.md), the web application firewall, which uses it to fill `REQUEST_URI`,
`REQUEST_FILENAME` and `QUERY_STRING` as OWASP Coraza does. Most programs only import
`:std/net/waf`; import this module to read a URI the way Coraza (or any Go server) sees it, or to
work on the firewall itself. The names start with `go-` to say whose rules they follow.

```scheme
(import :std/net/waf/url)
```

## Overview

```scheme
(import :std/net/waf/url)

(def u (parse-request-uri "/docs/a%20b.txt?lang=en"))

> (go-url-path u)
"/docs/a b.txt"
> (go-url-raw-query u)
"lang=en"
> (go-url-string u)
"/docs/a%20b.txt?lang=en"
> (go-url-string (parse-request-uri "/a b"))
"/a%20b"
> (parse-request-uri "index.html")
#f
```

[`parse-request-uri`](#parse-request-uri) reads the target of a request line into a
[`go-url`](#go-url), or gives `#f` where Go gives an error. Its path is decoded; its query is kept
as it was sent. [`go-url-string`](#go-url-string) writes a `go-url` back as text, escaping what
needs it, and [`escaped-path`](#escaped-path) gives the path alone in that form.
[`go-escape`](#go-escape) and [`go-unescape`](#go-unescape) are the `%XX` encoding underneath, in
each of Go's modes.

### Why Go's exact parsing

The OWASP Core Rule Set matches its rules against the variables Coraza fills from the request
line. Coraza fills them through Go: `REQUEST_URI` is `URL.String` of `url.ParseRequestURI`'s
result, `REQUEST_FILENAME` its decoded path and `QUERY_STRING` its raw query, and a URI that Go
refuses sets `URI_PARSE_ERROR` and leaves `REQUEST_URI` as it came. For the rules to give the same
answers, the firewall must see the same text, byte for byte. A close parser isn't enough: Go
decodes and then re-escapes the path, keeps the sender's escapes only when they are a valid
encoding of the same path, and escapes `#` and spaces but not `!` as typed. This module copies
those choices, including the odd ones:

```scheme
> (go-url-string (parse-request-uri "/a#b"))
"/a%23b"
> (go-url-string (parse-request-uri "/%7e"))
"/%7e"
> (go-url-string (parse-request-uri "/search%2Fall/caf%C3%A9 menu?q=a+b"))
"/search/all/caf%C3%A9%20menu?q=a+b"
```

In the last one, the space makes the sent path an invalid encoding, so Go writes the decoded path
afresh and the `%2F` becomes a `/`, as it does in Coraza.

`parse-request-uri` is `ParseRequestURI`, not `Parse`: it takes only an absolute path (`/x`), an
absolute URI (`http://host/x`), a `scheme:opaque` form or `*`, and has no fragment. A `#` is part of
the path; `:std/net/waf` cuts the fragment off before it calls it, as Coraza does.

### Escape modes

`go-escape` and `go-unescape` take a mode, one of Go's encoding modes, as a symbol:

| Mode | Go's | Used for | `go-escape` keeps, besides letters, digits and `-_.~` |
| --- | --- | --- | --- |
| `path` | `encodePath` | a URL's path | `$ & + , / : ; = @` (so `?` is escaped) |
| `path-segment` | `encodePathSegment` | one segment of a path | `$ & + : = @` |
| `host` | `encodeHost` | a host and port | `! $ & ' ( ) * + , ; = : [ ] < > "` |
| `zone` | `encodeZone` | an IPv6 zone (`%25eth0`) | as `host` |
| `user-password` | `encodeUserPassword` | the user and password before `@` | `$ & + , ; =` |
| `query-component` | `encodeQueryComponent` | a name or value in a query | nothing else; a space becomes `+` |
| `fragment` | `encodeFragment` | a fragment | `$ & + , / : ; = ? @ ! ( ) *` |

Everything else, spaces, `%`, `#` and every byte from 128 up, is written as `%XX` with capital
hexadecimal digits. Any other symbol escapes all but letters, digits and `-_.~`.

`go-unescape` decodes each `%XX`, and `+` as a space in `query-component` only. It refuses what Go
refuses, with `#f`: a `%` not followed by two hexadecimal digits; in `host` and `zone`, an
unescaped ASCII byte that the mode would escape (a space); in `host`, an escaped ASCII byte (`%41`;
only `%25` is allowed); in `zone`, an escaped byte that `host` would escape, but `%25` and `%20`.

```scheme
> (go-escape "a=1&b=x y" 'query-component)
"a%3D1%26b%3Dx+y"
> (go-unescape "a%2Bb+c" 'query-component)
"a+b c"
> (go-unescape "a%2Bb+c" 'path)
"a+b+c"
> (go-unescape "100%" 'path)
#f
> (go-unescape "%41" 'host)
#f
```

### The input is bytes

Every string here is an *octet string*: a string whose characters are bytes, codes 0 to 255, as a
server holds the request line before decoding it (and as Go's strings are). A URI sent as UTF-8
should be passed as its bytes, and its decoded path comes back as bytes too:

```scheme
> (go-url-string (parse-request-uri (string #\/ (integer->char #xC3) (integer->char #xA9))))
"/%C3%A9"
> (go-escape "é" 'path)
"%E9"
```

The second is `é` as one character, code 233, escaped as the single byte it would be in Latin-1:
not what a browser sends. A character above 255 isn't checked for: `go-escape`, and
`parse-request-uri` on a path that needs escaping, fail with a range error from `string-ref`.

### Licence

The module is a translation of Go's `net/url` (go1.27). It is distributed under Gerbil's licences
(LGPL or Apache 2.0) and keeps Go's BSD notice, as that licence asks: the notice is in
`NOTICE`, beside the source.

## Exports

| Binding | Description |
| --- | --- |
| [`go-url`](#go-url), [`go-url?`](#go-url), [`make-go-url`](#go-url), [`go-url-scheme`](#go-url), [`go-url-opaque`](#go-url), [`go-url-user`](#go-url), [`go-url-host`](#go-url), [`go-url-path`](#go-url), [`go-url-raw-path`](#go-url), [`go-url-force-query?`](#go-url), [`go-url-raw-query`](#go-url), [`go-url-omit-host?`](#go-url), and each field's `-set!` | A parsed URI: Go's `url.URL`, without its fragment. |
| [`parse-request-uri`](#parse-request-uri) | Parse a request's URI as `url.ParseRequestURI`. |
| [`go-url-string`](#go-url-string) | Write a `go-url` as `URL.String`. |
| [`escaped-path`](#escaped-path) | A `go-url`'s path, escaped, as `URL.EscapedPath`. |
| [`go-escape`](#go-escape) | Escape an octet string in one of Go's modes. |
| [`go-unescape`](#go-unescape) | Decode `%XX` escapes in one of Go's modes, or `#f`. |

## Reference

### Types and templates

#### go-url

```scheme def
(defstruct go-url
  ((scheme       :- :string)
   (opaque       :- :string)
   (user         :- :t)
   (host         :- :string)
   (path         :- :string)
   (raw-path     :- :string)
   (force-query? :- :boolean)
   (raw-query    :- :string)
   (omit-host?   :- :boolean))
  final: #t)
```

A URI as Go's `url.URL` holds it, with the fields a request's URI can have. `(go-url scheme opaque
user host path raw-path force-query? raw-query omit-host?)` and `make-go-url` make one, `go-url?`
recognizes one, and each field has its accessor (`go-url-path`) and its mutator
(`go-url-path-set!`). The field types are not checked by the constructor or the mutators.

| Accessor | Go's field | Holds |
| --- | --- | --- |
| `go-url-scheme` | `Scheme` | the scheme, in lower case; `""` for a path |
| `go-url-opaque` | `Opaque` | the rest of a `scheme:rest` URI whose rest doesn't start with `/` (`mailto:a@b` has `"a@b"`); else `""` |
| `go-url-user` | `User` | `#f`, or `(name . password)`, both decoded; the password is `#f` when there was no `:` |
| `go-url-host` | `Host` | the host and port, decoded, in the case they came (`"Example.COM:8080"`, `"[::1]:80"`); `""` for a path |
| `go-url-path` | `Path` | the path, decoded |
| `go-url-raw-path` | `RawPath` | the path as it was sent, when that differs from `(go-escape path 'path)`; else `""` |
| `go-url-force-query?` | `ForceQuery` | `#t` when the URI ended in a lone `?` with nothing after it |
| `go-url-raw-query` | `RawQuery` | everything after the first `?`, as it was sent, not decoded |
| `go-url-omit-host?` | `OmitHost` | `#t` for a URI with a scheme whose path starts with a single `/` (`http:/x`), so that no `//` is written back |

```scheme
> (go-url-user (parse-request-uri "http://dr%20ew:p%40ss@h/"))
("dr ew" . "p@ss")
> (go-url-host (parse-request-uri "http://Example.COM:8080/x"))
"Example.COM:8080"
> (go-url-scheme (parse-request-uri "HTTP://Example.COM:8080/x"))
"http"
> (go-url-raw-query (parse-request-uri "/a?b?c"))
"b?c"
> (go-url-force-query? (parse-request-uri "/x?"))
#t
> (go-url-opaque (parse-request-uri "mailto:a@b"))
"a@b"
```

### Procedures

#### parse-request-uri

```scheme def
(def (parse-request-uri (raw : :string))
  => (Maybe go-url))
```

Parse the octet string `raw`, the target of an HTTP request line, as Go's `url.ParseRequestURI`
does, and return a [`go-url`](#go-url), or `#f` where Go returns an error. That is when `raw` is
empty; holds a control byte (below 32, or 127); starts with `:`; is neither an absolute path nor a
URI with a scheme (`index.html`, `?x`); has a `%` not followed by two hexadecimal digits; or has an
authority Go refuses (a port that isn't digits, an unclosed `[`, an invalid IPv6 address, a space
in the host, a character not allowed in the user and password). `"*"` is a `go-url` whose path is
`"*"`.

The path is decoded; `raw-path` keeps the sent form when it differs from the path's own escaping.
The query is split off at the first `?` and kept as sent. Nothing is resolved: `/a/./b/../c`
stays as it is.

```scheme
> (parse-request-uri "/%zz")
#f
> (parse-request-uri "http://a:x/")
#f
> (go-url-path (parse-request-uri "/a%2fb"))
"/a/b"
> (go-url-raw-path (parse-request-uri "/a%2fb"))
"/a%2fb"
> (go-url-string (parse-request-uri "/a/./b/../c"))
"/a/./b/../c"
```

#### go-url-string

```scheme def
(def (go-url-string (u : go-url))
  => :string)
```

Write `u` back as text, as Go's `URL.String` does: the scheme and `:`, `//` and the user, password
and host, escaped, when there is a scheme, a host or a user (unless `omit-host?`); the path as
[`escaped-path`](#escaped-path) gives it, with a `./` before a first segment that holds a `:` in a
URI with no scheme or host; and `?` and the raw query when there is one or `force-query?` is set.
For the result of [`parse-request-uri`](#parse-request-uri), this is what Coraza puts in
`REQUEST_URI`.

```scheme
> (go-url-string (parse-request-uri "http://user:pw@Example.COM:8080/x?y"))
"http://user:pw@Example.COM:8080/x?y"
> (go-url-string (parse-request-uri "http:/x"))
"http:/x"
> (go-url-string (parse-request-uri "*"))
"*"
> (go-url-string (go-url "" "" #f "" "/a b" "" #f "" #f))
"/a%20b"
```

#### escaped-path

```scheme def
(def (escaped-path (u : go-url))
  => :string)
```

Return the path of `u` in its escaped form, as Go's `URL.EscapedPath` does: its `raw-path` when
that is a valid encoding of its `path` (Go's `validEncoded`, which allows `!$&'()*+,;=:@[]` and
`%` unescaped), `"*"` for the path `*`, and otherwise `(go-escape path 'path)`.

```scheme
> (escaped-path (parse-request-uri "/a%2Fb"))
"/a%2Fb"
> (escaped-path (go-url "" "" #f "" "/a b" "/a+b" #f "" #f))
"/a%20b"
```

The second `raw-path` doesn't decode to the path, so it is ignored.

#### go-escape

```scheme def
(def (go-escape (s : :string) (mode : :symbol))
  => :string)
```

Return the octet string `s` with each byte that `mode` doesn't allow written as `%XX`, in capital
hexadecimal, and in `query-component` each space as `+`, as Go's `escape` does. The modes are in
[Escape modes](#escape-modes). `s` itself is returned when nothing needs escaping. A character
above 255 in `s` raises a range error.

```scheme
> (go-escape "/a b?c#d!" 'path)
"/a%20b%3Fc%23d%21"
> (go-escape "a/b;c,d" 'path-segment)
"a%2Fb%3Bc%2Cd"
> (go-escape "drew@home" 'user-password)
"drew%40home"
> (go-escape "top?x=(1)!" 'fragment)
"top?x=(1)!"
```

#### go-unescape

```scheme def
(def (go-unescape (s : :string) (mode : :symbol))
  => (Maybe :string))
```

Return the octet string `s` with each `%XX` replaced by its byte, and in `query-component` each
`+` by a space, as Go's `unescape` does; or `#f` where Go returns an error (see
[Escape modes](#escape-modes)). `s` itself is returned when it has nothing to decode.

```scheme
> (go-unescape "a%20b+c" 'query-component)
"a b c"
> (go-unescape "a b" 'host)
#f
> (go-unescape "%25eth0" 'zone)
"%eth0"
```
