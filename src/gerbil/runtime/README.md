# The Runtime

A compiled Gerbil module can allocate objects, call methods, raise
exceptions and load other modules without loading the expander. These
operations live in `:gerbil/runtime`. An ordinary `:gerbil/base` module
already has the runtime in scope. Smaller preludes can expose just the
operations their clients need.

| Area | Bindings and behavior |
| --- | --- |
| [Metaobject protocol](MOP.md) | Class identity, layout, allocation, initialization and method lookup |
| [C4 linearization](c3.md) | How the runtime orders superclasses and lays out shared slots |
| [Interface dispatch](interfaces.md) | Interface descriptors, wrappers, casts and prototypes |
| [Hash tables](hash-tables.md) | The `Table` protocol, constructors, default values, updates and iteration |
| [Control flow](control-flow.md) | Promises, dynamic parameters and cleanup |
| [Exception objects](exception-objects.md) | Raising, handling and inspecting errors |
| [Threads](thread-primitives.md) | Starting threads, thread-local state and locking |
| [Lists](lists.md) | Construction, traversal and lookup in association and property lists |
| [Strings](strings.md) and [symbols](symbols.md) | Conversion, names, interpolation and search |
| [Numerics](numerics.md) | Numeric helpers and range predicates |
| [Special objects](special-objects.md) | Sentinels, omitted arguments and immediate objects |
| [Utility procedures](misc-procedures.md) | Multiple values, display, byte I/O and files |
| [Module loading](loader.md) | Load paths, caching and reloads |
| [System information](system-information.md) | Version, paths and build manifests |

## Choosing an API

For a source-level declaration such as `defmethod` use
[The Core Prelude](../core/objects.md). For operations that take a
descriptor or selector as data, start with the [MOP](MOP.md).
For the underlying implementation's procedures, see
[Gambit Builtins](../../gambit.md). The [reader](../expander/ast.md) and
[syntax objects](../expander/syntax-objects.md) live in the expander.

The runtime exposes some low-level operations to support the compiler,
foreign libraries and serializers. In particular, a raw method can
assume that its caller checked the arguments. Calling one directly
carries the same obligations as writing a custom dispatch procedure.
