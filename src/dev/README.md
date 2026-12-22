# Developing software with Gerbil

A Gerbil project has two useful entry points. A module exports procedures
that you can import, test and profile. An executable supplies a command
line for the same code. The chapters below follow a byte scanner from
its first build through measurements of the compiled loop.

| Task | Chapter |
| --- | --- |
| Define a library and an executable, use dependencies and record versions | [Building a project](build.md) |
| Check the library's behavior and exercise its contracts | [Testing](test.md) |
| Inspect a failure in source or compiled code | [Debugging](debug.md) |
| Find where a program spends its time | [Profiling](profiler.md) |
| Read generated code and remove unnecessary work | [Optimizing Gerbil programs](optimizing.md) |

For a first project, start with [Getting started](../guide/getting-started.md).
The [Tools Reference](../tools/README.md) lists the commands and options.
[Bach](bach.md) explains how the `gerbil` binary dispatches them.

## Working on Gerbil itself

The [bootstrap](bootstrap.md) describes how to build a new compiler
with its predecessor and how to stage an incompatible change. See
[Gerbil Core](../gerbil/README.md) for the architecture of the system,
[Hacking on the standard library](../guide/hacking-on-the-stdlib.md)
for incremental development and the [release checklist](release.md)
for preparing a distribution.
