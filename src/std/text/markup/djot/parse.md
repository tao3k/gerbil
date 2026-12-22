# Parsing Djot

The document parser coordinates block and inline parsing and the passes
needed to resolve references throughout the document.

Start with `string->djot` when you need to inspect a document. The resulting
tree lets you collect headings for a sidebar and render the body from the same
parse.

```scheme
(import :std/text/markup/djot/parse)
```

## Exports

| Binding | Description |
| --- | --- |
| [`string->djot`](#string-djot) | Parse a string. |

See also [Djot](../djot.md).

## Reference

### Procedures

#### string->djot

```scheme def
(def (string->djot (input : :string)
                   source-locations: (locations? : :boolean := #f))
  => djot-document)
```

See [`string->djot`](../djot.md#string-djot) in the Djot reference.
