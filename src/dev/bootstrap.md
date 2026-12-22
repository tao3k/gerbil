# The Gerbil bootstrap

Gerbil's compiler is written in Gerbil. To build it on a machine without
Gerbil, the repository carries a previous compilation of the core in
Gambit Scheme. That source, together with the corresponding module
interfaces, lives in `src/bootstrap/gerbil/`. A build of Gerbil can
regenerate it.

## How Gerbil builds itself

Start with a [configured source checkout](../guide/README.md#build-from-source)
including the pinned Gambit submodule. The top-level `build.sh` reads
`build-env.sh` and runs the worker script in `src/`. The ordinary build
has three distinct compilers in play.

| Step | What runs | Result |
| --- | --- | --- |
| `make boot` | The configured C toolchain and Gambit's build | Gambit and the `boot-gxi` launcher |
| `make stage0` | Gambit compiles the checked-in Scheme bootstrap | A working Gerbil compiler under `bootstrap/` |
| `make stage1` | `boot-gxi` runs the stage 0 compiler on the current Gerbil sources | New core modules and the [Bach executable](bach.md) under `build/` |
| Libraries and tools | The newly built Gerbil | The standard library, `libgerbil`, language modules and commands |

An ordinary `make` runs the complete sequence. The individual targets are
useful for work on the compiler. Run dependent targets in order.
`src/bootstrap/` is versioned source. The top-level `bootstrap/` and
`build/` directories are local products.

Stage 1 also regenerates the optimizer's builtin declarations. The
source in `src/gerbil/builtin.ssxi.ss` and the inline rules feed
`src/build/build-builtin-ssxi.ss`. The resulting `builtin.ssxi` contains
the compiler's serialized facts. Copying the declaration source over
that file would give the compiler the wrong format.

## Regenerating the bootstrap

Use a working stage 1 build of the checkout. Before starting, make
sure any local changes to `src/bootstrap/` are saved. The generator
replaces that directory's contents.

```sh
make rebootstrap
git diff --stat -- src/bootstrap
git status --short -- src/bootstrap
```

`make rebootstrap` runs `src/bootstrap.sh` in the checkout's build
environment. The script maintains the ordered list of prelude, runtime,
expander, compiler and interpreter modules. It regenerates the builtin
metadata and uses `gxc -O -Werror -portable -s -S` to emit Scheme and
interfaces. Portable output uses conservative fixnum bounds and leaves
host placement to Gambit. A warning fails generation.

Review changes to the generated `.scm`, `.ssi` and `.ssxi` files
together. For example, removing a prelude export can also remove
re-exports at higher phases. An incompatible compiler signature can
affect clients even when the procedure body is unchanged.

## Verify the next build

Generating Scheme with a working compiler is only half the test. The
generated bootstrap must build a compiler that accepts the source tree.
From the repository root, with the configured Gambit and launcher
already built, run each step to completion.

```sh
make boot-clean
make stage0
make stage1
./run.sh gxi -e '(displayln (gerbil-system-version-string))'
make stdlib
make libgerbil
./build.sh lang
make tools
./build.sh test gerbil/test/...
```

`boot-clean` removes the compiled bootstrap modules and downstream
Gerbil build products. It leaves the checked-in bootstrap and the
existing Gambit build in place. If the Gambit pin or its configuration
changed, start from a clean configured build instead.

The test path is relative to `src/`. To exercise the whole tree use
`make check`. For a smaller change, see [incremental builds](../guide/hacking-on-the-stdlib.md).
Keep the generated bootstrap in a separate commit so reviewers can
distinguish the source change from its consequences.

## Staging an incompatible change

Suppose a compiler pass will start using a new field in an expander
record. The compiler generating the new bootstrap may itself still be
running with the old record layout. Arrange for each generation to
understand the sources it has to compile.

1. Add the field and the operation that reads it. Preserve the old
   construction and access conventions for existing clients.
2. Generate a bootstrap, rebuild stages 0 and 1 and verify that the new
   compiler exposes the field.
3. Switch clients to the new operation. Regenerate and rebuild again.
4. Remove the compatibility code once the compiler building the sources
   no longer depends on it. Verify the resulting bootstrap from stage 0.

A temporary second name can serve the same purpose when changing a
procedure's calling convention. The useful compatibility boundary is
between consecutive generations. A developer starting from a fresh
checkout needs the bootstrap committed with those sources.

### Isolating an optimizer problem

If the current compiler can expand the new code but fails during
optimization, use an unoptimized intermediate generation to isolate
the problem.

```sh
GERBIL_BUILD_NOOPT=t make rebootstrap
make boot-clean
make stage0
GERBIL_BUILD_NOOPT=t make stage1
```

`-O0` still verifies types. It cannot supply an operation missing in the
previous generation. After fixing the problem, regenerate normally and
repeat the clean verification. `make rebootstrap-from-scratch` automates
the unoptimized stage 1 and subsequent optimized regeneration for a
tree with a working boot toolchain.

## The chain of trust

The checked-in Scheme gives maintainers something they can inspect
without running a downloaded Gerbil executable. Gambit itself bootstraps
from C. The sources, generated artifacts, build scripts and native
toolchain all participate in the result. Comparing successive generations
can expose an accidental dependency on the installed compiler or host
configuration. Agreement alone cannot establish that the toolchain is
trustworthy.

Self-hosting also means that a language improvement can simplify the
next compiler, while a compiler bug can prevent its own repair from
building. Keeping the last working generation and reviewing small
bootstrap diffs make that tradeoff manageable.

## How Gerbil became self-hosting

The first Gerbil used a handwritten, unhygienic interpreter for the
core language. Once the expander and compiler existed, the expander
could expand the compiler and the compiler could compile the expander
and itself. For a time the runtime was written in Gambit using a macro
layer called `gx-gambc`. Gerbil became fully self-hosting during the
v0.18 release cycle. The older implementation remains in Git history.
