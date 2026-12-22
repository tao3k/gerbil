# Time deserialization

## Overview

Import `:std/time/serde` to make `Time`, `ExactTime`, `InexactTime`, and
`IOTimeout` readable by the format reader and other serde deserializers.

A program reading saved values needs these definitions even if it never
constructs a timestamp itself. Import the module on the reading side before
loading a record with a time field.

```scheme
(import :std/time/serde)
```

### Deserialization

The `defobject-untaint` methods validate declared slot contracts and recursively untaint contained
values. Reading an absolute timeout preserves its timestamp; it does not restart
the timeout. Network configuration imports this support for its timeout fields.

This separate module follows the address and actor serde modules and avoids a
dependency cycle between time, I/O interfaces, and serde.

## Exports

This module exports no bindings. Importing it installs the deserialization methods.
