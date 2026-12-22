# Character parsers

Importing this module installs the character parser methods on the Parsec
implementation. Callers use the corresponding operations through the Parsec
interface.

A small parser for an identifier can start with one character predicate for
the initial letter and another for subsequent letters and digits. Combine
those steps with the [parser combinators](combinators.md).

```scheme
(import :std/text/parsec/char)
```

## Exports

This module installs methods when imported. It exports no bindings.

See also [Parser Combinators](../parsec.md).
