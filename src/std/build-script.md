# Package build scripts

## Overview

Define the command-line entry point of a `build.ss` script.
The script locates its own sources, so a project can invoke it from
another working directory.

A package that ships a library and a command can list both targets in one
script. `defbuild-script` gives `gerbil build` a consistent way to compile
them and clean the generated files.

```scheme
(import :std/build-script)
```

### A library and a command

Save this file beside `tally.ss` and `report.ss`. The latter exports `main`.

```scheme
(defbuild-script
  '("tally"
    (exe: "report" bin: "report")))
```

Run `gerbil build` in the project directory. See the [worked example](../guide/intro.md)
for the source of the two targets. [`:std/make`](make.md) describes the
build specification.

## Exports

| Binding | Purpose |
| --- | --- |
| [`defbuild-script`](#defbuild-script) | Define main for the package builder. |

## Reference

### Macros

#### defbuild-script

```scheme def
(defbuild-script build-spec option ...)
```

Pass a build specification and optional keyword arguments for `make`.
The macro supplies the source directory from the script's location.
The generated command accepts these operations.

| Argument | Action |
| --- | --- |
| No arguments | Build with the script's defaults. |
| `compile` | Build with optional `--release`, `--optimized` or `--debug` flags. |
| `clean` | Clean the targets with `make-clean`. |
| `spec` | Print the build specification. |
| `meta` | Report the commands used by the package tools. |
