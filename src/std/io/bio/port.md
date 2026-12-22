# Buffered port adapters

Port adapters expose Scheme ports through the byte-stream interfaces. Input
must account for data already buffered by the port, including lookahead.

For example, a call to `peek-char` may already have fetched the start of the
input. Reading through the adapter must still deliver that character before
continuing with the rest of the port.

```scheme
(import :std/io/bio/port)
```

## Exports

| Binding | Description |
| --- | --- |
| [`port-available`](#port-available) | Count unread port bytes and any bytes pushed back through this wrapper. |
| [`port-close-input`](#port-close-input) | Close the port-input-buffer AND the underlying port. |
| [`port-close-output`](#port-close-output) | Flush pending bytes and close the output port, attempting the close even if flushing fails. |
| [`port-delimit`](#port-delimit) | Expose a bounded portion of the input port as a buffered reader. |
| [`port-detach!`](#port-detach) | Flush buffered output and release without closing the underlying port. |
| [`port-flush`](#port-flush) | Send pending output to the port and force the port's output. |
| [`port-input-buffer-detach!`](#port-input-buffer-detach) | Release the port-input-buffer without closing the underlying port. |
| [`port-peek-u8`](#port-peek-u8) | Inspect the next byte, consulting pushed-back data before the port. |
| [`port-put-back`](#port-put-back) | Queue a byte or list of bytes for reading before the underlying port. |
| [`port-put-back-many`](#port-put-back-many) | Queue the bytes in list order behind previously pushed-back data and ahead of the underlying port. |
| [`port-put-back-one`](#port-put-back-one) | Append one byte to the put-back buffer, growing or compacting it as needed. |
| [`port-read`](#port-read) | Fill the destination range from pushed-back data first and then from the port. |
| [`port-read-u8`](#port-read-u8) | Consume one byte from the wrapper or return end of file. |
| [`port-skip`](#port-skip) | Discard input, accounting for pushed-back bytes before advancing the port. |
| [`port-write`](#port-write) | Write the specified range of the byte vector to the port. |
| [`port-write-u8`](#port-write-u8) | Send a single byte to the output port. |
| [`string-port-input-buffer-detach!`](#string-port-input-buffer-detach) | Release without closing the port. |
| [`string-port-output-buffer-detach!`](#string-port-output-buffer-detach) | Flush buffered output and release without closing the underlying port. |
| [`utf8-complete-prefix-end`](#utf8-complete-prefix-end) | Find the end of the last complete UTF-8 character. |

See also [Buffered byte streams](../bio.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `port-input-buffer` | [`BufferedReader`](../interface/bio.md#bufferedreader), [`Closer`](../interface/base.md#closer), [`DetachableBuffer`](buffer.md#detachablebuffer), [`PeekableReader`](../interface/bio.md#peekablereader), [`Reader`](../interface/base.md#reader) |
| `port-output-buffer` | [`BufferedWriter`](../interface/bio.md#bufferedwriter), [`Closer`](../interface/base.md#closer), [`DetachableBuffer`](buffer.md#detachablebuffer), [`Writer`](../interface/base.md#writer) |
| `string-port-input-buffer` | [`BufferedReader`](../interface/bio.md#bufferedreader), [`Closer`](../interface/base.md#closer), [`DetachableBuffer`](buffer.md#detachablebuffer), [`InputBuffer`](buffer.md#inputbuffer), [`PeekableReader`](../interface/bio.md#peekablereader), [`Reader`](../interface/base.md#reader) |
| `string-port-output-buffer` | [`BufferedWriter`](../interface/bio.md#bufferedwriter), [`Closer`](../interface/base.md#closer), [`DetachableBuffer`](buffer.md#detachablebuffer), [`OutputBuffer`](buffer.md#outputbuffer), [`Writer`](../interface/base.md#writer) |

### Procedures

#### port-available

```scheme def
(def (port-available (pio : port-input-buffer))
  => :fixnum)
```

Count unread port bytes and any bytes pushed back through this wrapper.

#### port-close-input

```scheme def
(def (port-close-input (pio : port-input-buffer))
  => :void)
```

Release the input buffer and close its port.

#### port-close-output

```scheme def
(def (port-close-output (pio : port-output-buffer))
  => :void)
```

Flush pending bytes and close the output port, attempting the close even if
flushing fails.

#### port-delimit

```scheme def
(def (port-delimit (pio   : port-input-buffer)
                   (limit :~ nonnegative-integer? :- :integer))
  => BufferedReader)
```

Expose a bounded portion of the input port as a buffered reader.

#### port-detach!

```scheme def
(def (port-detach! (pio : port-output-buffer))
  => :void)
```

Flush and retire the output wrapper, leaving its port open.

#### port-flush

```scheme def
(def (port-flush (pio : port-output-buffer))
  => :void)
```

Send pending output to the port and force the port's output.

#### port-input-buffer-detach!

```scheme def
(def (port-input-buffer-detach! (pio : port-input-buffer))
  => :void)
```

Release the port-input-buffer without closing the underlying port. Any
unconsumed putback bytes are restored to the port's internal read buffer.

#### port-peek-u8

```scheme def
(def (port-peek-u8 (pio : port-input-buffer))
  => (U :fixnum :eof))
```

Inspect the next byte, consulting pushed-back data before the port.

#### port-put-back

```scheme def
(def (port-put-back (pio : port-input-buffer)
                    (previous-input : (U :fixnum (List :fixnum))))
  => :void)
```

Queue a byte or list of bytes for reading before the underlying port. Earlier
put-back data is read first.

#### port-put-back-many

```scheme def
(def (port-put-back-many (pio : port-input-buffer) (previous-input : List))
  => :void)
```

Queue the bytes in list order behind previously pushed-back data and ahead of the
underlying port.

#### port-put-back-one

```scheme def
(def (port-put-back-one (pio : port-input-buffer) (u8 : :fixnum) (min-size 16 : :fixnum))
  => :void)
```

Append one byte to the put-back buffer, growing or compacting it as needed.

#### port-read

```scheme def
(def (port-read (pio    : port-input-buffer)
                (output : :u8vector)
                (start  :~ (in-range? 0 (u8vector-length output))
                        :- :fixnum)
                (end    :~ (in-range-inclusive? start (u8vector-length output))
                        :- :fixnum)
                (need   :~ nonnegative-fixnum?
                        :- :fixnum))
  => :fixnum)
```

Fill the destination range from pushed-back data first and then from the port.

#### port-read-u8

```scheme def
(def (port-read-u8 (pio : port-input-buffer))
  => (U :fixnum :eof))
```

Consume one byte from the wrapper or return end of file.

#### port-skip

```scheme def
(def (port-skip (pio   : port-input-buffer)
                (count :~ nonnegative-fixnum? :- :fixnum))
  => :void)
```

Discard input, accounting for pushed-back bytes before advancing the port.

#### port-write

```scheme def
(def (port-write (pio   : port-output-buffer)
                 (input : :u8vector)
                 (start :~ (in-range-inclusive? 0 (u8vector-length input))
                        :- :fixnum)
                 (end   :~ (in-range-inclusive? start (u8vector-length input))
                        :- :fixnum))
  => :fixnum)
```

Write the specified range of the byte vector to the port.

#### port-write-u8

```scheme def
(def (port-write-u8 (pio : port-output-buffer) (u8 :~ byte? :- :fixnum))
  => :fixnum)
```

Send a single byte to the output port.

#### string-port-input-buffer-detach!

```scheme def
(def (string-port-input-buffer-detach! (spib : string-port-input-buffer))
  => :void)
```

Release without closing the port.  Unconsumed bytes in buf[rlo..rhi] are
decoded as UTF-8 and prepended to the port's char buffer so the port
continues to deliver the same content.

#### string-port-output-buffer-detach!

```scheme def
(def (string-port-output-buffer-detach! (spob : string-port-output-buffer))
  => :void)
```

Drain UTF-8 output to the character port and release the wrapper without closing
the port.

#### utf8-complete-prefix-end

```scheme def
(def (utf8-complete-prefix-end (buf :- :u8vector) (whi :- :fixnum))
  => :fixnum)
```

Find the end of the prefix that can be decoded now, leaving a partial trailing
UTF-8 character for the next write.
