# Message size limits

These checks apply to the configured message limit. They bound the amount of
storage that a receiver can be asked to reserve for one frame.

Set a limit large enough for the largest valid frame in the protocol. A sender
can check the payload it has built, while a receiver can check the advertised
length before reading the body.

```scheme
(import :std/io/msg/util)
```

## Exports

| Binding | Description |
| --- | --- |
| [`maximum-message-size-limit`](#maximum-message-size-limit) | Portable hard payload ceiling, 268435452 bytes. |
| [`check-message-size-limit`](#check-message-size-limit) | Return the limit unchanged if it fits the portable message frame. |
| [`message-buffer-capacity`](#message-buffer-capacity) | Round the requested capacity up to a power of two for buffer reuse. |

See also [Message I/O](../msg.md).

## Reference

### Constants

#### maximum-message-size-limit

See [`maximum-message-size-limit`](../msg.md#maximum-message-size-limit) in the Message I/O reference.

### Procedures

#### check-message-size-limit

```scheme def
(def (check-message-size-limit (where : :t)
                              (limit : :fixnum))
  => :fixnum)
```

Return the limit unchanged if it fits the portable message frame. Otherwise raise
a contract violation at `where`.

#### message-buffer-capacity

```scheme def
(def (message-buffer-capacity (size : :fixnum))
  => :fixnum)
```

Round the requested capacity up to a power of two for buffer reuse.
