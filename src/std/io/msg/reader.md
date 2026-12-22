# Reading messages

The reader reuses its payload storage between messages. Consume or copy
borrowed data before advancing to the next frame.

A consumer that parses each message immediately can work in place. A
dispatcher that queues messages for other threads needs an independent copy of
the bytes those threads will read.

```scheme
(import :std/io/msg/reader)
```

## Exports

| Binding | Description |
| --- | --- |
| [`new-message-reader`](#new-message-reader) | Wrap the input in a message reader that enforces the configured size limit when reading frames. |

See also [Message I/O](../msg.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `message-delimited-view` | [`BufferedReader`](../interface/bio.md#bufferedreader), [`Closer`](../interface/base.md#closer), [`Delimited`](../interface/base.md#delimited), [`PeekableReader`](../interface/bio.md#peekablereader), [`Reader`](../interface/base.md#reader) |
| `message-reader-controller` | [`Closer`](../interface/base.md#closer), [`MessageReader`](../interface/msg.md#messagereader) |
| `message-reader-view` | [`BufferedReader`](../interface/bio.md#bufferedreader), [`Closer`](../interface/base.md#closer), [`PeekableReader`](../interface/bio.md#peekablereader), [`Reader`](../interface/base.md#reader) |

### Procedures

#### new-message-reader

```scheme def
(def (new-message-reader (source : Reader)
                        (limit  : :fixnum))
  => MessageReader)
```

Wrap the input in a message reader that enforces the configured size limit when
reading frames.
