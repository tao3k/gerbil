# Time deserialization

Import `:std/time/serde` to make `Time`, `ExactTime`, `InexactTime`, and
`IOTimeout` readable by the format reader and other serde deserializers.
The module installs `defobject-untaint` methods; it exports no bindings.

The methods validate declared slot contracts and recursively untaint contained
values. Reading an absolute timeout preserves its timestamp; it does not restart
the timeout. Network configuration imports this support for its timeout fields.

This separate module follows the address and actor serde modules and avoids a
dependency cycle between time, I/O interfaces, and serde.
