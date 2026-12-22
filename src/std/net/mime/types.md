# Media type lookup

Use an extension to find a media type or a media type name to retrieve its
known extensions. Register additional mappings before using them for file
responses.

Several extensions can denote the same media type. For example, a reverse
lookup for an image type can give you a suitable extension without preserving
the spelling of the original filename.

```scheme
(import :std/net/mime/types)
```

## Exports

| Binding | Description |
| --- | --- |
| [`extension->mime-type`](#extension-mime-type) | Look up a media type by filename extension. |
| [`get-mime-type`](#get-mime-type) | Return the registered media type with this name or `#f` when unknown. |
| [`list-mime-exensions`](#list-mime-exensions) | Collect the registered file extensions and their media type records in an association list. |
| [`list-mime-types`](#list-mime-types) | Collect the registered media type names and their records in an association list. |
| [`path-extension->mime-type-name`](#path-extension-mime-type-name) | Look up a media type name from a path's extension. |

See also [Media types](../mime.md).

## Reference

### Procedures

#### extension->mime-type

```scheme def
(def (extension->mime-type (ext : :string))
  => (Maybe mime-type))
```

See [`extension->mime-type`](../mime.md#extension-mime-type) in the Media types reference.

#### get-mime-type

```scheme def
(def (get-mime-type (name : :string))
  => (Maybe mime-type))
```

Return the registered media type with this name or `#f` when unknown.

#### list-mime-exensions

```scheme def
(def (list-mime-exensions)
  => (AList :string mime-type))
```

Collect the registered file extensions and their media type records in an
association list.

#### list-mime-types

```scheme def
(def (list-mime-types)
  => (AList :string mime-type))
```

Collect the registered media type names and their records in an association list.

#### path-extension->mime-type-name

```scheme def
(def (path-extension->mime-type-name (path : :string))
  => (Maybe :string))
```

See [`path-extension->mime-type-name`](../mime.md#path-extension-mime-type-name) in the Media types reference.
