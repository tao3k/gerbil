# S3 request authentication

These helpers construct the canonical request components and authorization
values used by the S3 client. Applications normally provide their
configuration to the client constructor.

The path, query and headers all contribute to the request representation. When
diagnosing an unexpected signature mismatch, compare the representation used
by the signer with the request the HTTP client actually sent.

```scheme
(import :std/net/s3/sigv4)
```

## Exports

| Binding | Description |
| --- | --- |
| [`aws4-auth`](#aws4-auth) | Build the Authorization header value for a canonical request. |
| [`aws4-canonical-query-string`](#aws4-canonical-query-string) | Encode and sort a query exactly as it appears in the signed request target. |
| [`aws4-canonical-request`](#aws4-canonical-request) | Combine the method, path, query, headers and payload hash into the canonical request string. |
| [`aws4-sign`](#aws4-sign) | Calculate a signature for a canonical request. |
| [`aws4-sign-request`](#aws4-sign-request) | Return the query string and Authorization value for the HTTP client. |

See also [Amazon S3 client](../s3.md).

## Reference

### Procedures

#### aws4-auth

```scheme def
(def (aws4-auth (scope      : :string)
                (request    : :string)
                (timestamp  : :string)
                (headers    : (AList :string :string))
                (secret-key : :string)
                (access-key : :string))
  => :string)
```

Construct the Authorization header value for a canonical request and its signed
headers.

#### aws4-canonical-query-string

```scheme def
(def (aws4-canonical-query-string (query : (AList :string :t)))
  => :string)
```

Encode and order the query parameters for the canonical request.

#### aws4-canonical-request

```scheme def
(def (aws4-canonical-request
      verb:    (verb    : :symbol)
      uri:     (uri     : :string)
      query:   (query   : (AList :string :t))
      headers: (headers : (AList :string :string))
      hash:    (hash    : :u8vector))
  => :string)
```

Combine the method, path, query, headers and payload hash into the canonical
request string.

#### aws4-sign

```scheme def
(def (aws4-sign (scope      : :string)
                (request    : :string)
                (timestamp  : :string)
                (secret-key : :string))
  => :u8vector)
```

Compute the signature bytes for the request, timestamp and credential scope.

#### aws4-sign-request

```scheme def
(def (aws4-sign-request (scope      : :string)
                        (timestamp  : :string)
                        (secret-key : :string)
                        (access-key : :string)
                        verb:    (verb    : :symbol)
                        uri:     (uri     : :string)
                        query:   (query   : (AList :string :t))
                        headers: (headers : (AList :string :string))
                        hash:    (hash    : :u8vector))
  => (Values :string :string))
```

Return two values for the HTTP client, the encoded query string and the
Authorization header value.
