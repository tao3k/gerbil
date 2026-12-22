# JSON reader

The reader recognizes tokens and assembles a value according to the supplied
read options. Invalid input raises a parse error. Use the conversion
utilities when the complete document is already in memory.

The choice of container belongs to the reader. A caller that needs indexed
access to an array can request a vector up front and avoid converting a list
after parsing.

```scheme
(import :std/encoding/json/reader)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`raise-invalid-json-token`](#raise-invalid-json-token) | Signal a parse error for an unexpected token in the current input. |
| [`parse-json`](#parse-json) | Skip leading whitespace and read one JSON value. |
| [`read-json-hash`](#read-json-hash) | Read the members after an opening brace. |
| [`read-json-hash/string`](#read-json-hashstring) | Collect the members of an object in a hash table indexed by strings. |
| [`read-json-hash/symbol`](#read-json-hashsymbol) | Collect the members of an object in a hash table indexed by symbols. |
| [`read-json-list`](#read-json-list) | Read array elements in order after the opening bracket. |
| [`read-json-number`](#read-json-number) | Parse a JSON numeric token with `string->number`. |
| [`read-json-string`](#read-json-string) | Decode escapes after the opening quote and return the string, consuming its closing quote. |
| [`read-json-walist/string`](#read-json-waliststring) | Preserve object members in a wrapped association list with string keys. |
| [`read-json-walist/symbol`](#read-json-walistsymbol) | Preserve object members in a wrapped association list with symbol keys. |

See also [JSON](../json.md).

## Reference

### Macros

#### raise-invalid-json-token

```scheme def
(raise-invalid-json-token where reader char)
```

Signal a parse error for an unexpected token in the current input.

### Procedures

#### parse-json

```scheme def
(def (parse-json (reader : BufferedReader) (opt : JSONReadOptions)))
```

Skip leading whitespace and read one JSON value. Return the end-of-file object if
the input ends before the next value.

#### read-json-hash

```scheme def
(def (read-json-hash (reader : BufferedReader) (opt : JSONReadOptions)))
```

Read the members after an opening brace. The options select string or symbol keys
and a hash table or wrapped association list. Duplicate names raise an I/O error.

#### read-json-hash/string

```scheme def
(def (read-json-hash/string (reader : BufferedReader) (opt : JSONReadOptions)))
```

Collect the members of an object in a hash table indexed by strings.

#### read-json-hash/symbol

```scheme def
(def (read-json-hash/symbol (reader : BufferedReader) (opt : JSONReadOptions)))
```

Collect the members of an object in a hash table indexed by symbols.

#### read-json-list

```scheme def
(def (read-json-list (reader : BufferedReader) (opt : JSONReadOptions)))
```

Read array elements in order after the opening bracket. Return a vector when
`array-as-vector` is enabled and a list otherwise.

#### read-json-number

```scheme def
(def (read-json-number first-char (reader : BufferedReader)))
```

Combine the initial character with the following numeric token and pass the text
to `string->number` for conversion.

#### read-json-string

```scheme def
(def (read-json-string (reader : BufferedReader))
  => :string)
```

Decode escapes after the opening quote and return the string, consuming its
closing quote.

#### read-json-walist/string

```scheme def
(def (read-json-walist/string (reader : BufferedReader) (opt : JSONReadOptions)))
```

Preserve object members in a wrapped association list with string keys.

#### read-json-walist/symbol

```scheme def
(def (read-json-walist/symbol (reader : BufferedReader) (opt : JSONReadOptions)))
```

Preserve object members in a wrapped association list with symbol keys.
