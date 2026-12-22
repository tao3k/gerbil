# HTTP client headers

These helpers construct header values for the client. A request can reuse
the resulting values alongside application-specific headers.

Prepare a header value once when several requests use the same settings. The
request constructor handles the rest of the header line, including the field
name and the separator.

```scheme
(import :std/net/http/client/util)
```

## Exports

| Binding | Description |
| --- | --- |
| [`http-basic-auth-header`](#http-basic-auth-header) | Construct a Basic header. |
| [`http-cookie-header`](#http-cookie-header) | Construct a Cookie header. |
| [`http-digest-auth-header`](#http-digest-auth-header) | Reserved binding. |
| [`http-form-data-header`](#http-form-data-header) | Declare a form body. |

See also [HTTP client](../client.md).

## Reference

### Procedures

#### http-basic-auth-header

```scheme def
(def (http-basic-auth-header (user     : :string)
                             (password : :string))
  => (Pair :string :string))
```

See [`http-basic-auth-header`](../client.md#http-basic-auth-header) in the HTTP client reference.

#### http-cookie-header

```scheme def
(def (http-cookie-header (cookies : (AList :string :t)))
  => (Pair :string :string))
```

See [`http-cookie-header`](../client.md#http-cookie-header) in the HTTP client reference.

#### http-digest-auth-header

```scheme def
(def (http-digest-auth-header . args)
  => :pair)
```

See [`http-digest-auth-header`](../client.md#http-digest-auth-header) in the HTTP client reference.

#### http-form-data-header

```scheme def
(def (http-form-data-header)
  => (:- (Pair :string :string)))
```

See [`http-form-data-header`](../client.md#http-form-data-header) in the HTTP client reference.
