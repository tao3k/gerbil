# Reading XML

Read a document into the XML node model. The scanner accepts several input
representations and the reader returns the same tree representation for
each.

Use the tree when the program needs to revisit a subtree, inspect related
elements or write the document back after an edit. Keep the document around
for the duration of those operations.

```scheme
(import :std/text/markup/xml/reader)
```

## Exports

| Binding | Description |
| --- | --- |
| [`read-xml`](#read-xml) | Read a document. |

| Module | Re-exported bindings |
| --- | --- |
| [`:std/text/markup/xml/scanner`](scanner.md) | [`xml-parse-error?`](scanner.md#xml-parse-error), [`XMLParseError`](scanner.md#xmlparseerror) |

See also [XML](../xml.md).

## Reference

### Procedures

#### read-xml

```scheme def
(def (read-xml (source                         : :t)
               keep-space?:    (keep-space?    : :boolean := #f)
               keep-comments?: (keep-comments? : :boolean := #f))
  => XMLDocument)
```

See [`read-xml`](../xml.md#read-xml) in the XML reference.
