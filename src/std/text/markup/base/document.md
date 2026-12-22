# Document passes

A parser can build the block tree before it knows the targets of every
reference. These passes collect definitions, resolve references and organize
headings into sections.

A link in the opening paragraph may name a definition at the end of the file.
Collecting definitions across the document gives the renderer access to both,
regardless of their order in the source.

```scheme
(import :std/text/markup/base/document)
```

## Exports

| Binding | Description |
| --- | --- |
| [`check-document-nesting!`](#check-document-nesting) | Raise `MarkupResourceError` if the combined nesting exceeds the limit. |
| [`collect-definitions!`](#collect-definitions) | Collect reference and footnote definitions and remove them from visible content. |
| [`finalize-headings!`](#finalize-headings) | Assign missing heading IDs and register implicit references. |
| [`sectionize!`](#sectionize) | Group top-level headings and their following blocks into nested sections. |

See also [Markup: the base](../base.md).

## Reference

### Procedures

#### check-document-nesting!

```scheme def
(def (check-document-nesting! (nodes : List)
                              (depth : :fixnum))
  => :void)
```

Check the combined nesting of block and inline containers and raise
`MarkupResourceError` when the document exceeds the limit.

#### collect-definitions!

```scheme def
(def (collect-definitions! (document : markup-document))
  => :void)
```

Move reference and footnote definitions out of visible content into the document's
ordered lookup lists, including definitions nested in other blocks.

#### finalize-headings!

```scheme def
(def (finalize-headings! (document       : markup-document)
                         (make-reference : :procedure)
                         (heading-id     : :procedure))
  => :void)
```

Assign unique identifiers to headings that lack them and add implicit references
from heading text to those identifiers.

#### sectionize!

```scheme def
(def (sectionize! (document     : markup-document)
                  (make-section : :procedure))
  => :void)
```

Group top-level headings and their following blocks into nested sections. A
heading at the same or a higher level ends the current section.
