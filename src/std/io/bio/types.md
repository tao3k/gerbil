# Buffer state

The buffer records separate the allocated byte vector from the active range
of bytes. Input and output have different cursor conventions. Use the
buffered interfaces to manipulate a live stream.

A partially consumed buffer can contain a prefix already read, the unread
bytes, and unused capacity. Only the middle interval belongs to the next read.

```scheme
(import :std/io/bio/types)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`basic-buffer`](#basic-buffer) | Common storage and lifetime state for buffered I/O. |
| [`basic-input-buffer`](#basic-input-buffer) | Tracks the unread interval within the backing byte vector. |
| [`basic-output-buffer`](#basic-output-buffer) | Tracks how much of the backing vector contains pending output. |
| [`basic-port-buffer`](#basic-port-buffer) | Holds the port shared by the port-specific buffering operations. |
| [`delimited-input-buffer`](#delimited-input-buffer) | A view of another input with a byte allowance that shrinks on each read. |
| [`memory-input-buffer`](#memory-input-buffer) | Reads directly from an in-memory byte range. |
| [`memory-output-buffer`](#memory-output-buffer) | Accumulates output in a growable byte vector. |
| [`message-input-buffer`](#message-input-buffer) | Tracks a framed message received from an underlying reader. |
| [`message-output-buffer`](#message-output-buffer) | Accumulates one message before sending its length and contents. |
| [`port-input-buffer`](#port-input-buffer) | Adapts a byte input port and tracks bytes put back by the reader. |
| [`port-output-buffer`](#port-output-buffer) | Adapt a byte port's output buffer to `BufferedWriter`. |
| [`reader-input-buffer`](#reader-input-buffer) | Refills its byte buffer through a `Reader`. |
| [`sink-output-buffer`](#sink-output-buffer) | Drains buffered bytes through a `Sink`. |
| [`source-input-buffer`](#source-input-buffer) | Refills its byte buffer from a `Source`. |
| [`string-port-input-buffer`](#string-port-input-buffer) | Presents characters from a string port as UTF-8 bytes. |
| [`string-port-output-buffer`](#string-port-output-buffer) | Collects UTF-8 bytes and decodes complete characters for a string port. |
| [`writer-output-buffer`](#writer-output-buffer) | Drains buffered bytes through a `Writer`. |

See also [Buffered byte streams](../bio.md).

## Reference

### Types and templates

#### basic-buffer

```scheme def
(defstruct basic-buffer
  ((buf     :- :u8vector)
   (closed? :- :boolean)
   (cached? :- :boolean)))
```

Common storage and lifetime state for buffered I/O.

#### basic-input-buffer

```scheme def
(defstruct (basic-input-buffer basic-buffer)
  ((rlo     :- :fixnum)
   (rhi     :- :fixnum)))
```

Tracks the unread interval within the backing byte vector.

#### basic-output-buffer

```scheme def
(defstruct (basic-output-buffer basic-buffer)
  ((whi     :- :fixnum)))
```

Tracks how much of the backing vector contains pending output.

#### basic-port-buffer

```scheme def
(defstruct basic-port-buffer
  ((port    :- :port)
   (closed? :- :boolean)))
```

Holds the port shared by the port-specific buffering operations.

#### delimited-input-buffer

```scheme def
(defstruct delimited-input-buffer
  ((input     :- :t)
   (remaining :- :integer)
   (limit     :- :integer)
   (closed?   :- :boolean))
  final: #t)
```

A view of another input with a byte allowance that shrinks on each read.

#### memory-input-buffer

```scheme def
(defstruct (memory-input-buffer basic-input-buffer) ()
  final: #t)
```

Reads directly from an in-memory byte range.

#### memory-output-buffer

```scheme def
(defstruct (memory-output-buffer basic-output-buffer) ()
  final: #t)
```

Accumulates output in a growable byte vector.

#### message-input-buffer

```scheme def
(defstruct (message-input-buffer reader-input-buffer) ()
  final: #t)
```

Tracks a framed message received from an underlying reader.

#### message-output-buffer

```scheme def
(defstruct (message-output-buffer writer-output-buffer) ()
  final: #t)
```

Accumulates one message before sending its length and contents.

#### port-input-buffer

```scheme def
(defstruct (port-input-buffer basic-port-buffer)
  ((putback :- :u8vector)
   (rlo     :- :fixnum)
   (rhi     :- :fixnum))
  final: #t)
```

Adapts a byte input port and tracks bytes put back by the reader.

#### port-output-buffer

```scheme def
(defstruct (port-output-buffer basic-port-buffer) ()
  final: #t)
```

Adapts the byte port's own output buffering to `BufferedWriter` and tracks whether
the wrapper is closed.

#### reader-input-buffer

```scheme def
(defstruct (reader-input-buffer basic-input-buffer)
  ((reader  :- Reader)))
```

Refills its byte buffer through a `Reader`.

#### sink-output-buffer

```scheme def
(defstruct (sink-output-buffer writer-output-buffer) ()
  final: #t)
```

Drains buffered bytes through a `Sink`.

#### source-input-buffer

```scheme def
(defstruct (source-input-buffer reader-input-buffer) ()
  final: #t)
```

Refills its byte buffer from a `Source`.

#### string-port-input-buffer

```scheme def
(defstruct (string-port-input-buffer basic-input-buffer)
  ((port :- :port)    ; the underlying textual port
   (cbuf :- :string)) ; char staging buffer (length ≈ byte-buf-size / 4)
  final: #t)
```

Presents characters from a string port as UTF-8 bytes.

#### string-port-output-buffer

```scheme def
(defstruct (string-port-output-buffer basic-output-buffer)
  ((port :- :port))   ; the underlying textual port
  final: #t)
```

Collects UTF-8 bytes and decodes complete characters for a string port.

#### writer-output-buffer

```scheme def
(defstruct (writer-output-buffer basic-output-buffer)
  ((writer  :- Writer)))
```

Drains buffered bytes through a `Writer`.
