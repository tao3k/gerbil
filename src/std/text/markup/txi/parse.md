# Parsing Texinfo

The parser builds a document tree from Texinfo source. Node identifiers give
cross-references a stable target when a manual is split into pages.

The resulting document can serve two readers. A renderer follows the section
structure, while a reference generator can collect definitions and their
descriptions for a particular set of bindings.

```scheme
(import :std/text/markup/txi/parse)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`parse-txi`](#parse-txi) | Parse Texinfo using the supplied variable bindings. |
| [`txi-node-id`](#txi-node-id) | Find a node identifier. |

See also [Texinfo](../txi.md).

## Reference

### Procedures

#### parse-txi

```scheme def
(def (parse-txi (text : :string) (values : List)))
```

Parse Texinfo using the supplied variable bindings. The result pairs the document
title with the list of parsed nodes.

#### txi-node-id

```scheme def
(def (txi-node-id (name : :string))
  => :string)
```

See [`txi-node-id`](../txi.md#txi-node-id) in the Texinfo reference.
