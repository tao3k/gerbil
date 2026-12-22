# Dummy endpoints

Use a dummy endpoint when a procedure requires an I/O object but one
direction carries no application data.

A test of a request handler can supply an empty reader to exercise end of
input, or discard the response when the only result of interest is a change in
application state.

```scheme
(import :std/io/dummy)
```

## Exports

| Binding | Description |
| --- | --- |
| [`dummy-io`](#dummy-io) | Discard output or provide empty input. |
| [`dummy`](#dummy) | Discard output or provide empty input. |
| [`dummy-reader`](#dummy-reader) | Discard output or provide empty input. |
| [`dummy-writer`](#dummy-writer) | Discard output or provide empty input. |

See also [Standard I/O](../io.md).

## Reference

### Types and templates

#### dummy-io

```scheme def
(defstruct dummy-io ())
```

See [`dummy-io`](../io.md#dummy-io) in the Standard I/O reference.

### Constants

#### dummy

See [`dummy`](../io.md#dummy-io) in the Standard I/O reference.

#### dummy-reader

See [`dummy-reader`](../io.md#dummy-io) in the Standard I/O reference.

#### dummy-writer

See [`dummy-writer`](../io.md#dummy-io) in the Standard I/O reference.
