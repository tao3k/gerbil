# Detachable streams

Detachment lets a layer relinquish a stream while another layer continues
using the underlying endpoint. Closing and detaching have different effects
on resource ownership.

A component that takes ownership of its input may close it when done. Give it
a detachable view when the surrounding protocol still needs the connection for
another exchange.

```scheme
(import :std/io/detachable)
```

## Exports

| Binding | Description |
| --- | --- |
| [`open-detachable-reader`](#open-detachable-reader) | Borrow a stream through a closable view. |
| [`open-detachable-writer`](#open-detachable-writer) | Borrow a stream through a closable view. |

See also [Standard I/O](../io.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `detachable-io` | [`Closer`](interface/base.md#closer), [`DetachableBuffer`](bio/buffer.md#detachablebuffer) |
| `detachable-reader` | [`Reader`](interface/base.md#reader) |
| `detachable-writer` | [`Writer`](interface/base.md#writer) |

### Procedures

#### open-detachable-reader

```scheme def
(def (open-detachable-reader (reader : Reader))
  => Reader)
```

See [`open-detachable-reader`](../io.md#open-detachable-reader) in the Standard I/O reference.

#### open-detachable-writer

```scheme def
(def (open-detachable-writer (writer : Writer))
  => Writer)
```

See [`open-detachable-writer`](../io.md#open-detachable-reader) in the Standard I/O reference.
