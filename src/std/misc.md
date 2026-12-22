# Port and process utilities

These two modules connect Scheme ports to files, strings and external
programs. Import the module that owns the operation.

| Module | When to use it |
| --- | --- |
| [`:std/misc/ports`](misc/ports.md) | Run a procedure with an input or output port, collect buffered output or flush the current ports. |
| [`:std/misc/process`](misc/process.md) | Run a command, check its exit status or filter data through a child process. |

For a pipeline expressed in shell syntax, see [`:std/shell`](shell.md).
For explicit control of a child's lifetime, see [`:std/os/process`](os/process.md).
