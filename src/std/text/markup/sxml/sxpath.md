# Selecting SXML nodes

An SXPath expression describes a traversal over a legacy SXML tree. Applying
the resulting selector returns the matching nodes.

A query can follow a path through a document and collect matching descendants
even when siblings have unrelated names. This is useful for extracting the
same field from repeated elements.

```scheme
(import :std/text/markup/sxml/sxpath)
```

## Exports

| Binding | Description |
| --- | --- |
| [`sxpath`](#sxpath) | Compile a path query. |

See also [SXML: S-expression eXtensible Markup Language](../sxml.md).

## Reference

### Procedures

#### sxpath

```scheme def
(define (sxpath path))
```

See [`sxpath`](../sxml.md#sxpath) in the SXML: S-expression eXtensible Markup Language reference.
