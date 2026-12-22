# Buffered I/O extension forms

Define an operation once for a buffered reader or writer. Extensions let
callers use dotted syntax without changing the set of methods required of
every stream implementation.

A protocol with a recurring length field can give that field a name and a pair
of operations. The rest of the parser can then read and write lengths without
repeating the byte order or encoding at each call.

```scheme
(import :std/io/bio/macros)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`defreader-ext`](#defreader-ext) | Define buffered extensions. |
| [`defreader-ext*`](#defreader-ext-binding) | Define buffered extensions. |
| [`defwriter-ext`](#defwriter-ext) | Define buffered extensions. |
| [`defwriter-ext*`](#defwriter-ext-binding) | Define buffered extensions. |
| [`is-input-buffer-instance?`](#is-input-buffer-instance) | Check whether a reader wraps a `basic-input-buffer`. |
| [`is-output-buffer-instance?`](#is-output-buffer-instance) | Check whether a writer wraps a `basic-output-buffer`. |

See also [Buffered byte streams](../bio.md).

## Reference

### Macros

#### defreader-ext

```scheme def
(defreader-ext (method reader . args) body ...)
```

See [`defreader-ext`](../../io.md#defreader-ext) in the Buffered byte streams reference.

#### defreader-ext* {#defreader-ext-binding}

```scheme def
(defreader-ext* (method reader . args) body ...)
```

See [`defreader-ext*`](../../io.md#defreader-ext) in the Buffered byte streams reference.

#### defwriter-ext

```scheme def
(defwriter-ext (method writer . args) body ...)
```

See [`defwriter-ext`](../../io.md#defreader-ext) in the Buffered byte streams reference.

#### defwriter-ext* {#defwriter-ext-binding}

```scheme def
(defwriter-ext* (method writer . args) body ...)
```

See [`defwriter-ext*`](../../io.md#defreader-ext) in the Buffered byte streams reference.

#### is-input-buffer-instance?

```scheme def
(is-input-buffer-instance? reader)
```

Check whether the reader wraps a `basic-input-buffer` so the operation can use its
byte vector and read cursors directly.

#### is-output-buffer-instance?

```scheme def
(is-output-buffer-instance? writer)
```

Check whether the writer wraps a `basic-output-buffer` so the operation can write
directly into the available space.
