# Working on the standard library

Use the compiler, libraries and test runner from the same checkout.
An installed `gxi` will quite happily load yesterday's version of the
module you just edited.

## Start from a built tree

Follow [Build from source](./README.md#build-from-source) through
`make`. You can leave your system installation alone. From the root
of the checkout, try

```sh
./run.sh gxi -e '(displayln (gerbil-version-string)) (displayln (load-path))'
./run.sh
```

`./run.sh` sets up the build's runtime, compiler and load path. It
preserves the working directory. With no arguments it starts `gxi`.
The interactive shell still reads your personal initialization file.

## Change a module

Suppose you're working on `:std/struct/queue`. Its implementation is
`src/std/struct/queue.ss`. Check that the source reads and expands,
then rebuild the library and run the test module.

```sh
export GERBIL_BUILD_CORES=6
./check-syntax.sh src/std/struct/queue.ss
make stdlib
./build.sh test std/struct/queue-test.ss
```

The syntax check runs the checkout's expander, so it needs a working
build of the imports. For an included file, check its enclosing module.
Add new library modules to `src/std/build-spec.ss` so that a clean
build will find them too.

## Test a change

Test paths are relative to `src/`. A trailing `/...` descends into
subdirectories.

```sh
./build.sh test --parallel 6 std/struct/...
./build.sh test std/...
```

The runner loads test sources directly. Editing only a test doesn't
require a rebuild. If you changed the compiler or the prelude, rebuild
the dependent stages in order.

```sh
make stage1
make stdlib
make libgerbil
make tools
```

The `libgerbil` step updates the native library linked into executables.
After adding or moving a library module, an interpreted test can pass
while a native build still links against the old set of modules.

Each stage can use multiple cores. Let one stage finish before starting
the next in the same build directory.
