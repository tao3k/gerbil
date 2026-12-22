# Defining lexers

A lexer associates regular expressions with token actions. The longest match
wins. Rule order breaks ties between matches of the same length.

For example, a rule can recognize a sequence of decimal digits and convert the
matched text to a number. The parser then sees one numeric token regardless of
the number of digits.

```scheme
(import :std/text/parser/ebnf/deflexer)
```

## Exports

| Binding | Description |
| --- | --- |
| [`deflexer`](#deflexer) | Associate regular expressions with token actions. |

See also [Lexer and parser generators](../ebnf.md).

## Reference

### Macros

#### deflexer

See [`deflexer`](../ebnf.md#deflexer) in the Lexer and parser generators reference.
