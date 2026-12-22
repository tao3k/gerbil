# Parser combinators

This module installs the operations for combining parsers. The interface
exposes sequencing, choice and repetition to client code.

Use sequencing for the successive fields of a record and choice for
alternative spellings. `.or` takes two parsers. Use `.choice` when the grammar
offers several alternatives.

```scheme
(import :std/text/parsec/combinators)
```

## Exports

This module installs methods when imported. It exports no bindings.

See also [Parser Combinators](../parsec.md).
