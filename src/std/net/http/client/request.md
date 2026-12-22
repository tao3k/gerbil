# HTTP request lifetime

The request retains its socket and buffered streams after the headers
arrive. Reading the complete body closes the request. Streaming callers are
responsible for closing it.

For a large download, copy the body to a file in chunks and close the request
in a `finally` clause. That also releases the connection if the file write
fails halfway through.

```scheme
(import :std/net/http/client/request)
```

## Exports

| Binding | Description |
| --- | --- |
| [`Request`](#request) | Inspect a response. |
| [`http-connect`](#http-connect) | Override connection creation. |
| [`http-request`](#http-request) | Specify a method and redirect state. |
| [`Request-close`](#request-close) | Release the connection. |
| [`Request-content`](#request-content) | Read the body and close. |

See also [HTTP client](../client.md).

## Reference

### Types and templates

#### Request

```scheme def
(defclass Request
  ((url         :- URL)
   (method      :- :string)
   (history     :- (List URL))
   (status      :- :fixnum)
   (status-line :- :string)
   (headers     :- (AList :string :string))
   (sock        :- StreamSocket)
   (reader      :- BufferedReader)
   (writer      :- BufferedWriter))
  final: #t
  transparent: #f
  print: (url method status))
```

See [`Request`](../client.md#request) in the HTTP client reference.

### Procedures

#### http-connect

```scheme def
(http-connect)
(http-connect value)
```

See [`http-connect`](../client.md#http-connect) in the HTTP client reference.

#### http-request

```scheme def
(def (http-request (url : URL)
                   method:           (method        : :string)
                   headers:          (user-headers  : (AList :string :string))
                   body:             (body          : :u8vector := '#u8())
                   follow-redirects: (follow?       : :boolean)
                   redirect-history: (history       : (List URL))
                   max-redirects:    (max-redirects : :fixnum)
                   ssl-context:      (ssl-ctx       :~ SSL_CTX? :- :foreign))
  => Request)
```

See [`http-request`](../client.md#http-request) in the HTTP client reference.

#### Request-close

```scheme def
(def (Request-close (req : Request))
  => :void)
```

See [`Request-close`](../client.md#request-close) in the HTTP client reference.

#### Request-content

```scheme def
(def (Request-content (req : Request))
  => :u8vector)
```

See [`Request-content`](../client.md#request-content) in the HTTP client reference.
