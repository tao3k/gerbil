# Gambit Builtins

Gerbil's native runtime is built on Gambit. The primitive pages below
describe the bindings available through Gerbil's prelude. The host chapters
describe Gambit's own conventions, including the C types used by Gerbil's
foreign function interface.

## Data and procedures

| Topic | What to look up |
| --- | --- |
| [Numbers](gambit-doc/numbers.md) | Arithmetic, fixnums, flonums, bit operations and random sources. |
| [Characters and strings](gambit-doc/characters-and-strings.md) and [character sets](gambit-doc/character-sets.md) | Character properties, copying and searching strings, set operations. |
| [Pairs and lists](gambit-doc/pairs-and-lists.md) | Constructors, traversal, association lists and destructive operations. |
| [Vectors](gambit-doc/vectors.md) | Vectors of objects and homogeneous numeric vectors. |
| [Objects, procedures and control](gambit-doc/objects.md) | Equality, symbols, boxes, promises, parameters and continuations. |
| [Tables, hashing and wills](gambit-doc/tables.md) | Native tables, object identity and weak references. For Gerbil's table interfaces see [Hash Tables](gerbil/runtime/hash-tables.md). |

## Running programs

| Topic | What to look up |
| --- | --- |
| [Ports](gambit-doc/ports.md) | Text and byte I/O, [file settings](gambit-doc/ports.md#filesystem-devices), sockets and processes. |
| [Readtables](gambit-doc/readtables.md) and [reader syntax](gambit-doc/syntax.md) | Reading and writing Scheme objects, literals and reader extensions. |
| [Host environment](gambit-doc/host-environment.md) | Paths, files, directories, processes, clocks and network services. |
| [Threads, mutexes and condition variables](gambit-doc/threads.md) | Starting, scheduling and synchronizing threads. |
| [Exceptions](gambit-doc/exceptions.md) | Conditions raised by host primitives and their accessors. |
| [Debugging and compiling](gambit-doc/debugging.md) | Inspecting execution, tracing calls and invoking Gambit's compiler. |
| [Runtime options](gambit-doc/runtime-options.md) | Native startup options for the heap, debugging and I/O. |
| [Scripts and primitive modules](gambit-doc/loading.md) | How Gambit loads Scheme code. For Gerbil programs see the [Tools Reference](tools/README.md). |

## Calling C

Start with [Foreign code](guide/ffi.md) for Gerbil's `:std/ffi`.
[The C Interface](gambit-doc/c-interface.md) specifies the
[conversion rules](gambit-doc/c-interface.md#the-mapping-of-types-between-c-and-scheme)
and the low-level forms that implement those bindings.

## About this reference

The generator `doc/gambit-doc.ss` reads the Texinfo manual bundled
with this checkout using Gerbil's [Texinfo parser](std/text/markup/txi.md).
It selects primitive signatures from Gerbil's runtime declarations and
combines their descriptions with additions and corrections for Gerbil.
For the procedures and types implemented in Gerbil itself, see
[The Runtime](gerbil/runtime/README.md).
