# Markdown nodes

Markdown defines a concrete subclass for each kind of markup node. The
common operations let a traversal recognize a heading or paragraph in any of
the supported document languages.

A transformation can use the general `markup-heading?` predicate to find
headings, then construct Markdown nodes for the replacements. The document
also carries Markdown-specific information such as front matter.

```scheme
(import :std/text/markup/md/ast)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`md-block-quote`](#md-block-quote) | Groups the blocks quoted together, which can include nested lists and further quotations. |
| [`md-bullet-list`](#md-bullet-list) | Groups unordered items and records the bullet style. |
| [`md-caption`](#md-caption) | Contains the inline content that labels a table. |
| [`md-cell`](#md-cell) | Holds the content of one table position, with its column alignment and whether it is a header cell. |
| [`md-code-block`](#md-code-block) | Stores the literal code and optional language name. |
| [`md-definition`](#md-definition) | Contains the explanation belonging to a term in a definition list. |
| [`md-definition-list`](#md-definition-list) | Groups entries that associate terms with one or more definitions. |
| [`md-definition-list-item`](#md-definition-list-item) | Keeps a term and its definitions together as one entry. |
| [`md-delete`](#md-delete) | Marks its inline children as deleted text. |
| [`md-display-math`](#md-display-math) | Holds a mathematical expression intended for a separate display. |
| [`md-div`](#md-div) | Groups blocks under shared attributes, such as a class or identifier. |
| [`md-document`](#md-document) | Represent the root of a Markdown syntax tree. |
| [`md-double-quoted`](#md-double-quoted) | Wraps inline children in a pair of double quotation marks. |
| [`md-email`](#md-email) | Stores the address of an email autolink. |
| [`md-emph`](#md-emph) | Marks inline content for emphasis while preserving nested formatting. |
| [`md-footnote`](#md-footnote) | Associates a footnote label with the blocks that make up the note. |
| [`md-footnote-reference`](#md-footnote-reference) | Holds the label used to look up a note in the document's footnotes. |
| [`md-hard-break`](#md-hard-break) | Forces a line break within the surrounding inline content. |
| [`md-heading`](#md-heading) | Contains the inline heading text and its level, which determines section nesting. |
| [`md-image`](#md-image) | Represent an image with a description and a source or reference label. |
| [`md-inline-math`](#md-inline-math) | Holds a mathematical expression embedded in a line of text. |
| [`md-insert`](#md-insert) | Marks its inline children as inserted text. |
| [`md-link`](#md-link) | Represent a link with visible text and a destination or reference label. |
| [`md-list-item`](#md-list-item) | Groups the blocks belonging to one numbered or bulleted item. |
| [`md-mark`](#md-mark) | Marks a run of inline content for highlighting. |
| [`md-nonbreaking-space`](#md-nonbreaking-space) | Keeps the text on either side of this space together across line wrapping. |
| [`md-ordered-list`](#md-ordered-list) | Records the first number, numbering style and tightness for a sequence of list items. |
| [`md-paragraph`](#md-paragraph) | Groups the inline content of one paragraph, including any breaks between its source lines. |
| [`md-raw-block`](#md-raw-block) | Preserves a block of literal output for the named target format. |
| [`md-raw-inline`](#md-raw-inline) | Preserves literal output within a line for the named target format. |
| [`md-reference`](#md-reference) | Associates a label with the destination used by reference links and images. |
| [`md-row`](#md-row) | Groups cells into a row and records whether the row belongs to the table header. |
| [`md-section`](#md-section) | Groups a heading with its following blocks and subordinate sections. |
| [`md-single-quoted`](#md-single-quoted) | Wraps inline children in a pair of single quotation marks. |
| [`md-smart-punctuation`](#md-smart-punctuation) | Records a punctuation sequence and the kind of typographic substitution it represents. |
| [`md-soft-break`](#md-soft-break) | Marks a source line boundary that the renderer can treat as ordinary whitespace. |
| [`md-span`](#md-span) | Groups inline children under shared attributes without introducing a block. |
| [`md-strong`](#md-strong) | Marks inline content with strong emphasis. |
| [`md-subscript`](#md-subscript) | Places the enclosed inline content below the baseline. |
| [`md-superscript`](#md-superscript) | Places the enclosed inline content above the baseline. |
| [`md-symbol`](#md-symbol) | Holds the alias of a named symbol for the renderer to interpret. |
| [`md-table`](#md-table) | Contains rows of cells and an optional caption in document order. |
| [`md-task-list`](#md-task-list) | Groups checkable items and records whether the list uses tight spacing. |
| [`md-task-list-item`](#md-task-list-item) | Associates a checked or unchecked state with the blocks describing the task. |
| [`md-term`](#md-term) | Holds the name or phrase being defined by the accompanying definition. |
| [`md-text`](#md-text) | A leaf containing ordinary text that the renderer escapes as needed. |
| [`md-thematic-break`](#md-thematic-break) | Separates groups of blocks with a thematic divider. |
| [`md-url`](#md-url) | Stores the destination text of a URL autolink. |
| [`md-verbatim`](#md-verbatim) | Preserves inline code as literal text without parsing nested markup. |

| Module | Re-exported bindings |
| --- | --- |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-attribute`](../base/ast.md#markup-attribute), [`markup-block-quote`](../base/ast.md#markup-block-quote), [`markup-bullet-list`](../base/ast.md#markup-bullet-list), [`markup-caption`](../base/ast.md#markup-caption), [`markup-cell`](../base/ast.md#markup-cell), [`markup-code-block`](../base/ast.md#markup-code-block), [`markup-container`](../base/ast.md#markup-container), [`markup-definition`](../base/ast.md#markup-definition), [`markup-definition-list`](../base/ast.md#markup-definition-list) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-definition-list-item`](../base/ast.md#markup-definition-list-item), [`markup-delete`](../base/ast.md#markup-delete), [`markup-display-math`](../base/ast.md#markup-display-math), [`markup-div`](../base/ast.md#markup-div), [`markup-document`](../base/ast.md#markup-document), [`markup-double-quoted`](../base/ast.md#markup-double-quoted), [`markup-email`](../base/ast.md#markup-email), [`markup-emph`](../base/ast.md#markup-emph), [`markup-footnote`](../base/ast.md#markup-footnote) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-footnote-reference`](../base/ast.md#markup-footnote-reference), [`markup-hard-break`](../base/ast.md#markup-hard-break), [`markup-heading`](../base/ast.md#markup-heading), [`markup-image`](../base/ast.md#markup-image), [`markup-inline-math`](../base/ast.md#markup-inline-math), [`markup-insert`](../base/ast.md#markup-insert), [`markup-link`](../base/ast.md#markup-link), [`markup-list-item`](../base/ast.md#markup-list-item), [`markup-mark`](../base/ast.md#markup-mark) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-node`](../base/ast.md#markup-node), [`markup-nonbreaking-space`](../base/ast.md#markup-nonbreaking-space), [`markup-ordered-list`](../base/ast.md#markup-ordered-list), [`markup-paragraph`](../base/ast.md#markup-paragraph), [`markup-raw-block`](../base/ast.md#markup-raw-block), [`markup-raw-inline`](../base/ast.md#markup-raw-inline), [`markup-reference`](../base/ast.md#markup-reference), [`markup-row`](../base/ast.md#markup-row), [`markup-section`](../base/ast.md#markup-section) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-single-quoted`](../base/ast.md#markup-single-quoted), [`markup-smart-punctuation`](../base/ast.md#markup-smart-punctuation), [`markup-soft-break`](../base/ast.md#markup-soft-break), [`markup-source-range`](../base/ast.md#markup-source-range), [`markup-span`](../base/ast.md#markup-span), [`markup-strong`](../base/ast.md#markup-strong), [`markup-subscript`](../base/ast.md#markup-subscript), [`markup-superscript`](../base/ast.md#markup-superscript), [`markup-symbol`](../base/ast.md#markup-symbol) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-table`](../base/ast.md#markup-table), [`markup-task-list`](../base/ast.md#markup-task-list), [`markup-task-list-item`](../base/ast.md#markup-task-list-item), [`markup-term`](../base/ast.md#markup-term), [`markup-text`](../base/ast.md#markup-text), [`markup-textual`](../base/ast.md#markup-textual), [`markup-thematic-break`](../base/ast.md#markup-thematic-break), [`markup-url`](../base/ast.md#markup-url), [`markup-verbatim`](../base/ast.md#markup-verbatim) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`MarkupResourceError`](../base/ast.md#markupresourceerror) |

See also [Markdown](../md.md).

## Reference

### Types and templates

#### md-block-quote

```scheme def
(defstruct (md-block-quote markup-block-quote)
  ()
  final: #t)
```

Groups the blocks quoted together, which can include nested lists and further
quotations.

#### md-bullet-list

```scheme def
(defstruct (md-bullet-list markup-bullet-list)
  ()
  final: #t)
```

Groups unordered items and records the bullet style. Tightness controls whether
item paragraphs need wrappers.

#### md-caption

```scheme def
(defstruct (md-caption markup-caption)
  ()
  final: #t)
```

Contains the inline content that labels a table.

#### md-cell

```scheme def
(defstruct (md-cell markup-cell)
  ()
  final: #t)
```

Holds the content of one table position, with its column alignment and whether it
is a header cell.

#### md-code-block

```scheme def
(defstruct (md-code-block markup-code-block)
  ()
  final: #t)
```

Stores the literal code and optional language name. Inline markup inside the code
is left uninterpreted.

#### md-definition

```scheme def
(defstruct (md-definition markup-definition)
  ()
  final: #t)
```

Contains the explanation belonging to a term in a definition list.

#### md-definition-list

```scheme def
(defstruct (md-definition-list markup-definition-list)
  ()
  final: #t)
```

Groups entries that associate terms with one or more definitions.

#### md-definition-list-item

```scheme def
(defstruct (md-definition-list-item markup-definition-list-item)
  ()
  final: #t)
```

Keeps a term and its definitions together as one entry.

#### md-delete

```scheme def
(defstruct (md-delete markup-delete)
  ()
  final: #t)
```

Marks its inline children as deleted text.

#### md-display-math

```scheme def
(defstruct (md-display-math markup-display-math)
  ()
  final: #t)
```

Holds a mathematical expression intended for a separate display.

#### md-div

```scheme def
(defstruct (md-div markup-div)
  ()
  final: #t)
```

Groups blocks under shared attributes, such as a class or identifier.

#### md-document

```scheme def
(defstruct (md-document markup-document)
  ((front-matter :? :string))
  final: #t)
```

See [`md-document`](../md.md#md-document) in the Markdown reference.

#### md-double-quoted

```scheme def
(defstruct (md-double-quoted markup-double-quoted)
  ()
  final: #t)
```

Wraps inline children in a pair of double quotation marks.

#### md-email

```scheme def
(defstruct (md-email markup-email)
  ()
  final: #t)
```

Stores the address of an email autolink.

#### md-emph

```scheme def
(defstruct (md-emph markup-emph)
  ()
  final: #t)
```

Marks inline content for emphasis while preserving nested formatting.

#### md-footnote

```scheme def
(defstruct (md-footnote markup-footnote)
  ()
  final: #t)
```

Associates a footnote label with the blocks that make up the note.

#### md-footnote-reference

```scheme def
(defstruct (md-footnote-reference markup-footnote-reference)
  ()
  final: #t)
```

Holds the label used to look up a note in the document's footnotes.

#### md-hard-break

```scheme def
(defstruct (md-hard-break markup-hard-break)
  ()
  final: #t)
```

Forces a line break within the surrounding inline content.

#### md-heading

```scheme def
(defstruct (md-heading markup-heading)
  ()
  final: #t)
```

Contains the inline heading text and its level, which determines section nesting.

#### md-image

```scheme def
(defstruct (md-image markup-image)
  ()
  final: #t)
```

Uses its children for the image description and either a direct destination or a
reference label for the source.

#### md-inline-math

```scheme def
(defstruct (md-inline-math markup-inline-math)
  ()
  final: #t)
```

Holds a mathematical expression embedded in a line of text.

#### md-insert

```scheme def
(defstruct (md-insert markup-insert)
  ()
  final: #t)
```

Marks its inline children as inserted text.

#### md-link

```scheme def
(defstruct (md-link markup-link)
  ()
  final: #t)
```

Contains the visible link text and either a direct destination or a label to
resolve in the document.

#### md-list-item

```scheme def
(defstruct (md-list-item markup-list-item)
  ()
  final: #t)
```

Groups the blocks belonging to one numbered or bulleted item.

#### md-mark

```scheme def
(defstruct (md-mark markup-mark)
  ()
  final: #t)
```

Marks a run of inline content for highlighting.

#### md-nonbreaking-space

```scheme def
(defstruct (md-nonbreaking-space markup-nonbreaking-space)
  ()
  final: #t)
```

Keeps the text on either side of this space together across line wrapping.

#### md-ordered-list

```scheme def
(defstruct (md-ordered-list markup-ordered-list)
  ()
  final: #t)
```

Records the first number, numbering style and tightness for a sequence of list
items.

#### md-paragraph

```scheme def
(defstruct (md-paragraph markup-paragraph)
  ()
  final: #t)
```

Groups the inline content of one paragraph, including any breaks between its
source lines.

#### md-raw-block

```scheme def
(defstruct (md-raw-block markup-raw-block)
  ()
  final: #t)
```

Preserves a block of literal output for the named target format.

#### md-raw-inline

```scheme def
(defstruct (md-raw-inline markup-raw-inline)
  ()
  final: #t)
```

Preserves literal output within a line for the named target format.

#### md-reference

```scheme def
(defstruct (md-reference markup-reference)
  ()
  final: #t)
```

Associates a label with the destination used by reference links and images.

#### md-row

```scheme def
(defstruct (md-row markup-row)
  ()
  final: #t)
```

Groups cells into a row and records whether the row belongs to the table header.

#### md-section

```scheme def
(defstruct (md-section markup-section)
  ()
  final: #t)
```

Groups a heading with its following blocks and subordinate sections.

#### md-single-quoted

```scheme def
(defstruct (md-single-quoted markup-single-quoted)
  ()
  final: #t)
```

Wraps inline children in a pair of single quotation marks.

#### md-smart-punctuation

```scheme def
(defstruct (md-smart-punctuation markup-smart-punctuation)
  ()
  final: #t)
```

Records a punctuation sequence and the kind of typographic substitution it
represents.

#### md-soft-break

```scheme def
(defstruct (md-soft-break markup-soft-break)
  ()
  final: #t)
```

Marks a source line boundary that the renderer can treat as ordinary whitespace.

#### md-span

```scheme def
(defstruct (md-span markup-span)
  ()
  final: #t)
```

Groups inline children under shared attributes without introducing a block.

#### md-strong

```scheme def
(defstruct (md-strong markup-strong)
  ()
  final: #t)
```

Marks inline content with strong emphasis.

#### md-subscript

```scheme def
(defstruct (md-subscript markup-subscript)
  ()
  final: #t)
```

Places the enclosed inline content below the baseline.

#### md-superscript

```scheme def
(defstruct (md-superscript markup-superscript)
  ()
  final: #t)
```

Places the enclosed inline content above the baseline.

#### md-symbol

```scheme def
(defstruct (md-symbol markup-symbol)
  ()
  final: #t)
```

Holds the alias of a named symbol for the renderer to interpret.

#### md-table

```scheme def
(defstruct (md-table markup-table)
  ()
  final: #t)
```

Contains rows of cells and an optional caption in document order.

#### md-task-list

```scheme def
(defstruct (md-task-list markup-task-list)
  ()
  final: #t)
```

Groups checkable items and records whether the list uses tight spacing.

#### md-task-list-item

```scheme def
(defstruct (md-task-list-item markup-task-list-item)
  ()
  final: #t)
```

Associates a checked or unchecked state with the blocks describing the task.

#### md-term

```scheme def
(defstruct (md-term markup-term)
  ()
  final: #t)
```

Holds the name or phrase being defined by the accompanying definition.

#### md-text

```scheme def
(defstruct (md-text markup-text)
  ()
  final: #t)
```

A leaf containing ordinary text that the renderer escapes as needed.

#### md-thematic-break

```scheme def
(defstruct (md-thematic-break markup-thematic-break)
  ()
  final: #t)
```

Separates groups of blocks with a thematic divider.

#### md-url

```scheme def
(defstruct (md-url markup-url)
  ()
  final: #t)
```

Stores the destination text of a URL autolink.

#### md-verbatim

```scheme def
(defstruct (md-verbatim markup-verbatim)
  ()
  final: #t)
```

Preserves inline code as literal text without parsing nested markup.
