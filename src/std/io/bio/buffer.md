# Buffer interfaces

Input and output buffers track the bytes available to a reader or reserved
by a writer. Detachment lets an adapter release its association with a
stream separately from closing it.

A typical read first consumes bytes already present and only then asks for a
refill. On output, several small writes can share one buffer until a flush
sends them to the destination.

```scheme
(import :std/io/bio/buffer)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`DetachableBuffer`](#detachablebuffer) | A buffer that can give up its underlying stream without closing it. |
| [`InputBuffer`](#inputbuffer) | Supplies the operation that refills a byte vector starting at the end of its unread range. |
| [`OutputBuffer`](#outputbuffer) | Drain buffered output and close the destination. |
| [`buffer-detach!`](#buffer-detach) | Release the wrapper while leaving the underlying stream open. |

See also [Buffered byte streams](../bio.md).

## Reference

### Types and templates

#### DetachableBuffer

```scheme def
(interface DetachableBuffer
  (detach!)
  => :void)
```

A buffer that can give up its underlying stream without closing it.

#### InputBuffer

```scheme def
(interface (InputBuffer Closer)
  (fill! (buf : :u8vector) (rhi : :fixnum) (need : :fixnum))
  => :fixnum)
```

Supplies the operation that refills a byte vector starting at the end of its
unread range. Closing releases the input.

#### OutputBuffer

```scheme def
(interface (OutputBuffer Closer)
  (drain! (buf : :u8vector) (whi : :fixnum))
  => :void)
```

Drains the written prefix of a byte vector to its destination and provides the
close operation for the output.

### Procedures

#### buffer-detach!

```scheme def
(buffer-detach! obj)
```

Release the wrapper while leaving the underlying stream open. Resolve pending
input or output according to the buffer's detach policy.
