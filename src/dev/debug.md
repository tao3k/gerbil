# Debugging

Start with the smallest input that reproduces the failure. Keep the
module name, the arguments, the build options and the version that
produced it. If two builds disagree, first establish which modules
each process actually loaded.

## Check the environment

Open a REPL from the project directory with `gerbil env gxi`. Inspect
the installation, project workspace and module search order.

```scheme
(gerbil-system-version-string)
(gerbil-home)
(gerbil-path)
(load-path)
```

An explicit `GERBIL_PATH` overrides local project selection.
`GERBIL_LOADPATH` can put another copy of a module ahead of the one
you just built. See [Environment variables](../guide/env-vars.md).

If you changed a macro, a type declaration or the arity of an exported
procedure, rebuild the consumers as well as the provider. A compiled
client can have an expansion, a slot offset or a call to a particular
procedure entry embedded in its code. Restart the process when testing
such a change. Reloading the provider alone leaves old callers in memory.

## Debugging in the REPL

After building the [scanner](build.md), enter these expressions in
the project REPL.

```scheme
(import :example/scan)
(count-byte #u8(1 2 1) 1)       ; 2
(count-byte #u8(1 2 1) 256)     ; contract violation
```

At a nested debugger prompt, `,b` shows the backtrace. Look for the
first frame in your code, then use its number to select it.
`,help` lists the commands supported by the running system.

| Command | Use |
| --- | --- |
| `,b`, `,be` | Show the backtrace, optionally including environments |
| `,0`, `,1`, … | Select a numbered continuation frame |
| `,y`, `,e`, `,ed` | Inspect the selected frame, its bindings or its dynamic environment |
| `,s`, `,l`, `,c` | Step, leap or continue where the computation permits it |
| `,st` | Inspect the thread group |
| `,t`, `,d` | Return to the top-level or enclosing REPL |
| `,q` | Exit the process |

Source evaluation usually exposes more intermediate expressions.
Compiled code can inline a call, discard an unused binding or reuse
the current continuation for a tail call. See [The Interpreter](../gerbil/interpreter.md)
for how source evaluation checks typed code, and
[Gambit debugging procedures](../gambit-doc/debugging.md) for tracing
and stepping.

## Inspect an expression

`DBG` prints the expressions and their results and returns the last
result. It is useful when breaking a computation into separate REPL
expressions would change its evaluation.

```scheme
(import :std/debug/DBG)
(def data #u8(1 2 3))
(DBG "scanner" (u8vector-length data) (u8vector-ref data 1))
```

The trace shows a length of `3` and a byte value of `2`. The expression
returns `2`. Remove tracing before timing the program. For heap growth
use [std/debug](../std/debug.md) to compare object counts after repeated
runs of the same operation.

## Exceptions and threads

An [exception](../gerbil/runtime/exception-objects.md) can carry the
original continuation and the context of a contract violation. Start
with the reported value, predicate and source location. In the example
above, `256` violates `u8?` before any vector read takes place.

If the failure happens in a worker, inspect that thread's continuation
before it unwinds. The [unhandled exception hook](../gerbil/runtime/thread-primitives.md#unhandled-exceptions)
receives the continuation and the exception. Install `dump-stack-trace!`
as the hook during diagnosis and restore the previous hook afterwards.

## Native failures

For a failure in compiled code, rebuild with debug information and run
the same input under a native debugger. For example, on a system with
GDB, use the following sequence in a disposable build of the scanner.

```sh
gerbil clean
gerbil build --debug
gdb --args .gerbil/bin/scan-bench 3
```

Use `run` and `bt` in GDB. Keep the matching executable and build tree.
A source location can refer to an intermediate Scheme file under
`.gerbil/lib/static/`. To inspect earlier compilation decisions, use
[the Scheme output of gxc](optimizing.md#inspect-a-loop). Compare
`-O0` and `-O1` on the same input. Both levels verify types.

Check any unchecked assertions, foreign code and assumptions about
object lifetime near the failure. If a small reproducer still fails,
include it and the exact commands in an [issue](https://git.cons.io/mighty-gerbils/gerbil/issues).
Turn it into a [regression test](test.md) once the expected behavior is clear.

## Inspect a running program

A program can embed a [network REPL](../std/net/repl.md). The default
evaluator is Gambit's. The module reference explains how to load the
Gerbil expander when you need it.

For an ensemble, distinguish the local management console from a REPL
on a server. Forms at the console run on your workstation. A request
such as `(repl "dev")` opens a session on the named server when the
necessary capability has been granted. See the [ensemble console](../tools/gxensemble.md#interactive-console-scripts-and-single-requests).
