# Command-line programs

Start with `:std/cli/getopt` for a command that accepts options and
arguments. Add `:std/cli/multicall` when several subcommands should share
one executable. For invoking other programs, see [shell commands](shell.md)
and [processes](os/process.md).

A tool with `init` and `status` subcommands can share its executable and
top-level help while giving each command its own arguments. Keep parsing at
the entry point and pass ordinary values to the work procedures.

## Modules

| Import | Use it to |
| --- | --- |
| [`:std/cli/getopt`](cli/getopt.md) | Declare flags, options, positional arguments and help text. |
| [`:std/cli/multicall`](cli/multicall.md) | Dispatch to a command by name. |
| [`:std/cli/print-exit`](cli/print-exit.md) | Turn returned values into printed output and an exit status. |
| [`:std/cli/shell`](cli/shell.md) | Quote arguments for a Unix shell. |
