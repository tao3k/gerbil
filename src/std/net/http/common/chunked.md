# Chunked transfer coding

A chunked reader exposes the concatenated body bytes. A chunked writer emits
the terminating chunk on close and can optionally leave the underlying
stream open.

An application record can cross a chunk boundary, and one chunk can contain
many records. Put the application parser above the chunked reader so that it
sees a continuous stream of body bytes.

```scheme
(import :std/net/http/common/chunked)
```

## Exports

| Binding | Description |
| --- | --- |
| [`open-chunked-reader`](#open-chunked-reader) | Decode HTTP chunk framing and expose the payload as a continuous byte stream through the final chunk. |
| [`open-chunked-writer`](#open-chunked-writer) | A persistent HTTP connection owns its writer across response boundaries. |

See also [HTTP message framing](../common.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `chunked-reader` | [`Closer`](../../../io/interface/base.md#closer), [`DetachableBuffer`](../../../io/bio/buffer.md#detachablebuffer), [`Reader`](../../../io/interface/base.md#reader) |
| `chunked-writer` | [`Closer`](../../../io/interface/base.md#closer), [`DetachableBuffer`](../../../io/bio/buffer.md#detachablebuffer), [`Writer`](../../../io/interface/base.md#writer) |

### Procedures

#### open-chunked-reader

```scheme def
(def (open-chunked-reader (reader : BufferedReader))
  => Reader)
```

Decode HTTP chunk framing and expose the payload as a continuous byte stream
through the final chunk.

#### open-chunked-writer

```scheme def
(def (open-chunked-writer (writer        : BufferedWriter)
                          (close-output? : :boolean := #t))
  => Writer)
```

Frame writes as HTTP chunks. Closing writes the terminator and closes the
destination by default. Pass `#f` to retain the writer for another response.
