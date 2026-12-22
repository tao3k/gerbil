# Core I/O interfaces

A Reader supplies bytes and a Writer consumes them. Independent contracts
describe closing, seeking and inspecting the remaining length of a bounded
input.

Accept the smallest set of operations the algorithm needs. A stream copier can
work with a pipe, but an encoder that seeks back to fill in a length field
needs a seekable destination.

```scheme
(import :std/io/interface/base)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`Closer`](#closer) | Release an I/O resource. |
| [`Delimited`](#delimited) | Independent mixin for bounded input views. |
| [`Reader`](#reader) | Read bytes into a u8vector. |
| [`Seeker`](#seeker) | Move a file cursor. |
| [`Writer`](#writer) | Write a range of bytes. |

See also [I/O interfaces](../interface.md).

## Reference

### Types and templates

#### Closer

```scheme def
(interface Closer
  (close) => :void)
```

See [`Closer`](../../io.md#closer) in the I/O interfaces reference.

#### Delimited

```scheme def
(interface Delimited
  (remaining)
  => :integer)
```

Independent mixin for bounded input views. This is the unread byte budget,
not buffered availability or a promise that the underlying source has data.

#### Reader

```scheme def
(interface (Reader Closer)
  (read (u8v    : :u8vector)
        (start  :~ (in-range? 0 (u8vector-length u8v))               :- :fixnum := 0)
        (end    :~ (in-range-inclusive? start (u8vector-length u8v)) :- :fixnum := (u8vector-length u8v))
        (need   :~ (in-range-inclusive? 0 (fx- end start))           :- :fixnum := 0))
  => :fixnum)
```

See [`Reader`](../../io.md#reader) in the I/O interfaces reference.

#### Seeker

```scheme def
(interface Seeker
  (seek (position : :integer)
        (whence   : :fixnum))
  => :integer)
```

See [`Seeker`](../../io.md#seeker) in the I/O interfaces reference.

#### Writer

```scheme def
(interface (Writer Closer)
  (write (u8v   :  :u8vector)
         (start :~ (in-range-inclusive? 0 (u8vector-length u8v))     :- :fixnum := 0)
         (end   :~ (in-range-inclusive? start (u8vector-length u8v)) :- :fixnum := (u8vector-length u8v)))
  => :fixnum)
```

See [`Writer`](../../io.md#writer) in the I/O interfaces reference.
