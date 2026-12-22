# Buffer reuse

A request for 13 bytes can return a 16-byte vector. The cache groups buffers
by capacity so that another request in the same size class can reuse that
allocation.

Keep the payload length separately and pass only the 13 valid bytes to the
next stage. Return the vector to the cache once the last reader has finished
with it.

```scheme
(import :std/io/bio/cache)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`BufferCache`](#buffercache) | Pools byte vectors in size classes. |
| [`default-buffer-size`](#default-buffer-size) | Choose a buffer capacity. |
| [`small-buffer-size`](#small-buffer-size) | Choose a buffer capacity. |
| [`very-small-buffer-size`](#very-small-buffer-size) | Choose a buffer capacity. |
| [`buffer-cache.get`](#buffer-cacheget) | Return a working buffer with capacity at least size. Its length can be larger. |
| [`buffer-cache.put!`](#buffer-cacheput) | Return a byte vector for reuse. |
| [`expt-cache.get`](#expt-cacheget) | Return two raised to `len`, using cached powers for exponents from 0 through 64. |
| [`get-u8vector-buffer`](#get-u8vector-buffer) | Use the supplied byte vector directly or borrow one from the cache for a requested capacity. |
| [`signed-byte-width?`](#signed-byte-width) | The signed codecs express the byte width in bits using a fixnum shift. |

See also [Buffered byte streams](../bio.md).

## Reference

### Types and templates

#### BufferCache

```scheme def
(defstruct (BufferCache Cache)
  ((caches         :- :vector)
   (max-cache-size :- :fixnum))
  final: #t)
```

Pools byte vectors in size classes. Each bucket has its own limit on the number of
retained buffers.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| [`BufferCache`](#buffercache) | `CacheOps` |

### Constants

#### default-buffer-size

See [`default-buffer-size`](../../io.md#default-buffer-size) in the Buffered byte streams reference.

#### small-buffer-size

See [`small-buffer-size`](../../io.md#default-buffer-size) in the Buffered byte streams reference.

#### very-small-buffer-size

See [`very-small-buffer-size`](../../io.md#default-buffer-size) in the Buffered byte streams reference.

### Procedures

#### buffer-cache.get

```scheme def
(def (buffer-cache.get (size : :fixnum))
  => :u8vector)
```

Borrow a byte vector with at least `size` bytes. Its contents may come from a
previous use.

#### buffer-cache.put!

```scheme def
(def (buffer-cache.put! (buf : :u8vector))
  => :void)
```

Return a byte vector for reuse. All callers must stop using it, including through
slices.

#### expt-cache.get

```scheme def
(def (expt-cache.get (len :~ fx>=0? :- :fixnum))
  => :integer)
```

Return two raised to `len`, using cached powers for exponents from 0 through 64.

#### get-u8vector-buffer

```scheme def
(def (get-u8vector-buffer buffer-or-size)
  => :u8vector)
```

Use the supplied byte vector directly or borrow one from the cache for a requested
capacity.

#### signed-byte-width?

```scheme def
(signed-byte-width? width)
```

Test whether a positive byte count can be converted to a bit count without
overflowing a fixnum.
