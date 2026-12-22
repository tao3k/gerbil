# Gerbil Core

Take the expression `(inc (counter.value))`. The reader produces a syntax
object. The prelude and expander decide what `inc` denotes and whether
`counter.value` is a local name or a method. The interpreter can run the
expanded expression immediately. The compiler can use the same binding and
type information to remove a check or select a direct call.

| Chapter | What it specifies |
| --- | --- |
| [The Core Prelude](core/README.md) | The forms available in a Gerbil program, their scope, contracts and evaluation rules. |
| [The Runtime](runtime/README.md) | Gerbil procedures, data structures, classes, method dispatch and services. |
| [The Expander](expander/README.md) | Syntax objects, lexical identity, phases, module contexts and the expansion API. |
| [The Interpreter](interpreter.md) | How `gxi` checks and evaluates expanded source. |
| [The Compiler](compiler/README.md) | How `gxc` verifies a module, optimizes it and produces loadable code. |
| [Gambit Builtins](../gambit.md) | The underlying Scheme primitives and runtime options shipped with Gerbil. |
| [The C Interface](../gambit-doc/c-interface.md) | Foreign types, calls in both directions, object lifetimes and continuations. |

For example, the prelude describes how to [define and use an interface](core/interfaces.md).
The runtime describes how [interface dispatch](runtime/interfaces.md) finds
the implementation of a method and builds a view of an object.

## Following a binding

Consider a procedure with one checked argument.

```scheme
(def (incr (x : :fixnum)) (+ x 1))
```

1. [`def`](core/definitions.md#def) establishes a binding, a signature and
   the public entry that checks the argument. Its result has no declaration.
2. [Expansion](expander/README.md) resolves `+` in the definition's lexical
   environment. A local binding of that name would change the program.
3. [Interpretation](interpreter.md) runs the entry check on a call from an
   unknown context. [Compilation](compiler/README.md#following-a-call)
   can use a proof about a particular argument to avoid checking it again.
4. Adding one to the greatest fixnum still has to produce the correct
   [integer](../gambit-doc/numbers.md). The input declaration alone says
   nothing about whether the sum fits in a fixnum.

For a tour of the language, start with the [Guide](../guide/intro.md).
For the programs that run, build and inspect modules, see the
[Tools Reference](../tools/README.md).
