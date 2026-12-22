# Buffered byte streams

A buffered reader can look ahead, decode a number or put bytes back.
A buffered writer can combine small writes before passing them to a file
or socket. Import [`:std/io`](../io.md) for the public API, including the
constructors from `:std/io/bio/api`.

Keep the buffered view for the whole conversation with the endpoint. A parser
can read a header, peek at the next byte and hand the same reader to a payload
decoder without losing input already fetched.

## Choosing a buffer

| Starting point | Operations |
| --- | --- |
| A `Reader` or `Writer` | [`open-buffered-reader`](../io.md#open-buffered-reader) or [`open-buffered-writer`](../io.md#open-buffered-writer) |
| A string or byte vector | [Read and write in memory](../io.md#reading-and-writing-in-memory) |
| A Scheme port | [Open a buffered view of a port](../io.md#open-input-port-buffered-reader) |
| Part of a stream with a known length | [Limit the bytes a reader may consume](delimited.md) |

Keep the same buffered reader for successive records. The reader can
fetch part of the next record while reading the current one. Switching
back to the underlying stream would skip those bytes.

## Reading a binary header

This header has a two-byte length followed by that many bytes of UTF-8.
The length counts bytes, so it remains valid for multibyte characters.

```scheme
(import :std/io)

(def (read-name (in : BufferedReader))
  (in.read-string-utf8-bytes (in.read-u16)))

(call-with-buffered-reader #u8(0 3 65 206 178) read-name) ; => "Aβ"
```

For a sequence of messages with four-byte lengths, use
[message I/O](msg.md). For the complete set of operations, see
[`BufferedReader`](../io.md#bufferedreader) and
[`BufferedWriter`](../io.md#bufferedwriter).
