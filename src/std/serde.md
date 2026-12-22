# Serialization

Use `marshal` and `unmarshal` to exchange Gerbil values as byte vectors.
The format can represent objects and sharing, so a reader can need the
same class definitions as the writer. Use a documented interchange format
such as [JSON](encoding/json.md) when the other end is independent of
Gerbil.

## Configuration as text

For settings an operator can edit, use the textual object reader and
writer from [`:std/format`](format.md). They use the serialization
protocols to preserve Gerbil values such as keywords. This example
keeps the configuration in a property list.

```scheme def
(import :std/format)
(def settings [port: 8080 name: "web"])
(def text (format "%s" settings))
(pgetq port: (read-object-from-string text))   ; => 8080
```

For files, use `read-object` on a buffered reader and `write-object`
or `pretty-object` on a buffered writer. Choose `pretty-object` for a
file intended for editing. A service can use a configuration class to
name its fields. See how [gxhttpd](../tools/gxhttpd.md#configuration) supplies
defaults for fields missing from an older file, and how the
[Ensemble configuration writer](ensemble/config.md#write-config-object) replaces a file
only after writing the new contents.

## Modules

| Import | Use it to |
| --- | --- |
| [`:std/serde/marshal`](serde/marshal.md) | Encode a value or configure a write context. |
| [`:std/serde/unmarshal`](serde/unmarshal.md) | Decode bytes or configure a read environment. |
| [`:std/serde/interface`](serde/interface.md) | Define how a type participates in serialization. |
| [`:std/serde/scan`](serde/scan.md) | Track references while scanning an object graph. |
| [`:std/serde/scanner`](serde/scanner.md) | Traverse values ahead of writing. |
| [`:std/serde/serialize`](serde/serialize.md) | Write objects, anchors and references. |
| [`:std/serde/deserialize`](serde/deserialize.md) | Reconstruct values from their serialized representation. |
| [`:std/serde/binary`](serde/binary.md) | Interpret the binary tags and primitive encodings. |
| [`:std/serde/interned`](serde/interned.md) | Handle interned names. |
| [`:std/serde/util`](serde/util.md) | Resolve class descriptors. |

The [test fixtures](serde/serde-test-support.md) illustrate how
transparency, custom validation and concrete table types affect a round trip.

## Binary round trip

```scheme
(import :std/serde/marshal :std/serde/unmarshal)
(def packet (marshal [42 "ready" #f]))
(unmarshal packet)   ; => (42 "ready" #f)
```

For a graph with shared objects, [scanning](serde/scan.md) identifies
which values need anchors. The [object writer](serde/serialize.md) emits
each anchored value once. [Marshalling](serde/marshal.md) chooses the
bytes for each operation. On the way back, the [binary reader](serde/unmarshal.md)
decodes those bytes and the [builders](serde/deserialize.md) reconstruct
the graph and resolve references.

Decoding an object can load the module defining its class. Review the
[class filter and resource limits](serde/unmarshal.md#choosing-a-read-environment)
before accepting data from another process.
