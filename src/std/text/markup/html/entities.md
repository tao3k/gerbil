# HTML character references

The generated lookup tables let the tokenizer recognize named character
references as it reads the input. Their indices are internal to the
tokenizer.

A source spelling such as `&amp;` represents a single character. The tokenizer
consults these tables while reading text or attribute values, before the tree
builder sees the result.

```scheme
(import :std/text/markup/html/entities)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [Entity tables](#entity-tables) | Look up HTML named character references. |

See also [HTML](../html.md).

## Reference

### Constants

#### Entity tables

`entity-byte-index`, `entity-edge-byte`, `entity-edge-start`,
`entity-edge-target`, `entity-node-value`, `entity-pair-child`,
`entity-value-bytes`, `entity-value-start`.
