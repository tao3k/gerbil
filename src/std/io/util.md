# Stream utilities

Use these operations to consume a stream, copy bytes between endpoints or
adapt a value for the duration of a procedure call.

Choose a streaming copy when the data can be much larger than the available
buffer. Collect the bytes only when a later operation needs the whole value,
as a parser with random access might.

```scheme
(import :std/io/util)
```

## Exports

| Binding | Description |
| --- | --- |
| [`with-buffered-reader`](#with-buffered-reader) | Borrow a buffered reader. |
| [`with-buffered-writer`](#with-buffered-writer) | Write through a temporary buffer. |
| [`append-u8vectors`](#append-u8vectors) | Concatenate byte buffers. |
| [`call-with-buffered-reader`](#call-with-buffered-reader) | Borrow a buffered reader. |
| [`call-with-buffered-writer`](#call-with-buffered-writer) | Write through a temporary buffer. |
| [`io-copy!`](#io-copy) | Copy a reader to a writer. |
| [`read-all-from-reader`](#read-all-from-reader) | Collect the remaining input. |

See also [Standard I/O](../io.md).

## Reference

### Macros

#### with-buffered-reader

```scheme def
(with-buffered-reader rd body ...)
(with-buffered-reader (rd x) body ...)
```

See [`with-buffered-reader`](../io.md#with-buffered-reader) in the Standard I/O reference.

#### with-buffered-writer

```scheme def
(with-buffered-writer wr body ...)
(with-buffered-writer (wr x) body ...)
```

See [`with-buffered-writer`](../io.md#with-buffered-writer) in the Standard I/O reference.

### Procedures

#### append-u8vectors

```scheme def
(def (append-u8vectors . lsts))
```

See [`append-u8vectors`](../io.md#append-u8vectors) in the Standard I/O reference.

#### call-with-buffered-reader

```scheme def
(def {R} (call-with-buffered-reader i (f : (Fn (BufferedReader) R)))
  => (:- R))
```

See [`call-with-buffered-reader`](../io.md#call-with-buffered-reader) in the Standard I/O reference.

#### call-with-buffered-writer

```scheme def
(def (call-with-buffered-writer o f))
```

See [`call-with-buffered-writer`](../io.md#call-with-buffered-writer) in the Standard I/O reference.

#### io-copy!

```scheme def
(def (io-copy! reader writer (buffer-or-size default-buffer-size))
  => :integer)
```

See [`io-copy!`](../io.md#io-copy) in the Standard I/O reference.

#### read-all-from-reader

```scheme def
(def (read-all-from-reader (reader : Reader)
                           (buffer-size small-buffer-size : :fixnum))
  => :u8vector)
```

See [`read-all-from-reader`](../io.md#read-all-from-reader) in the Standard I/O reference.
