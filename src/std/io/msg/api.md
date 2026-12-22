# Message stream constructors

Wrap a byte stream to send or receive length-prefixed frames. Both peers
must agree on the framing and on the maximum message size they will accept.

A stream can split a write or combine several writes in one read. Framing lets
the receiver recover the boundaries the sender intended, even when the
underlying connection is busy.

```scheme
(import :std/io/msg/api)
```

## Exports

| Binding | Description |
| --- | --- |
| [`open-message-reader`](#open-message-reader) | Construct a message reader over a `Reader`. |
| [`open-message-writer`](#open-message-writer) | Construct a message writer over a `Writer`. |

| Module | Re-exported bindings |
| --- | --- |
| [`:std/io/msg/util`](util.md) | [`maximum-message-size-limit`](util.md#maximum-message-size-limit) |

See also [Message I/O](../msg.md).

## Reference

### Procedures

#### open-message-reader

```scheme def
(def (open-message-reader (pre-reader : :t) (limit : :fixnum)) => MessageReader)
```

See [`open-message-reader`](../msg.md#open-message-reader) in the Message I/O reference.

#### open-message-writer

```scheme def
(def (open-message-writer (pre-writer : :t) (limit : :fixnum)) => MessageWriter)
```

Ownership transfers only after validation and construction succeed.

See [`open-message-writer`](../msg.md#open-message-writer) in the Message I/O reference.
