# Common markup nodes

The common tree represents structure shared by document languages. Use its
predicates and accessors to traverse a document without depending on the
language that produced it.

A table of contents can test for `markup-heading?` and read the heading level
in any supported language. When adding a heading, construct the node belonging
to the document's own language.

```scheme
(import :std/text/markup/base/ast)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`markup-attribute`](#markup-attribute) | One name and value pair in a node's ordered attributes. |
| [`markup-block-quote`](#markup-block-quote) | Groups the blocks quoted together, which can include nested lists and further quotations. |
| [`markup-bullet-list`](#markup-bullet-list) | Groups unordered items and records the bullet style. |
| [`markup-caption`](#markup-caption) | Contains the inline content that labels a table. |
| [`markup-cell`](#markup-cell) | Holds the content of one table position, with its column alignment and whether it is a header cell. |
| [`markup-code-block`](#markup-code-block) | Stores the literal code and optional language name. |
| [`markup-container`](#markup-container) | Base for nodes with ordered children. |
| [`markup-definition`](#markup-definition) | Contains the explanation belonging to a term in a definition list. |
| [`markup-definition-list`](#markup-definition-list) | Groups entries that associate terms with one or more definitions. |
| [`markup-definition-list-item`](#markup-definition-list-item) | Keeps a term and its definitions together as one entry. |
| [`markup-delete`](#markup-delete) | Marks its inline children as deleted text. |
| [`markup-display-math`](#markup-display-math) | Holds a mathematical expression intended for a separate display. |
| [`markup-div`](#markup-div) | Groups blocks under shared attributes, such as a class or identifier. |
| [`markup-document`](#markup-document) | The tree root. |
| [`markup-double-quoted`](#markup-double-quoted) | Wraps inline children in a pair of double quotation marks. |
| [`markup-email`](#markup-email) | Stores the address of an email autolink. |
| [`markup-emph`](#markup-emph) | Marks inline content for emphasis while preserving nested formatting. |
| [`markup-footnote`](#markup-footnote) | Associates a footnote label with the blocks that make up the note. |
| [`markup-footnote-reference`](#markup-footnote-reference) | Holds the label used to look up a note in the document's footnotes. |
| [`markup-hard-break`](#markup-hard-break) | Forces a line break within the surrounding inline content. |
| [`markup-heading`](#markup-heading) | Contains the inline heading text and its level, which determines section nesting. |
| [`markup-image`](#markup-image) | Represent an image with a description and a source or reference label. |
| [`markup-inline-math`](#markup-inline-math) | Holds a mathematical expression embedded in a line of text. |
| [`markup-insert`](#markup-insert) | Marks its inline children as inserted text. |
| [`markup-link`](#markup-link) | Represent a link with visible text and a destination or reference label. |
| [`markup-list-item`](#markup-list-item) | Groups the blocks belonging to one numbered or bulleted item. |
| [`markup-mark`](#markup-mark) | Marks a run of inline content for highlighting. |
| [`markup-node`](#markup-node) | Provide attributes and an optional source location for markup nodes. |
| [`markup-nonbreaking-space`](#markup-nonbreaking-space) | Keeps the text on either side of this space together across line wrapping. |
| [`markup-ordered-list`](#markup-ordered-list) | Records the first number, numbering style and tightness for a sequence of list items. |
| [`markup-paragraph`](#markup-paragraph) | Groups the inline content of one paragraph, including any breaks between its source lines. |
| [`markup-raw-block`](#markup-raw-block) | Preserves a block of literal output for the named target format. |
| [`markup-raw-inline`](#markup-raw-inline) | Preserves literal output within a line for the named target format. |
| [`markup-reference`](#markup-reference) | Associates a label with the destination used by reference links and images. |
| [`markup-row`](#markup-row) | Groups cells into a row and records whether the row belongs to the table header. |
| [`markup-section`](#markup-section) | Groups a heading with its following blocks and subordinate sections. |
| [`markup-single-quoted`](#markup-single-quoted) | Wraps inline children in a pair of single quotation marks. |
| [`markup-smart-punctuation`](#markup-smart-punctuation) | Records a punctuation sequence and the kind of typographic substitution it represents. |
| [`markup-soft-break`](#markup-soft-break) | Marks a source line boundary that the renderer can treat as ordinary whitespace. |
| [`markup-source-range`](#markup-source-range) | Locates a node using zero-based character offsets with an exclusive end. |
| [`markup-span`](#markup-span) | Groups inline children under shared attributes without introducing a block. |
| [`markup-strong`](#markup-strong) | Marks inline content with strong emphasis. |
| [`markup-subscript`](#markup-subscript) | Places the enclosed inline content below the baseline. |
| [`markup-superscript`](#markup-superscript) | Places the enclosed inline content above the baseline. |
| [`markup-symbol`](#markup-symbol) | Holds the alias of a named symbol for the renderer to interpret. |
| [`markup-table`](#markup-table) | Contains rows of cells and an optional caption in document order. |
| [`markup-task-list`](#markup-task-list) | Groups checkable items and records whether the list uses tight spacing. |
| [`markup-task-list-item`](#markup-task-list-item) | Associates a checked or unchecked state with the blocks describing the task. |
| [`markup-term`](#markup-term) | Holds the name or phrase being defined by the accompanying definition. |
| [`markup-text`](#markup-text) | A leaf containing ordinary text that the renderer escapes as needed. |
| [`markup-textual`](#markup-textual) | Base for leaves whose payload is a string in the `text` slot. |
| [`markup-thematic-break`](#markup-thematic-break) | Separates groups of blocks with a thematic divider. |
| [`markup-url`](#markup-url) | Stores the destination text of a URL autolink. |
| [`markup-verbatim`](#markup-verbatim) | Preserves inline code as literal text without parsing nested markup. |
| [`MarkupResourceError`](#markupresourceerror) | Report an exceeded resource limit during parsing or rendering. |

See also [Markup: the base](../base.md).

## Reference

### Types and templates

#### markup-attribute

```scheme def
(defstruct markup-attribute
  ((name : :string) (value : :string))
  final: #t)
```

One name and value pair in a node's ordered attributes.

#### markup-block-quote

```scheme def
(defstruct (markup-block-quote markup-container) ())
```

Groups the blocks quoted together, which can include nested lists and further
quotations.

#### markup-bullet-list

```scheme def
(defstruct (markup-bullet-list markup-container)
  ((tight? : :boolean) (style : :string)))
```

Groups unordered items and records the bullet style. Tightness controls whether
item paragraphs need wrappers.

#### markup-caption

```scheme def
(defstruct (markup-caption markup-container) ())
```

Contains the inline content that labels a table.

#### markup-cell

```scheme def
(defstruct (markup-cell markup-container)
  ((head? : :boolean) (alignment : :symbol)))
```

Holds the content of one table position, with its column alignment and whether it
is a header cell.

#### markup-code-block

```scheme def
(defstruct (markup-code-block markup-textual)
  ((language :? :string)))
```

Stores the literal code and optional language name. Inline markup inside the code
is left uninterpreted.

#### markup-container

```scheme def
(defstruct (markup-container markup-node) ((children : List)))
```

Base for nodes with ordered children. Traverse `children` to descend into nested
blocks or inline content.

#### markup-definition

```scheme def
(defstruct (markup-definition markup-container) ())
```

Contains the explanation belonging to a term in a definition list.

#### markup-definition-list

```scheme def
(defstruct (markup-definition-list markup-container) ())
```

Groups entries that associate terms with one or more definitions.

#### markup-definition-list-item

```scheme def
(defstruct (markup-definition-list-item markup-container) ())
```

Keeps a term and its definitions together as one entry.

#### markup-delete

```scheme def
(defstruct (markup-delete markup-container) ())
```

Marks its inline children as deleted text.

#### markup-display-math

```scheme def
(defstruct (markup-display-math markup-textual) ())
```

Holds a mathematical expression intended for a separate display.

#### markup-div

```scheme def
(defstruct (markup-div markup-container) ())
```

Groups blocks under shared attributes, such as a class or identifier.

#### markup-document

```scheme def
(defstruct (markup-document markup-container)
  ((references      : List)
   (auto-references : List)
   (footnotes       : List)))
```

The tree root. Its children are the visible blocks, while labeled references and
footnotes live in separate lookup lists.

#### markup-double-quoted

```scheme def
(defstruct (markup-double-quoted markup-container) ())
```

Wraps inline children in a pair of double quotation marks.

#### markup-email

```scheme def
(defstruct (markup-email markup-textual) ())
```

Stores the address of an email autolink.

#### markup-emph

```scheme def
(defstruct (markup-emph markup-container) ())
```

Marks inline content for emphasis while preserving nested formatting.

#### markup-footnote

```scheme def
(defstruct (markup-footnote markup-container)
  ((label : :string)))
```

Associates a footnote label with the blocks that make up the note.

#### markup-footnote-reference

```scheme def
(defstruct (markup-footnote-reference markup-textual) ())
```

Holds the label used to look up a note in the document's footnotes.

#### markup-hard-break

```scheme def
(defstruct (markup-hard-break markup-node) ())
```

Forces a line break within the surrounding inline content.

#### markup-heading

```scheme def
(defstruct (markup-heading markup-container)
  ((level : :fixnum)))
```

Contains the inline heading text and its level, which determines section nesting.

#### markup-image

```scheme def
(defstruct (markup-image markup-container)
  ((destination :? :string) (reference :? :string)))
```

Uses its children for the image description and either a direct destination or a
reference label for the source.

#### markup-inline-math

```scheme def
(defstruct (markup-inline-math markup-textual) ())
```

Holds a mathematical expression embedded in a line of text.

#### markup-insert

```scheme def
(defstruct (markup-insert markup-container) ())
```

Marks its inline children as inserted text.

#### markup-link

```scheme def
(defstruct (markup-link markup-container)
  ((destination :? :string) (reference :? :string)))
```

Contains the visible link text and either a direct destination or a label to
resolve in the document.

#### markup-list-item

```scheme def
(defstruct (markup-list-item markup-container) ())
```

Groups the blocks belonging to one numbered or bulleted item.

#### markup-mark

```scheme def
(defstruct (markup-mark markup-container) ())
```

Marks a run of inline content for highlighting.

#### markup-node

```scheme def
(defstruct markup-node
  ((attributes      : List)
   (auto-attributes : List)
   (source          :? markup-source-range)))
```

Common base carrying explicit attributes, generated attributes and an optional
location in the original input.

#### markup-nonbreaking-space

```scheme def
(defstruct (markup-nonbreaking-space markup-node) ())
```

Keeps the text on either side of this space together across line wrapping.

#### markup-ordered-list

```scheme def
(defstruct (markup-ordered-list markup-container)
  ((tight? : :boolean)
   (style  : :string)
   (start  : :integer)))
```

Records the first number, numbering style and tightness for a sequence of list
items.

#### markup-paragraph

```scheme def
(defstruct (markup-paragraph markup-container) ())
```

Groups the inline content of one paragraph, including any breaks between its
source lines.

#### markup-raw-block

```scheme def
(defstruct (markup-raw-block markup-textual)
  ((format : :string)))
```

Preserves a block of literal output for the named target format.

#### markup-raw-inline

```scheme def
(defstruct (markup-raw-inline markup-textual)
  ((format : :string)))
```

Preserves literal output within a line for the named target format.

#### markup-reference

```scheme def
(defstruct (markup-reference markup-node)
  ((label : :string) (destination : :string)))
```

Associates a label with the destination used by reference links and images.

#### markup-row

```scheme def
(defstruct (markup-row markup-container) ((head? : :boolean)))
```

Groups cells into a row and records whether the row belongs to the table header.

#### markup-section

```scheme def
(defstruct (markup-section markup-container) ())
```

Groups a heading with its following blocks and subordinate sections.

#### markup-single-quoted

```scheme def
(defstruct (markup-single-quoted markup-container) ())
```

Wraps inline children in a pair of single quotation marks.

#### markup-smart-punctuation

```scheme def
(defstruct (markup-smart-punctuation markup-textual)
  ((kind : :symbol)))
```

Records a punctuation sequence and the kind of typographic substitution it
represents.

#### markup-soft-break

```scheme def
(defstruct (markup-soft-break markup-node) ())
```

Marks a source line boundary that the renderer can treat as ordinary whitespace.

#### markup-source-range

```scheme def
(defstruct markup-source-range
  ((start        : :fixnum)
   (end          : :fixnum)
   (start-line   : :fixnum)
   (start-column : :fixnum)
   (end-line     : :fixnum)
   (end-column   : :fixnum))
  final: #t)
```

Locates a node using zero-based character offsets with an exclusive end. Line and
column numbers start at one.

#### markup-span

```scheme def
(defstruct (markup-span markup-container) ())
```

Groups inline children under shared attributes without introducing a block.

#### markup-strong

```scheme def
(defstruct (markup-strong markup-container) ())
```

Marks inline content with strong emphasis.

#### markup-subscript

```scheme def
(defstruct (markup-subscript markup-container) ())
```

Places the enclosed inline content below the baseline.

#### markup-superscript

```scheme def
(defstruct (markup-superscript markup-container) ())
```

Places the enclosed inline content above the baseline.

#### markup-symbol

```scheme def
(defstruct (markup-symbol markup-node) ((alias : :string)))
```

Holds the alias of a named symbol for the renderer to interpret.

#### markup-table

```scheme def
(defstruct (markup-table markup-container) ())
```

Contains rows of cells and an optional caption in document order.

#### markup-task-list

```scheme def
(defstruct (markup-task-list markup-container)
  ((tight? : :boolean)))
```

Groups checkable items and records whether the list uses tight spacing.

#### markup-task-list-item

```scheme def
(defstruct (markup-task-list-item markup-container)
  ((checked? : :boolean)))
```

Associates a checked or unchecked state with the blocks describing the task.

#### markup-term

```scheme def
(defstruct (markup-term markup-container) ())
```

Holds the name or phrase being defined by the accompanying definition.

#### markup-text

```scheme def
(defstruct (markup-text markup-textual) ())
```

A leaf containing ordinary text that the renderer escapes as needed.

#### markup-textual

```scheme def
(defstruct (markup-textual markup-node) ((text : :string)))
```

Base for leaves whose payload is a string in the `text` slot.

#### markup-thematic-break

```scheme def
(defstruct (markup-thematic-break markup-node) ())
```

Separates groups of blocks with a thematic divider.

#### markup-url

```scheme def
(defstruct (markup-url markup-textual) ())
```

Stores the destination text of a URL autolink.

#### markup-verbatim

```scheme def
(defstruct (markup-verbatim markup-textual) ())
```

Preserves inline code as literal text without parsing nested markup.

#### MarkupResourceError

```scheme def
(deferror-class MarkupResourceError ())
```

Reports that a document exceeds a resource limit, such as the maximum nesting
depth accepted by the parser or renderer.
