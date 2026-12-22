# Parser definition syntax

The definition and sequencing forms express parser combinations as Gerbil
syntax. A grammar can name intermediate values for use in subsequent steps.

Name the small productions first, then combine them into a parser for the
whole input. Binding intermediate results makes it possible to use an earlier
field to decide how to parse a later one.

```scheme
(import :std/text/parsec/syntax)
```

## Exports

| Binding | Description |
| --- | --- |
| [`def-parsec`](#def-parsec) | Define a named parser. |
| [`def-parsec-bnf`](#def-parsec-bnf) | Write a grammar. |
| [`do-parsec`](#do-parsec) | Sequence parser actions. |

| Module | Re-exported bindings |
| --- | --- |
| [`:std/monad/syntax`](../../monad/syntax.md) | [`<-`](../../monad/syntax.md#-) |

See also [Parser Combinators](../parsec.md).

## Reference

### Macros

#### def-parsec

```scheme def
(def-parsec (id . args) clause clauses ...)
(def-parsec id clause clauses ...)
```

See [`def-parsec`](../parsec.md#def-parsec) in the Parser Combinators reference.

#### def-parsec-bnf

See [`def-parsec-bnf`](../parsec.md#def-parsec-bnf-) in the Parser Combinators reference.

#### do-parsec

```scheme def
(do-parsec clause clauses ...)
```

See [`do-parsec`](../parsec.md#do-parsec) in the Parser Combinators reference.
