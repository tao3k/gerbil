# S3 interfaces

The client contract covers operations across buckets. The bucket contract
fixes the bucket for subsequent object operations.

A routine that works entirely inside one bucket can accept an `S3Bucket`.
Leave selection of the endpoint and bucket to its caller, which has access to
the wider client.

```scheme
(import :std/net/s3/interface)
```

## Exports

| Binding | Description |
| --- | --- |
| [`S3Bucket`](#s3bucket) | Read and write objects. |
| [`S3Client`](#s3client) | Manage buckets. |

See also [Amazon S3 client](../s3.md).

## Reference

### Types and templates

#### S3Bucket

```scheme def
(interface S3Bucket
  (get (name : :string))
  => :u8vector

  (exists? (name : :string))
  => :boolean

  (put! (name : :string)
        (data : :u8vector)
        content-type: (content-type : :string := "application/octet-stream"))
  => :void

  (delete! (name : :string))
  => :void
  (copy-to! (src : :string) (dest : :string))
  => :void

  (list-objects)
  => (List :string))
```

See [`S3Bucket`](../s3.md#s3bucket) in the Amazon S3 client reference.

#### S3Client

```scheme def
(interface S3Client
  (get-bucket (name : :string))
  => S3Bucket

  (create-bucket! (name : :string))
  => S3Bucket

  (delete-bucket! (name : :string))
  => :void

  (bucket-exists? (name : :string))
  => :boolean

  (list-buckets)
  => (List S3Bucket))
```

See [`S3Client`](../s3.md#s3client) in the Amazon S3 client reference.
