# Lexer pattern syntax

This parser translates the pattern strings accepted by `deflexer` into
regular language expressions.

Inspect the parsed pattern when a character class or repetition matches more
than intended. This separates how the grammar reads the pattern from how the
resulting lexer reads its input.

```scheme
(import :std/text/parser/ebnf/rx-parser)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`current-rx-syntax-context`](#current-rx-syntax-context) | Dynamic lexical context used to construct identifiers while parsing regular expression syntax. |
| [`parse-rx`](#parse-rx) | Parse a regular expression into the representation used by the lexer generator. |

See also [Lexer and parser generators](../ebnf.md).

## Reference

### Procedures

#### current-rx-syntax-context

```scheme def
(current-rx-syntax-context)
(current-rx-syntax-context value)
```

Dynamic lexical context used to construct identifiers while parsing regular
expression syntax.

#### parse-rx

```scheme def
(parse-rx input)
```

Parse a regular expression into the representation used by the lexer
generator.
