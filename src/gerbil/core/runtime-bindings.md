# Runtime bindings in the prelude

A reference to `car` looks like a reference to any other procedure.
The prelude declares an existing Scheme binding. For a procedure such as
`hash-ref` the ordinary `:gerbil/base` prelude also imports the Gerbil
implementation's interface. This distinction affects what the compiler
can learn from a call.

| Binding group in `:gerbil/core/runtime` | Where to look |
| --- | --- |
| `R5RSRuntime`, `R7RSRuntime` | [Scheme syntax](../../gambit-doc/syntax.md), [lists](../../gambit-doc/pairs-and-lists.md), [numbers](../../gambit-doc/numbers.md) and [ports](../../gambit-doc/ports.md) |
| `GambitRuntime` | [Gambit Builtins](../../gambit.md), including extensions to the Scheme procedures |
| `GerbilRuntime` | [The Runtime](../runtime/README.md), including the object system, loader and collections |
| `RuntimeAliases` | Alternative names for existing bindings, listed below |

## Setter aliases {#setters}

The prelude can implement `(set! (car p) x)` by looking for `car-set!`.
That name is an alias of `set-car!`. These aliases also work as
first-class procedure names.

| Alias | Procedure |
| --- | --- |
| `car-set!`, `cdr-set!` | `set-car!`, `set-cdr!` |
| `box-set!` | `set-box!` |
| `string-ref-set!` | `string-set!` |
| `vector-ref-set!` | `vector-set!` |
| `s8vector-ref-set!`, `u8vector-ref-set!` | `s8vector-set!`, `u8vector-set!` |
| `s16vector-ref-set!`, `u16vector-ref-set!` | `s16vector-set!`, `u16vector-set!` |
| `s32vector-ref-set!`, `u32vector-ref-set!` | `s32vector-set!`, `u32vector-set!` |
| `s64vector-ref-set!`, `u64vector-ref-set!` | `s64vector-set!`, `u64vector-set!` |
| `f32vector-ref-set!`, `f64vector-ref-set!` | `f32vector-set!`, `f64vector-set!` |

## Other aliases {#aliases}

`call/values` and `call/parameters` name `call-with-values` and
`call-with-parameters`. `random-bytes` names `random-u8vector` and
`random-source-make-bytes` names `random-source-make-u8vectors`.
An alias keeps the original binding, including its calling convention.
