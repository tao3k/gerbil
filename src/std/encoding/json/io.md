# JSON stream methods

These extensions attach JSON parsing and writing to buffered streams. Reuse
the same reader for successive values so that any lookahead remains
available.

A buffer can hold the end of one value and the start of the next. Keep it
around for the lifetime of the input, especially when alternating JSON values
with other fields in a stream.

```scheme
(import :std/encoding/json/io)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`BufferedReader-parse-json`](#bufferedreader-parse-json) | Consume one JSON value with the supplied decoding options. |
| [`BufferedWriter-write-json`](#bufferedwriter-write-json) | Serialize a value as JSON to the buffered writer using the supplied formatting options. |

See also [JSON](../json.md).

## Reference

### Procedures

#### BufferedReader-parse-json

```scheme def
(def (BufferedReader-parse-json (reader : BufferedReader) (opt : JSONReadOptions)))
```

Consume one JSON value with the supplied decoding options. Return the end-of-file
object if there is no value left.

#### BufferedWriter-write-json

```scheme def
(def (BufferedWriter-write-json (writer : BufferedWriter) obj (ctx : JSONWriteContext)) => :fixnum)
```

Serialize a value as JSON to the buffered writer using the supplied formatting
options.
