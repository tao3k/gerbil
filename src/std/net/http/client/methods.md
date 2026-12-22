# HTTP client methods

The named procedures choose the request method and forward the remaining
options to the request implementation. Consume or close the returned
request.

For example, use a HEAD request to inspect a resource's headers without
fetching its representation. The resulting request still owns a connection, so
close it when you finish inspecting the headers.

```scheme
(import :std/net/http/client/methods)
```

## Exports

| Binding | Description |
| --- | --- |
| [`defrequest-method`](#defrequest-method) | Define a method wrapper. |
| [`http-delete`](#http-delete) | Send DELETE. |
| [`http-get`](#http-get) | Send GET. |
| [`http-head`](#http-head) | Send HEAD. |
| [`http-options`](#http-options) | Send OPTIONS. |
| [`http-post`](#http-post) | Send POST. |
| [`http-put`](#http-put) | Send PUT. |

See also [HTTP client](../client.md).

## Reference

### Macros

#### defrequest-method

```scheme def
(defrequest-method name method)
```

Define a request procedure for a fixed HTTP method.

See [`defrequest-method`](../client.md#defrequest-method) in the HTTP client reference.

### Procedures

#### http-delete

```scheme def
(def (http-delete target
             headers:          (headers       :^ (AList :string :string) := [])
             body:             (body          : :u8vector := '#u8())
             follow-redirects: (follow?       : :boolean := #t)
             max-redirects:    (max-redirects : :fixnum := 10)
             ssl-context:      (ssl-ctx       :~ SSL_CTX? :- :foreign := (default-client-ssl-context)))
    => Request)
```

Send a `DELETE` request with `http-request`.

See [`http-delete`](../client.md#http-delete) in the HTTP client reference.

#### http-get

```scheme def
(def (http-get target
             headers:          (headers       :^ (AList :string :string) := [])
             body:             (body          : :u8vector := '#u8())
             follow-redirects: (follow?       : :boolean := #t)
             max-redirects:    (max-redirects : :fixnum := 10)
             ssl-context:      (ssl-ctx       :~ SSL_CTX? :- :foreign := (default-client-ssl-context)))
    => Request)
```

Send a `GET` request with `http-request`.

See [`http-get`](../client.md#http-get) in the HTTP client reference.

#### http-head

```scheme def
(def (http-head target
             headers:          (headers       :^ (AList :string :string) := [])
             body:             (body          : :u8vector := '#u8())
             follow-redirects: (follow?       : :boolean := #t)
             max-redirects:    (max-redirects : :fixnum := 10)
             ssl-context:      (ssl-ctx       :~ SSL_CTX? :- :foreign := (default-client-ssl-context)))
    => Request)
```

Send a `HEAD` request with `http-request`.

See [`http-head`](../client.md#http-head) in the HTTP client reference.

#### http-options

```scheme def
(def (http-options target
             headers:          (headers       :^ (AList :string :string) := [])
             body:             (body          : :u8vector := '#u8())
             follow-redirects: (follow?       : :boolean := #t)
             max-redirects:    (max-redirects : :fixnum := 10)
             ssl-context:      (ssl-ctx       :~ SSL_CTX? :- :foreign := (default-client-ssl-context)))
    => Request)
```

Send a `OPTIONS` request with `http-request`.

See [`http-options`](../client.md#http-options) in the HTTP client reference.

#### http-post

```scheme def
(def (http-post target
             headers:          (headers       :^ (AList :string :string) := [])
             body:             (body          : :u8vector := '#u8())
             follow-redirects: (follow?       : :boolean := #t)
             max-redirects:    (max-redirects : :fixnum := 10)
             ssl-context:      (ssl-ctx       :~ SSL_CTX? :- :foreign := (default-client-ssl-context)))
    => Request)
```

Send a `POST` request with `http-request`.

See [`http-post`](../client.md#http-post) in the HTTP client reference.

#### http-put

```scheme def
(def (http-put target
             headers:          (headers       :^ (AList :string :string) := [])
             body:             (body          : :u8vector := '#u8())
             follow-redirects: (follow?       : :boolean := #t)
             max-redirects:    (max-redirects : :fixnum := 10)
             ssl-context:      (ssl-ctx       :~ SSL_CTX? :- :foreign := (default-client-ssl-context)))
    => Request)
```

Send a `PUT` request with `http-request`.

See [`http-put`](../client.md#http-put) in the HTTP client reference.
