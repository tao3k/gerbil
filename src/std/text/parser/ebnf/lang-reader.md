# Reading a grammar module

The grammar reader reads the initial Gerbil forms followed by lexer and
parser declarations. The resulting module body goes through the normal
expander.

A grammar can use ordinary imports and helper definitions in its Gerbil
preamble. The declarations that follow can refer to those helpers in their
actions.

```scheme
(import :std/text/parser/ebnf/lang-reader)
```

## Exports

| Binding | Description |
| --- | --- |
| [`read-module-body`](#read-module-body) | Read the body of a source file during module expansion. |

See also [Lexer and parser generators](../ebnf.md).

## Reference

### Procedures

#### read-module-body

```scheme def
(def (read-module-body port))
```

Read the initial Gerbil forms and expand the following `%%parser` and `%%lexer`
sections into module definitions.
