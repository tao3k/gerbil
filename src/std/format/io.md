# Printing objects

These entry points distinguish readable output, display and diagnostic
rendering. Select a representation that matches how the resulting text will
be consumed.

A string in a message should usually appear as the user wrote it. The same
string in a saved expression needs quotes and escapes so that the reader can
recover the original value.

```scheme
(import :std/format/io)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`format-debug`](#format-debug) | Serialize the object in debug style and return the byte count. |
| [`format-display`](#format-display) | Serialize the object in display style, leaving strings unquoted. |
| [`format-println`](#format-println) | Write an object and a newline, flush and return the byte count. |
| [`format-read`](#format-read) | Parse one object and resolve its references within the supplied reader environment. |
| [`format-write`](#format-write) | Serialize the object in write style, quoting values that need reader syntax. |

See also [Formatting](../format.md).

## Reference

### Procedures

#### format-debug

```scheme def
(def (format-debug (writer : BufferedWriter) obj (ctx : WriteContext))
  => :fixnum)
```

Serialize the object in debug style and return the byte count.

#### format-display

```scheme def
(def (format-display (writer : BufferedWriter) obj (ctx : WriteContext))
  => :fixnum)
```

Serialize the object in display style, leaving strings unquoted.

#### format-println

```scheme def
(def (format-println (writer : BufferedWriter) obj (ctx : WriteContext))
  => :fixnum)
```

Write the object and a trailing newline, flush the writer and return the total
byte count including the newline.

#### format-read

```scheme def
(def (format-read (reader : BufferedReader) (env : ReaderEnv)))
```

Parse one object and resolve its references within the supplied reader
environment.

#### format-write

```scheme def
(def (format-write (writer : BufferedWriter) obj (ctx : WriteContext))
  => :fixnum)
```

Serialize the object in write style, quoting values that need reader syntax.
