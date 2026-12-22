# URI and form encoding

## Overview

Encode one URI component at a time. Use [URL parsing](url.md) to work with the structure of an entire URL.

A slash inside a path segment is data. A slash between segments separates
them. Encode the individual segments before joining them to preserve that
difference.

```scheme
(import :std/net/uri)
```

### Spaces and delimiters

```scheme
(uri-encode "a b+c")   ; => "a%20b%2Bc"
(uri-decode "a%20b%2Bc")   ; => "a b+c"
(form-url-encode '(("q" . "a b+c") ("flag" . #f)))   ; => "q=a+b%2Bc&flag"
(form-url-decode "flag&empty=&q=a+b")   ; => (("flag" . #f) ("empty" . "") ("q" . "a b"))
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`uri-unreserved-chars`](#uri-unreserved-chars), [`uri-gendelim-chars`](#uri-unreserved-chars), [`uri-subdelim-chars`](#uri-unreserved-chars) | Select character classes. |
| [`form-url-decode`](#form-url-decode) | Decode fields. |
| [`form-url-encode`](#form-url-encode) | Encode fields. |
| [`make-uri-encoding-table`](#make-uri-encoding-table) | Customize byte handling. |
| [`uri-decode`](#uri-decode) | Decode percent escapes. |
| [`uri-encode`](#uri-encode) | Percent-encode a component. |

## Reference

### Constants

#### uri-unreserved-chars

```scheme def
(def uri-unreserved-chars
  "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-._~")
(def uri-gendelim-chars
  ":/?#[]@")
(def uri-subdelim-chars
  "!$&'()*+,;=")
```

Strings containing the RFC 3986 unreserved characters, general delimiters and sub-delimiters respectively. Include delimiters only when they should keep their structural meaning.

### Procedures

#### form-url-decode

```scheme def
(def (form-url-decode (str : :string))
  => (AList :string (Maybe :string)))
```

Decodes plus as a space and retains repeated keys. Ignores empty segments.

#### form-url-encode

```scheme def
(def (form-url-encode (fields : (AList :string (Maybe :string)))
                      (+space? #t))
  => :string)
```

Joins fields with `&` in list order. A value of `#f` gives a bare key. An empty string gives `key=`. Pass `#f` as the second argument to encode spaces as `%20`.

#### make-uri-encoding-table

```scheme def
(def (make-uri-encoding-table (self-chars : :string)
                              (sub-chars  : (AList :char :char) := []))
  => (Vector (Maybe :char)))
```

Builds a 256-entry vector. Characters in `self-chars` map to themselves and substitutions override individual entries. Use byte-sized characters.

#### uri-decode

```scheme def
(def (uri-decode (str      :  :string)
                 (encoding :? :vector := #f))
  => :string)
```

Reconstructs a UTF-8 string. A malformed escape raises an error. A literal plus remains a plus unless the optional byte substitution table maps it to a space.

#### uri-encode

```scheme def
(def (uri-encode (str : :string)
                 (vt  : :vector := uri-encoding))
  => :string)
```

Converts the string to UTF-8. Bytes outside the unreserved set are escaped by default.
