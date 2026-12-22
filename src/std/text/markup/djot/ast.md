# Djot nodes

Djot supplies concrete subclasses of the common document nodes. Use those
constructors when building a Djot tree and the common accessors when
visiting several document languages.

Create a Djot node when transforming a Djot document. Use the shared markup
predicates to recognize headings or links in code that also processes
Markdown.

```scheme
(import :std/text/markup/djot/ast)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`djot-block-quote`](#djot-block-quote) | Groups the blocks quoted together, which can include nested lists and further quotations. |
| [`djot-bullet-list`](#djot-bullet-list) | Groups unordered items and records the bullet style. |
| [`djot-caption`](#djot-caption) | Contains the inline content that labels a table. |
| [`djot-cell`](#djot-cell) | Holds the content of one table position, with its column alignment and whether it is a header cell. |
| [`djot-code-block`](#djot-code-block) | Stores the literal code and optional language name. |
| [`djot-definition`](#djot-definition) | Contains the explanation belonging to a term in a definition list. |
| [`djot-definition-list`](#djot-definition-list) | Groups entries that associate terms with one or more definitions. |
| [`djot-definition-list-item`](#djot-definition-list-item) | Keeps a term and its definitions together as one entry. |
| [`djot-delete`](#djot-delete) | Marks its inline children as deleted text. |
| [`djot-display-math`](#djot-display-math) | Holds a mathematical expression intended for a separate display. |
| [`djot-div`](#djot-div) | Groups blocks under shared attributes, such as a class or identifier. |
| [`djot-document`](#djot-document) | The tree root. |
| [`djot-double-quoted`](#djot-double-quoted) | Wraps inline children in a pair of double quotation marks. |
| [`djot-email`](#djot-email) | Stores the address of an email autolink. |
| [`djot-emph`](#djot-emph) | Marks inline content for emphasis while preserving nested formatting. |
| [`djot-footnote`](#djot-footnote) | Associates a footnote label with the blocks that make up the note. |
| [`djot-footnote-reference`](#djot-footnote-reference) | Holds the label used to look up a note in the document's footnotes. |
| [`djot-hard-break`](#djot-hard-break) | Forces a line break within the surrounding inline content. |
| [`djot-heading`](#djot-heading) | Contains the inline heading text and its level, which determines section nesting. |
| [`djot-image`](#djot-image) | Represent an image with a description and a source or reference label. |
| [`djot-inline-math`](#djot-inline-math) | Holds a mathematical expression embedded in a line of text. |
| [`djot-insert`](#djot-insert) | Marks its inline children as inserted text. |
| [`djot-link`](#djot-link) | Represent a link with visible text and a destination or reference label. |
| [`djot-list-item`](#djot-list-item) | Groups the blocks belonging to one numbered or bulleted item. |
| [`djot-mark`](#djot-mark) | Marks a run of inline content for highlighting. |
| [`djot-nonbreaking-space`](#djot-nonbreaking-space) | Keeps the text on either side of this space together across line wrapping. |
| [`djot-ordered-list`](#djot-ordered-list) | Records the first number, numbering style and tightness for a sequence of list items. |
| [`djot-paragraph`](#djot-paragraph) | Groups the inline content of one paragraph, including any breaks between its source lines. |
| [`djot-raw-block`](#djot-raw-block) | Preserves a block of literal output for the named target format. |
| [`djot-raw-inline`](#djot-raw-inline) | Preserves literal output within a line for the named target format. |
| [`djot-reference`](#djot-reference) | Associates a label with the destination used by reference links and images. |
| [`djot-row`](#djot-row) | Groups cells into a row and records whether the row belongs to the table header. |
| [`djot-section`](#djot-section) | Groups a heading with its following blocks and subordinate sections. |
| [`djot-single-quoted`](#djot-single-quoted) | Wraps inline children in a pair of single quotation marks. |
| [`djot-smart-punctuation`](#djot-smart-punctuation) | Records a punctuation sequence and the kind of typographic substitution it represents. |
| [`djot-soft-break`](#djot-soft-break) | Marks a source line boundary that the renderer can treat as ordinary whitespace. |
| [`djot-span`](#djot-span) | Groups inline children under shared attributes without introducing a block. |
| [`djot-strong`](#djot-strong) | Marks inline content with strong emphasis. |
| [`djot-subscript`](#djot-subscript) | Places the enclosed inline content below the baseline. |
| [`djot-superscript`](#djot-superscript) | Places the enclosed inline content above the baseline. |
| [`djot-symbol`](#djot-symbol) | Holds the alias of a named symbol for the renderer to interpret. |
| [`djot-table`](#djot-table) | Contains rows of cells and an optional caption in document order. |
| [`djot-task-list`](#djot-task-list) | Groups checkable items and records whether the list uses tight spacing. |
| [`djot-task-list-item`](#djot-task-list-item) | Associates a checked or unchecked state with the blocks describing the task. |
| [`djot-term`](#djot-term) | Holds the name or phrase being defined by the accompanying definition. |
| [`djot-text`](#djot-text) | A leaf containing ordinary text that the renderer escapes as needed. |
| [`djot-thematic-break`](#djot-thematic-break) | Separates groups of blocks with a thematic divider. |
| [`djot-url`](#djot-url) | Stores the destination text of a URL autolink. |
| [`djot-verbatim`](#djot-verbatim) | Preserves inline code as literal text without parsing nested markup. |
| [`DjotResourceError`](#djotresourceerror) | Identify a parser resource limit. |

| Module | Re-exported bindings |
| --- | --- |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-attribute`](../base/ast.md#markup-attribute), [`markup-block-quote`](../base/ast.md#markup-block-quote), [`markup-bullet-list`](../base/ast.md#markup-bullet-list), [`markup-caption`](../base/ast.md#markup-caption), [`markup-cell`](../base/ast.md#markup-cell), [`markup-code-block`](../base/ast.md#markup-code-block), [`markup-container`](../base/ast.md#markup-container), [`markup-definition`](../base/ast.md#markup-definition), [`markup-definition-list`](../base/ast.md#markup-definition-list) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-definition-list-item`](../base/ast.md#markup-definition-list-item), [`markup-delete`](../base/ast.md#markup-delete), [`markup-display-math`](../base/ast.md#markup-display-math), [`markup-div`](../base/ast.md#markup-div), [`markup-document`](../base/ast.md#markup-document), [`markup-double-quoted`](../base/ast.md#markup-double-quoted), [`markup-email`](../base/ast.md#markup-email), [`markup-emph`](../base/ast.md#markup-emph), [`markup-footnote`](../base/ast.md#markup-footnote) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-footnote-reference`](../base/ast.md#markup-footnote-reference), [`markup-hard-break`](../base/ast.md#markup-hard-break), [`markup-heading`](../base/ast.md#markup-heading), [`markup-image`](../base/ast.md#markup-image), [`markup-inline-math`](../base/ast.md#markup-inline-math), [`markup-insert`](../base/ast.md#markup-insert), [`markup-link`](../base/ast.md#markup-link), [`markup-list-item`](../base/ast.md#markup-list-item), [`markup-mark`](../base/ast.md#markup-mark) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-node`](../base/ast.md#markup-node), [`markup-nonbreaking-space`](../base/ast.md#markup-nonbreaking-space), [`markup-ordered-list`](../base/ast.md#markup-ordered-list), [`markup-paragraph`](../base/ast.md#markup-paragraph), [`markup-raw-block`](../base/ast.md#markup-raw-block), [`markup-raw-inline`](../base/ast.md#markup-raw-inline), [`markup-reference`](../base/ast.md#markup-reference), [`markup-row`](../base/ast.md#markup-row), [`markup-section`](../base/ast.md#markup-section) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-single-quoted`](../base/ast.md#markup-single-quoted), [`markup-smart-punctuation`](../base/ast.md#markup-smart-punctuation), [`markup-soft-break`](../base/ast.md#markup-soft-break), [`markup-source-range`](../base/ast.md#markup-source-range), [`markup-span`](../base/ast.md#markup-span), [`markup-strong`](../base/ast.md#markup-strong), [`markup-subscript`](../base/ast.md#markup-subscript), [`markup-superscript`](../base/ast.md#markup-superscript), [`markup-symbol`](../base/ast.md#markup-symbol) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-table`](../base/ast.md#markup-table), [`markup-task-list`](../base/ast.md#markup-task-list), [`markup-task-list-item`](../base/ast.md#markup-task-list-item), [`markup-term`](../base/ast.md#markup-term), [`markup-text`](../base/ast.md#markup-text), [`markup-textual`](../base/ast.md#markup-textual), [`markup-thematic-break`](../base/ast.md#markup-thematic-break), [`markup-url`](../base/ast.md#markup-url), [`markup-verbatim`](../base/ast.md#markup-verbatim) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`MarkupResourceError`](../base/ast.md#markupresourceerror) |

See also [Djot](../djot.md).

## Reference

### Types and templates

#### djot-block-quote

```scheme def
(defstruct (djot-block-quote markup-block-quote)
  ()
  final: #t)
```

Groups the blocks quoted together, which can include nested lists and further
quotations.

#### djot-bullet-list

```scheme def
(defstruct (djot-bullet-list markup-bullet-list)
  ()
  final: #t)
```

Groups unordered items and records the bullet style. Tightness controls whether
item paragraphs need wrappers.

#### djot-caption

```scheme def
(defstruct (djot-caption markup-caption)
  ()
  final: #t)
```

Contains the inline content that labels a table.

#### djot-cell

```scheme def
(defstruct (djot-cell markup-cell)
  ()
  final: #t)
```

Holds the content of one table position, with its column alignment and whether it
is a header cell.

#### djot-code-block

```scheme def
(defstruct (djot-code-block markup-code-block)
  ()
  final: #t)
```

Stores the literal code and optional language name. Inline markup inside the code
is left uninterpreted.

#### djot-definition

```scheme def
(defstruct (djot-definition markup-definition)
  ()
  final: #t)
```

Contains the explanation belonging to a term in a definition list.

#### djot-definition-list

```scheme def
(defstruct (djot-definition-list markup-definition-list)
  ()
  final: #t)
```

Groups entries that associate terms with one or more definitions.

#### djot-definition-list-item

```scheme def
(defstruct (djot-definition-list-item markup-definition-list-item)
  ()
  final: #t)
```

Keeps a term and its definitions together as one entry.

#### djot-delete

```scheme def
(defstruct (djot-delete markup-delete)
  ()
  final: #t)
```

Marks its inline children as deleted text.

#### djot-display-math

```scheme def
(defstruct (djot-display-math markup-display-math)
  ()
  final: #t)
```

Holds a mathematical expression intended for a separate display.

#### djot-div

```scheme def
(defstruct (djot-div markup-div)
  ()
  final: #t)
```

Groups blocks under shared attributes, such as a class or identifier.

#### djot-document

```scheme def
(defstruct (djot-document markup-document)
  ()
  final: #t)
```

The tree root. Its children are the visible blocks, while labeled references and
footnotes live in separate lookup lists.

#### djot-double-quoted

```scheme def
(defstruct (djot-double-quoted markup-double-quoted)
  ()
  final: #t)
```

Wraps inline children in a pair of double quotation marks.

#### djot-email

```scheme def
(defstruct (djot-email markup-email)
  ()
  final: #t)
```

Stores the address of an email autolink.

#### djot-emph

```scheme def
(defstruct (djot-emph markup-emph)
  ()
  final: #t)
```

Marks inline content for emphasis while preserving nested formatting.

#### djot-footnote

```scheme def
(defstruct (djot-footnote markup-footnote)
  ()
  final: #t)
```

Associates a footnote label with the blocks that make up the note.

#### djot-footnote-reference

```scheme def
(defstruct (djot-footnote-reference markup-footnote-reference)
  ()
  final: #t)
```

Holds the label used to look up a note in the document's footnotes.

#### djot-hard-break

```scheme def
(defstruct (djot-hard-break markup-hard-break)
  ()
  final: #t)
```

Forces a line break within the surrounding inline content.

#### djot-heading

```scheme def
(defstruct (djot-heading markup-heading)
  ()
  final: #t)
```

Contains the inline heading text and its level, which determines section nesting.

#### djot-image

```scheme def
(defstruct (djot-image markup-image)
  ()
  final: #t)
```

Uses its children for the image description and either a direct destination or a
reference label for the source.

#### djot-inline-math

```scheme def
(defstruct (djot-inline-math markup-inline-math)
  ()
  final: #t)
```

Holds a mathematical expression embedded in a line of text.

#### djot-insert

```scheme def
(defstruct (djot-insert markup-insert)
  ()
  final: #t)
```

Marks its inline children as inserted text.

#### djot-link

```scheme def
(defstruct (djot-link markup-link)
  ()
  final: #t)
```

Contains the visible link text and either a direct destination or a label to
resolve in the document.

#### djot-list-item

```scheme def
(defstruct (djot-list-item markup-list-item)
  ()
  final: #t)
```

Groups the blocks belonging to one numbered or bulleted item.

#### djot-mark

```scheme def
(defstruct (djot-mark markup-mark)
  ()
  final: #t)
```

Marks a run of inline content for highlighting.

#### djot-nonbreaking-space

```scheme def
(defstruct (djot-nonbreaking-space markup-nonbreaking-space)
  ()
  final: #t)
```

Keeps the text on either side of this space together across line wrapping.

#### djot-ordered-list

```scheme def
(defstruct (djot-ordered-list markup-ordered-list)
  ()
  final: #t)
```

Records the first number, numbering style and tightness for a sequence of list
items.

#### djot-paragraph

```scheme def
(defstruct (djot-paragraph markup-paragraph)
  ()
  final: #t)
```

Groups the inline content of one paragraph, including any breaks between its
source lines.

#### djot-raw-block

```scheme def
(defstruct (djot-raw-block markup-raw-block)
  ()
  final: #t)
```

Preserves a block of literal output for the named target format.

#### djot-raw-inline

```scheme def
(defstruct (djot-raw-inline markup-raw-inline)
  ()
  final: #t)
```

Preserves literal output within a line for the named target format.

#### djot-reference

```scheme def
(defstruct (djot-reference markup-reference)
  ()
  final: #t)
```

Associates a label with the destination used by reference links and images.

#### djot-row

```scheme def
(defstruct (djot-row markup-row)
  ()
  final: #t)
```

Groups cells into a row and records whether the row belongs to the table header.

#### djot-section

```scheme def
(defstruct (djot-section markup-section)
  ()
  final: #t)
```

Groups a heading with its following blocks and subordinate sections.

#### djot-single-quoted

```scheme def
(defstruct (djot-single-quoted markup-single-quoted)
  ()
  final: #t)
```

Wraps inline children in a pair of single quotation marks.

#### djot-smart-punctuation

```scheme def
(defstruct (djot-smart-punctuation markup-smart-punctuation)
  ()
  final: #t)
```

Records a punctuation sequence and the kind of typographic substitution it
represents.

#### djot-soft-break

```scheme def
(defstruct (djot-soft-break markup-soft-break)
  ()
  final: #t)
```

Marks a source line boundary that the renderer can treat as ordinary whitespace.

#### djot-span

```scheme def
(defstruct (djot-span markup-span)
  ()
  final: #t)
```

Groups inline children under shared attributes without introducing a block.

#### djot-strong

```scheme def
(defstruct (djot-strong markup-strong)
  ()
  final: #t)
```

Marks inline content with strong emphasis.

#### djot-subscript

```scheme def
(defstruct (djot-subscript markup-subscript)
  ()
  final: #t)
```

Places the enclosed inline content below the baseline.

#### djot-superscript

```scheme def
(defstruct (djot-superscript markup-superscript)
  ()
  final: #t)
```

Places the enclosed inline content above the baseline.

#### djot-symbol

```scheme def
(defstruct (djot-symbol markup-symbol)
  ()
  final: #t)
```

Holds the alias of a named symbol for the renderer to interpret.

#### djot-table

```scheme def
(defstruct (djot-table markup-table)
  ()
  final: #t)
```

Contains rows of cells and an optional caption in document order.

#### djot-task-list

```scheme def
(defstruct (djot-task-list markup-task-list)
  ()
  final: #t)
```

Groups checkable items and records whether the list uses tight spacing.

#### djot-task-list-item

```scheme def
(defstruct (djot-task-list-item markup-task-list-item)
  ()
  final: #t)
```

Associates a checked or unchecked state with the blocks describing the task.

#### djot-term

```scheme def
(defstruct (djot-term markup-term)
  ()
  final: #t)
```

Holds the name or phrase being defined by the accompanying definition.

#### djot-text

```scheme def
(defstruct (djot-text markup-text)
  ()
  final: #t)
```

A leaf containing ordinary text that the renderer escapes as needed.

#### djot-thematic-break

```scheme def
(defstruct (djot-thematic-break markup-thematic-break)
  ()
  final: #t)
```

Separates groups of blocks with a thematic divider.

#### djot-url

```scheme def
(defstruct (djot-url markup-url)
  ()
  final: #t)
```

Stores the destination text of a URL autolink.

#### djot-verbatim

```scheme def
(defstruct (djot-verbatim markup-verbatim)
  ()
  final: #t)
```

Preserves inline code as literal text without parsing nested markup.

#### DjotResourceError

See [`DjotResourceError`](../djot.md#djotresourceerror) in the Djot reference.
