# Vectors and byte buffers

Use an ordinary vector for indexed access to Gerbil objects, a
`u8vector` for bytes and an extensible vector when the final length is
unknown. For bulk byte transfers see [standard I/O](io.md).

A decoder that learns how many elements it has only at the end can accumulate
them in an extensible vector. Once complete, it can hand an ordinary vector to
the rest of the program.

## Modules

| Import | Use it to |
| --- | --- |
| [`:std/vector/vector`](vector/vector.md) | Search, filter, fold or traverse a subrange of a vector. |
| [`:std/vector/u8vector`](vector/u8vector.md) | Manipulate bytes and byte slices. |
| [`:std/vector/extensible`](vector/extensible.md) | Build object, byte or bit vectors with a fill pointer. |
| [`:std/vector/hvector`](vector/hvector.md) | Identify the element representation of a homogeneous vector. |
