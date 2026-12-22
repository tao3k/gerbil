# Texinfo nodes

The Texinfo parser preserves source-language constructs in a tree of markup
nodes. Code that only needs document structure can traverse the common base
classes.

A manual contains definitions as well as prose. Keeping those constructs
distinct lets an indexer find the documented names directly, without searching
through rendered paragraphs.

```scheme
(import :std/text/markup/txi/ast)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`txi-block-quote`](#txi-block-quote) | Groups the blocks quoted together, which can include nested lists and further quotations. |
| [`txi-bullet-list`](#txi-bullet-list) | Groups unordered items and records the bullet style. |
| [`txi-cell`](#txi-cell) | Holds the content of one table position, with its column alignment and whether it is a header cell. |
| [`txi-code-block`](#txi-code-block) | Stores the literal code and optional language name. |
| [`txi-definition`](#txi-definition) | Contains the explanation belonging to a term in a definition list. |
| [`txi-definition-block`](#txi-definition-block) | Groups the signature lines of a Texinfo definition with their shared body. |
| [`txi-definition-line`](#txi-definition-line) | Describes one signature in a definition block. |
| [`txi-definition-list`](#txi-definition-list) | Groups entries that associate terms with one or more definitions. |
| [`txi-document`](#txi-document) | The tree root. |
| [`txi-emph`](#txi-emph) | Marks inline content for emphasis while preserving nested formatting. |
| [`txi-hard-break`](#txi-hard-break) | Forces a line break within the surrounding inline content. |
| [`txi-heading`](#txi-heading) | Contains the inline heading text and its level, which determines section nesting. |
| [`txi-inline-math`](#txi-inline-math) | Holds a mathematical expression embedded in a line of text. |
| [`txi-link`](#txi-link) | Represent a link with visible text and a destination or reference label. |
| [`txi-list-item`](#txi-list-item) | Groups the blocks belonging to one numbered or bulleted item. |
| [`txi-nonbreaking-space`](#txi-nonbreaking-space) | Keeps the text on either side of this space together across line wrapping. |
| [`txi-ordered-list`](#txi-ordered-list) | Records the first number, numbering style and tightness for a sequence of list items. |
| [`txi-paragraph`](#txi-paragraph) | Groups the inline content of one paragraph, including any breaks between its source lines. |
| [`txi-reference`](#txi-reference) | Associates a label with the destination used by reference links and images. |
| [`txi-row`](#txi-row) | Groups cells into a row and records whether the row belongs to the table header. |
| [`txi-section`](#txi-section) | Groups a heading with its following blocks and subordinate sections. |
| [`txi-soft-break`](#txi-soft-break) | Marks a source line boundary that the renderer can treat as ordinary whitespace. |
| [`txi-span`](#txi-span) | Groups inline children under shared attributes without introducing a block. |
| [`txi-strong`](#txi-strong) | Marks inline content with strong emphasis. |
| [`txi-table`](#txi-table) | Contains rows of cells and an optional caption in document order. |
| [`txi-term`](#txi-term) | Holds the name or phrase being defined by the accompanying definition. |
| [`txi-text`](#txi-text) | A leaf containing ordinary text that the renderer escapes as needed. |
| [`txi-verbatim`](#txi-verbatim) | Preserves inline code as literal text without parsing nested markup. |
| [`txi-definition-block-body`](#txi-definition-block-body) | Access a definition body. |
| [`txi-definition-block-lines`](#txi-definition-block-lines) | Read definition lines. |

| Module | Re-exported bindings |
| --- | --- |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-attribute`](../base/ast.md#markup-attribute), [`markup-block-quote`](../base/ast.md#markup-block-quote), [`markup-bullet-list`](../base/ast.md#markup-bullet-list), [`markup-caption`](../base/ast.md#markup-caption), [`markup-cell`](../base/ast.md#markup-cell), [`markup-code-block`](../base/ast.md#markup-code-block), [`markup-container`](../base/ast.md#markup-container), [`markup-definition`](../base/ast.md#markup-definition), [`markup-definition-list`](../base/ast.md#markup-definition-list) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-definition-list-item`](../base/ast.md#markup-definition-list-item), [`markup-delete`](../base/ast.md#markup-delete), [`markup-display-math`](../base/ast.md#markup-display-math), [`markup-div`](../base/ast.md#markup-div), [`markup-document`](../base/ast.md#markup-document), [`markup-double-quoted`](../base/ast.md#markup-double-quoted), [`markup-email`](../base/ast.md#markup-email), [`markup-emph`](../base/ast.md#markup-emph), [`markup-footnote`](../base/ast.md#markup-footnote) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-footnote-reference`](../base/ast.md#markup-footnote-reference), [`markup-hard-break`](../base/ast.md#markup-hard-break), [`markup-heading`](../base/ast.md#markup-heading), [`markup-image`](../base/ast.md#markup-image), [`markup-inline-math`](../base/ast.md#markup-inline-math), [`markup-insert`](../base/ast.md#markup-insert), [`markup-link`](../base/ast.md#markup-link), [`markup-list-item`](../base/ast.md#markup-list-item), [`markup-mark`](../base/ast.md#markup-mark) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-node`](../base/ast.md#markup-node), [`markup-nonbreaking-space`](../base/ast.md#markup-nonbreaking-space), [`markup-ordered-list`](../base/ast.md#markup-ordered-list), [`markup-paragraph`](../base/ast.md#markup-paragraph), [`markup-raw-block`](../base/ast.md#markup-raw-block), [`markup-raw-inline`](../base/ast.md#markup-raw-inline), [`markup-reference`](../base/ast.md#markup-reference), [`markup-row`](../base/ast.md#markup-row), [`markup-section`](../base/ast.md#markup-section) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-single-quoted`](../base/ast.md#markup-single-quoted), [`markup-smart-punctuation`](../base/ast.md#markup-smart-punctuation), [`markup-soft-break`](../base/ast.md#markup-soft-break), [`markup-source-range`](../base/ast.md#markup-source-range), [`markup-span`](../base/ast.md#markup-span), [`markup-strong`](../base/ast.md#markup-strong), [`markup-subscript`](../base/ast.md#markup-subscript), [`markup-superscript`](../base/ast.md#markup-superscript), [`markup-symbol`](../base/ast.md#markup-symbol) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`markup-table`](../base/ast.md#markup-table), [`markup-task-list`](../base/ast.md#markup-task-list), [`markup-task-list-item`](../base/ast.md#markup-task-list-item), [`markup-term`](../base/ast.md#markup-term), [`markup-text`](../base/ast.md#markup-text), [`markup-textual`](../base/ast.md#markup-textual), [`markup-thematic-break`](../base/ast.md#markup-thematic-break), [`markup-url`](../base/ast.md#markup-url), [`markup-verbatim`](../base/ast.md#markup-verbatim) |
| [`:std/text/markup/base/ast`](../base/ast.md) | [`MarkupResourceError`](../base/ast.md#markupresourceerror) |

See also [Texinfo](../txi.md).

## Reference

### Types and templates

#### txi-block-quote

```scheme def
(defstruct (txi-block-quote markup-block-quote)
  ()
  final: #t)
```

Groups the blocks quoted together, which can include nested lists and further
quotations.

#### txi-bullet-list

```scheme def
(defstruct (txi-bullet-list markup-bullet-list)
  ()
  final: #t)
```

Groups unordered items and records the bullet style. Tightness controls whether
item paragraphs need wrappers.

#### txi-cell

```scheme def
(defstruct (txi-cell markup-cell)
  ()
  final: #t)
```

Holds the content of one table position, with its column alignment and whether it
is a header cell.

#### txi-code-block

```scheme def
(defstruct (txi-code-block markup-code-block)
  ()
  final: #t)
```

Stores the literal code and optional language name. Inline markup inside the code
is left uninterpreted.

#### txi-definition

```scheme def
(defstruct (txi-definition markup-definition)
  ()
  final: #t)
```

Contains the explanation belonging to a term in a definition list.

#### txi-definition-block

```scheme def
(defstruct (txi-definition-block markup-definition-list)
  ()
  final: #t)
```

Groups the signature lines of a Texinfo definition with their shared body. Use
`txi-definition-block-lines` and `txi-definition-block-body` to read the two
parts.

#### txi-definition-line

```scheme def
(defstruct (txi-definition-line markup-term)
  ((category  : :string)
   (name      : :string)
   (arguments : List))
  final: #t)
```

Describes one signature in a definition block. The children retain the whole line
and `arguments` contains just the nodes following the name.

#### txi-definition-list

```scheme def
(defstruct (txi-definition-list markup-definition-list)
  ()
  final: #t)
```

Groups entries that associate terms with one or more definitions.

#### txi-document

```scheme def
(defstruct (txi-document markup-document)
  ((title :? :string))
  final: #t)
```

The tree root. Its children are the visible blocks, while labeled references and
footnotes live in separate lookup lists.

#### txi-emph

```scheme def
(defstruct (txi-emph markup-emph)
  ()
  final: #t)
```

Marks inline content for emphasis while preserving nested formatting.

#### txi-hard-break

```scheme def
(defstruct (txi-hard-break markup-hard-break)
  ()
  final: #t)
```

Forces a line break within the surrounding inline content.

#### txi-heading

```scheme def
(defstruct (txi-heading markup-heading)
  ()
  final: #t)
```

Contains the inline heading text and its level, which determines section nesting.

#### txi-inline-math

```scheme def
(defstruct (txi-inline-math markup-inline-math)
  ()
  final: #t)
```

Holds a mathematical expression embedded in a line of text.

#### txi-link

```scheme def
(defstruct (txi-link markup-link)
  ()
  final: #t)
```

Contains the visible link text and either a direct destination or a label to
resolve in the document.

#### txi-list-item

```scheme def
(defstruct (txi-list-item markup-list-item)
  ()
  final: #t)
```

Groups the blocks belonging to one numbered or bulleted item.

#### txi-nonbreaking-space

```scheme def
(defstruct (txi-nonbreaking-space markup-nonbreaking-space)
  ()
  final: #t)
```

Keeps the text on either side of this space together across line wrapping.

#### txi-ordered-list

```scheme def
(defstruct (txi-ordered-list markup-ordered-list)
  ()
  final: #t)
```

Records the first number, numbering style and tightness for a sequence of list
items.

#### txi-paragraph

```scheme def
(defstruct (txi-paragraph markup-paragraph)
  ()
  final: #t)
```

Groups the inline content of one paragraph, including any breaks between its
source lines.

#### txi-reference

```scheme def
(defstruct (txi-reference markup-reference)
  ()
  final: #t)
```

Associates a label with the destination used by reference links and images.

#### txi-row

```scheme def
(defstruct (txi-row markup-row)
  ()
  final: #t)
```

Groups cells into a row and records whether the row belongs to the table header.

#### txi-section

```scheme def
(defstruct (txi-section markup-section)
  ()
  final: #t)
```

Groups a heading with its following blocks and subordinate sections.

#### txi-soft-break

```scheme def
(defstruct (txi-soft-break markup-soft-break)
  ()
  final: #t)
```

Marks a source line boundary that the renderer can treat as ordinary whitespace.

#### txi-span

```scheme def
(defstruct (txi-span markup-span)
  ()
  final: #t)
```

Groups inline children under shared attributes without introducing a block.

#### txi-strong

```scheme def
(defstruct (txi-strong markup-strong)
  ()
  final: #t)
```

Marks inline content with strong emphasis.

#### txi-table

```scheme def
(defstruct (txi-table markup-table)
  ()
  final: #t)
```

Contains rows of cells and an optional caption in document order.

#### txi-term

```scheme def
(defstruct (txi-term markup-term)
  ()
  final: #t)
```

Holds the name or phrase being defined by the accompanying definition.

#### txi-text

```scheme def
(defstruct (txi-text markup-text)
  ()
  final: #t)
```

A leaf containing ordinary text that the renderer escapes as needed.

#### txi-verbatim

```scheme def
(defstruct (txi-verbatim markup-verbatim)
  ()
  final: #t)
```

Preserves inline code as literal text without parsing nested markup.

### Procedures

#### txi-definition-block-body

```scheme def
(def (txi-definition-block-body (block : txi-definition-block))
  => List)
```

See [`txi-definition-block-body`](../txi.md#txi-definition-block-body) in the Texinfo reference.

#### txi-definition-block-lines

```scheme def
(def (txi-definition-block-lines (block : txi-definition-block))
  => List)
```

See [`txi-definition-block-lines`](../txi.md#txi-definition-block-lines) in the Texinfo reference.
