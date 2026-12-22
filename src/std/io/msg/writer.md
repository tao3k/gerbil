# Writing messages

The writer accumulates a payload before publishing its length and contents
to the underlying stream. Reuse the writer across successive messages.

Write a message through its buffered view, including any fields whose encoded
sizes vary. Once the payload is complete the writer knows the length to put
ahead of it.

```scheme
(import :std/io/msg/writer)
```

## Exports

| Binding | Description |
| --- | --- |
| [`new-message-writer`](#new-message-writer) | Wrap the output in a message writer that enforces the size limit on outgoing frames. |

See also [Message I/O](../msg.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `message-writer-controller` | [`Closer`](../interface/base.md#closer), [`MessageWriter`](../interface/msg.md#messagewriter) |
| `message-writer-view` | [`BufferedWriter`](../interface/bio.md#bufferedwriter), [`Closer`](../interface/base.md#closer), [`Writer`](../interface/base.md#writer) |

### Procedures

#### new-message-writer

```scheme def
(def (new-message-writer (sink  : Writer)
                        (limit : :fixnum))
  => MessageWriter)
```

Wrap the output in a message writer that enforces the size limit on outgoing
frames.
