# SMTP message data

The data writer applies SMTP line conventions to the message. Finish the
data phase before reading the server's acknowledgement.

A line containing a single period has a special meaning in SMTP. Pass body
chunks through the data writer and call `end-data` once for the complete
message, even if the body arrived in several writes.

```scheme
(import :std/net/smtp/data)
```

## Exports

| Binding | Description |
| --- | --- |
| [`end-data`](#end-data) | Finish a DATA transaction. |
| [`smtp-data-writer`](#smtp-data-writer) | Prepare a DATA writer. |
| [`write-data`](#write-data) | Write a body range. |

See also [SMTP mail submission](../smtp.md).

## Reference

### Procedures

#### end-data

```scheme def
(def (end-data (writer : SMTPDataWriter))
  => :void)
```

Finish a pending CR or unterminated line, append the terminator and flush.

See [`end-data`](../smtp.md#end-data) in the SMTP mail submission reference.

#### smtp-data-writer

```scheme def
(def (smtp-data-writer (writer : BufferedWriter))
  => BufferedWriter)
```

See [`smtp-data-writer`](../smtp.md#smtp-data-writer) in the SMTP mail submission reference.

#### write-data

```scheme def
(def (write-data (writer : SMTPDataWriter)
                 (bytes : :u8vector)
                 (start :~ (in-range? 0 (fxmax 1 (u8vector-length bytes)))
                        :- :fixnum := 0)
                 (end :~ (in-range-inclusive? start (u8vector-length bytes))
                      :- :fixnum := (u8vector-length bytes)))
  => :void)
```

See [`write-data`](../smtp.md#write-data) in the SMTP mail submission reference.
