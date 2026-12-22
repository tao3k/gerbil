# Running a parser

Select a run operation according to whether the caller needs one result,
every result or the remainder of the input.

A parser for a complete configuration value should account for trailing input.
A parser for a field inside a larger record should leave the next field for
its caller. Choose the run operation accordingly.

```scheme
(import :std/text/parsec/run)
```

## Exports

| Binding | Description |
| --- | --- |
| [`current-parsec`](#current-parsec) | Select the parser implementation. |
| [`parse`](#parse) | Return the first success. |
| [`parse-all`](#parse-all) | Collect all results. |
| [`parse/rest`](#parserest) | Keep the unconsumed input. |
| [`run-parser`](#run-parser) | Choose how to handle failure. |

See also [Parser Combinators](../parsec.md).

## Reference

### Procedures

#### current-parsec

```scheme def
(current-parsec)
(current-parsec value)
```

The monad of do-parsec, def-parsec and the procedures here. A parser has to
run in the one that it was made with.

See [`current-parsec`](../parsec.md#current-parsec) in the Parser Combinators reference.

#### parse

```scheme def
(def (parse (p : :procedure) input user: (user #f)))
```

The value of the parser. Raises a ParsecError if it fails. The input is a
string, an input port, a list of tokens or a Stream.

See [`parse`](../parsec.md#parse) in the Parser Combinators reference.

#### parse-all

```scheme def
(def (parse-all (p : :procedure) input user: (user #f))
  => List)
```

See [`parse-all`](../parsec.md#parse-all) in the Parser Combinators reference.

#### parse/rest

```scheme def
(def (parse/rest (p : :procedure) input user: (user #f)))
```

See [`parse/rest`](../parsec.md#parserest) in the Parser Combinators reference.

#### run-parser

```scheme def
(def (run-parser (p : :procedure) input (raise? #t)))
```

See [`run-parser`](../parsec.md#run-parser) in the Parser Combinators reference.
