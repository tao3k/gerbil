# Legacy XML reader

This adapter exposes the SSAX reader to programs that consume SXML. The XML
node reader is the entry point for new code.

Existing code can pass the result straight to SXML accessors or an SXPath
expression. Choose the [typed XML reader](../xml/reader.md) if the rest of the
program works with XML nodes.

```scheme
(import :std/text/markup/sxml/ssax)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`read-xml`](#read-xml) | Read an XML document into SXML using the streaming XML parser. |

See also [SXML: S-expression eXtensible Markup Language](../sxml.md).

## Reference

### Procedures

#### read-xml

```scheme def
(def (read-xml source namespaces: (ns [])))
```

Read an XML document into SXML using the streaming XML parser.
