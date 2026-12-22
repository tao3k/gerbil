# Djot block structure

Block parsing establishes the boundaries and nesting of paragraphs,
containers and other blocks. Inline parsing then works on the corresponding
slices of source text.

A paragraph in a list item belongs to two levels of structure. The block
parser determines where the list item ends before the inline parser interprets
emphasis and links inside the paragraph.

```scheme
(import :std/text/markup/djot/block)
```

## Exports

| Binding | Description |
| --- | --- |
| [`document-source`](#document-source) | Compute the source range covering the whole document. |
| [`parse-blocks`](#parse-blocks) | Parse a string into ordered blocks with optional source locations. |

See also [Djot](../djot.md).

## Reference

### Procedures

#### document-source

```scheme def
(def (document-source (input : :string))
  => markup-source-range)
```

Compute the source range covering the whole document. A CRLF pair advances two
character positions but only one line.

#### parse-blocks

```scheme def
(def (parse-blocks (input      : :string)
                   (locations? : :boolean))
  => List)
```

Read block structure from the source string and return the blocks in order,
optionally retaining source locations.
