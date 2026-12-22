# JSON conversions

Choose a conversion according to the representation at the boundary of the
program. The string and byte vector operations allocate a complete result.
For a stream use the reader or writer directly.

For a message with a byte length prefix, `json->u8vector` gives you both the
payload and a way to count its encoded bytes. The character count of a JSON
string can be smaller.

```scheme
(import :std/encoding/json/util)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`json->alist`](#json-alist) | Extract the entries of a wrapped association list or collect those of a hash table. |
| [`json->string`](#json-string) | Serialize to a string. |
| [`json->u8vector`](#json-u8vector) | Serialize to UTF-8 bytes. |
| [`pretty-json`](#pretty-json) | Indent JSON output. |
| [`read-json`](#read-json) | Read one JSON value. |
| [`string->json`](#string-json) | Parse a string. |
| [`trivial-json->object`](#trivial-json-object) | Allocate an instance and fill its slots directly from the object members. |
| [`trivial-object->json`](#trivial-object-json) | Build a wrapped association list from the printable slots of a structure, using slot names as keys. |
| [`u8vector->json`](#u8vector-json) | Parse UTF-8 bytes. |
| [`write-json`](#write-json) | Write one JSON value. |

See also [JSON](../json.md).

## Reference

### Procedures

#### json->alist

```scheme def
(def (json->alist json))
```

Extract the entries of a wrapped association list or collect those of a hash
table. Other JSON values raise an argument error.

#### json->string

```scheme def
(def (json->string obj . args))
```

See [`json->string`](../json.md#json-string) in the JSON reference.

#### json->u8vector

```scheme def
(def (json->u8vector obj (ctx (json-write-context)))
  => :u8vector)
```

See [`json->u8vector`](../json.md#json-u8vector) in the JSON reference.

#### pretty-json

```scheme def
(def (pretty-json writer obj
                  scan: (scan #f)
                  indent: (indent 2)
                  style: (style 'standard)
                  sort-keys: (sort-keys #f)))
```

See [`pretty-json`](../json.md#pretty-json) in the JSON reference.

#### read-json

```scheme def
(def* read-json
  ((reader options))
  ((reader))
  ((reader . args)))
```

See [`read-json`](../json.md#read-json) in the JSON reference.

#### string->json

```scheme def
(def (string->json (str : :string)
                   (opt : JSONReadOptions := (current-json-read-options))))
```

See [`string->json`](../json.md#string-json) in the JSON reference.

#### trivial-json->object

```scheme def
(def (trivial-json->object strukt json (defaults_ #f)))
```

Allocate an instance and fill its slots directly from the object members. Unknown
keys, duplicate assignments and missing slots without defaults raise an argument
error.

#### trivial-object->json

```scheme def
(def (trivial-object->json x))
```

Build a wrapped association list from the printable slots of a structure, using
slot names as keys.

#### u8vector->json

```scheme def
(def (u8vector->json (bytes : :u8vector)
                     (opt : JSONReadOptions := (current-json-read-options))))
```

See [`u8vector->json`](../json.md#u8vector-json) in the JSON reference.

#### write-json

```scheme def
(def* write-json
  ((writer obj ctx))
  ((writer obj))
  ((writer obj . args)))
```

See [`write-json`](../json.md#write-json) in the JSON reference.
