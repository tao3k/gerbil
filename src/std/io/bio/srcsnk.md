# Buffered sources and sinks

A source replenishes an input buffer from a Reader. A sink drains an output
buffer into a Writer. Flushing hands pending bytes to the sink while keeping
the stream available for subsequent writes.

When tracing a short read, check how many bytes the buffer already held before
the source ran. On output, distinguish bytes accepted into the buffer from
bytes the sink has delivered.

```scheme
(import :std/io/bio/srcsnk)
```

## Exports

| Binding | Description |
| --- | --- |
| [`sink-close`](#sink-close) | Drain the output buffer and close the sink. |
| [`sink-detach!`](#sink-detach) | Flush pending bytes and release the wrapper while leaving the sink open. |
| [`sink-flush`](#sink-flush) | Drain pending output and flush the underlying sink. |
| [`sink-write`](#sink-write) | Write a range of bytes through the sink's output buffer. |
| [`sink-write-u8`](#sink-write-u8) | Append one byte, draining buffered output when space runs out. |
| [`source-close`](#source-close) | Close the underlying source and release its input buffer. |
| [`source-detach!`](#source-detach) | Release the input buffer without closing the source. |
| [`source-peek-u8`](#source-peek-u8) | Look ahead one byte, refilling from the source if necessary. |
| [`source-read`](#source-read) | Copy bytes from the buffered source into the requested destination range. |
| [`source-read-u8`](#source-read-u8) | Consume the next buffered byte, fetching more input if necessary. |
| [`source-skip`](#source-skip) | Discard the requested input from the buffer and source. |

See also [Buffered byte streams](../bio.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `sink-output-buffer` | [`BufferedWriter`](../interface/bio.md#bufferedwriter), [`Closer`](../interface/base.md#closer), [`DetachableBuffer`](buffer.md#detachablebuffer), [`OutputBuffer`](buffer.md#outputbuffer), [`Writer`](../interface/base.md#writer) |
| `source-input-buffer` | [`BufferedReader`](../interface/bio.md#bufferedreader), [`Closer`](../interface/base.md#closer), [`DetachableBuffer`](buffer.md#detachablebuffer), [`InputBuffer`](buffer.md#inputbuffer), [`PeekableReader`](../interface/bio.md#peekablereader), [`Reader`](../interface/base.md#reader) |

### Procedures

#### sink-close

```scheme def
(def (sink-close (snk : sink-output-buffer))
  => :void)
```

Drain the output buffer and close the sink.

#### sink-detach!

```scheme def
(def (sink-detach! (snk : sink-output-buffer))
  => :void)
```

Flush pending bytes and release the wrapper while leaving the sink open.

#### sink-flush

```scheme def
(def (sink-flush (snk : sink-output-buffer))
  => :void)
```

Drain pending output and flush the underlying sink.

#### sink-write

```scheme def
(def (sink-write (snk   : sink-output-buffer)
                 (input : :u8vector)
                 (start :~ (in-range-inclusive? 0 (u8vector-length input))
                        :- :fixnum)
                 (end   :~ (in-range-inclusive? start (u8vector-length input))
                        :- :fixnum))
  => :fixnum)
```

Write a range of bytes through the sink's output buffer.

#### sink-write-u8

```scheme def
(def (sink-write-u8 (snk : sink-output-buffer) (u8 :~ byte? :- :fixnum))
  => :fixnum)
```

Append one byte, draining buffered output when space runs out.

#### source-close

```scheme def
(def (source-close (src : source-input-buffer))
  => :void)
```

Close the underlying source and release its input buffer.

#### source-detach!

```scheme def
(def (source-detach! (src : source-input-buffer))
  => :void)
```

Release the input buffer without closing the source. Unread buffered data prevents
detachment.

#### source-peek-u8

```scheme def
(def (source-peek-u8 (src : source-input-buffer))
  => (U :fixnum :eof))
```

Look ahead one byte, refilling from the source if necessary.

#### source-read

```scheme def
(def (source-read (src    : source-input-buffer)
                  (output : :u8vector)
                  (start  :~ (in-range? 0 (u8vector-length output))
                          :- :fixnum)
                  (end    :~ (in-range-inclusive? start (u8vector-length output))
                          :- :fixnum)
                  (need   :~ nonnegative-fixnum?
                          :- :fixnum))
  => :fixnum)
```

Copy bytes from the buffered source into the requested destination range.

#### source-read-u8

```scheme def
(def (source-read-u8 (src : source-input-buffer))
  => (U :fixnum :eof))
```

Consume the next buffered byte, fetching more input if necessary.

#### source-skip

```scheme def
(def (source-skip (src : source-input-buffer)
                  (count :~ nonnegative-fixnum? :- :fixnum))
  => :void)
```

Discard the requested input from the buffer and source.
