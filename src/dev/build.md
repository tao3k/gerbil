# Building a project

Use `gerbil build` to compile a project in its own package environment.
The project describes its modules and executables in `build.ss`.
The package manager sets up the environment, and [std/make](../std/make.md)
orders the compilation jobs by dependency.

## A library and a command

Suppose a program spends much of its time scanning byte buffers.
Put the operation in a library so callers can use it without running
the command line. The command will repeat the scan to give the
[profiler](profiler.md) a useful amount of work.

Start in an empty directory. These four files make a complete project.
For a larger project, `gerbil new` can [generate a starting layout](../guide/getting-started.md#create-a-project).

### gerbil.pkg

```scheme
(package: example)
```

The [package descriptor](../guide/module-system.md) gives modules in
this directory the `example` prefix. The file `scan.ss` thus defines
`:example/scan`. The executable's name is independent of this prefix.

### scan.ss

```scheme
(export count-byte)

(def (count-byte (buf : :u8vector) (byte :~ u8?))
  (let (n (u8vector-length buf))
    (let loop ((i 0) (count 0))
      (if (< i n)
        (loop (+ i 1)
              (if (= (u8vector-ref buf i) byte) (+ count 1) count))
        count))))
```

`count-byte` counts the occurrences of a byte in a buffer. Its
arguments specify a byte vector and an integer between 0 and 255.
The loop uses ordinary Gerbil arithmetic and indexing. We will
[inspect its compilation](optimizing.md#inspect-a-loop) later.

### bench.ss

```scheme
(import ./scan)
(export main)

(def (main (rounds "1000"))
  (let ((buf (make-u8vector 65536 42))
        (n (string->number rounds)))
    (let loop ((i 0) (total 0))
      (if (< i n)
        (loop (+ i 1) (+ total (count-byte buf 42)))
        (displayln total)))))
```

`main` receives command-line arguments as strings. Supply a nonnegative
integer for the number of scans. The program allocates one 64 KiB buffer
and prints a single total. Changing the number of rounds changes the work
in the loop without changing the amount of output.

### build.ss

```scheme
#!/usr/bin/env gxi
(import :std/build-script)
(defbuild-script
  '("scan" (exe: "bench" bin: "scan-bench")))
```

`"scan"` names a library target. `exe:` compiles the module exporting
`main` and links an executable. `bin:` sets its installed name.
[defbuild-script](../std/build-script.md) supplies the build script's
own `main`, resolves source paths relative to the script and handles
commands such as `compile` and `clean`.

## Build and run

```sh
chmod +x build.ss
gerbil build
gerbil env scan-bench 3
```

The expected result is `196608`. The executable lives in
`.gerbil/bin/scan-bench`. `gerbil env` makes the project's commands and
libraries available to a child process. The same environment lets you
try the library interactively.

```sh
gerbil env gxi -e '(import :example/scan)' \
  -e '(displayln (count-byte #u8(1 2 1) 1))'
```

This prints `2`. A call such as `(count-byte #u8(1) 256)` fails the
byte contract. [Testing](test.md) turns both observations into regression
tests.

## The build environment

| Path | Contents |
| --- | --- |
| `.gerbil/bin/` | Executables available through `gerbil env` |
| `.gerbil/lib/example/` | The project's loadable modules, expansion interfaces (`.ssi`) and compiler summaries (`.ssxi`) |
| `.gerbil/lib/static/` | Generated Scheme and native build products used to link executables |
| `.gerbil/pkg/` | Local dependency checkouts, when present |
| `manifest.ss` | Generated Gerbil source describing the versions used by the build |

Run `gerbil build` again after changing a module. The build tool tracks
imports, including expansion-time dependencies. A macro provider can
therefore cause recompilation even when the consumer's source is unchanged.
Keep a provider's `.ssi` and `.ssxi` together. If artifacts come from
different compiler builds, run `gerbil clean` and rebuild. See
[compiler output](../gerbil/compiler/README.md#the-files-in-a-module-build)
for the role of each file.

## Choosing an executable build

| Command | Purpose |
| --- | --- |
| `gerbil build` | Compile the modules with the ordinary optimizer and link the program |
| `gerbil build --debug` | Request debugging symbols for native debugging |
| `gerbil build --optimized` | Compile the executable's Scheme dependencies together in Gambit |
| `gerbil build --release` | Request static linkage, including external libraries |

`--optimized` and `--release` control different decisions and can be
combined. The former can change build time and executable size considerably.
See [Choosing a link strategy](optimizing.md#choosing-a-link-strategy).
Static linkage needs a compatible Gerbil build and static archives for
the required external libraries. A Gerbil installation configured with
`--enable-shared` cannot build a fully static executable this way.

Use `exe:` to let the command select the mode. For a target that always
needs a particular mode, `:std/make` also accepts `static-exe:`,
`optimized-exe:` and `optimized-static-exe:`. See the [build tool
reference](../std/make.md) for compiler flags, parallel jobs and
isolating expansion in separate processes.

## Dependencies

The scanner uses only the distribution. If another project needs a
third-party library, record the dependency in `gerbil.pkg` and install it
in the project environment. For example, a project that reads XML can use
[gerbil-libxml](https://git.cons.io/mighty-gerbils/gerbil-libxml).

```sh
gerbil deps add --install git.cons.io/mighty-gerbils/gerbil-libxml@v0.19
gerbil deps list
```

Commit the descriptor. Another developer can run `gerbil deps install`
followed by `gerbil build`. Native libraries and headers required by
a dependency still need to be available on the build host. See the
[package manager](../guide/package-manager.md) for installing and
linking packages.

### Selecting versions

An `@` suffix selects a version. When transitive dependencies request
different semantic version tags for the same package, the resolver
selects the greatest version, even across major versions. A request
for `main` or `master` takes precedence over a tagged release. Conflicting
explicit branch or commit requests can require manual resolution.
A tag in one package's dependency list therefore does not lock the entire
dependency graph.

### Version manifests

`gerbil build` writes `manifest.ss` in the project directory. It defines
`version-manifest`, an association list with version information for
the project, its dependencies and the Gerbil system. For a project in
Git, the package manager uses `git describe --tags --always`. An
unversioned project can report `"unknown"`.

To make this information available in a program, include the generated
file at module scope. In the layout above the file is beside `bench.ss`.

```scheme
(include "manifest.ss")
(def (show-versions)
  (for-each (lambda (entry)
              (displayln (car entry) " " (cdr entry)))
            version-manifest))
```

Call `show-versions` from a version command or a diagnostic report.
The manifest records the build. Dependency selection still comes from
the package descriptors and installed checkouts.
