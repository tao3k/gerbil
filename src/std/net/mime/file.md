# Media types for files

Derive a media type from the extension of a path. Unknown extensions use
`application/octet-stream`.

A static file server can use the path it has already resolved to choose a
response type. Renaming a file can change that choice even when the file
contents remain identical.

```scheme
(import :std/net/mime/file)
```

## Exports

| Binding | Description |
| --- | --- |
| [`mime-file-type`](#mime-file-type) | Look up a media type by file extension, falling back to `application/octet-stream`. |

See also [Media types](../mime.md).

## Reference

### Procedures

#### mime-file-type

```scheme def
(def (mime-file-type (path : :string))
  => :string)
```

Look up a media type by file extension, falling back to
`application/octet-stream`.
