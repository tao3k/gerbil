# Buffered stream constructors

Choose a reader or writer according to the backing resource. A memory buffer
collects its result locally. A port or stream adapter delegates to the
underlying endpoint.

Start with a memory reader and writer when developing a codec. Once a round
trip works, use the same codec with a buffered file or socket to exercise
refills and flushes.

```scheme
(import :std/io/bio/api)
```

## Exports

| Binding | Description |
| --- | --- |
| [`get-memory-output-string-utf8`](#get-memory-output-string-utf8) | Extract buffered memory output. |
| [`get-memory-output-u8vector`](#get-memory-output-u8vector) | Extract buffered memory output. |
| [`open-buffered-reader`](#open-buffered-reader) | Buffer binary input. |
| [`open-buffered-writer`](#open-buffered-writer) | Buffer binary output. |
| [`open-input-port-buffered-reader`](#open-input-port-buffered-reader) | Adapt a port. |
| [`open-memory-buffered-reader`](#open-memory-buffered-reader) | Use explicit memory storage. |
| [`open-memory-buffered-writer`](#open-memory-buffered-writer) | Use explicit memory storage. |
| [`open-output-port-buffered-writer`](#open-output-port-buffered-writer) | Adapt a port. |
| [`open-sink-buffered-writer`](#open-sink-buffered-writer) | Supply storage for a stream. |
| [`open-source-buffered-reader`](#open-source-buffered-reader) | Supply storage for a stream. |
| [`open-string-port-buffered-reader`](#open-string-port-buffered-reader) | Adapt a port. |
| [`open-string-port-buffered-writer`](#open-string-port-buffered-writer) | Adapt a port. |

| Module | Re-exported bindings |
| --- | --- |
| [`:std/io/bio/cache`](cache.md) | [`default-buffer-size`](cache.md#default-buffer-size), [`small-buffer-size`](cache.md#small-buffer-size), [`very-small-buffer-size`](cache.md#very-small-buffer-size) |
| [`:std/io/bio/macros`](macros.md) | [`defreader-ext`](macros.md#defreader-ext), [`defreader-ext*`](macros.md#defreader-ext-binding), [`defwriter-ext`](macros.md#defwriter-ext), [`defwriter-ext*`](macros.md#defwriter-ext-binding) |
| [`:std/io/bio/port`](port.md) | [`port-available`](port.md#port-available), [`port-close-input`](port.md#port-close-input), [`port-close-output`](port.md#port-close-output), [`port-delimit`](port.md#port-delimit), [`port-detach!`](port.md#port-detach), [`port-flush`](port.md#port-flush), [`port-input-buffer-detach!`](port.md#port-input-buffer-detach), [`port-peek-u8`](port.md#port-peek-u8), [`port-put-back`](port.md#port-put-back) |
| [`:std/io/bio/port`](port.md) | [`port-put-back-many`](port.md#port-put-back-many), [`port-put-back-one`](port.md#port-put-back-one), [`port-read`](port.md#port-read), [`port-read-u8`](port.md#port-read-u8), [`port-skip`](port.md#port-skip), [`port-write`](port.md#port-write), [`port-write-u8`](port.md#port-write-u8), [`string-port-input-buffer-detach!`](port.md#string-port-input-buffer-detach), [`string-port-output-buffer-detach!`](port.md#string-port-output-buffer-detach) |
| [`:std/io/bio/port`](port.md) | [`utf8-complete-prefix-end`](port.md#utf8-complete-prefix-end) |
| [`:std/io/bio/reader`](reader.md) | [`bio-peek-char-utf8`](reader.md#bio-peek-char-utf8), [`bio-peek-char-utf8-generic`](reader.md#bio-peek-char-utf8-generic), [`bio-read-char-utf8`](reader.md#bio-read-char-utf8), [`bio-read-char-utf8-generic`](reader.md#bio-read-char-utf8-generic), [`bio-read-line-utf8`](reader.md#bio-read-line-utf8), [`bio-read-line-utf8-generic`](reader.md#bio-read-line-utf8-generic), [`bio-read-string-utf8`](reader.md#bio-read-string-utf8), [`bio-read-string-utf8-generic`](reader.md#bio-read-string-utf8-generic), [`bio-read-uint`](reader.md#bio-read-uint) |
| [`:std/io/bio/reader`](reader.md) | [`bio-read-uint-generic`](reader.md#bio-read-uint-generic), [`bio-read-varuint`](reader.md#bio-read-varuint), [`bio-read-varuint-generic`](reader.md#bio-read-varuint-generic), [`BufferedReader-peek-char-utf8`](reader.md#bufferedreader-peek-char-utf8), [`BufferedReader-read-char-utf8`](reader.md#bufferedreader-read-char-utf8), [`BufferedReader-read-char-utf8!`](reader.md#bufferedreader-read-char-utf8-mutator), [`BufferedReader-read-f32`](reader.md#bufferedreader-read-f32), [`BufferedReader-read-f64`](reader.md#bufferedreader-read-f64), [`BufferedReader-read-line-utf8`](reader.md#bufferedreader-read-line-utf8) |
| [`:std/io/bio/reader`](reader.md) | [`BufferedReader-read-s16`](reader.md#bufferedreader-read-s16), [`BufferedReader-read-s32`](reader.md#bufferedreader-read-s32), [`BufferedReader-read-s64`](reader.md#bufferedreader-read-s64), [`BufferedReader-read-s8`](reader.md#bufferedreader-read-s8), [`BufferedReader-read-sint`](reader.md#bufferedreader-read-sint), [`BufferedReader-read-string-utf8`](reader.md#bufferedreader-read-string-utf8), [`BufferedReader-read-string-utf8-bytes`](reader.md#bufferedreader-read-string-utf8-bytes), [`BufferedReader-read-u16`](reader.md#bufferedreader-read-u16), [`BufferedReader-read-u32`](reader.md#bufferedreader-read-u32) |
| [`:std/io/bio/reader`](reader.md) | [`BufferedReader-read-u64`](reader.md#bufferedreader-read-u64), [`BufferedReader-read-u8!`](reader.md#bufferedreader-read-u8), [`BufferedReader-read-uint`](reader.md#bufferedreader-read-uint), [`BufferedReader-read-varint`](reader.md#bufferedreader-read-varint), [`BufferedReader-read-varuint`](reader.md#bufferedreader-read-varuint), [`complement-input`](reader.md#complement-input) |
| [`:std/io/bio/writer`](writer.md) | [`bio-write-char-utf8`](writer.md#bio-write-char-utf8), [`bio-write-char-utf8-generic`](writer.md#bio-write-char-utf8-generic), [`bio-write-line-utf8`](writer.md#bio-write-line-utf8), [`bio-write-line-utf8-generic`](writer.md#bio-write-line-utf8-generic), [`bio-write-string-utf8`](writer.md#bio-write-string-utf8), [`bio-write-string-utf8-generic`](writer.md#bio-write-string-utf8-generic), [`bio-write-uint`](writer.md#bio-write-uint), [`bio-write-uint-generic`](writer.md#bio-write-uint-generic), [`bio-write-varuint`](writer.md#bio-write-varuint) |
| [`:std/io/bio/writer`](writer.md) | [`bio-write-varuint-generic`](writer.md#bio-write-varuint-generic), [`BufferedWriter-write-char-utf8`](writer.md#bufferedwriter-write-char-utf8), [`BufferedWriter-write-f32`](writer.md#bufferedwriter-write-f32), [`BufferedWriter-write-f64`](writer.md#bufferedwriter-write-f64), [`BufferedWriter-write-line-utf8`](writer.md#bufferedwriter-write-line-utf8), [`BufferedWriter-write-s16`](writer.md#bufferedwriter-write-s16), [`BufferedWriter-write-s32`](writer.md#bufferedwriter-write-s32), [`BufferedWriter-write-s64`](writer.md#bufferedwriter-write-s64), [`BufferedWriter-write-s8`](writer.md#bufferedwriter-write-s8) |
| [`:std/io/bio/writer`](writer.md) | [`BufferedWriter-write-sint`](writer.md#bufferedwriter-write-sint), [`BufferedWriter-write-string-utf8`](writer.md#bufferedwriter-write-string-utf8), [`BufferedWriter-write-u16`](writer.md#bufferedwriter-write-u16), [`BufferedWriter-write-u32`](writer.md#bufferedwriter-write-u32), [`BufferedWriter-write-u64`](writer.md#bufferedwriter-write-u64), [`BufferedWriter-write-uint`](writer.md#bufferedwriter-write-uint), [`BufferedWriter-write-varint`](writer.md#bufferedwriter-write-varint), [`BufferedWriter-write-varuint`](writer.md#bufferedwriter-write-varuint), [`complement-output`](writer.md#complement-output) |

See also [Buffered byte streams](../bio.md).

## Reference

### Procedures

#### get-memory-output-string-utf8

```scheme def
(def (get-memory-output-string-utf8 (inst : interface-instance) (done? #t))
  => :string)
```

See [`get-memory-output-string-utf8`](../../io.md#get-memory-output-string-utf8) in the Buffered byte streams reference.

#### get-memory-output-u8vector

```scheme def
(def (get-memory-output-u8vector (inst : interface-instance) (done? #t))
  => :u8vector)
```

See [`get-memory-output-u8vector`](../../io.md#get-memory-output-string-utf8) in the Buffered byte streams reference.

#### open-buffered-reader

```scheme def
(def (open-buffered-reader pre-reader (buffer-or-size default-buffer-size))
  => BufferedReader)
```

See [`open-buffered-reader`](../../io.md#open-buffered-reader) in the Buffered byte streams reference.

#### open-buffered-writer

```scheme def
(def (open-buffered-writer pre-writer (buffer-or-size default-buffer-size))
  => BufferedWriter)
```

See [`open-buffered-writer`](../../io.md#open-buffered-writer) in the Buffered byte streams reference.

#### open-input-port-buffered-reader

```scheme def
(def (open-input-port-buffered-reader (port : :port) (buffer-or-size default-buffer-size))
  => BufferedReader)
```

Gambit disallows byte reads while decoded characters or a peeked EOF are
pending. Keep reading such a port as text for the reader's lifetime so we
don't mix a UTF-8 prefix with bytes in the port's original encoding.

See [`open-input-port-buffered-reader`](../../io.md#open-input-port-buffered-reader) in the Buffered byte streams reference.

#### open-memory-buffered-reader

```scheme def
(def (open-memory-buffered-reader (buffer : :u8vector) (cached? : :boolean))
  => BufferedReader)
```

See [`open-memory-buffered-reader`](../../io.md#open-memory-buffered-reader) in the Buffered byte streams reference.

#### open-memory-buffered-writer

```scheme def
(def (open-memory-buffered-writer (buffer : :u8vector) (cached? : :boolean))
  => BufferedWriter)
```

See [`open-memory-buffered-writer`](../../io.md#open-memory-buffered-reader) in the Buffered byte streams reference.

#### open-output-port-buffered-writer

```scheme def
(def (open-output-port-buffered-writer (port : :port) (buffer-or-size default-buffer-size))
  => BufferedWriter)
```

For textual ports, wraps via string-port-output-buffer so that complete
UTF-8 sequences are flushed as chars to the port. For binary ports, wraps
directly via port-output-buffer.

See [`open-output-port-buffered-writer`](../../io.md#open-input-port-buffered-reader) in the Buffered byte streams reference.

#### open-sink-buffered-writer

```scheme def
(def (open-sink-buffered-writer (writer : Writer) (buffer : :u8vector) (cached? : :boolean))
  => BufferedWriter)
```

See [`open-sink-buffered-writer`](../../io.md#open-source-buffered-reader) in the Buffered byte streams reference.

#### open-source-buffered-reader

```scheme def
(def (open-source-buffered-reader (reader : Reader) (buffer : :u8vector) (cached? : :boolean))
  => BufferedReader)
```

See [`open-source-buffered-reader`](../../io.md#open-source-buffered-reader) in the Buffered byte streams reference.

#### open-string-port-buffered-reader

```scheme def
(def (open-string-port-buffered-reader (port : :port) (buffer-or-size default-buffer-size))
  => BufferedReader)
```

Wrap a textual port as a BufferedReader by lazily encoding chars to UTF-8.
Call string-port-input-buffer-detach! to restore unread characters when
done.

See [`open-string-port-buffered-reader`](../../io.md#open-input-port-buffered-reader) in the Buffered byte streams reference.

#### open-string-port-buffered-writer

```scheme def
(def (open-string-port-buffered-writer (port : :port) (buffer-or-size default-buffer-size))
  => BufferedWriter)
```

Wrap a textual port as a BufferedWriter by flushing complete UTF-8
sequences. Call string-port-output-buffer-detach! (or BufferedWriter-flush)
when done.

See [`open-string-port-buffered-writer`](../../io.md#open-input-port-buffered-reader) in the Buffered byte streams reference.
