# The Gerbil source repository

This is the Gerbil source tree; it contains the sources for the entire Gerbil distribution.

When working with the Gerbil source tree follow these behavioral instructions:
- never lie to the user, just be frank.
- never sycophant the user, just be blunt and to the point.
- you are allowed to curse in order to add color to the conversation.

### Gerbil MCP

The [Gerbil MCP](https://git.cons.io/ober/gerbil-mcp) is available for source
navigation and interactive development.

## Gerbil editing protocol

Use `./check-syntax.sh FILE` from the checkout root. It reads and expands
the source with the checkout's stage1 build, the C target, and the module's
own prelude and macros. For an included file, pass its enclosing module.
You can pass several module paths.

1. Check the existing module before the first edit to establish a baseline.
2. Make the smallest edit that accomplishes the change. Immediately rerun
   the checker before making another edit, compiling, or running tests.
3. If a reader or expansion error appears after the edit, stop and inspect
   the changed region. Correct the edit and rerun the checker. If concurrent
   changes prevent attributing the failure, report the discrepancy.

If a check fails because the build or an import is missing, resolve the
dependency and rerun. Report an inherited source error separately.

## Build Instructions
### How to do a full build
Do this only once initially, you can work with incremental builds afterwards.
Ask the user first if they want a full build.

In this directory:
```
./configure --prefix=<gerbil-installation-prefix>
make -j<number-of-cores>
```

Ask the user if they want a non-default configuration prefix, and omit the argument if the user is fine with the default.
Ask the user how many cores they want for the build, you can default to all system cores.

### How to do an incremental build
If you made changes in core:
```
GERBIL_BUILD_CORES=<number-of-cores> make stage1
```

If you made changes in stdlib:
```
GERBIL_BUILD_CORES=<number-of-cores> make stdlib
```

A stage1 rebuild may require rebuilding stdlib and tools before testing. Run
dependent builds sequentially: stage1, then stdlib, then tools. Never run concurrent
builders in the same build tree; check that no previous builder is still running
before starting another, including after a timeout or interrupted build.

### How to run tests
Use `./build.sh test gxtest-arguments ...`

To run a specific test file:
```
./build.sh test <your-test-file>
```
where the test file path is relative to the `src` directory.

To run all tests recursively in a directory:
```
./build.sh test the-directory/...
```

If you only edited test files, you don't need to rebuild.

## Running a build-local gxi

If you need to use `gxi` in the build environment, use the `run.sh`
script at the top of the Gerbil source tree. For a REPL, run `./run.sh`;
it runs `gxi` by default with the appropriate environment variables.
For `gxi` usage with arguments, use `./run.sh gxi arg ...`.

## Working with the stdlib

See the stdlib [AGENTS.md](src/std/AGENTS.md) for instructions.

## Working with Gerbil in JavaScript

See the js [AGENTS.md](src/gerbil/js/AGENTS.md) for instructions.
