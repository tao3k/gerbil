# Counting bytes

Wrap an endpoint to measure the bytes transferred through it. A length
writer can measure the size of an encoding without retaining the encoded
bytes.

Place a counter on the side of a transformation you want to measure. Around a
compressor, the input counter reports the original size and the output counter
reports the compressed size after the final flush.

```scheme
(import :std/io/counter)
```

## Exports

| Binding | Description |
| --- | --- |
| [`dummy-output-count`](#dummy-output-count) | Track transferred bytes. |
| [`input-count`](#input-count) | Track transferred bytes. |
| [`io-count`](#io-count) | Track transferred bytes. |
| [`output-count`](#output-count) | Track transferred bytes. |
| [`get-io-count`](#get-io-count) | Read a transfer count. |
| [`open-input-count-reader`](#open-input-count-reader) | Count bytes in transit. |
| [`open-output-count-writer`](#open-output-count-writer) | Count bytes in transit. |
| [`open-output-length-writer`](#open-output-length-writer) | Count bytes in transit. |

See also [Standard I/O](../io.md).

## Reference

### Types and templates

#### dummy-output-count

```scheme def
(defstruct (dummy-output-count io-count) ()
  final: #t)
```

See [`dummy-output-count`](../io.md#io-count) in the Standard I/O reference.

#### input-count

```scheme def
(defstruct (input-count io-count) ((reader : Reader))
  final: #t)
```

See [`input-count`](../io.md#io-count) in the Standard I/O reference.

#### io-count

```scheme def
(defstruct io-count ((count :- :integer)))
```

See [`io-count`](../io.md#io-count) in the Standard I/O reference.

#### output-count

```scheme def
(defstruct (output-count io-count) ((writer : Writer))
  final: #t)
```

See [`output-count`](../io.md#io-count) in the Standard I/O reference.

### Procedures

#### get-io-count

```scheme def
(def (get-io-count (inst : interface-instance))
  => :integer)
```

See [`get-io-count`](../io.md#get-io-count) in the Standard I/O reference.

#### open-input-count-reader

```scheme def
(def (open-input-count-reader (rd : Reader))
  => Reader)
```

See [`open-input-count-reader`](../io.md#open-input-count-reader) in the Standard I/O reference.

#### open-output-count-writer

```scheme def
(def (open-output-count-writer (wr : Writer))
  => Writer)
```

See [`open-output-count-writer`](../io.md#open-input-count-reader) in the Standard I/O reference.

#### open-output-length-writer

```scheme def
(def (open-output-length-writer)
  => Writer)
```

See [`open-output-length-writer`](../io.md#open-input-count-reader) in the Standard I/O reference.
