# Markup output destinations

A sink directs the bytes produced by an emitter to a destination. A memory
sink allows the caller to retrieve the completed byte vector.

A test can collect the bytes of a rendered document in memory. A server can
direct the same emitter to a response writer, leaving the tree traversal
unchanged.

```scheme
(import :std/text/markup/sink)
```

## Exports

| Binding | Description |
| --- | --- |
| [`memory-output-u8vector`](#memory-output-u8vector) | Take the bytes written to a memory output buffer as a byte vector. |
| [`write-to-sink`](#write-to-sink) | Run the emitter on a buffer for the supplied destination. |

See also [Markup languages](../markup.md).

## Reference

### Procedures

#### memory-output-u8vector

```scheme def
(def (memory-output-u8vector (out :- memory-output-buffer))
  => :u8vector)
```

Take the bytes written to a memory output buffer as a byte vector.

#### write-to-sink

```scheme def
(def (write-to-sink (sink  :- :t)
                    (emit! :- :procedure))
  => :boolean)
```

Run the emitter on a buffer for the supplied destination. A borrowed writer
remains open and its existing buffer is left for the caller to flush.
