# Bounded input buffers

A bounded view tracks how much of a parent stream the reader may still
consume. Reading, skipping and putting bytes back must keep the remaining
count consistent.

After reading a frame length, give the payload parser a view of exactly that
size. The parser can then read to its own end of input without consuming the
header of the following frame.

```scheme
(import :std/io/bio/delimited)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`bio-delimit-input`](#bio-delimit-input) | Open a reader over the next `limit` bytes. |
| [`bio-delimited-available`](#bio-delimited-available) | Count the buffered bytes visible before the current limit. |
| [`bio-delimited-close`](#bio-delimited-close) | Close the view and its underlying input. |
| [`bio-delimited-delimit-input`](#bio-delimited-delimit-input) | Create a nested view whose reads also count against the enclosing reader's limit. |
| [`bio-delimited-detach!`](#bio-delimited-detach) | Skip the rest of the field and release the view so the original input can read the following bytes. |
| [`bio-delimited-peek-u8`](#bio-delimited-peek-u8) | Return the next byte without consuming it. |
| [`bio-delimited-put-back`](#bio-delimited-put-back) | Push bytes back onto the shared input and restore the corresponding allowance in the view. |
| [`bio-delimited-read`](#bio-delimited-read) | Read up to the field boundary and update the remaining byte count. |
| [`bio-delimited-read-u8`](#bio-delimited-read-u8) | Consume one byte and reduce the allowance. |
| [`bio-delimited-skip`](#bio-delimited-skip) | Advance without copying bytes. |

See also [Buffered byte streams](../bio.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `delimited-input-buffer` | [`BufferedReader`](../interface/bio.md#bufferedreader), [`Closer`](../interface/base.md#closer), [`Delimited`](../interface/base.md#delimited), [`DetachableBuffer`](buffer.md#detachablebuffer), [`PeekableReader`](../interface/bio.md#peekablereader), [`Reader`](../interface/base.md#reader) |

### Procedures

#### bio-delimit-input

```scheme def
(def (bio-delimit-input (bio : basic-input-buffer)
                        (limit :~ nonnegative-integer? :- :integer))
  => BufferedReader)
```

Open a reader over the next `limit` bytes. Reading through it advances the
original input.

#### bio-delimited-available

```scheme def
(def (bio-delimited-available (delim : delimited-input-buffer))
  => :fixnum)
```

Count the buffered bytes visible before the current limit.

#### bio-delimited-close

```scheme def
(def (bio-delimited-close (delim : delimited-input-buffer))
  => :void)
```

Close the view and its underlying input. To continue reading the next field,
detach the view instead.

#### bio-delimited-delimit-input

```scheme def
(def (bio-delimited-delimit-input (delim : delimited-input-buffer) (limit : :integer))
  => BufferedReader)
```

Create a nested view whose reads also count against the enclosing reader's limit.

#### bio-delimited-detach!

```scheme def
(def (bio-delimited-detach! (delim : delimited-input-buffer)))
```

Skip the rest of the field and release the view so the original input can read the
following bytes.

#### bio-delimited-peek-u8

```scheme def
(def (bio-delimited-peek-u8 (delim : delimited-input-buffer))
  => (U :fixnum :eof))
```

Return the next byte without consuming it. At the limit return the end-of-file
object.

#### bio-delimited-put-back

```scheme def
(def (bio-delimited-put-back (delim          : delimited-input-buffer)
                             (previous-input : :t))
  => :void)
```

Push bytes back onto the shared input and restore the corresponding allowance in
the view.

#### bio-delimited-read

```scheme def
(def (bio-delimited-read (delim  : delimited-input-buffer)
                         (output : :u8vector)
                         (start  :~ (in-range? 0 (u8vector-length output))
                                 :- :fixnum)
                         (end    :~ (in-range-inclusive? start (u8vector-length output))
                                 :- :fixnum)
                         (need   :~ nonnegative-fixnum?
                                 :- :fixnum))
  => :fixnum)
```

Copy bytes into the destination up to the field boundary and deduct the number
read from the remaining allowance.

#### bio-delimited-read-u8

```scheme def
(def (bio-delimited-read-u8 (delim : delimited-input-buffer))
  => (U :fixnum :eof))
```

Consume one byte and reduce the allowance. The boundary acts as end of file even
when more input follows.

#### bio-delimited-skip

```scheme def
(def (bio-delimited-skip (delim : delimited-input-buffer)
                         (count :~ nonnegative-fixnum? :- :fixnum))
  => :void)
```

Advance without copying bytes. Attempting to skip beyond the remaining allowance
raises an I/O error.
