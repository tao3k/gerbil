# Protobuf grammar

The lexer recognizes schema tokens. The parser combines them into
declarations that the language module expands into Gerbil bindings.

When a schema fails to load, inspecting the token stream helps distinguish a
misspelled declaration from a problem with the way a name or literal was read.

```scheme
(import :std/encoding/protobuf/grammar)
```

## Exports

| Binding | Description |
| --- | --- |
| [`lex-protobuf`](#lex-protobuf) | Tokenize a Protocol Buffers schema. |
| [`parse-protobuf`](#parse-protobuf) | Parse the schema into declarations for the Protobuf expander. |

See also [Protocol Buffers](../protobuf.md).

## Reference

### Procedures

#### lex-protobuf

```scheme def
(lex-protobuf input)
```

Tokenize a Protocol Buffers schema for the grammar parser.

#### parse-protobuf

```scheme def
(parse-protobuf input)
```

Parse the schema into declarations for the Protobuf expander.
