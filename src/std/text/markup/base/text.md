# Text from markup

Extract the textual content of inline nodes and normalize the labels used
for reference lookup. These operations are useful when building an index
from formatted text.

A heading may contain emphasis, links and code. Use `inline-string-content` to
obtain a label for a navigation menu while leaving the formatted nodes
available for the page itself.

```scheme
(import :std/text/markup/base/text)
```

## Exports

| Binding | Description |
| --- | --- |
| [`inline-string-content`](#inline-string-content) | Collect the plain text of inline nodes, descending through nested formatting. |
| [`normalize-reference-label`](#normalize-reference-label) | Trim spaces, tabs and line endings and replace internal runs with single spaces, preserving letter case. |

See also [Markup: the base](../base.md).

## Reference

### Procedures

#### inline-string-content

```scheme def
(def (inline-string-content (nodes : List))
  => :string)
```

Collect the plain text of inline nodes, descending through nested formatting.

#### normalize-reference-label

```scheme def
(def (normalize-reference-label (label : :string))
  => :string)
```

Trim spaces, tabs and line endings and replace internal runs with single spaces,
preserving letter case.
