# Rendering markup as HTML

Render a tree to a string for immediate output or retain the HTML fragment
for composition with other content.

For a complete page, insert the rendered fragment into a larger HTML document
before writing it. For a preview pane that accepts a string, `markup->html` is
usually enough.

```scheme
(import :std/text/markup/base/render)
```

## Exports

| Binding | Description |
| --- | --- |
| [`markup->html`](#markup-html) | Render the document and serialize the resulting HTML fragment to a string. |
| [`markup->html-fragment`](#markup-html-fragment) | Render the document as a list of HTML nodes, resolving references and footnotes before output. |

See also [Markup: the base](../base.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `markup-block-quote` | `MarkupRender` |
| `markup-bullet-list` | `MarkupRender` |
| `markup-caption` | `MarkupRender` |
| `markup-cell` | `MarkupRender` |
| `markup-code-block` | `MarkupRender` |
| `markup-definition` | `MarkupRender` |
| `markup-definition-list` | `MarkupRender` |
| `markup-definition-list-item` | `MarkupRender` |
| `markup-delete` | `MarkupRender` |
| `markup-display-math` | `MarkupRender` |
| `markup-div` | `MarkupRender` |
| `markup-double-quoted` | `MarkupRender` |
| `markup-email` | `MarkupRender` |
| `markup-emph` | `MarkupRender` |
| `markup-footnote-reference` | `MarkupRender` |
| `markup-hard-break` | `MarkupRender` |
| `markup-heading` | `MarkupRender` |
| `markup-image` | `MarkupRender` |
| `markup-inline-math` | `MarkupRender` |
| `markup-insert` | `MarkupRender` |
| `markup-link` | `MarkupRender` |
| `markup-list-item` | `MarkupRender` |
| `markup-mark` | `MarkupRender` |
| `markup-node` | `MarkupRender` |
| `markup-nonbreaking-space` | `MarkupRender` |
| `markup-ordered-list` | `MarkupRender` |
| `markup-paragraph` | `MarkupRender` |
| `markup-raw-block` | `MarkupRender` |
| `markup-raw-inline` | `MarkupRender` |
| `markup-row` | `MarkupRender` |
| `markup-section` | `MarkupRender` |
| `markup-single-quoted` | `MarkupRender` |
| `markup-smart-punctuation` | `MarkupRender` |
| `markup-soft-break` | `MarkupRender` |
| `markup-span` | `MarkupRender` |
| `markup-strong` | `MarkupRender` |
| `markup-subscript` | `MarkupRender` |
| `markup-superscript` | `MarkupRender` |
| `markup-symbol` | `MarkupRender` |
| `markup-table` | `MarkupRender` |
| `markup-task-list` | `MarkupRender` |
| `markup-task-list-item` | `MarkupRender` |
| `markup-term` | `MarkupRender` |
| `markup-text` | `MarkupRender` |
| `markup-thematic-break` | `MarkupRender` |
| `markup-url` | `MarkupRender` |
| `markup-verbatim` | `MarkupRender` |

### Procedures

#### markup->html

```scheme def
(def (markup->html (document : markup-document))
  => :string)
```

Render the document and serialize the resulting HTML fragment to a string.

#### markup->html-fragment

```scheme def
(def (markup->html-fragment (document : markup-document))
  => List)
```

Render the document as a list of HTML nodes, resolving references and footnotes
before output.
