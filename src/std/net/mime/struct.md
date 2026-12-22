# Media type records

These records associate a media type with its known extensions. The lookup
tables in the types module use them to index both directions.

A media type may have several common extensions. Keeping them on a single
record lets an extension lookup and a listing by media type share the same
data.

```scheme
(import :std/net/mime/struct)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`mime-type`](#mime-type) | Associate a media type name with filename extensions. |
| [`MimeTable`](#mimetable) | Indexes media type records by string, allowing registries keyed by either type name or extension. |
| [`mime-extensions`](#mime-extensions) | Index media types by filename extension. |
| [`mime-types`](#mime-types) | Index media type records by name. |
| [`define-mime-types`](#define-mime-types) | Define media types from declarations or a MIME types file. |
| [`add-mime-type`](#add-mime-type) | Register a media type and its filename extensions. |

See also [Media types](../mime.md).

## Reference

### Types and templates

#### mime-type

```scheme def
(defstruct mime-type
  ((name       : :string)
   (extensions : (List :string)))
  transparent: #t
  constructor: :init!)
```

See [`mime-type`](../mime.md#mime-type) in the Media types reference.

#### MimeTable

```scheme def
(definstance MimeTable (Table :string mime-type))
```

Indexes media type records by string, allowing registries keyed by either type
name or extension.

### Constants

#### mime-extensions

See [`mime-extensions`](../mime.md#mime-extensions) in the Media types reference.

#### mime-types

See [`mime-types`](../mime.md#mime-types) in the Media types reference.

### Macros

#### define-mime-types

```scheme def
(define-mime-types file-or-definition ...)
```

See [`define-mime-types`](../mime.md#define-mime-types) in the Media types reference.

### Procedures

#### add-mime-type

```scheme def
(def (add-mime-type name . exts)
  => mime-type)
```

See [`add-mime-type`](../mime.md#add-mime-type) in the Media types reference.
