# Writing XML

Write to an existing destination or collect the serialized document as a
string or byte vector.

Use a string when the result will become part of a larger piece of text. For
an output stream, send the tree straight to the writer to avoid collecting the
entire document in a temporary string.

```scheme
(import :std/text/markup/xml/writer)
```

## Exports

| Binding | Description |
| --- | --- |
| [`write-xml`](#write-xml) | Serialize XML. |
| [`xml->string`](#xml-string) | Serialize the XML value to a string in memory. |
| [`xml->u8vector`](#xml-u8vector) | Serialize the XML value to UTF-8 bytes in memory. |

See also [XML](../xml.md).

## Reference

### Procedures

#### write-xml

```scheme def
(def (write-xml (node :~ xml-writable? :- XML)
                (sink :  :t := (current-output-port)))
  => :void)
```

See [`write-xml`](../xml.md#write-xml) in the XML reference.

#### xml->string

```scheme def
(def (xml->string (node :~ xml-writable? :- XML))
  => :string)
```

Serialize the XML value to a string in memory.

#### xml->u8vector

```scheme def
(def (xml->u8vector (node :~ xml-writable? :- XML))
  => :u8vector)
```

Serialize the XML value to UTF-8 bytes in memory.
