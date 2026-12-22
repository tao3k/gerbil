# Serializing addresses

Importing this module installs the deserialization methods for address
values. The type definitions and textual parsers can be used independently
of serialization.

A saved address should come back as an address the socket API understands.
Load these definitions in the program that reads the record, even if a
different program produced it.

```scheme
(import :std/net/address/serde)
```

## Exports

This module installs methods when imported. It exports no bindings.

See also [Network addresses](../address.md).
