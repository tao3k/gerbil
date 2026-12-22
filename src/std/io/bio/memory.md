# Memory buffers

Memory endpoints supply or collect bytes without a file or socket. The
output endpoint retains the written region so callers can retrieve a byte
vector or decode it as UTF-8.

To test a binary format, write a value to a memory endpoint and give its bytes
to a fresh reader. You can compare the exact bytes with a fixture as well as
check the decoded value.

```scheme
(import :std/io/bio/memory)
```

## Exports

| Binding | Description |
| --- | --- |
| [`mem-close-input`](#mem-close-input) | Close the input view and release any buffer it borrowed. |
| [`mem-close-output`](#mem-close-output) | Close the output view and release any buffer it borrowed. |
| [`mem-flush`](#mem-flush) | Check that the buffer is open. |
| [`mem-peek-u8`](#mem-peek-u8) | Return the next byte or end of file without moving the read position. |
| [`mem-read`](#mem-read) | Copy available bytes into the destination range and advance by the number copied. |
| [`mem-read-u8`](#mem-read-u8) | Return the next byte and advance, or return end of file when the range is exhausted. |
| [`mem-skip`](#mem-skip) | Advance the read position without copying the skipped data. |
| [`mem-write`](#mem-write) | Append the specified byte range to the output, growing the backing vector as needed. |
| [`mem-write-u8`](#mem-write-u8) | Append a single byte at the current write position. |

See also [Buffered byte streams](../bio.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `memory-input-buffer` | [`BufferedReader`](../interface/bio.md#bufferedreader), [`Closer`](../interface/base.md#closer), [`DetachableBuffer`](buffer.md#detachablebuffer), [`InputBuffer`](buffer.md#inputbuffer), [`PeekableReader`](../interface/bio.md#peekablereader), [`Reader`](../interface/base.md#reader) |
| `memory-output-buffer` | [`BufferedWriter`](../interface/bio.md#bufferedwriter), [`Closer`](../interface/base.md#closer), [`DetachableBuffer`](buffer.md#detachablebuffer), [`OutputBuffer`](buffer.md#outputbuffer), [`Writer`](../interface/base.md#writer) |

### Procedures

#### mem-close-input

```scheme def
(def (mem-close-input (mem : memory-input-buffer))
  => :void)
```

Close the input view and release any buffer it borrowed.

#### mem-close-output

```scheme def
(def (mem-close-output (mem : memory-output-buffer))
  => :void)
```

Close the output view and release any buffer it borrowed.

#### mem-flush

```scheme def
(def (mem-flush (mem : memory-output-buffer))
  => :void)
```

Check that the buffer is open. Bytes written to memory are already in the
destination.

#### mem-peek-u8

```scheme def
(def (mem-peek-u8 (mem : memory-input-buffer))
  => (U :fixnum :eof))
```

Return the next byte or end of file without moving the read position.

#### mem-read

```scheme def
(def (mem-read (mem    : memory-input-buffer)
               (output : :u8vector)
               (start  :~ (in-range-inclusive? 0 (u8vector-length output))
                       :- :fixnum)
               (end    :~ (in-range-inclusive? start (u8vector-length output))
                       :- :fixnum)
               (need   : :fixnum))
  => :fixnum)
```

Copy available bytes into the destination range and advance by the number copied.

#### mem-read-u8

```scheme def
(def (mem-read-u8 (mem : memory-input-buffer))
  => (U :fixnum :eof))
```

Return the next byte and advance, or return end of file when the range is
exhausted.

#### mem-skip

```scheme def
(def (mem-skip (mem : memory-input-buffer)
               (count :~ nonnegative-fixnum? :- :fixnum))
  => :void)
```

Advance the read position without copying the skipped data.

#### mem-write

```scheme def
(def (mem-write (mem   : memory-output-buffer)
                (input : :u8vector)
                (start :~ (in-range-inclusive? 0 (u8vector-length input))
                       :- :fixnum)
                (end   :~ (in-range-inclusive? start (u8vector-length input))
                       :- :fixnum))
  => :fixnum)
```

Append the specified byte range to the output, growing the backing vector as
needed.

#### mem-write-u8

```scheme def
(def (mem-write-u8 (mem : memory-output-buffer) (u8 :~ byte? :- :fixnum))
  => :fixnum)
```

Append a single byte at the current write position.
