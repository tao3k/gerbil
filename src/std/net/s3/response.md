# Reading S3 responses

Convert responses from listing operations into bucket names or object keys.
Response processing distinguishes service errors from a successful empty
listing.

An inventory tool can extract names with `s3-bucket-names` and hand them to
the next operation. Code that only displays the names can stop there, without
opening each bucket.

```scheme
(import :std/net/s3/response)
```

## Exports

| Binding | Description |
| --- | --- |
| [`s3-bucket-names`](#s3-bucket-names) | Collect the names present in the bucket listing, skipping entries without a name. |
| [`s3-object-keys`](#s3-object-keys) | Extract the object keys from the listing's contents elements in response order. |
| [`s3-response-error-code`](#s3-response-error-code) | Return the service error code from the XML response or `#f` when absent. |
| [`s3-response-root`](#s3-response-root) | Parse the response bytes as XML, preserving whitespace, and return the document element. |

See also [Amazon S3 client](../s3.md).

## Reference

### Procedures

#### s3-bucket-names

```scheme def
(def (s3-bucket-names (root : XMLElement))
  => (List :string))
```

Collect the names present in the bucket listing, skipping entries without a name.

#### s3-object-keys

```scheme def
(def (s3-object-keys (root : XMLElement))
  => (List :string))
```

Extract the object keys from the listing's contents elements in response order.

#### s3-response-error-code

```scheme def
(def (s3-response-error-code (root : XMLElement))
  => (Maybe :string))
```

Return the service error code from the XML response or `#f` when absent.

#### s3-response-root

```scheme def
(def (s3-response-root (content : :u8vector))
  => XMLElement)
```

Parse the response bytes as XML, preserving whitespace, and return the document
element.
