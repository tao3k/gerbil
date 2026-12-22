# Testing

A test is a module. The runner [gxtest](../tools/gxtest.md) discovers
files ending in `-test.ss` and looks for exported suites whose binding
names end in `-test`. You can run a test module from source against the
same compiled library that the application uses.

## Exercise a public contract

Save this as `scan-test.ss` beside the [byte scanner](build.md#scanss).

```scheme
(import :std/test ./scan
        (only-in :gerbil/runtime/error contract-violation-error?))
(export scan-test)

(def scan-test
  (test-suite "byte counts"
    (test-case "empty input"
      (check (count-byte #u8() 0) => 0))
    (test-case "all byte values are legal"
      (check (count-byte #u8(0 255 0) 0) => 2)
      (check (count-byte #u8(0 255 0) 255) => 1))
    (test-case "out of range"
      (check-exception (count-byte #u8(1) 256) contract-violation-error?))))
```

The first two cases check the result, including both ends of the byte
range. The third calls the library through its public entry and checks
the class of the exception. An unrelated error would fail that test.

`check` compares with `equal?` by default. `(check expr ? pred)`
applies a predicate to the result. `check-exception` expects the
expression to raise and applies its predicate to the exception.
See [std/test](../std/test.md) for the other checks and the test runner API.

## Running tests with gxtest

Run these commands from the project root.

```sh
gerbil build
gerbil test scan-test.ss
gerbil test -v 5 -r '^scan-test$' ./...
```

The filter matches the exported name `scan-test`. The string
`"byte counts"` is the title printed in the report. At verbosity 5
you can see each selected suite and case, which helps distinguish a
successful run from a filter that selected nothing.

With no paths, `gerbil test` searches the current directory. A directory
argument searches just that directory. Append `/...` to include its
subdirectories. An explicit file name selects a single file.

## Setup and cleanup

A test module can also export the zero-argument procedures `test-setup!`
and `test-cleanup!`. The harness runs setup before the module's suites
and protects cleanup during unwinding. Use these hooks for resources
shared across cases in one module. A case that owns a resource can use
`unwind-protect` locally so the next case starts in a known state.

## Isolation and parallel execution

By default, the runner executes all selected modules in one process.
For a large suite, release each module's heap and loaded code when it
finishes, or run independent modules concurrently.

```sh
gerbil test --isolate ./...
gerbil test --parallel 4 ./...
```

`--parallel 4` implies isolation. It allows up to four module processes
at a time. Children inherit the working directory and environment, so
assign distinct paths, ports or database names to tests that can overlap.

The parent passes on suite filters, features (`-D`), verbosity and the
global environment option. It prefixes each line of a child's combined
output with the module path. Lines from different modules can alternate.
A final line without a newline is printed at EOF. The runner splits on
newline bytes and preserves the other bytes, including incomplete UTF-8.

In isolated mode, `gxexec` supervises each module in its own process group.
When the module exits, the monitor kills remaining group members. A helper
that starts a separate session or moves to a different process group can
outlive the module. Such a helper must close or redirect both stdout and
stderr, or its inherited pipe will keep the worker waiting for EOF.

On Linux, `--cgroup DIR` runs each module in a separate cgroup under a writable,
delegated cgroup v2 directory. It implies isolation and works with `--parallel`.
The monitor kills remaining processes in the module's cgroup, including helpers
that changed sessions, and removes the empty cgroup before reporting the result.
If the supplied directory cannot support this operation, the module fails to start.

The parent uses the child process's exit status as the module result. A test
that explicitly calls `(exit 0)` marks its module as passed, even if an
earlier check failed. Return from the test to let the harness report those
failures.

Failed or abnormally terminated children do not prevent the remaining modules
from running. The runner lists failed modules and their process status or launch
error at the end, and exits nonzero if any module fails. Tests within a module
still run sequentially and share that module's setup and cleanup.
