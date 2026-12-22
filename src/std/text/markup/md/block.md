# Markdown blocks

This pass identifies block boundaries, nested containers and front matter
according to the selected dialect. The document pass resolves references
across blocks.

A line beginning with a hash can start a heading or be literal text inside a
fenced code block. The open containers determine how to read it before inline
parsing begins.

```scheme
(import :std/text/markup/md/block)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`md-blocks`](#md-blocks) | Parse Markdown blocks and collect reference definitions. |

See also [Markdown](../md.md).

## Reference

### Procedures

#### md-blocks

```scheme def
(def (md-blocks (text    : :string)
                (dialect : md-dialect)))
```

Parse the block structure with the specified dialect, collecting reference
definitions for use in inline parsing.
