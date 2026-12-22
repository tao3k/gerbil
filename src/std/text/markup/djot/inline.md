# Djot inline syntax

The inline parser handles formatting inside a block. Source slices keep the
locations of spans tied to the original document.

A link label can itself contain emphasis. Keeping the original source range
alongside the nested nodes lets a diagnostic point back to the spelling the
author used.

```scheme
(import :std/text/markup/djot/inline)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`source-slice`](#source-slice) | Identifies a slice of the original input and its position for inline parsing. |
| [`parse-inlines`](#parse-inlines) | Parse inline content across the given source slices, optionally retaining spans on the resulting nodes. |
| [`slice-source`](#slice-source) | Convert a slice to a source range with its original character offsets and line positions. |

| Module | Re-exported bindings |
| --- | --- |
| [`:std/text/markup/base/text`](../base/text.md) | [`inline-string-content`](../base/text.md#inline-string-content), [`normalize-reference-label`](../base/text.md#normalize-reference-label) |

See also [Djot](../djot.md).

## Reference

### Types and templates

#### source-slice

```scheme def
(defstruct source-slice
  ((start      : :fixnum)
   (end        : :fixnum)
   (line       : :fixnum)
   (line-start : :fixnum)
   (next       : :fixnum)))
```

Identifies a slice of the original input and its position for inline parsing.

### Procedures

#### parse-inlines

```scheme def
(def (parse-inlines (input      : :string)
                    (slices     : List)
                    (locations? : :boolean)
                    literal-attributes-until: (literal-attributes-until : :fixnum := 0))
  => List)
```

Parse inline content across the given source slices, optionally retaining spans on
the resulting nodes.

#### slice-source

```scheme def
(def (slice-source (slice : source-slice))
  => markup-source-range)
```

Convert a slice to a source range with its original character offsets and line
positions.
