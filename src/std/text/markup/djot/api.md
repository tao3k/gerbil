# Djot API

The Djot API pairs parsers and renderers. For a direct conversion, pass the
document returned by `string->djot` to `djot->html`. To build a navigation
menu, keep the document and visit its headings before rendering the body.

```scheme
(import :std/text/markup/djot/api)
```

## Exports

| Binding | Description |
| --- | --- |
| [`djot->html`](#djot-html) | Render an HTML document. |
| [`djot->html-fragment`](#djot-html-fragment) | Render a fragment. |
| [`read-djot`](#read-djot) | Parse an input stream. |
| [`write-djot-html`](#write-djot-html) | Write HTML to a port. |

| Module | Re-exported bindings |
| --- | --- |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-attribute`](../base/ast.md#markup-attribute), [`markup-block-quote`](../base/ast.md#markup-block-quote), [`markup-bullet-list`](../base/ast.md#markup-bullet-list), [`markup-caption`](../base/ast.md#markup-caption), [`markup-cell`](../base/ast.md#markup-cell), [`markup-code-block`](../base/ast.md#markup-code-block), [`markup-container`](../base/ast.md#markup-container), [`markup-definition`](../base/ast.md#markup-definition), [`markup-definition-list`](../base/ast.md#markup-definition-list) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-definition-list-item`](../base/ast.md#markup-definition-list-item), [`markup-delete`](../base/ast.md#markup-delete), [`markup-display-math`](../base/ast.md#markup-display-math), [`markup-div`](../base/ast.md#markup-div), [`markup-document`](../base/ast.md#markup-document), [`markup-double-quoted`](../base/ast.md#markup-double-quoted), [`markup-email`](../base/ast.md#markup-email), [`markup-emph`](../base/ast.md#markup-emph), [`markup-footnote`](../base/ast.md#markup-footnote) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-footnote-reference`](../base/ast.md#markup-footnote-reference), [`markup-hard-break`](../base/ast.md#markup-hard-break), [`markup-heading`](../base/ast.md#markup-heading), [`markup-image`](../base/ast.md#markup-image), [`markup-inline-math`](../base/ast.md#markup-inline-math), [`markup-insert`](../base/ast.md#markup-insert), [`markup-link`](../base/ast.md#markup-link), [`markup-list-item`](../base/ast.md#markup-list-item), [`markup-mark`](../base/ast.md#markup-mark) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-node`](../base/ast.md#markup-node), [`markup-nonbreaking-space`](../base/ast.md#markup-nonbreaking-space), [`markup-ordered-list`](../base/ast.md#markup-ordered-list), [`markup-paragraph`](../base/ast.md#markup-paragraph), [`markup-raw-block`](../base/ast.md#markup-raw-block), [`markup-raw-inline`](../base/ast.md#markup-raw-inline), [`markup-reference`](../base/ast.md#markup-reference), [`markup-row`](../base/ast.md#markup-row), [`markup-section`](../base/ast.md#markup-section) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-single-quoted`](../base/ast.md#markup-single-quoted), [`markup-smart-punctuation`](../base/ast.md#markup-smart-punctuation), [`markup-soft-break`](../base/ast.md#markup-soft-break), [`markup-source-range`](../base/ast.md#markup-source-range), [`markup-span`](../base/ast.md#markup-span), [`markup-strong`](../base/ast.md#markup-strong), [`markup-subscript`](../base/ast.md#markup-subscript), [`markup-superscript`](../base/ast.md#markup-superscript), [`markup-symbol`](../base/ast.md#markup-symbol) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-table`](../base/ast.md#markup-table), [`markup-task-list`](../base/ast.md#markup-task-list), [`markup-task-list-item`](../base/ast.md#markup-task-list-item), [`markup-term`](../base/ast.md#markup-term), [`markup-text`](../base/ast.md#markup-text), [`markup-textual`](../base/ast.md#markup-textual), [`markup-thematic-break`](../base/ast.md#markup-thematic-break), [`markup-url`](../base/ast.md#markup-url), [`markup-verbatim`](../base/ast.md#markup-verbatim) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`MarkupResourceError`](../base/ast.md#markupresourceerror) |
| [`:std/text/markup/djot/ast`](ast.md) | [`djot-block-quote`](ast.md#djot-block-quote), [`djot-bullet-list`](ast.md#djot-bullet-list), [`djot-caption`](ast.md#djot-caption), [`djot-cell`](ast.md#djot-cell), [`djot-code-block`](ast.md#djot-code-block), [`djot-definition`](ast.md#djot-definition), [`djot-definition-list`](ast.md#djot-definition-list), [`djot-definition-list-item`](ast.md#djot-definition-list-item), [`djot-delete`](ast.md#djot-delete) |
| [`:std/text/markup/djot/ast`](ast.md) | [`djot-display-math`](ast.md#djot-display-math), [`djot-div`](ast.md#djot-div), [`djot-document`](ast.md#djot-document), [`djot-double-quoted`](ast.md#djot-double-quoted), [`djot-email`](ast.md#djot-email), [`djot-emph`](ast.md#djot-emph), [`djot-footnote`](ast.md#djot-footnote), [`djot-footnote-reference`](ast.md#djot-footnote-reference), [`djot-hard-break`](ast.md#djot-hard-break) |
| [`:std/text/markup/djot/ast`](ast.md) | [`djot-heading`](ast.md#djot-heading), [`djot-image`](ast.md#djot-image), [`djot-inline-math`](ast.md#djot-inline-math), [`djot-insert`](ast.md#djot-insert), [`djot-link`](ast.md#djot-link), [`djot-list-item`](ast.md#djot-list-item), [`djot-mark`](ast.md#djot-mark), [`djot-nonbreaking-space`](ast.md#djot-nonbreaking-space), [`djot-ordered-list`](ast.md#djot-ordered-list) |
| [`:std/text/markup/djot/ast`](ast.md) | [`djot-paragraph`](ast.md#djot-paragraph), [`djot-raw-block`](ast.md#djot-raw-block), [`djot-raw-inline`](ast.md#djot-raw-inline), [`djot-reference`](ast.md#djot-reference), [`djot-row`](ast.md#djot-row), [`djot-section`](ast.md#djot-section), [`djot-single-quoted`](ast.md#djot-single-quoted), [`djot-smart-punctuation`](ast.md#djot-smart-punctuation), [`djot-soft-break`](ast.md#djot-soft-break) |
| [`:std/text/markup/djot/ast`](ast.md) | [`djot-span`](ast.md#djot-span), [`djot-strong`](ast.md#djot-strong), [`djot-subscript`](ast.md#djot-subscript), [`djot-superscript`](ast.md#djot-superscript), [`djot-symbol`](ast.md#djot-symbol), [`djot-table`](ast.md#djot-table), [`djot-task-list`](ast.md#djot-task-list), [`djot-task-list-item`](ast.md#djot-task-list-item), [`djot-term`](ast.md#djot-term) |
| [`:std/text/markup/djot/ast`](ast.md) | [`djot-text`](ast.md#djot-text), [`djot-thematic-break`](ast.md#djot-thematic-break), [`djot-url`](ast.md#djot-url), [`djot-verbatim`](ast.md#djot-verbatim), [`DjotResourceError`](ast.md#djotresourceerror), `DjotResourceError?` |
| [`:std/text/markup/djot/parse`](parse.md) | [`string->djot`](parse.md#string-djot) |

See also [Djot](../djot.md).

## Reference

### Procedures

#### djot->html

```scheme def
(def (djot->html (document : djot-document))
  => :string)
```

See [`djot->html`](../djot.md#djot-html) in the Djot reference.

#### djot->html-fragment

```scheme def
(def (djot->html-fragment (document : djot-document))
  => List)
```

See [`djot->html-fragment`](../djot.md#djot-html-fragment) in the Djot reference.

#### read-djot

```scheme def
(def (read-djot (input : :t)
                source-locations: (locations? : :boolean := #f))
  => djot-document)
```

See [`read-djot`](../djot.md#read-djot) in the Djot reference.

#### write-djot-html

```scheme def
(def (write-djot-html (output   : :t)
                      (document : djot-document))
  => :t)
```

See [`write-djot-html`](../djot.md#write-djot-html) in the Djot reference.
