# Reserving output space

A writer reserves space before filling the next region of its buffer. The
reservation may require flushing existing output or growing the backing
storage.

Reserve before taking a reference to the destination byte vector. After a
growth operation that reference may point to different storage, and a flush
can change the offset of the next write.

```scheme
(import :std/io/bio/output)
```

## Exports

| Binding | Description |
| --- | --- |
| [`bio-output-reserve!`](#bio-output-reserve) | Ensure space for `n` more bytes and return the backing vector. |

See also [Buffered byte streams](../bio.md).

## Reference

### Procedures

#### bio-output-reserve!

```scheme def
(def (bio-output-reserve! (bio : basic-output-buffer)
                          (n   :~ nonnegative-fixnum? :- :fixnum))
  => :u8vector)
```

Ensure space for `n` more bytes and return the backing vector. A drain or
allocation can change which vector the buffer uses.
