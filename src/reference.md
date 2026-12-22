# Reference

Use the [Guide](guide/README.md) for installation and a tour of the language, and the
[Tutorials](tutorial/README.md) for complete programs. The reference follows
the organization of the source tree. Look up a module by its import path or
search for a procedure, type or syntax form.

## Gerbil Core

[Gerbil Core](gerbil/README.md) follows a form from source to execution.

- [The Core Prelude](gerbil/core/README.md) specifies syntax and binding forms.
- [The Runtime](gerbil/runtime/README.md) describes Gerbil procedures, types and services.
- [The Expander](gerbil/expander/README.md) covers syntax objects, identifiers and modules.
- [The Interpreter](gerbil/interpreter.md) explains evaluation and runtime checks in `gxi`.
- [The Compiler](gerbil/compiler/README.md) covers verification, optimization and the compiler API.
- [Gambit Builtins](gambit.md) documents the host primitives and runtime options.
- [The C Interface](gambit-doc/c-interface.md) specifies foreign types, conversions and calls between C and Scheme.

## Libraries and development

- [Standard library](std/README.md) groups modules by subject.
- [Tools Reference](tools/README.md) lists the commands available through `gerbil` and their short names.
- [Developing software with Gerbil](dev/README.md) covers building, testing, debugging, profiling, optimizing and releasing software.
- [Gerbil in JavaScript](gerbil/js/README.md) describes the JavaScript packages and browser REPL.

## Reading a signature

The standard library reference shows a procedure's declaration without
its body. For example, [enqueue!](std/struct/queue.md#enqueue) has this
signature.

```scheme
(def {T} (enqueue! (q : (QueueOf T))
                   (v : T))
  => :void)
```

The call is simply `(enqueue! q v)`. The braces introduce a type parameter.
Here the same `T` relates the queue's element type to the value being
inserted. The result annotation `=> :void` tells callers to ignore the
return value. A missing result annotation leaves the result undeclared.

In Gerbil Core, some low-level operations have no source annotations.
Their signatures describe the types a caller can supply and expect.
Only contracts present in the implementation introduce runtime checks.
Where a procedure accepts several argument lists, the reference can
show the individual cases separately.

For classes and structs the declarations show inheritance and fields.
Constructor arguments can differ from those fields. For example,
[`ScanContext`](std/serde/scan.md#tracking-identity) accepts three
options and allocates its own tables. Generated predicates, constructors
and field accessors are grouped with their type.

| Notation | Meaning |
| --- | --- |
| `(x : T)` | An argument with a checked contract. The compiler can eliminate a check it proves. |
| `(x :? T)` | Accepts a value of type `T` or `#f`. |
| `(x :~ pred)` | The argument must satisfy the predicate. |
| `(x :- T)` | An unchecked assertion. The caller must establish the invariant. |
| `(x :^ T)` | A soft annotation supplies information for inference without requiring a full structural check. |
| `(n : :fixnum := 1)` | An optional argument with a default of 1. |
| `(Fn (A B) R)` | A procedure taking arguments of types `A` and `B` and returning a value of type `R`. |
| `(U A B)` | A value of either type. |

A keyword before an argument names it at the call site. A `def*`
declaration groups several call shapes under one name. Syntax forms show
the source you write, with `...` marking repetition. See the
[type system](guide/type-system.md) for the full notation and
[what a type promises](guide/type-semantics.md) for the guarantees.
