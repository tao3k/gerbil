# Formatting log entries

The prefix supplies the context of a record. The line formatter combines
that context with the message for a text destination.

Two applications can share a record format while sending the text to different
places. Use `format-log-line` for a complete line, or `write-log-prefix` when
a custom sink supplies its own message layout.

```scheme
(import :std/log/format)
```

## Exports

| Binding | Description |
| --- | --- |
| [`format-log-line`](#format-log-line) | Write the log prefix, record data and trailing newline, returning the total byte count. |
| [`write-log-prefix`](#write-log-prefix) | Write the fixed fields of a log record and return the byte count. |

See also [Logging](../log.md).

## Reference

### Procedures

#### format-log-line

```scheme def
(def (format-log-line (writer : BufferedWriter)
                      (record : Record))
  => :fixnum)
```

Write the log prefix, record data and trailing newline, returning the total byte
count.

#### write-log-prefix

```scheme def
(def (write-log-prefix (writer : BufferedWriter)
                       (record : Record))
  => :fixnum)
```

The fixed prefix contains two integers and three display strings. Writing
these fields directly leaves the object formatter for arbitrary record data.
