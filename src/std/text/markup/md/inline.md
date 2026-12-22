# Inline Markdown

The inline parser handles spans within a block, including emphasis and link
syntax. Reference labels can resolve to definitions elsewhere in the
document.

Asterisks inside a code span should survive as text even when the surrounding
sentence uses emphasis. This pass resolves those boundaries once the block
parser has established the paragraph.

```scheme
(import :std/text/markup/md/inline)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`md-link-target`](#md-link-target) | Stores a reference definition's destination and optional title for later link resolution. |
| [`md-inlines`](#md-inlines) | Parse inline text using the supplied reference definitions and dialect. |
| [`md-label`](#md-label) | Normalize a reference label's case and whitespace. |

See also [Markdown](../md.md).

## Reference

### Types and templates

#### md-link-target

```scheme def
(defstruct md-link-target
  ((destination : :string)
   (title       :? :string))
  final: #t)
```

Stores a reference definition's destination and optional title for later link
resolution.

### Procedures

#### md-inlines

```scheme def
(def (md-inlines (text       : :string)
                 (references : :t)
                 (dialect    : md-dialect)
                 link?: (link? : :boolean := #f))
  => List)
```

Parse inline text using the supplied reference definitions and dialect. The link
flag marks content already inside a link.

#### md-label

```scheme def
(def (md-label (label : :string))
  => :string)
```

Normalize a reference label by folding case, trimming whitespace and collapsing
internal whitespace to single spaces.
